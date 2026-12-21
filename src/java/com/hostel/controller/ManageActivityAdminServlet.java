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

import com.hostel.model.Activity;

public class ManageActivityAdminServlet extends HttpServlet {

    private Connection conn;

    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("DB connection error", e);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Activity> activityList = new ArrayList<>();
        String search = request.getParameter("search");

        try {
            String sql = "SELECT * FROM activity";
            if (search != null && !search.trim().isEmpty()) {
                sql += " WHERE activity_name LIKE ? OR activity_type LIKE ? OR organiser LIKE ?";
            }

            PreparedStatement pstmt = conn.prepareStatement(sql);
            if (search != null && !search.trim().isEmpty()) {
                String searchPattern = "%" + search + "%";
                pstmt.setString(1, searchPattern);
                pstmt.setString(2, searchPattern);
                pstmt.setString(3, searchPattern);
            }

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Activity act = new Activity();
                act.setId(rs.getInt("activity_id"));
                act.setName(rs.getString("activity_name"));
                act.setDesc(rs.getString("activity_desc"));
                act.setType(rs.getString("activity_type"));
                act.setDate(rs.getString("activity_date"));
                act.setVenue(rs.getString("activity_venue"));
                act.setOrganiser(rs.getString("organiser"));
                act.setMeritScore(rs.getFloat("merit_score")); // fixed from setOrganiser
                activityList.add(act);
            }
        } catch (SQLException e) {
            throw new ServletException("Failed to load activities", e);
        }

        request.setAttribute("activityList", activityList);
        RequestDispatcher rd = request.getRequestDispatcher("AddActivityAdmin.jsp");
        rd.forward(request, response);
    }

    public void destroy() {
        try {
            if (conn != null) conn.close();
        } catch (SQLException ignored) {}
    }
}
