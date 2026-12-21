/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author ArashyZ
 */
public class DeleteAnnouncementAdminServlet extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int annID = Integer.parseInt(request.getParameter("id"));

        try (Connection conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"))) {
            Class.forName("com.mysql.jdbc.Driver");
            String sql = "DELETE FROM Announcement WHERE announce_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, annID);
            pstmt.executeUpdate();
            // Dispatch the Success View
            RequestDispatcher view = request.getRequestDispatcher("/ListAnnouncementAdmin.jsp");
            view.forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Delete announcement failed", e);
        }
    }

}
