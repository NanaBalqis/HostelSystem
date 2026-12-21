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
import com.hostel.model.Block;
import java.util.LinkedList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ArashyZ
 */
public class EditBlockFormAdminServlet extends HttpServlet {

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
            out.println("<title>Servlet EditBlockFormAdminServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet EditBlockFormAdminServlet at " + request.getContextPath() + "</h1>");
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
        String bid = request.getParameter("blockID");
        String bname = request.getParameter("blockName");
        String gender = request.getParameter("gender");
        int floor = Integer.parseInt(request.getParameter("blockFloor"));
        
        try{
            if(bid == null || bid.trim().length() == 0)
                errorMsgs.add("Please enter the block id");            
            if(bname == null || bname.trim().length() == 0)
                errorMsgs.add("Please enter the block name");
            if(gender == null || gender.trim().length() == 0)
                errorMsgs.add("Please choose the block gender");
            if(floor == 0)
                errorMsgs.add("Please enter valid floor number");
            
            Block b = new Block (bid, bname, gender, floor);         
            HttpSession session = request.getSession();

            // Store block info in session
            session.setAttribute("blockInfo", b);
            editBlock(b);
            
            if (!errorMsgs.isEmpty()) {
                request.setAttribute("errorMsgs", errorMsgs);
                RequestDispatcher view = request.getRequestDispatcher("/ListBlockAdmin.jsp");
                view.forward(request, response);
                return;
            }
            
            // Dispatch the Success View
            session.setAttribute("successMsgs", "Block has been updated");
            RequestDispatcher view = request.getRequestDispatcher("/ListBlockAdmin.jsp");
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
    
    private void editBlock(Block b) throws SQLException {        
        //Create a statement to store Staff
        String sql = " UPDATE Block "
                +   " SET block_name = ? , block_gender = ? , block_floor = ? WHERE block_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, b.getName());
        pstmt.setString(2, b.getGender());
        pstmt.setInt(3, b.getFloor());
        pstmt.setString(4, b.getId());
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
