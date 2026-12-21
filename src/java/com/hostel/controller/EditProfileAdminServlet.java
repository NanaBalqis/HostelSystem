/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import com.hostel.model.Admin;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.LinkedList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ArashyZ
 */
public class EditProfileAdminServlet extends HttpServlet {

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
            out.println("<title>Servlet EditProfileStaffServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet EditProfileStaffServlet at " + request.getContextPath() + "</h1>");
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
        //Obtain parameter from the client
        int userID = Integer.parseInt(request.getParameter("userID"));
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String adminID = request.getParameter("adminID");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phoneNum = request.getParameter("phoneNum");
        
        try {
            if( username == null || username.trim().length() == 0){
                errorMsgs.add("Please enter the username");
            }
            if( password == null || password.trim().length() == 0){
                errorMsgs.add("Please enter the password");
            }
            if( adminID == null || adminID.trim().length() == 0){
                errorMsgs.add("Please enter the admin ID");
            }
            if( name == null || name.trim().length() == 0){
                errorMsgs.add("Please enter the password");
            }
            if( email == null || email.trim().length() == 0){
                errorMsgs.add("Please enter the email");
            }
            if( phoneNum == null || phoneNum.trim().length() == 0){
                errorMsgs.add("Please enter the phone number");
            }
            
            // Dispatch Error View
            if (!errorMsgs.isEmpty()) {
                request.setAttribute("errorMsgs", errorMsgs);
                RequestDispatcher view = request.getRequestDispatcher("/errorUpdate.jsp");
                view.forward(request, response);
                return;
            } 
   
            Admin a = new Admin(userID, username, password, "A", adminID, name, phoneNum, email);
            
            //Get the session object
            HttpSession session = request.getSession();

            // Store staff info in session
            session.setAttribute("adminInfo", a);
            updateAdmin(a);
            
            // Dispatch the Success View
            session.setAttribute("successMsgs", "Profile has been updated");
            RequestDispatcher view = request.getRequestDispatcher("/adminDashboard.jsp");
            view.forward(request, response);
            
        } catch (Exception e){
            out.println("Error: "+e.getMessage());
            e.printStackTrace();
        } finally {
            out.close();
        }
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
    
    private void updateAdmin(Admin a) throws SQLException {
        //Create a statement to store User
        String sql = " UPDATE User "
                +   " SET username = ? , password = ? "
                +   " WHERE user_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, a.getUsername());
        pstmt.setString(2, a.getPassword());
        pstmt.setInt(3, a.getUserID());
        pstmt.executeUpdate();
        
        //Create a statement to store Admin
        sql =       " UPDATE Admin "
                +   " SET admin_id = ? , admin_name = ? , admin_phoneNum = ? , admin_email = ?"
                +   " WHERE user_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, a.getAdminID());
        pstmt.setString(2, a.getName());
        pstmt.setString(3, a.getPhoneNum());
        pstmt.setString(4, a.getEmail());
        pstmt.setInt(5, a.getUserID());
        pstmt.executeUpdate();
    }

}
