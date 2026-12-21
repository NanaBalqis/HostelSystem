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
import com.hostel.model.Fee;
import java.util.LinkedList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ezzat
 */
public class FeePaymentStudentServlet extends HttpServlet {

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
            out.println("<title>Servlet FeePaymentStudentServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet FeePaymentStudentServlet at " + request.getContextPath() + "</h1>");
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
        int id = Integer.parseInt(request.getParameter("feeId"));
        String method = request.getParameter("paymentMethod");
        String feeDate = request.getParameter("feeDate");
        String payDate = request.getParameter("payDate");
        float price = Float.parseFloat(request.getParameter("price"));
        String status = "Paid";     
        
        try{
            if(id == 0)
                errorMsgs.add("Please enter valid id number");            
            if(method == null || method.trim().length() == 0)
                errorMsgs.add("Please enter the method payment");
            if(feeDate == null || feeDate.trim().length() == 0)
                errorMsgs.add("Please enter fee date");
            if(payDate == null || payDate.trim().length() == 0)
                errorMsgs.add("Please enter pay date");
            if(price == 0)
                errorMsgs.add("Please enter valid price");
            
            Fee f = new Fee (id, status, feeDate, payDate, method, price);      
            HttpSession session = request.getSession();

            // Store block info in session
            session.setAttribute("feeInfo", f);
            updatePayment(f);
            
            if (!errorMsgs.isEmpty()) {
                request.setAttribute("errorMsgs", errorMsgs);
                RequestDispatcher view = request.getRequestDispatcher("/FeePaymentStudent.jsp");
                view.forward(request, response);
                return;
            }
            
            // Dispatch the Success View
            RequestDispatcher view = request.getRequestDispatcher("/FeePaymentSuccessStudent.jsp");
            view.forward(request, response);
        }
         catch (Exception e){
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
    
    private void updatePayment(Fee f) throws SQLException {        
        //Create a statement to store Staff
        String sql = " UPDATE Fee "
                + " SET fee_status = ? , fee_date = ? , pay_date = ?, "
                + " fee_method = ?, price = ? WHERE fee_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, f.getStatus());
        pstmt.setString(2, f.getFeeDate());
        pstmt.setString(3, f.getPayDate());
        pstmt.setString(4, f.getMethod());
        pstmt.setFloat(5, f.getPrice());
        pstmt.setInt(6, f.getId());
        pstmt.executeUpdate();
    }
    
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
