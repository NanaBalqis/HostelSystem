/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import com.hostel.model.HostelApplication;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.time.LocalDate;
/**
 *
 * @author aiynaa
 */
public class ApproveAllApplicationAdminServlet extends HttpServlet {
    private Connection conn;

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception e) {
            throw new ServletException("Connection error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String fetchSql = "SELECT * FROM hostelapplication WHERE application_status IN ('Pending', 'Appeal')";
            PreparedStatement stmt = conn.prepareStatement(fetchSql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                int appId = rs.getInt("application_id");
                String studentId = rs.getString("student_id");

                // Approve
                PreparedStatement approveStmt = conn.prepareStatement(
                    "UPDATE hostelapplication SET application_status = 'Approved' WHERE application_id = ?");
                approveStmt.setInt(1, appId);
                approveStmt.executeUpdate();

                // Get student details
                PreparedStatement studentStmt = conn.prepareStatement(
                    "SELECT student_course, student_part, student_gender FROM student WHERE student_id = ?");
                studentStmt.setString(1, studentId);
                ResultSet studentRs = studentStmt.executeQuery();

                String course = null, part = null, gender = null;
                if (studentRs.next()) {
                    course = studentRs.getString("student_course");
                    part = studentRs.getString("student_part");
                    gender = studentRs.getString("student_gender");
                }

                // Try find matching room
                String assignedHostelId = null;
                PreparedStatement eligibleRoomsStmt = conn.prepareStatement(
                    "SELECT h.hostel_id FROM hostel h " +
                    "JOIN block b ON h.block_id = b.block_id " +
                    "WHERE h.hostel_quota > 0 AND b.block_id LIKE ?");
                eligibleRoomsStmt.setString(1, gender.equals("Female") ? "S-F%" : "K-M%");
                ResultSet roomsRs = eligibleRoomsStmt.executeQuery();

                while (roomsRs.next()) {
                    String hostelId = roomsRs.getString("hostel_id");

                    PreparedStatement checkResStmt = conn.prepareStatement(
                        "SELECT s.student_course, s.student_part, s.student_gender " +
                        "FROM resident r " +
                        "JOIN hostelapplication ha ON r.application_id = ha.application_id " +
                        "JOIN student s ON ha.student_id = s.student_id " +
                        "WHERE r.hostel_id = ?");
                    checkResStmt.setString(1, hostelId);
                    ResultSet resCheck = checkResStmt.executeQuery();

                    boolean allMatch = true;
                    while (resCheck.next()) {
                        String existingCourse = resCheck.getString("student_course");
                        String existingPart = resCheck.getString("student_part");
                        String existingGender = resCheck.getString("student_gender");

                        if (!existingCourse.equals(course) || !existingPart.equals(part) || !existingGender.equals(gender)) {
                            allMatch = false;
                            break;
                        }
                    }
                    resCheck.close();
                    checkResStmt.close();

                    if (allMatch) {
                        assignedHostelId = hostelId;
                        break;
                    }
                }
                roomsRs.close();
                eligibleRoomsStmt.close();

                // Fallback if needed
                if (assignedHostelId == null) {
                    PreparedStatement fallbackStmt = conn.prepareStatement(
                        "SELECT h.hostel_id FROM hostel h " +
                        "JOIN block b ON h.block_id = b.block_id " +
                        "WHERE h.hostel_quota > 0 AND b.block_id LIKE ? LIMIT 1");
                    fallbackStmt.setString(1, gender.equals("Female") ? "S-F%" : "K-M%");
                    ResultSet fallbackRs = fallbackStmt.executeQuery();
                    if (fallbackRs.next()) {
                        assignedHostelId = fallbackRs.getString("hostel_id");
                    }
                    fallbackStmt.close();
                }

                if (assignedHostelId != null) {
                    // Insert fee
                    PreparedStatement insertFee = conn.prepareStatement(
                        "INSERT INTO fee(fee_status, fee_date, price) VALUES (?, ?, ?)",
                        Statement.RETURN_GENERATED_KEYS);
                    insertFee.setString(1, "Unpaid");
                    insertFee.setDate(2, Date.valueOf(LocalDate.now()));
                    insertFee.setFloat(3, 210.00f);
                    insertFee.executeUpdate();

                    ResultSet feeKey = insertFee.getGeneratedKeys();
                    int feeId = 0;
                    if (feeKey.next()) feeId = feeKey.getInt(1);

                    // Insert resident
                    PreparedStatement insertResident = conn.prepareStatement(
                        "INSERT INTO resident(start_date, end_date, application_id, hostel_id, fee_id) VALUES (?, ?, ?, ?, ?)");
                    insertResident.setDate(1, Date.valueOf(LocalDate.now()));
                    insertResident.setDate(2, Date.valueOf(LocalDate.now().plusMonths(6)));
                    insertResident.setInt(3, appId);
                    insertResident.setString(4, assignedHostelId);
                    insertResident.setInt(5, feeId);
                    insertResident.executeUpdate();

                    // Decrement quota
                    PreparedStatement updateQuota = conn.prepareStatement(
                        "UPDATE hostel SET hostel_quota = hostel_quota - 1 WHERE hostel_id = ?");
                    updateQuota.setString(1, assignedHostelId);
                    updateQuota.executeUpdate();

                    // Final update
                    PreparedStatement updateAppStatus = conn.prepareStatement(
                        "UPDATE hostelapplication SET application_status = 'Assign' WHERE application_id = ?");
                    updateAppStatus.setInt(1, appId);
                    updateAppStatus.executeUpdate();
                }
            }

            response.sendRedirect("ListApplicationRequestAdmin.do");

        } catch (Exception e) {
            request.setAttribute("errorMsgs", "Error approving all: " + e.getMessage());
            request.getRequestDispatcher("ListApplicationRequestAdmin.jsp").forward(request, response);
        }
    }

    @Override
    public void destroy() {
        try { if (conn != null) conn.close(); } catch (SQLException ignored) {}
    }
}