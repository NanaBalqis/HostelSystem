/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import com.hostel.model.Maintenance;
import com.hostel.model.Student;
import com.hostel.model.Admin;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.LinkedList;
import java.util.List;
import javax.servlet.RequestDispatcher;

/**
 *
 * @author AMIRUL
 */
public class EditMaintenanceFormAdminServlet extends HttpServlet {

    private Connection conn;
    private PreparedStatement pstmt;

    public void init() throws ServletException {
        initializeJdbc();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<String> errorMsgs = new LinkedList<>();
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        Admin admin = (Admin) session.getAttribute("adminInfo");

        if (admin == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get form values
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String block = request.getParameter("block");
        String room = request.getParameter("room");
        String type = request.getParameter("type");
        String desc = request.getParameter("desc");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String status = request.getParameter("status");
        String studentId = request.getParameter("studentID");
        String staffId = request.getParameter("staffID");

        try {
            if (name == null || name.trim().isEmpty())
                errorMsgs.add("Please enter the maintenance name.");

            if (block == null || block.trim().isEmpty())
                errorMsgs.add("Please enter the block.");

            if (room == null || room.trim().isEmpty())
                errorMsgs.add("Please enter the room.");

            if (type == null || type.trim().isEmpty())
                errorMsgs.add("Please select the maintenance type.");

            if (desc == null || desc.trim().isEmpty())
                errorMsgs.add("Please enter the description.");

            if (date == null || date.trim().isEmpty())
                errorMsgs.add("Please enter the maintenance date.");

            if (time == null || time.trim().isEmpty())
                errorMsgs.add("Please enter the maintenance time.");

            if (status == null || status.trim().isEmpty())
                errorMsgs.add("Please select the status.");

            if (studentId == null || studentId.trim().isEmpty())
                errorMsgs.add("Please select the student ID.");

            if (staffId == null || staffId.trim().isEmpty())
                errorMsgs.add("Please select the staff ID.");

            // Create Maintenance object
            Maintenance m = new Maintenance(id, name, block, room, type, desc, date, time, status, studentId, staffId);

            // Insert into DB and get request ID
            editMaintenance(m);

            // Store data in session

            if (!errorMsgs.isEmpty()) {
                request.setAttribute("errorMsgs", errorMsgs);
                RequestDispatcher view = request.getRequestDispatcher("/ListMaintenanceRequestAdmin.jsp");
                view.forward(request, response);
                return;
            }
            
            
            session.setAttribute("successMsgs", "Maintenance form has been updated");
            RequestDispatcher view = request.getRequestDispatcher("/ListMaintenanceRequestAdmin.jsp");
            view.forward(request, response);

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
            e.printStackTrace();
        } finally {
            out.close();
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
    
    private void editMaintenance(Maintenance m) throws SQLException {
        String sql = " UPDATE Maintenance "
                + " SET maint_name = ?, maint_block = ?, maint_room = ?, "
                + " maint_type = ?, maint_desc = ?, maint_date = ?, maint_time = ?, "
                + " maint_status = ?, student_id = ?, staff_id = ? WHERE maint_id = ? ";

        pstmt = conn.prepareStatement(sql);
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
        pstmt.setInt(11, m.getId());
        pstmt.executeUpdate();
        
    }
}
