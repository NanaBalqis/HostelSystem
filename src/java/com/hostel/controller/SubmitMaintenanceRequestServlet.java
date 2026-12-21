package com.hostel.controller;

import com.hostel.model.Maintenance;
import com.hostel.model.Student;
import com.hostel.model.Staff;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.LinkedList;
import java.util.List;

public class SubmitMaintenanceRequestServlet extends HttpServlet {

    private Connection conn;

    public void init() throws ServletException {
        initializeJdbc();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<String> errorMsgs = new LinkedList<>();
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        Student student = (Student) session.getAttribute("studentInfo");

        if (student == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get form values
        String name = request.getParameter("name");
        String block = request.getParameter("block");
        String room = request.getParameter("room");
        String type = request.getParameter("type");
        String desc = request.getParameter("desc");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String status = request.getParameter("status");
        String studentId = request.getParameter("studentID");

        try {
            // Auto-assign staff
            Staff staff = assignStaff(type);
            if (staff == null) {
                errorMsgs.add("No staff available for this maintenance type.");
                request.setAttribute("errorMsgs", errorMsgs);
                request.getRequestDispatcher("SubmitMaintenanceRequest.jsp").forward(request, response);
                return;
            }

            // Create Maintenance object
            Maintenance m = new Maintenance(0, name, block, room, type, desc, date, time, status, studentId, staff.getStaffID());

            // Insert into DB and get request ID
            int requestId = submitMaintenance(m);

            // Store data in session
            session.setAttribute("maintenanceInfo", m);
            session.setAttribute("requestId", requestId);
            session.setAttribute("assignedStaff", staff);

            response.sendRedirect("SubmitMaintenanceSuccess.jsp");

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
            e.printStackTrace();
        } finally {
            out.close();
        }
    }

    // Assign staff based on type
    private Staff assignStaff(String type) throws SQLException {
        String staffJob;

        if (type.equalsIgnoreCase("Plumbing")) {
            staffJob = "Plumber";
        } else if (type.equalsIgnoreCase("Electrical")) {
            staffJob = "Electrician";
        } else if (type.equalsIgnoreCase("Furniture")) {
            staffJob = "Furniture Technician";
        } else {
            staffJob = "Maintenance"; // default for Others
        }

        String sql = "SELECT * FROM staff WHERE staff_job = ? LIMIT 1";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, staffJob);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return new Staff(
                    0, "", "", "", // user_id, username, password, user_type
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
                    rs.getFloat("salary")
                );
            }
        }

        return null;
    }

    private int submitMaintenance(Maintenance m) throws SQLException {
        String sql = "INSERT INTO maintenance (maint_name, maint_block, maint_room, maint_type, maint_desc, maint_date, maint_time, maint_status, student_id, staff_id) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setString(1, m.getName());
            pstmt.setString(2, m.getBlock());
            pstmt.setString(3, m.getRoom());
            pstmt.setString(4, m.getType());
            pstmt.setString(5, m.getDesc());
            pstmt.setString(6, m.getDate());
            pstmt.setString(7, m.getTime());
            pstmt.setString(8, m.getStatus());
            pstmt.setString(9, m.getResidentId());
            pstmt.setString(10, m.getStaffId());

            pstmt.executeUpdate();

            ResultSet rs = pstmt.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1);
            } else {
                throw new SQLException("Failed to retrieve generated maintenance ID.");
            }
        }
    }

    private void initializeJdbc() {
        try {
            String driver = "com.mysql.jdbc.Driver";
            String connectionString = System.getenv("HOSTEL_DB_URL");
            String usr = System.getenv("HOSTEL_DB_USER"), pass = System.getenv("HOSTEL_DB_PASSWORD");
            Class.forName(driver);
            conn = DriverManager.getConnection(connectionString, usr, pass);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }
}
