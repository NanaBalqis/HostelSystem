/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import com.hostel.model.Student;
import java.sql.*;
import java.io.IOException;
import java.io.PrintWriter;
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
public class EditStudentFormAdminServlet extends HttpServlet {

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
            out.println("<title>Servlet EditStudentFormServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet EditStudentFormServlet at " + request.getContextPath() + "</h1>");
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
        //Obtain parameter from the client
        int userID = Integer.parseInt(request.getParameter("userID"));
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String userType = request.getParameter("userType");
        String studentID = request.getParameter("studentID");
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String phoneNum = request.getParameter("phoneNum");
        String birthDate = request.getParameter("birthDate");
        String address = request.getParameter("address");
        String ic = request.getParameter("ic");
        String course = request.getParameter("course");
        String part = request.getParameter("part");
        float cgpa = Float.parseFloat(request.getParameter("cgpa"));
        
        try {
            if( username == null || username.trim().length() == 0){
                errorMsgs.add("Please enter the username");
            }
            if( password == null || password.trim().length() == 0){
                errorMsgs.add("Please enter the password");
            }
            if( studentID == null || studentID.trim().length() == 0){
                errorMsgs.add("Please enter the student ID");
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
            if( course == null || course.trim().length() == 0){
                errorMsgs.add("Please enter the course");
            }
            if( address == null || address.trim().length() == 0){
                errorMsgs.add("Please enter the address");
            }
            if( ic == null || ic.trim().length() == 0){
                errorMsgs.add("Please enter the identification card (IC)");
            }
            if( part == null || part.trim().length() == 0){
                errorMsgs.add("Please enter the semester");
            }
            if( cgpa == 0 ){
                errorMsgs.add("Please enter the CGPA");
            }
            
            // Dispatch Error View
            if (!errorMsgs.isEmpty()) {
                request.setAttribute("errorMsgs", errorMsgs);
                RequestDispatcher view = request.getRequestDispatcher("/errorUpdate.jsp");
                view.forward(request, response);
                return;
            } 
                    
            Student s = new Student(userID, username, password, userType, studentID, name, gender, address, birthDate, course, cgpa, part, phoneNum, ic, email);
            editStudent(s);
            
            // Dispatch the Success View
            HttpSession session = request.getSession();
            session.setAttribute("successMsgs", "Student info has been updated");
            RequestDispatcher view = request.getRequestDispatcher("/ListStudentAdmin.jsp");
            view.forward(request, response);
            
        } catch (Exception e){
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
    
    private void editStudent(Student s) throws SQLException {        
        //Create a statement to store Staff
        String sql = " UPDATE Student "
                +   " SET student_id = ? , student_name = ? , student_email = ? , student_phonenum = ? ,"
                +   " student_birthdate = ? , student_address = ? , student_ic = ? , student_course = ? ,"
                +   " student_part = ? , student_cgpa = ? , student_gender = ? WHERE user_id = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, s.getStudentId());
        pstmt.setString(2, s.getName());
        pstmt.setString(3, s.getEmail());
        pstmt.setString(4, s.getPhoneNum());
        pstmt.setString(5, s.getBirthDate());
        pstmt.setString(6, s.getAddress());
        pstmt.setString(7, s.getIC());
        pstmt.setString(8, s.getCourse());
        pstmt.setString(9, s.getPart());
        pstmt.setFloat(10, s.getCGPA());
        pstmt.setString(11, s.getGender());
        pstmt.setInt(12, s.getUserID());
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
