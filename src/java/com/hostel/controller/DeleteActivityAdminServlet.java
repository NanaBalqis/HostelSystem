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
public class DeleteActivityAdminServlet extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String activityId = request.getParameter("activity_id");

        try (Connection conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"))) {
            Class.forName("com.mysql.jdbc.Driver");
            String sql = "DELETE FROM activity WHERE activity_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, activityId);
            pstmt.executeUpdate();
            response.sendRedirect("ManageActivityAdmin.do");
        } catch (Exception e) {
            throw new ServletException("Delete activity failed", e);
        }
    }
}

