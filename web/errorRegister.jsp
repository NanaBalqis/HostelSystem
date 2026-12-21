<%-- 
    Document   : errorRegister
    Created on : May 23, 2025, 8:27:51 PM
    Author     : ArashyZ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@page import="java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Register Staff Error</title>
    </head>
    <body>
        <h1>Register Staff Account ERROR</h1>
        <%
            List errorMsgs = (List)request.getAttribute("errorMsgs");
        %>
        <c:if test="${not empty errorMsgs}">
            <br>
            <font color = red> Please correct the following errors:
            <ul>
                <c:forEach var="message" items="${errorMsgs}">
                    <li>${message}</li>
                </c:forEach>
            </ul>
            </font>
        </c:if>
        <form method="POST" action="registerStaff.do">
            Username:   <input type="text" name="username" value="${param.username}"> <br/> <br/>
            Password:   <input type="password" name="password" value="${param.password}"> <br/> <br/>
            Confirm Password: <input type="password" name="conPass" value="${param.conPass}"> <br/> <br/>
            Staff ID:   <input type="text" name="staffID" value="${param.staffID}"> <br/> <br/>
            Name:       <input type="text" name="name" value="${param.name}"> <br/> <br/>
            Email:      <input type="email" name="email" value="${param.email}"> <br/> <br/>
            Phone Number: <input type="text" name="phoneNum" value="${param.phoneNum}"> <br/> <br/>
            Birth Date: <input type="date" name="birthDate" value="${param.birthDate}"> <br/><br/>
            Hire Date: <input type="date" name="hireDate" value="${param.hireDate}"> <br/><br/>
            Address:    <input type="text" name="address" value="${param.address}"> <br/> <br/>
            IC No.:     <input type="text" name="ic" value="${param.ic}"> <br/><br/>
            Job:        <input type="text" name="job" value="${param.job}"> <br/><br/>
            Salary:     <input type="number" name="salary" value="${param.salary}"> <br/><br/>
            <input type="submit" value="Register">
            <input type="reset" value="Reset">
        </form>
    </body>
</html>
