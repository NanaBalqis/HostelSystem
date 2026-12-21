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
import java.util.*;
/**
 *
 * @author aiynaa
 */
public class RegisterMeritAdminServlet extends HttpServlet {

    private Connection conn;

    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("Database connection failed", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String studentId = request.getParameter("student_id");
        String studentName = request.getParameter("student_name");
        String studentEmail = request.getParameter("student_email");

        request.setAttribute("studentId", studentId);
        request.setAttribute("studentName", studentName);
        request.setAttribute("studentEmail", studentEmail);

        List<Map<String, String>> activityList = new ArrayList<>();
        try {
            String sql = "SELECT activity_id, activity_name, merit_score FROM activity";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Map<String, String> activity = new HashMap<>();
                activity.put("id", String.valueOf(rs.getInt("activity_id")));
                activity.put("name", rs.getString("activity_name"));
                activity.put("merit_score", String.valueOf(rs.getDouble("merit_score")));
                activityList.add(activity);
            }
            request.setAttribute("activityList", activityList);
            request.getRequestDispatcher("registerMeritFormAdmin.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Failed to load activity list", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String studentId = request.getParameter("studentId");
        String activityIdStr = request.getParameter("activityId");
        String scoreStr = request.getParameter("merit_score");

        List<String> errorMsgs = new ArrayList<>();

        // Basic validation
        if (studentId == null || activityIdStr == null || scoreStr == null ||
                studentId.isEmpty() || activityIdStr.isEmpty() || scoreStr.isEmpty()) {
            errorMsgs.add("All fields are required.");
        }

        try {
            int activityId = Integer.parseInt(activityIdStr);
            double score = Double.parseDouble(scoreStr);

            String sql = "INSERT INTO merit (merit_score, activity_id, student_id) VALUES (?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setDouble(1, score);
            stmt.setInt(2, activityId);
            stmt.setString(3, studentId);
            stmt.executeUpdate();

            request.getSession().setAttribute("successMsgs", "Merit registered successfully.");
            response.sendRedirect("MeritListAdmin.do");
            return;
        } catch (NumberFormatException e) {
            errorMsgs.add("Merit score must be a number.");
        } catch (SQLException e) {
            errorMsgs.add("Database error: " + e.getMessage());
        }
    }

    public void destroy() {
        try {
            if (conn != null) conn.close();
        } catch (SQLException ignored) {}
    }
}

