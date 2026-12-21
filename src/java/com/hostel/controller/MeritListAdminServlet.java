/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor./MeritListAdmin.do
 */
package com.hostel.controller;

import com.hostel.model.Student;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
/**
 *
 * @author aiynaa
 */
public class MeritListAdminServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Student> studentList = new ArrayList<>();
        Map<String, Integer> meritMap = new HashMap<>();

        try (Connection conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"))) {
            Class.forName("com.mysql.jdbc.Driver");

            // Get search input if exists
            String search = request.getParameter("search");
            String sql = "SELECT * FROM student";

            if (search != null && !search.trim().isEmpty()) {
                sql += " WHERE student_name LIKE ? OR student_id LIKE ?";
            }

            PreparedStatement stmt = conn.prepareStatement(sql);
            if (search != null && !search.trim().isEmpty()) {
                stmt.setString(1, "%" + search + "%");
                stmt.setString(2, "%" + search + "%");
            }

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Student s = new Student();
                s.setStudentId(rs.getString("student_id"));
                s.setName(rs.getString("student_name"));
                s.setEmail(rs.getString("student_email"));
                studentList.add(s);
            }

            String meritSql = "SELECT student_id, SUM(merit_score) AS total_merit FROM merit GROUP BY student_id";
            PreparedStatement meritStmt = conn.prepareStatement(meritSql);
            ResultSet meritRs = meritStmt.executeQuery();

            while (meritRs.next()) {
                meritMap.put(meritRs.getString("student_id"), meritRs.getInt("total_merit"));
            }

        } catch (Exception e) {
            throw new ServletException("Failed to fetch student list", e);
        }

        request.setAttribute("studentList", studentList);
        request.setAttribute("meritMap", meritMap);
        request.getRequestDispatcher("registerMeritListAdmin.jsp").forward(request, response);
    }
}

