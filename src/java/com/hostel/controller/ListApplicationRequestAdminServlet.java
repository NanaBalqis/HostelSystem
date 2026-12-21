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
import java.util.Arrays;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

/**
 *
 * @author aiynaa
 */
public class ListApplicationRequestAdminServlet extends HttpServlet {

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
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> applicationList = new ArrayList<>();
        String search = request.getParameter("search") != null ? request.getParameter("search").trim() : "";
        int currentPage = request.getParameter("page") != null ? Integer.parseInt(request.getParameter("page")) : 1;
        int recordsPerPage = 5;
        int offset = (currentPage - 1) * recordsPerPage;

        try {
            String rejectSql = "UPDATE hostelapplication SET application_status = 'Rejected' " +
                               "WHERE total_merit < 5 AND application_status = 'Pending'";
            try (PreparedStatement rejectStmt = conn.prepareStatement(rejectSql)) {
                rejectStmt.executeUpdate();
            }

            String countSql = "SELECT COUNT(*) FROM hostelapplication WHERE ";
            String querySql = "SELECT * FROM hostelapplication WHERE ";

            if (!search.isEmpty()) {
                countSql += "((total_merit >= 5 AND application_status = 'Pending') OR (total_merit <= 5 AND application_status = 'Appeal')) " +
                            "AND (student_id LIKE ? OR application_status LIKE ?)";
                querySql += "((total_merit >= 5 AND application_status = 'Pending') OR (total_merit <= 5 AND application_status = 'Appeal')) " +
                            "AND (student_id LIKE ? OR application_status LIKE ?) ORDER BY application_id DESC LIMIT ? OFFSET ?";
            } else {
                countSql += "(total_merit >= 5 AND application_status = 'Pending') OR (total_merit <= 5 AND application_status = 'Appeal')";
                querySql += "(total_merit >= 5 AND application_status = 'Pending') OR (total_merit <= 5 AND application_status = 'Appeal') " +
                            "ORDER BY application_id DESC LIMIT ? OFFSET ?";
            }

            // Get total records for pagination
            int totalRecords = 0;
            try (PreparedStatement countStmt = conn.prepareStatement(countSql)) {
                if (!search.isEmpty()) {
                    countStmt.setString(1, "%" + search + "%");
                    countStmt.setString(2, "%" + search + "%");
                }
                ResultSet rsCount = countStmt.executeQuery();
                if (rsCount.next()) {
                    totalRecords = rsCount.getInt(1);
                }
            }

            // Fetch paginated results
            try (PreparedStatement stmt = conn.prepareStatement(querySql)) {
                int index = 1;
                if (!search.isEmpty()) {
                    stmt.setString(index++, "%" + search + "%");
                    stmt.setString(index++, "%" + search + "%");
                }
                stmt.setInt(index++, recordsPerPage);
                stmt.setInt(index, offset);

                ResultSet rs = stmt.executeQuery();
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("applicationId", rs.getInt("application_id"));
                    row.put("submitDate", rs.getDate("submit_date"));
                    row.put("semester", rs.getString("semester"));
                    row.put("totalMerit", rs.getFloat("total_merit"));
                    row.put("applicationStatus", rs.getString("application_status"));
                    row.put("studentID", rs.getString("student_id"));
                    row.put("staffID", rs.getString("staff_id"));
                    applicationList.add(row);
                }
            }

            int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);

            request.setAttribute("applications", applicationList);
            request.setAttribute("currentPage", currentPage);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("search", search);

            request.getRequestDispatcher("ListApplicationRequestAdmin.jsp").forward(request, response);

        } catch (SQLException e) {
            request.setAttribute("errorMsgs", Arrays.asList("Error retrieving applications: " + e.getMessage()));
            request.getRequestDispatcher("ListApplicationRequestAdmin.jsp").forward(request, response);
        }
    }
    
    @Override
    public void destroy() {
        try {
            if (conn != null && !conn.isClosed()) conn.close();
        } catch (SQLException ignored) {}
    }
}