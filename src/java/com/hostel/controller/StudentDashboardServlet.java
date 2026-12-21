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
public class StudentDashboardServlet extends HttpServlet {
    private Connection conn;

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("DB connection error: " + e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("user_id");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String studentId = null;

        try {
            // Get student_id and student_name from user_id
            PreparedStatement getStudentInfoStmt = conn.prepareStatement(
                "SELECT student_id, student_name FROM student WHERE user_id = ?");
            getStudentInfoStmt.setInt(1, userId);
            ResultSet studentRs = getStudentInfoStmt.executeQuery();

            if (studentRs.next()) {
                studentId = studentRs.getString("student_id");
                session.setAttribute("name", studentRs.getString("student_name"));
            } else {
                request.setAttribute("errorMsgs", "Student not found.");
                request.getRequestDispatcher("studentDashboard.jsp").forward(request, response);
                return;
            }

            // Check unpaid fee
            String unpaidSql = "SELECT f.fee_status " +
                               "FROM resident r " +
                               "JOIN fee f ON r.fee_id = f.fee_id " +
                               "JOIN hostelapplication ha ON r.application_id = ha.application_id " +
                               "WHERE ha.student_id = ? AND f.fee_status = 'Unpaid'";

            try (PreparedStatement stmt = conn.prepareStatement(unpaidSql)) {
                stmt.setString(1, studentId);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    request.setAttribute("unpaidNotice", "⚠ Please pay your hostel fee before the deadline.");
                }
            }

            // Check if application is assigned
            String assignSql = "SELECT application_status FROM hostelapplication " +
                               "WHERE student_id = ? AND application_status = 'Assign'";
            try (PreparedStatement assignStmt = conn.prepareStatement(assignSql)) {
                assignStmt.setString(1, studentId);
                ResultSet assignRs = assignStmt.executeQuery();

                if (assignRs.next()) {
                    request.setAttribute("isAssigned", true);
                }
            }

        } catch (SQLException e) {
            request.setAttribute("errorMsgs", "Database error: " + e.getMessage());
        }

        request.getRequestDispatcher("studentDashboard.jsp").forward(request, response);
    }

    @Override
    public void destroy() {
        try { if (conn != null) conn.close(); } catch (SQLException ignored) {}
    }
}
