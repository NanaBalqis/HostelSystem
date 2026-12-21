/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import com.hostel.model.Staff;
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
public class EditProfileStaffServlet extends HttpServlet {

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
        String staffID = request.getParameter("staffID");
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String phoneNum = request.getParameter("phoneNum");
        String birthDate = request.getParameter("birthDate");
        String hireDate = request.getParameter("hireDate");
        String address = request.getParameter("address");
        String ic = request.getParameter("ic");
        String job = request.getParameter("job");
        float salary = Float.parseFloat(request.getParameter("salary"));
        
        try {
            if( username == null || username.trim().length() == 0){
                errorMsgs.add("Please enter the username");
            }
            if( password == null || password.trim().length() == 0){
                errorMsgs.add("Please enter the password");
            }
            if( staffID == null || staffID.trim().length() == 0){
                errorMsgs.add("Please enter the staff ID");
            }
            if( name == null || name.trim().length() == 0){
                errorMsgs.add("Please enter the password");
            }
            if( gender == null || gender.trim().length() == 0){
                errorMsgs.add("Please enter the gender");
            }
            if( email == null || email.trim().length() == 0){
                errorMsgs.add("Please enter the email");
            }
            if( phoneNum == null || phoneNum.trim().length() == 0){
                errorMsgs.add("Please enter the phone number");
            }
            if( birthDate == null || birthDate.trim().length() == 0){
                errorMsgs.add("Please enter the birth date");
            }
            if( hireDate == null || hireDate.trim().length() == 0){
                errorMsgs.add("Please enter the hire date");
            }
            if( address == null || address.trim().length() == 0){
                errorMsgs.add("Please enter the address");
            }
            if( ic == null || ic.trim().length() == 0){
                errorMsgs.add("Please enter the identification card (IC)");
            }
            if( job == null || job.trim().length() == 0){
                errorMsgs.add("Please enter the job");
            }
            if( salary == 0 ){
                errorMsgs.add("Please enter the a valid salary");
            }
            
            // Dispatch Error View
            if (!errorMsgs.isEmpty()) {
                request.setAttribute("errorMsgs", errorMsgs);
                RequestDispatcher view = request.getRequestDispatcher("/errorUpdate.jsp");
                view.forward(request, response);
                return;
            } 
            
            
            Staff s = new Staff(userID, username, password, "C", staffID, name, gender, birthDate, hireDate, email, phoneNum, address, ic, job, salary);
            
            //Get the session object
            HttpSession session = request.getSession();

            // Store staff info in session
            session.setAttribute("staffInfo", s);
            updateStaff(s);
            
            // Dispatch the Success View
            session.setAttribute("successMsgs", "Profile has been updated");
            RequestDispatcher view = request.getRequestDispatcher("/staffDashboard.jsp");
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
    
    private void updateStaff(Staff s) throws SQLException {
        //Create a statement to store User
        String sql = " UPDATE User "
                +   " SET username = ? , password = ? "
                +   " WHERE user_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, s.getUsername());
        pstmt.setString(2, s.getPassword());
        pstmt.setInt(3, s.getUserID());
        pstmt.executeUpdate();
        
        //Create a statement to store Staff
        sql =       " UPDATE Staff "
                +   " SET staff_id = ? , staff_name = ? , staff_birthdate = ? , staff_hiredate = ? ,"
                +   " salary = ? , staff_email = ? , staff_phoneNum = ? , staff_address = ? ,"
                +   " staff_ic = ? , staff_job = ? , staff_gender = ? WHERE user_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, s.getStaffID());
        pstmt.setString(2, s.getName());
        pstmt.setString(3, s.getBirthDate());
        pstmt.setString(4, s.getHireDate());
        pstmt.setFloat(5, s.getSalary());
        pstmt.setString(6, s.getEmail());
        pstmt.setString(7, s.getPhoneNum());
        pstmt.setString(8, s.getAddress());
        pstmt.setString(9, s.getIC());
        pstmt.setString(10, s.getJob());
        pstmt.setString(11, s.getGender());
        pstmt.setInt(12, s.getUserID());
        pstmt.executeUpdate();
    }

}
