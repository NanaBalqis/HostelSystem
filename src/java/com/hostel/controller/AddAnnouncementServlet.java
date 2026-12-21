/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import com.hostel.model.Announcement;
import java.util.LinkedList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ArashyZ
 */
public class AddAnnouncementServlet extends HttpServlet {

    private PreparedStatement pstmt;
    private Connection conn;
    
    public void init() throws ServletException{
        initializeJdbc();
    }
    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet AddAnnouncementServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AddAnnouncementServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List errorMsgs = new LinkedList();
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        //Obtain parameters from the form
        String annName = request.getParameter("annName");
        String annDesc = request.getParameter("annDesc");
        String annDate = request.getParameter("annDate");
        String annTime = request.getParameter("annTime");
        String annType = request.getParameter("annType");
        String staffID = request.getParameter("staffID");
        
        try{
            if(annName == null || annName.trim().length() == 0)
                errorMsgs.add("Please enter the announcement name");
            if(annDate == null || annDate.trim().length() == 0)
                errorMsgs.add("Please enter the announcement description");
            if(annDate == null || annDate.trim().length() == 0)
                errorMsgs.add("Please enter the announcement date");            
            if(annTime == null || annTime.trim().length() == 0)
                errorMsgs.add("Please enter the announcement time");
            if(annType == null || annType.trim().length() == 0)
                errorMsgs.add("Please enter the announcement type");
            if(staffID == null || staffID.trim().length() == 0)
                errorMsgs.add("Please enter the staff");
            
            Announcement a = new Announcement (0, annName, annDesc, annDate, annTime, annType, staffID);         
            HttpSession session = request.getSession();

            // Store block info in session
            session.setAttribute("announcementInfo", a);
            storeAnnouncement(a);
            
            if (!errorMsgs.isEmpty()) {
                request.setAttribute("errorMsgs", errorMsgs);
                RequestDispatcher view = request.getRequestDispatcher("/ListAnnouncementAdmin.jsp");
                view.forward(request, response);
                return;
            }
            
            session.setAttribute("successMsgs", "New announcement has been added");
            RequestDispatcher view = request.getRequestDispatcher("/ListAnnouncementAdmin.jsp");
            view.forward(request, response);
        }
         catch (Exception e){
            out.println("Error: "+e.getMessage());
            e.printStackTrace();
        } finally {
            out.close();
        }
    }

    private void initializeJdbc(){
        try {
            //Declare driver and connection string
            String driver = "com.mysql.jdbc.Driver";
            String connectionString = System.getenv("HOSTEL_DB_URL");
            String usr=System.getenv("HOSTEL_DB_USER"), pass=System.getenv("HOSTEL_DB_PASSWORD");
            
            //Load the driver
            Class.forName(driver);
            
            //Connect to the sample database
            conn = DriverManager.getConnection(connectionString,usr,pass);
            
        } catch (Exception ex){
            ex.printStackTrace();
        }
    }
    
    private void storeAnnouncement(Announcement a) throws SQLException{
        //Create a statement to store Hostel
        String sql = "INSERT into Announcement "
                + "(announce_id, announce_name, announce_desc, announce_date, announce_time, announce_type, staff_Id) "
                + " values (?, ?, ?, ?, ?, ?, ?)";
        
        pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, a.getId());
        pstmt.setString(2, a.getName());
        pstmt.setString(3, a.getDesc());
        pstmt.setString(4, a.getDate());
        pstmt.setString(5, a.getTime());
        pstmt.setString(6, a.getType());
        pstmt.setString(7, a.getStaffId());
        pstmt.executeUpdate();
    }
    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
