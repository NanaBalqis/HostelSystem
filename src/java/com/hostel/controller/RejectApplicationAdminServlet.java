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
public class RejectApplicationAdminServlet extends HttpServlet {

    private Connection conn;

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("Database connection error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String applicationId = request.getParameter("application_id");

        if (applicationId == null || applicationId.isEmpty()) {
            response.sendRedirect("ListApplicationRequestAdmin.do?error=Invalid+application+ID");
            return;
        }

        try {
            String updateSql = "UPDATE hostelapplication SET application_status = 'Rejected' WHERE application_id = ?";
            try (PreparedStatement stmt = conn.prepareStatement(updateSql)) {
                stmt.setInt(1, Integer.parseInt(applicationId));
                int rows = stmt.executeUpdate();

                if (rows > 0) {
                    response.sendRedirect("ListApplicationRequestAdmin.do?success=Application+rejected+successfully");
                } else {
                    response.sendRedirect("ListApplicationRequestAdmin.do?error=Application+not+found");
                }
            }
        } catch (SQLException e) {
            response.sendRedirect("ListApplicationRequestAdmin.do?error=" + e.getMessage().replace(" ", "+"));
        }
    }

    @Override
    public void destroy() {
        try {
            if (conn != null && !conn.isClosed()) conn.close();
        } catch (SQLException ignored) {}
    }
}
