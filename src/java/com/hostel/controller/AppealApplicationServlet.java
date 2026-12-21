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

/**
 *
 * @author aiynaa
 */

public class AppealApplicationServlet extends HttpServlet {
    private Connection conn;

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(
                System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD")
            );
        } catch (Exception e) {
            throw new ServletException("Database connection error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("user_id") : null;

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // Get student ID from user ID
            String studentId = null;
            PreparedStatement getStudentStmt = conn.prepareStatement(
                "SELECT student_id FROM student WHERE user_id = ?"
            );
            getStudentStmt.setInt(1, userId);
            ResultSet rs = getStudentStmt.executeQuery();

            if (rs.next()) {
                studentId = rs.getString("student_id");
            }

            if (studentId != null) {
                PreparedStatement updateStmt = conn.prepareStatement(
                    "UPDATE hostelapplication SET application_status = 'Appeal' " +
                    "WHERE student_id = ? AND application_status = 'Rejected'"
                );
                updateStmt.setString(1, studentId);
                int updated = updateStmt.executeUpdate();

                if (updated > 0) {
                    request.setAttribute("successMsg", "Appeal submitted successfully.");
                } else {
                    request.setAttribute("errorMsgs", "No rejected application found to appeal.");
                }
            } else {
                request.setAttribute("errorMsgs", "Student not found.");
            }

        } catch (SQLException e) {
            request.setAttribute("errorMsgs", "Database error: " + e.getMessage());
        }

        request.getRequestDispatcher("CheckHostelApplication.jsp").forward(request, response);
    }

    @Override
    public void destroy() {
        try {
            if (conn != null) conn.close();
        } catch (SQLException ignored) {}
    }
}
