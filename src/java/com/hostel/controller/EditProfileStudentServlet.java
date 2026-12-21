package com.hostel.controller;

import com.hostel.model.Student;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class EditProfileStudentServlet extends HttpServlet {

    private Connection conn;
    
    @Override
    public void init() throws ServletException {
        initializeJdbc();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Student student = (Student) session.getAttribute("studentInfo");
        
        try {
            // Update user table
            String userSql = "UPDATE user SET password = ? WHERE user_id = ?";
            PreparedStatement userPstmt = conn.prepareStatement(userSql);
            userPstmt.setString(1, request.getParameter("password"));
            userPstmt.setInt(2, Integer.parseInt(request.getParameter("userID")));
            userPstmt.executeUpdate();
            
            // Update student table
            String studentSql = "UPDATE student SET "
                    + "student_name = ?, "
                    + "student_email = ?, "
                    + "student_phoneNum = ?, "
                    + "student_birthdate = ?, "
                    + "student_address = ?, "
                    + "student_ic = ?, "
                    + "student_course = ?, "
                    + "student_part = ?, "
                    + "student_cgpa = ?, "
                    + "student_gender = ? "
                    + "WHERE student_id = ?";
            
            PreparedStatement studentPstmt = conn.prepareStatement(studentSql);
            studentPstmt.setString(1, request.getParameter("name"));
            studentPstmt.setString(2, request.getParameter("email"));
            studentPstmt.setString(3, request.getParameter("phoneNum"));
            studentPstmt.setString(4, request.getParameter("birthDate"));
            studentPstmt.setString(5, request.getParameter("address"));
            studentPstmt.setString(6, request.getParameter("ic"));
            studentPstmt.setString(7, request.getParameter("course"));
            studentPstmt.setString(8, request.getParameter("part"));
            studentPstmt.setFloat(9, Float.parseFloat(request.getParameter("cgpa")));
            studentPstmt.setString(10, request.getParameter("gender"));
            studentPstmt.setString(11, request.getParameter("studentID"));
            studentPstmt.executeUpdate();
            
            // Update session with new data
            student.setPassword(request.getParameter("password"));
            student.setName(request.getParameter("name"));
            student.setEmail(request.getParameter("email"));
            student.setPhoneNum(request.getParameter("phoneNum"));
            student.setBirthDate(request.getParameter("birthDate"));
            student.setAddress(request.getParameter("address"));
            student.setIC(request.getParameter("ic"));
            student.setCourse(request.getParameter("course"));
            student.setPart(request.getParameter("part"));
            student.setCGPA(Float.parseFloat(request.getParameter("cgpa")));
            student.setGender(request.getParameter("gender"));
            
            session.setAttribute("studentInfo", student);
            session.setAttribute("successMsgs", "Profile has been updated");
            response.sendRedirect("studentDashboard.jsp");
            
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
    
    private void initializeJdbc() {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(
                System.getenv("HOSTEL_DB_URL"), System.getenv("HOSTEL_DB_USER"), System.getenv("HOSTEL_DB_PASSWORD"));
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }
}