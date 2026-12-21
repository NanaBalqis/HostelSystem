/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

/**
 *
 * @author ArashyZ
 */
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false); // false = do not create if it doesn't exist
        if (session != null) {
            session.invalidate(); // end the session
        }
        response.sendRedirect(request.getContextPath() + "/login.jsp"); // redirect to login page
    }
}
