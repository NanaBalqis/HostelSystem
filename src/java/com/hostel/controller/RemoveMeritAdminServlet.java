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
public class RemoveMeritAdminServlet extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String meritID = request.getParameter("merit_id");

        try (Connection conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"))) {
            Class.forName("com.mysql.jdbc.Driver");
            String sql = "DELETE FROM merit WHERE merit_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, meritID);
            pstmt.executeUpdate();
            response.sendRedirect("MeritListAdmin.do");
        } catch (Exception e) {
            throw new ServletException("Delete merit failed", e);
        }
    }
}