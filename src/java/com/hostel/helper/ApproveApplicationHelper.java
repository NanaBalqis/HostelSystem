/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.helper;

import com.hostel.model.HostelApplication;
import java.sql.*;
import java.time.LocalDate;
/**
 *
 * @author aiynaa
 */
/*
 * ApproveApplicationHelper.java
 */
public class ApproveApplicationHelper {

    public static void processApproval(Connection conn, HostelApplication application) throws Exception {
        String studentId = application.getStudentID();
        int applicationId = application.getApplicationID();

        // 1. Approve application
        try (PreparedStatement approveStmt = conn.prepareStatement(
                "UPDATE hostelapplication SET application_status = 'Approved' WHERE application_id = ?")) {
            approveStmt.setInt(1, applicationId);
            approveStmt.executeUpdate();
        }

        // 2. Get student details
        String course = null;
        String part = null;
        String gender = null;

        try (PreparedStatement studentStmt = conn.prepareStatement(
                "SELECT student_course, student_part, student_gender FROM student WHERE student_id = ?")) {
            studentStmt.setString(1, studentId);
            try (ResultSet rs = studentStmt.executeQuery()) {
                if (rs.next()) {
                    course = rs.getString("student_course");
                    part = rs.getString("student_part");
                    gender = rs.getString("student_gender");
                }
            }
        }

        String assignedHostelId = null;
        String genderPrefix = gender.equalsIgnoreCase("Female") ? "S-F" : "K-M";

        // 3. Find strict matching hostel (same course, part, gender for all residents)
        try (PreparedStatement allEligibleRoomsStmt = conn.prepareStatement(
                "SELECT h.hostel_id FROM hostel h " +
                "JOIN block b ON h.block_id = b.block_id " +
                "WHERE h.hostel_quota > 0 AND b.block_id LIKE ?")) {
            allEligibleRoomsStmt.setString(1, genderPrefix + "%");
            try (ResultSet roomsRs = allEligibleRoomsStmt.executeQuery()) {
                while (roomsRs.next()) {
                    String hostelId = roomsRs.getString("hostel_id");
                    try (PreparedStatement checkResStmt = conn.prepareStatement(
                            "SELECT s.student_course, s.student_part, s.student_gender FROM resident r " +
                            "JOIN hostelapplication ha ON r.application_id = ha.application_id " +
                            "JOIN student s ON ha.student_id = s.student_id WHERE r.hostel_id = ?")) {
                        checkResStmt.setString(1, hostelId);
                        try (ResultSet resCheck = checkResStmt.executeQuery()) {
                            boolean allMatch = true;
                            while (resCheck.next()) {
                                if (!resCheck.getString("student_course").equals(course)
                                        || !resCheck.getString("student_part").equals(part)
                                        || !resCheck.getString("student_gender").equals(gender)) {
                                    allMatch = false;
                                    break;
                                }
                            }
                            if (allMatch) {
                                assignedHostelId = hostelId;
                                break;
                            }
                        }
                    }
                }
            }
        }

        // 4. Fallback if no strict match
        if (assignedHostelId == null) {
            try (PreparedStatement fallbackStmt = conn.prepareStatement(
                    "SELECT h.hostel_id FROM hostel h " +
                    "JOIN block b ON h.block_id = b.block_id " +
                    "WHERE h.hostel_quota > 0 AND b.block_id LIKE ? LIMIT 1")) {
                fallbackStmt.setString(1, genderPrefix + "%");
                try (ResultSet fallbackRs = fallbackStmt.executeQuery()) {
                    if (fallbackRs.next()) {
                        assignedHostelId = fallbackRs.getString("hostel_id");
                    }
                }
            }
        }

        // 5. Insert into fee, resident and update status if hostel found
        if (assignedHostelId != null) {
            int feeId = 0;
            try (PreparedStatement feeStmt = conn.prepareStatement(
                    "INSERT INTO fee(fee_status, fee_date, price) VALUES (?, ?, ?)", Statement.RETURN_GENERATED_KEYS)) {
                feeStmt.setString(1, "Unpaid");
                feeStmt.setDate(2, Date.valueOf(LocalDate.now()));
                feeStmt.setFloat(3, 210.00f);
                feeStmt.executeUpdate();
                try (ResultSet rs = feeStmt.getGeneratedKeys()) {
                    if (rs.next()) feeId = rs.getInt(1);
                }
            }

            try (PreparedStatement residentStmt = conn.prepareStatement(
                    "INSERT INTO resident(start_date, end_date, application_id, hostel_id, fee_id) VALUES (?, ?, ?, ?, ?)")) {
                residentStmt.setDate(1, Date.valueOf(LocalDate.now()));
                residentStmt.setDate(2, Date.valueOf(LocalDate.now().plusMonths(6)));
                residentStmt.setInt(3, applicationId);
                residentStmt.setString(4, assignedHostelId);
                residentStmt.setInt(5, feeId);
                residentStmt.executeUpdate();
            }

            try (PreparedStatement updateQuota = conn.prepareStatement(
                    "UPDATE hostel SET hostel_quota = hostel_quota - 1 WHERE hostel_id = ?")) {
                updateQuota.setString(1, assignedHostelId);
                updateQuota.executeUpdate();
            }

            try (PreparedStatement updateAppStatus = conn.prepareStatement(
                    "UPDATE hostelapplication SET application_status = 'Assign' WHERE application_id = ?")) {
                updateAppStatus.setInt(1, applicationId);
                updateAppStatus.executeUpdate();
            }
        }
    }
}
