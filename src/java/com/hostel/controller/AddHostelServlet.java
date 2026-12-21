/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import com.hostel.model.Hostel;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.*;
import java.sql.*;
import java.util.LinkedList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import java.nio.file.*;

@MultipartConfig(
  fileSizeThreshold = 1024 * 1024,
  maxFileSize = 1024 * 1024 * 10,        // 10MB file
  maxRequestSize = 1024 * 1024 * 20      // 20MB total
)
/**
 *
 * @author ArashyZ
 */
public class AddHostelServlet extends HttpServlet {

    // **FIX:** Using the exact absolute path you requested.
    private static final String ABSOLUTE_SAVE_PATH = "C:/Users/aiynaa/Documents/NetBeansProjects/HostelSystem/web/uploads";
    
    // The relative path stored in the database remains the same.
    private static final String DATABASE_SAVE_DIR = "uploads"; 
    
    private PreparedStatement pstmt;
    private Connection conn;
    
    public void init() throws ServletException{
        initializeJdbc();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List errorMsgs = new LinkedList();
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        //Obtain parameters from the form
        String hid = request.getParameter("hostelID");
        int quota = Integer.parseInt(request.getParameter("hostelQuota"));
        String bid = request.getParameter("blockID");
        String floor = request.getParameter("hostelFloor");
        
        try{
            // Use the absolute path for saving files.
            File fileSaveDir = new File(ABSOLUTE_SAVE_PATH);
            if (!fileSaveDir.exists()) {
                if (!fileSaveDir.mkdirs()) {
                    throw new IOException("Fatal Error: Could not create upload directory at " + ABSOLUTE_SAVE_PATH);
                }
            }
            
            //Pass the absolute path to the upload function
            String location = uploadFile(request.getPart("hostelLoc"), ABSOLUTE_SAVE_PATH);
            
            if(hid == null || bid.trim().length() == 0)
                errorMsgs.add("Please enter the hostel id");
            if(quota == 0)
                errorMsgs.add("Please enter a valid quota number");
            if(bid == null || bid.trim().length() == 0)
                errorMsgs.add("Please enter the block id");            
            if(floor == null || floor.trim().length() == 0)
                errorMsgs.add("Please enter the hostel floor");
            
            Hostel h = new Hostel (hid, quota, floor, location, bid);         
            HttpSession session = request.getSession();

            // Store block info in session
            session.setAttribute("hostelInfo", h);
            storeHostel(h);
            
            if (!errorMsgs.isEmpty()) {
                request.setAttribute("errorMsgs", errorMsgs);
                RequestDispatcher view = request.getRequestDispatcher("/ListHostelAdmin.jsp");
                view.forward(request, response);
                return;
            }
            
            session.setAttribute("successMsgs", "New hostel has been added");
            RequestDispatcher view = request.getRequestDispatcher("/ListHostelAdmin.jsp");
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
    
    private void storeHostel(Hostel h) throws SQLException{
        //Create a statement to store Hostel
        String sql = "INSERT into Hostel "
                + "(hostel_id, hostel_quota, hostel_floor, hostel_location, block_id) "
                + " values (?, ?, ?, ?, ?)";
        
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, h.getId());
        pstmt.setInt(2, h.getQuota());
        pstmt.setString(3, h.getFloor());
        pstmt.setString(4, h.getLocation());
        pstmt.setString(5, h.getBlock());
        pstmt.executeUpdate();
    }
    
    private String uploadFile(Part part, String savePath) throws IOException {
        String fileName = extractFileName(part);
        if (fileName != null && !fileName.isEmpty()) {
            Path destinationPath = Paths.get(savePath, fileName);
            try (InputStream input = part.getInputStream()) {
                Files.copy(input, destinationPath, StandardCopyOption.REPLACE_EXISTING);
            }
            return DATABASE_SAVE_DIR + "/" + fileName;
        }
        return null;
    }

    private String extractFileName(Part part) {
        String submittedFileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
        return submittedFileName.replaceAll("[^a-zA-Z0-9._-]", "_");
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