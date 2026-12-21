/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author aiynaa
 */
public class RegisterStudentServlet extends HttpServlet {

    private Connection conn;

    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("Database connection failed: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String> errorMsgs = new ArrayList<>();
        request.setCharacterEncoding("UTF-8");

        String studentId = request.getParameter("studentID");
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String phoneNum = request.getParameter("phoneNum");
        String birthDate = request.getParameter("birthDate");
        String address = request.getParameter("address");
        String ic = request.getParameter("ic");
        String course = request.getParameter("course");
        String part = request.getParameter("part");
        String cgpaStr = request.getParameter("cgpa");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String conPass = request.getParameter("conPass");

        float cgpa = 0;
        try {
            cgpa = Float.parseFloat(cgpaStr);
        } catch (NumberFormatException e) {
            errorMsgs.add("CGPA must be a valid number.");
        }

        if (studentId == null || studentId.trim().isEmpty()) errorMsgs.add("Student ID is required.");
        if (name == null || name.trim().isEmpty()) errorMsgs.add("Name is required.");
        if (gender == null || gender.trim().isEmpty()) errorMsgs.add("Gender is required.");
        if (email == null || email.trim().isEmpty()) errorMsgs.add("Email is required.");
        if (phoneNum == null || phoneNum.trim().isEmpty()) errorMsgs.add("Phone number is required.");
        if (birthDate == null || birthDate.trim().isEmpty()) errorMsgs.add("Birth date is required.");
        if (address == null || address.trim().isEmpty()) errorMsgs.add("Address is required.");
        if (ic == null || ic.trim().isEmpty()) errorMsgs.add("IC number is required.");
        if (course == null || course.trim().isEmpty()) errorMsgs.add("Course is required.");
        if (part == null || part.trim().isEmpty()) errorMsgs.add("Part is required.");
        if (username == null || username.trim().isEmpty()) errorMsgs.add("Username is required.");
        if (password == null || password.trim().isEmpty()) errorMsgs.add("Password is required.");
        if (!password.equals(conPass)) errorMsgs.add("Passwords do not match.");

        if (!errorMsgs.isEmpty()) {
            request.setAttribute("errorMsgs", errorMsgs);
            request.getRequestDispatcher("registerStudent.jsp").forward(request, response);
            return;
        }

        PreparedStatement userStmt = null;
        PreparedStatement studentStmt = null;
        ResultSet generatedKeys = null;

        try {
            conn.setAutoCommit(false); // start transaction

            String insertUser = "INSERT INTO user (username, password, user_type) VALUES (?, ?, 'S')";
            userStmt = conn.prepareStatement(insertUser, Statement.RETURN_GENERATED_KEYS);
            userStmt.setString(1, username);
            userStmt.setString(2, password);
            int affectedRows = userStmt.executeUpdate();

            if (affectedRows == 0) {
                throw new SQLException("Creating user failed, no rows affected.");
            }

            int userId;
            generatedKeys = userStmt.getGeneratedKeys();
            if (generatedKeys.next()) {
                userId = generatedKeys.getInt(1);
            } else {
                throw new SQLException("Creating user failed, no ID obtained.");
            }

            String insertStudent = "INSERT INTO student (student_id, student_name, student_gender, student_email, student_phoneNum, student_birthdate, student_address, student_ic, student_course, student_part, student_cgpa, user_id) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            studentStmt = conn.prepareStatement(insertStudent);
            studentStmt.setString(1, studentId);
            studentStmt.setString(2, name);
            studentStmt.setString(3, gender);
            studentStmt.setString(4, email);
            studentStmt.setString(5, phoneNum);
            studentStmt.setDate(6, java.sql.Date.valueOf(birthDate));
            studentStmt.setString(7, address);
            studentStmt.setString(8, ic);
            studentStmt.setString(9, course);
            studentStmt.setString(10, part);
            studentStmt.setFloat(11, cgpa);
            studentStmt.setInt(12, userId);
            studentStmt.executeUpdate();

            conn.commit(); // success
            request.setAttribute("successMsg", "Student registered successfully!");
            request.getRequestDispatcher("login.jsp").forward(request, response);

        } catch (SQLException e) {
            try {
                if (conn != null) conn.rollback(); // rollback both user + student
            } catch (SQLException ex) {
                ex.printStackTrace();
            }

            if (e.getErrorCode() == 1062) {
                String msg = e.getMessage();
                if (msg.contains("student_email")) errorMsgs.add("Email is already in use.");
                else if (msg.contains("student_phoneNum")) errorMsgs.add("Phone number already registered.");
                else if (msg.contains("student_ic")) errorMsgs.add("IC number already in use.");
                else if (msg.contains("student_id")) errorMsgs.add("Student ID already exists.");
                else if (msg.contains("username")) errorMsgs.add("Username already exists.");
                else errorMsgs.add("Duplicate entry error.");
                request.setAttribute("errorMsgs", errorMsgs);
                request.getRequestDispatcher("registerStudent.jsp").forward(request, response);
            } else {
                throw new ServletException("Error while registering student: " + e.getMessage(), e);
            }
        } finally {
            try {
                if (generatedKeys != null) generatedKeys.close();
                if (userStmt != null) userStmt.close();
                if (studentStmt != null) studentStmt.close();
                if (conn != null) conn.setAutoCommit(true); // restore auto-commit
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }
    }

    @Override
    public void destroy() {
        try {
            if (conn != null && !conn.isClosed()) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

