/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
/**
 *
 * @author Aiynaa
 */
public class RegisterStaffServlet extends HttpServlet {

    private Connection conn;

    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("Database connection failed: " + e.getMessage(), e);
        }
    }

    private List<String> fetchJobTitles() throws SQLException {
        List<String> jobList = new ArrayList<>();
        String sql = "SELECT DISTINCT staff_job FROM staff ORDER BY staff_job ASC";
        try (Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                String job = rs.getString("staff_job");
                if (job != null && !job.trim().isEmpty()) {
                    jobList.add(job);
                }
            }
        }
        return jobList;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<String> jobList = fetchJobTitles();
            request.setAttribute("jobList", jobList);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        request.getRequestDispatcher("registerStaff.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<String> errorMsgs = new LinkedList<>();
        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String staffID = request.getParameter("staffID");
        String email = request.getParameter("email");
        String phoneNum = request.getParameter("phoneNum");
        String birthDate = request.getParameter("birthDate");
        String hireDate = request.getParameter("hireDate");
        String address = request.getParameter("address");
        String ic = request.getParameter("ic");
        String job = request.getParameter("job");
        float salary = Float.parseFloat(request.getParameter("salary"));
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String conPass = request.getParameter("conPass");

        if (staffID == null || staffID.trim().isEmpty()) errorMsgs.add("Staff ID is required.");
        if (name == null || name.trim().isEmpty()) errorMsgs.add("Name is required.");
        if (gender == null || gender.trim().isEmpty()) errorMsgs.add("Gender is required.");
        if (email == null || email.trim().isEmpty()) errorMsgs.add("Email is required.");
        if (phoneNum == null || phoneNum.trim().isEmpty()) errorMsgs.add("Phone number is required.");
        if (birthDate == null || birthDate.trim().isEmpty()) errorMsgs.add("Birth date is required.");
        if (hireDate == null || hireDate.trim().isEmpty()) errorMsgs.add("Hire date is required.");
        if (address == null || address.trim().isEmpty()) errorMsgs.add("Address is required.");
        if (ic == null || ic.trim().isEmpty()) errorMsgs.add("IC number is required.");
        if (job == null || job.trim().isEmpty()) errorMsgs.add("Job title is required.");
        if (username == null || username.trim().isEmpty()) errorMsgs.add("Username is required.");
        if (password == null || password.trim().isEmpty()) errorMsgs.add("Password is required.");
        if (!password.equals(conPass)) errorMsgs.add("Passwords do not match.");

        try {
            request.setAttribute("jobList", fetchJobTitles());
        } catch (SQLException e) {
            e.printStackTrace();
        }

        if (!errorMsgs.isEmpty()) {
            request.setAttribute("errorMsgs", errorMsgs);
            request.getRequestDispatcher("registerStaff.jsp").forward(request, response);
            return;
        }

        try {
            conn.setAutoCommit(false);

            String insertUser = "INSERT INTO user (username, password, user_type) VALUES (?, ?, 'C')";
            PreparedStatement userStmt = conn.prepareStatement(insertUser, Statement.RETURN_GENERATED_KEYS);
            userStmt.setString(1, username);
            userStmt.setString(2, password);
            int affectedRows = userStmt.executeUpdate();

            if (affectedRows == 0) {
                conn.rollback();
                throw new SQLException("Creating user failed, no rows affected.");
            }

            int userId;
            try (ResultSet generatedKeys = userStmt.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    userId = generatedKeys.getInt(1);
                } else {
                    conn.rollback();
                    throw new SQLException("Creating user failed, no ID obtained.");
                }
            }

            String insertStaff = "INSERT INTO staff (staff_id, staff_name, staff_gender, staff_birthdate, staff_hiredate, salary, staff_email, staff_phoneNum, staff_address, staff_ic, staff_job, user_id) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement staffStmt = conn.prepareStatement(insertStaff);
            staffStmt.setString(1, staffID);
            staffStmt.setString(2, name);
            staffStmt.setString(3, gender);
            staffStmt.setDate(4, java.sql.Date.valueOf(birthDate));
            staffStmt.setDate(5, java.sql.Date.valueOf(hireDate));
            staffStmt.setFloat(6, salary);
            staffStmt.setString(7, email);
            staffStmt.setString(8, phoneNum);
            staffStmt.setString(9, address);
            staffStmt.setString(10, ic);
            staffStmt.setString(11, job);
            staffStmt.setInt(12, userId);
            staffStmt.executeUpdate();

            conn.commit();
            conn.setAutoCommit(true);
            request.setAttribute("successMsg", "Staff registered successfully.");
            request.getRequestDispatcher("login.jsp").forward(request, response);

        } catch (SQLException e) {
            try {
                conn.rollback();
                conn.setAutoCommit(true);
            } catch (SQLException ex) {
                ex.printStackTrace();
            }

            if (e.getErrorCode() == 1062) {
                String msg = e.getMessage();
                if (msg.contains("staff_email")) errorMsgs.add("Email is already in use.");
                else if (msg.contains("staff_phoneNum")) errorMsgs.add("Phone number is already registered.");
                else if (msg.contains("staff_ic")) errorMsgs.add("IC number is already in use.");
                else if (msg.contains("username")) errorMsgs.add("Username already exists.");
                else errorMsgs.add("Duplicate entry found.");
            } else {
                errorMsgs.add("Database error: " + e.getMessage());
            }

            try {
                request.setAttribute("jobList", fetchJobTitles());
            } catch (SQLException ex) {
                ex.printStackTrace();
            }

            request.setAttribute("errorMsgs", errorMsgs);
            request.getRequestDispatcher("registerStaff.jsp").forward(request, response);
        }
    }

    public void destroy() {
        try {
            if (conn != null && !conn.isClosed()) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
