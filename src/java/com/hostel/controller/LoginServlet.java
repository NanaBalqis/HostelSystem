/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import com.hostel.model.Staff;
import com.hostel.model.Admin;
import com.hostel.model.Student;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.util.*;
/**
 *
 * @author Aiynaa
 */
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<String> errorMsgs = new ArrayList<>();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try (PrintWriter out = response.getWriter()) {
            Class.forName("com.mysql.jdbc.Driver");
            String dbURL = System.getenv("HOSTEL_DB_URL");
            String dbUser = System.getenv("HOSTEL_DB_USER");
            String dbPass = System.getenv("HOSTEL_DB_PASSWORD");

            try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass)) {
                String sql = "SELECT * FROM user WHERE username = ?";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, username);
                ResultSet rs = pstmt.executeQuery();

                if (!rs.next()) {
                    errorMsgs.add("Username not found.");
                } else {
                    String dbPassword = rs.getString("password");
                    String userType = rs.getString("user_type");
                    int userId = rs.getInt("user_id");

                    if (dbPassword == null || !dbPassword.equals(password)) {
                        errorMsgs.add("Incorrect password.");
                    }

                    if (!errorMsgs.isEmpty()) {
                        request.setAttribute("errorMsgs", errorMsgs);
                        request.getRequestDispatcher("/login.jsp").forward(request, response);
                        return;
                    }

                    HttpSession session = request.getSession();
                    session.setAttribute("user_id", userId); 
                    session.setAttribute("username", username);
                    session.setAttribute("userType", userType);
                    session.setAttribute("loginSuccess", "Login Successful");

                    if ("C".equalsIgnoreCase(userType)) {
                        sql = "SELECT * FROM staff WHERE user_id = ?";
                        pstmt = conn.prepareStatement(sql);
                        pstmt.setInt(1, userId);
                        rs = pstmt.executeQuery();

                        if (rs.next()) {
                            Staff staff = new Staff(
                                userId, username, dbPassword, userType,
                                rs.getString("staff_id"),
                                rs.getString("staff_name"),
                                rs.getString("staff_gender"),
                                rs.getString("staff_birthdate"),
                                rs.getString("staff_hiredate"),
                                rs.getString("staff_email"),
                                rs.getString("staff_phoneNum"),
                                rs.getString("staff_address"),
                                rs.getString("staff_ic"),
                                rs.getString("staff_job"),
                                rs.getInt("salary")
                            );
                            session.setAttribute("staffInfo", staff);
                            request.getRequestDispatcher("/staffDashboard.jsp").forward(request, response);
                            return;
                        }

                    } else if ("A".equalsIgnoreCase(userType)) {
                        sql = "SELECT * FROM admin WHERE user_id = ?";
                        pstmt = conn.prepareStatement(sql);
                        pstmt.setInt(1, userId);
                        rs = pstmt.executeQuery();

                        if (rs.next()) {
                            Admin admin = new Admin(
                                userId, username, dbPassword, userType,
                                rs.getString("admin_id"),
                                rs.getString("admin_name"),
                                rs.getString("admin_phoneNum"),
                                rs.getString("admin_email")
                            );
                            session.setAttribute("adminInfo", admin);
                            request.getRequestDispatcher("/adminDashboard.jsp").forward(request, response);
                            return;
                        }

                    } else if ("S".equalsIgnoreCase(userType)) {
                        sql = "SELECT * FROM student WHERE user_id = ?";
                        pstmt = conn.prepareStatement(sql);
                        pstmt.setInt(1, userId);
                        rs = pstmt.executeQuery();
                        if (rs.next()) {
                            Student student = new Student(
                                userId, username, dbPassword, userType,
                                rs.getString("student_id"),
                                rs.getString("student_name"),
                                rs.getString("student_gender"),
                                rs.getString("student_address"),
                                rs.getString("student_birthdate"),
                                rs.getString("student_course"),
                                rs.getFloat("student_CGPA"),
                                rs.getString("student_part"),
                                rs.getString("student_phoneNum"),
                                rs.getString("student_ic"),
                                rs.getString("student_email")
                            );
                            String studentId = rs.getString("student_id");
                            session.setAttribute("student_id", studentId);
                            session.setAttribute("studentInfo", student);
                        }

                        response.sendRedirect("StudentDashboard.do");
                        return;
                    }
                }

                errorMsgs.add("User type not supported or user data incomplete.");
                request.setAttribute("errorMsgs", errorMsgs);
                request.getRequestDispatcher("/errorLogin.jsp").forward(request, response);
            }

        } catch (Exception e) {
            throw new ServletException("Login error: " + e.getMessage(), e);
        }
    }
}