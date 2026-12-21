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
public class AddActivityAdminServlet extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("activity_name");
        String desc = request.getParameter("activity_desc");
        String type = request.getParameter("activity_type");
        String date = request.getParameter("activity_date");
        String venue = request.getParameter("activity_venue");
        String organiser = request.getParameter("organiser");
        String merit_score = request.getParameter("merit_score");

        try (Connection conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"))) {
            Class.forName("com.mysql.jdbc.Driver");
            String sql = "INSERT INTO activity (activity_name, activity_desc, activity_type, activity_date, activity_venue, organiser, merit_score) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, desc);
            pstmt.setString(3, type);
            pstmt.setString(4, date);
            pstmt.setString(5, venue);
            pstmt.setString(6, organiser);
            pstmt.setString(7, merit_score);
            pstmt.executeUpdate();
            HttpSession session = request.getSession();
            session.setAttribute("successMsgs", "New activity has been added");
            response.sendRedirect("ManageActivityAdmin.do");
        } catch (Exception e) {
            throw new ServletException("Add activity failed", e);
        }
    }
}
