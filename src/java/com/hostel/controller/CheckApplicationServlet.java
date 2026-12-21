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
import java.util.HashMap;
import java.util.Map;
/**
 *
 * @author aiynaa
 */

public class CheckApplicationServlet extends HttpServlet {
    private Connection conn;

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("DB connection failed: " + e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String username = (session != null) ? (String) session.getAttribute("username") : null;

        if (username == null) {
            request.setAttribute("error", "You must be logged in.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        Map<String, String> student = new HashMap<>();
        Map<String, String> hostelInfo = new HashMap<>();

        try {
            // Step 1: Get student details
            String stuSql = "SELECT s.student_id, s.student_name, s.student_email, s.student_address, " +
                            "s.student_course, s.student_part FROM user u JOIN student s ON u.user_id = s.user_id WHERE u.username = ?";
            PreparedStatement stuStmt = conn.prepareStatement(stuSql);
            stuStmt.setString(1, username);
            ResultSet stuRs = stuStmt.executeQuery();

            if (stuRs.next()) {
                String studentId = stuRs.getString("student_id");
                student.put("studentId", studentId);
                student.put("name", stuRs.getString("student_name"));
                student.put("email", stuRs.getString("student_email"));
                student.put("address", stuRs.getString("student_address"));
                student.put("course", stuRs.getString("student_course"));
                student.put("part", stuRs.getString("student_part"));

                // Step 2: Check hostel application status
                String appSql = "SELECT ha.application_id, ha.application_status, r.hostel_id, h.hostel_location, b.block_name " +
                                "FROM hostelapplication ha " +
                                "LEFT JOIN resident r ON ha.application_id = r.application_id " +
                                "LEFT JOIN hostel h ON r.hostel_id = h.hostel_id " +
                                "LEFT JOIN block b ON h.block_id = b.block_id " +
                                "WHERE ha.student_id = ?";
                PreparedStatement appStmt = conn.prepareStatement(appSql);
                appStmt.setString(1, studentId);
                ResultSet appRs = appStmt.executeQuery();

                if (appRs.next()) {
                    String status = appRs.getString("application_status");
                    if ("Assign".equalsIgnoreCase(status)) {
                        hostelInfo.put("status", status);
                        hostelInfo.put("hostelId", appRs.getString("hostel_id"));
                        hostelInfo.put("roomImage", appRs.getString("hostel_location"));
                        hostelInfo.put("college", appRs.getString("block_name"));
                    } else {
                        hostelInfo.put("status", status); // Not assigned yet
                    }
                }

                request.setAttribute("student", student);
                request.setAttribute("hostelInfo", hostelInfo);
            } else {
                request.setAttribute("error", "Student data not found.");
            }

            request.getRequestDispatcher("CheckHostelApplication.jsp").forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Error fetching application: " + e.getMessage());
        }
    }

    @Override
    public void destroy() {
        try { if (conn != null) conn.close(); } catch (SQLException ignored) {}
    }
}
