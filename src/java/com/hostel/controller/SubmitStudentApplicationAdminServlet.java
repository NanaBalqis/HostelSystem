/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;
/**
 *
 * @author aiynaa
 */
public class SubmitStudentApplicationAdminServlet extends HttpServlet {

    private Connection conn;

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("Database connection error", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentID = request.getParameter("studentID");
        String semester = request.getParameter("semester");
        String staffID = request.getParameter("staffID");
        float meritScore = 0;

        // Step 1: Check if student has already applied
        try (PreparedStatement checkStmt = conn.prepareStatement(
                "SELECT application_id FROM hostelapplication WHERE student_id = ?")) {

            checkStmt.setString(1, studentID);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                // Already applied
                request.setAttribute("errorMsgs", "You have already applied for hostel.");
                request.getRequestDispatcher("studentDashboard.jsp").forward(request, response);
                return;
            }

        } catch (SQLException e) {
            request.setAttribute("errorMsgs", "Error checking application: " + e.getMessage());
            request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
            return;
        }

        // Step 2: Calculate total merit score
        try (PreparedStatement meritStmt = conn.prepareStatement(
                "SELECT SUM(merit_score) FROM merit WHERE student_id = ?")) {

            meritStmt.setString(1, studentID);
            ResultSet rs = meritStmt.executeQuery();
            if (rs.next()) {
                meritScore = rs.getFloat(1);
            }

        } catch (SQLException e) {
            request.setAttribute("errorMsgs", "Failed to calculate merit: " + e.getMessage());
            request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
            return;
        }

        // Step 3: Insert new hostel application
        try (PreparedStatement insertStmt = conn.prepareStatement(
                "INSERT INTO hostelapplication (submit_date, semester, total_merit, application_status, student_id, staff_id) " +
                        "VALUES (?, ?, ?, 'Pending', ?, ?)")) {

            insertStmt.setDate(1, Date.valueOf(LocalDate.now()));
            insertStmt.setString(2, semester);
            insertStmt.setFloat(3, meritScore);
            insertStmt.setString(4, studentID);
            insertStmt.setString(5, staffID);
            
            if (staffID == null) {
                insertStmt.setNull(5, Types.VARCHAR);
            } else {
                insertStmt.setString(5, staffID);
            }

            int rows = insertStmt.executeUpdate();

            if (rows > 0) {
                request.setAttribute("successMsg", "Hostel application submitted successfully.");
            } else {
                request.setAttribute("errorMsgs", "Application failed to submit.");
            }

            request.getSession().setAttribute("successMsgs", "New application has been added");
            response.sendRedirect("ListApplicationRequestAdmin.do");

        } catch (SQLException e) {
            request.setAttribute("errorMsgs", "Application error: " + e.getMessage());
            request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
        }
    }

    @Override
    public void destroy() {
        try {
            if (conn != null && !conn.isClosed()) conn.close();
        } catch (SQLException ignored) {}
    }
}