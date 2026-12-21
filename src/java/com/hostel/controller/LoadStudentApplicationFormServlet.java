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
import java.util.Date.*;
import java.time.format.DateTimeFormatter;
import java.time.*;

/**
 *
 * @author aiynaa
 */
public class LoadStudentApplicationFormServlet extends HttpServlet {

    private Connection conn;

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("DB connection failed: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    HttpSession session = request.getSession(false);
    String username = (session != null) ? (String) session.getAttribute("username") : null;

    if (username == null) {
        request.setAttribute("error", "User not logged in.");
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }

    Map<String, String> student = new HashMap<>();
    boolean alreadyApplied = false;
    boolean applicationClosed = false;
    String deadlineMessage = null;

    try {
        // Check for hostel application deadline
        String deadlineSql = "SELECT announce_date, announce_time FROM announcement " +
                           "WHERE announce_name LIKE '%Close%' " +
                           "ORDER BY announce_date DESC, announce_time DESC LIMIT 1";
        PreparedStatement deadlineStmt = conn.prepareStatement(deadlineSql);
        ResultSet deadlineRs = deadlineStmt.executeQuery();

        if (deadlineRs.next()) {
            Date announcementDate = deadlineRs.getDate("announce_date");
            Time announcementTime = deadlineRs.getTime("announce_time");
            
            // Combine date and time
            LocalDateTime deadlineDateTime = LocalDateTime.of(
                announcementDate.toLocalDate(),
                announcementTime.toLocalTime()
            );
            
            LocalDateTime currentDateTime = LocalDateTime.now();
            
            if (currentDateTime.isAfter(deadlineDateTime)) {
                applicationClosed = true;
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a");
                deadlineMessage = "Hostel application is closed. The deadline was " + 
                                  deadlineDateTime.format(formatter);
            }
        } else {
            // If no deadline is set in announcements, allow application
            applicationClosed = false;
        }

        // Only proceed with loading student details if application is still open
        if (!applicationClosed) {
            String sql = "SELECT s.student_id, s.student_name, s.student_email, s.student_address, " +
                       "s.student_course, s.student_part " +
                       "FROM user u JOIN student s ON u.user_id = s.user_id WHERE u.username = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                String studentId = rs.getString("student_id");

                student.put("studentId", studentId);
                student.put("name", rs.getString("student_name"));
                student.put("email", rs.getString("student_email"));
                student.put("address", rs.getString("student_address"));
                student.put("course", rs.getString("student_course"));
                student.put("part", rs.getString("student_part"));

                //Check if student already applied
                String checkSql = "SELECT 1 FROM hostelapplication WHERE student_id = ?";
                PreparedStatement checkStmt = conn.prepareStatement(checkSql);
                checkStmt.setString(1, studentId);
                ResultSet checkRs = checkStmt.executeQuery();
                alreadyApplied = checkRs.next();
            } else {
                request.setAttribute("error", "Student record not found.");
            }
        }

        request.setAttribute("student", student);
        request.setAttribute("alreadyApplied", alreadyApplied);
        request.setAttribute("applicationClosed", applicationClosed);
        request.setAttribute("deadlineMessage", deadlineMessage);

        request.getRequestDispatcher("applyHostelStudent.jsp").forward(request, response);

    } catch (SQLException e) {
        throw new ServletException("Error loading student/application data: " + e.getMessage(), e);
    }
}

    @Override
    public void destroy() {
        try {
            if (conn != null) conn.close();
        } catch (SQLException ignored) {}
    }
}
