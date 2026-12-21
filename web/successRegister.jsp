<%-- 
    Document   : successRegister
    Created on : May 23, 2025, 10:25:55 PM
    Author     : ArashyZ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.hostel.model.Staff"%>
<%@page import="java.util.*"%>
<%
    Staff s = (Staff)request.getAttribute("staffItem");
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Success Registration</title>
    </head>
    <body>
        <h1>Register Account Success</h1>
        
        You have register the following Staff: <br/><br/>

        Username:   <%= s.getUsername()%> <br/> <br/>
        Staff ID:   <%= s.getStaffID()%> <br/> <br/>
        Name:       <%= s.getName()%> <br/> <br/>
        Email:      <%= s.getEmail()%> <br/> <br/>
        Phone Number: <%= s.getPhoneNum()%> <br/> <br/>
        Birth Date: <%= s.getBirthDate()%> <br/><br/>
        Hire Date: <%= s.getHireDate()%> <br/><br/>
        Address:    <%= s.getAddress()%> <br/> <br/>
        IC No.:     <%= s.getIC()%> <br/><br/>
        Job:        <%= s.getJob()%> <br/><br/>
        Salary:     <%= s.getSalary()%> <br/><br/>
        <br/><a href='index.html'>Home</a>
    </body>
</html>
