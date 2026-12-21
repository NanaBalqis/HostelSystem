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
public class UpdateActivityAdminServlet extends HttpServlet {

    private Connection conn;

    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("DB connection error", e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String activityId = request.getParameter("activity_id");
        String name = request.getParameter("activity_name");
        String desc = request.getParameter("activity_desc");
        String type = request.getParameter("activity_type");
        String date = request.getParameter("activity_date");
        String venue = request.getParameter("activity_venue");
        String organiser = request.getParameter("organiser");

        try {
            String sql = "UPDATE activity SET activity_name = ?, activity_desc = ?, activity_type = ?, activity_date = ?, activity_venue = ?, organiser = ? WHERE activity_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, desc);
            pstmt.setString(3, type);
            pstmt.setString(4, date);
            pstmt.setString(5, venue);
            pstmt.setString(6, organiser);
            pstmt.setInt(7, Integer.parseInt(activityId));

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                request.setAttribute("successMsg", "Activity updated successfully.");
            } else {
                request.setAttribute("errorMsg", "Failed to update activity.");
            }
            response.sendRedirect("ManageActivityAdmin.do");

        } catch (SQLException e) {
            request.setAttribute("errorMsg", "Error while updating: " + e.getMessage());
            request.getRequestDispatcher("ManageActivityAdmin.do").forward(request, response);
        }
    }

    public void destroy() {
        try { if (conn != null) conn.close(); } catch (SQLException ignored) {}
    }
}

