/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import com.hostel.model.Activity;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

/**
 *
 * @author aiynaa
 */
public class EditActivityAdminServlet extends HttpServlet {

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String activityId = request.getParameter("activity_id");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"))) {
                String sql = "SELECT * FROM activity WHERE activity_id = ?";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, Integer.parseInt(activityId));
                ResultSet rs = pstmt.executeQuery();

                if (rs.next()) {
                    Activity act = new Activity(
                        rs.getInt("activity_id"),
                        rs.getString("activity_name"),
                        rs.getString("activity_desc"),
                        rs.getString("activity_type"),
                        rs.getString("activity_date"),
                        rs.getString("activity_venue"),
                        rs.getString("organiser"),
                        rs.getFloat("merit_score")
                    );

                    request.setAttribute("activity", act);
                }

                request.getRequestDispatcher("AddActivityFormAdmin.jsp").forward(request, response);
            }
        } catch (Exception e) {
            throw new ServletException("Edit activity load failed", e);
        }
    }
}
