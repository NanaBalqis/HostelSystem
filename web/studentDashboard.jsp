<%-- 
    Document   : studentDashboard
    Created on : May 24, 2025, 2:57:07 PM
    Author     : aiynaa
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@page import="java.sql.*" %>
<%@page import="com.hostel.model.Student"%>
<%
    Student s = (Student)session.getAttribute("studentInfo");
    if(s == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard - Kerawang System</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background-color: #211D70;
            color: #333;
        }
        .sidebar {
            width: 220px;
            height: 100vh;
            background-color: #fff;
            color: #333;
            position: fixed;
            padding: 20px 0;
            box-shadow: 2px 0 5px rgba(0,0,0,0.1);
        }
        .sidebar .logo img {
            display: block;
            margin: 0 auto 10px;
            height: 50px;
        }
        .sidebar .logo h2 {
            text-align: center;
            font-size: 16px;
            color: #211D70;
            margin: 10px 0 20px;
        }
        .sidebar a {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 20px;
            color: #aaa;
            text-decoration: none;
            font-size: 12px;
            transition: 0.3s;
        }
        .sidebar a.active {
            background-color: #f3e9fc;
            color: #5e0d6c;
            border-left: 4px solid #5e0d6c;
        }
        .sidebar a:hover {
            background-color: #f3f3f3;
            color: #211D70;
        }
        .sidebar i {
            font-size: 18px;
        }
        .main {
            margin-left: 220px;
            padding: 20px;
            background-color: #211D70;
        }
        .search-wrapper {
            position: relative;
            width: 80%;
        }
        .search-wrapper input[type="text"] {
            width: 100%;
            padding: 10px 15px 10px 40px;
            border: 1px solid #ccc;
            border-radius: 20px;
            font-family: 'Poppins', sans-serif;
            font-size: 12px;
        }
        .search-wrapper i {
            position: absolute;
            top: 50%;
            left: 15px;
            transform: translateY(-50%);
            color: #aaa;
            font-size: 18px;
        }
        .alert {
            background-color: #d4edda;
            color: #155724;
            padding: 12px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 12px;
        }
        .card-section {
            display: flex;
            gap: 20px;
        }
        .left-card {
            flex: 2;
            background-color: white;
            border-radius: 10px;
            padding: 20px;
        }
        .right-card {
            flex: 1;
            background-color: white;
            border-radius: 10px;
            padding: 20px;
            font-size: 12px;
        }
        .warning {
            background-color: #fff3cd;
            color: #856404;
            padding: 10px;
            border-radius: 8px;
            font-weight: bold;
        }
        .no-warning {
            background-color: #d4edda;
            color: #155724;
            padding: 10px;
            border-radius: 8px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            font-size: 12px;
        }
        th, td {
            padding: 10px;
            border-bottom: 1px solid #ccc;
        }
        th {
            background-color: #f3e9fc;
            color: #5e0d6c;
            text-align: left;
        }
        .notify {
            background-color: #e8f0fe;
            padding: 15px;
            border-radius: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .notify h4 {
            margin: 0;
            color: #211D70;
        }
        .notify p {
            margin: 5px 0 0;
            font-size: 12px;
            padding: 5px;
        }
        .notify button {
            background-color: #5e0d6c;
            color: white;
            padding: 10px 14px;
            border: none;
            border-radius: 100px;
            cursor: pointer;
        }
        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: white;
            padding: 12px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .dropdown {
            position: relative;
            cursor: pointer;
            font-size: 14px;
        }

        .dropdown-menu {
            display: none;
            position: absolute;
            right: 0;
            top: 100%;
            margin-top: 10px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            min-width: 160px;
            z-index: 1000;
            padding: 10px;
        }

        .dropdown-menu.show {
            display: block;
        }

        .user-info {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            font-size: 13px;
            color: black;
        }

        .user-info span {
            font-weight: 600;
        }

        .user-info small {
            color: #777;
            font-size: 11px;
        }
        .dropdown-menu a {
            text-decoration: none;
        }
        .dropdown-menu a:hover {
            text-decoration: none;
        }
    </style>
    </head>
    <body>
    <div class="sidebar">
        <div class="logo">
            <img src="assets/images/logo.png" alt="UiTM Logo">
            <h2>KerawangSystem</h2>
        </div>
        <a href="StudentDashboard.do" class="active"><i class='bx bx-home'></i> Dashboard</a>
        <a href="LoadStudentApplicatioForm.do"><i class='bx bx-folder-plus'></i> Application</a>
        <a href="CheckApplication.do"><i class='bx bx-user-check'></i> Check Application</a>
        <a href="FeePaymentStudent.jsp"><i class='bx bx-dollar-circle'></i> Fee Payment</a>
        <a href="ListMaintenanceStudent.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
    </div>

    <div class="main">
        <!-- Topbar Section -->
        <div class="topbar">
            <div class="search-wrapper">
                <h3>Welcome back, <%= s.getName()  %></h3>
            </div>

            <!-- User Dropdown -->
            <div class="dropdown" id="userDropdown">
                <a href="#" class="dropdown-toggle" id="dropdownToggle" style="display: flex; align-items: center; gap: 10px; text-decoration: none;">
                    <div class="avatar avatar-online">
                        <c:set var="profilePic" value="assets/images/default_profile.png" />
                        <img src="${profilePic}" alt="Profile" style="width: 40px; height: 40px; border-radius: 50%;" />
                    </div>
                    <div class="user-info">
                        <c:choose>
                            <c:when test="${fn:length(sessionScope.name) > 15}">
                                <span>${fn:substring(sessionScope.name, 0, 15)}...</span>
                            </c:when>
                            <c:otherwise>
                                <span>${sessionScope.name}</span>
                            </c:otherwise>
                        </c:choose>
                        <small>Student</small>
                    </div>
                </a>
                <ul class="dropdown-menu" id="dropdownMenu">
                    <a class="dropdown-item" href="editProfileStudent.jsp">
                        <i class='bx bx-user'></i> Edit Profile
                    </a>
                    <hr class="dropdown-divider">
                    <a class="dropdown-item" href="<%= request.getContextPath() %>/logout.do" style="color: red;">
                        <i class='bx bx-log-out-circle'></i> Log Out
                    </a>
                </ul>
            </div>
                        
            <script>
                document.addEventListener("DOMContentLoaded", function () {
                    const toggle = document.getElementById("dropdownToggle");
                    const menu = document.getElementById("dropdownMenu");

                    toggle.addEventListener("click", function (e) {
                        e.preventDefault();
                        menu.classList.toggle("show");
                    });

                    document.addEventListener("click", function (e) {
                        if (!toggle.contains(e.target) && !menu.contains(e.target)) {
                            menu.classList.remove("show");
                        }
                    });
                });
            </script>            
                        
        </div>

        <div class="card">
            <c:if test="${not empty errorMsgs}">
                <div style="color: red; background: #ffe6e6; padding: 10px; border-radius: 6px; margin-bottom: 10px;">
                    ${errorMsgs}
                </div>
            </c:if>

            <c:if test="${not empty successMsg}">
                <div style="color: #155724; background: #d4edda; padding: 10px; border-radius: 6px; margin-bottom: 10px;">
                    ${successMsg}
                </div>
            </c:if>

            <c:if test="${not empty sessionScope.loginSuccess}">
                <div class="alert">${sessionScope.loginSuccess}</div>
                <c:remove var="loginSuccess" scope="session" />
            </c:if>

            <div class="card-section">
                <div class="left-card">
                    <c:if test="${isAssigned}">
                        <div class="notify">
                            <div>
                                <h4>Congratulations!</h4>
                                <p>You have succeeded in your hostel application. Check your room number, furniture, and college name below.</p>
                            </div>
                            <a href="CheckApplication.do">
                                <button type="button"><strong>Check</strong></button>
                            </a>
                        </div>
                    </c:if>

                    <%
                        try {
                            //Establish a connection to MySql database
                            String driver = "com.mysql.jdbc.Driver";
                            String dbCon = System.getenv("HOSTEL_DB_URL");
                            Class.forName(driver);
                            String usr = System.getenv("HOSTEL_DB_USER"), pass=System.getenv("HOSTEL_DB_PASSWORD");
                            Connection conn = DriverManager.getConnection(dbCon, usr, pass);
                        %>
                        <%
                            //Create the statement
                            Statement stmt = conn.createStatement();
                            // Use the statement to Select the User attributes
                            // FROM the User Table
                            ResultSet rs = stmt.executeQuery(
                            "SELECT * FROM Announcement ORDER BY 1 DESC");
                            int i = 1;
                        %>
                    <table>
                        <thead>
                        <tr>
                            <th>NO</th>
                            <th>DATE</th>
                            <th>DESCRIPTION</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                        // Iterate over the ResultSet
                        while (rs.next()) { %>    
                        <tr>
                            <td><%= i++ %></td>   
                            <td><%= rs.getString("ANNOUNCE_DATE")%> (<%= rs.getString("ANNOUNCE_TIME")%>)</td>
                            <td><%= rs.getString("ANNOUNCE_NAME")%></td>
                        </tr>
                        <% } %>
                        </tbody>
                    </table>
                        <%
                        // Close the ResultSet
                        rs.close();
                        // Close the Statement
                        stmt.close();
                        // Close the Connection
                        conn.close();
                        } catch (SQLException sqle) {
                            out.println(sqle.getMessage());
                        } catch (Exception e) {
                            out.println(e.getMessage());
                        }
                    %>
                </div>

                <div class="right-card">
                    <c:if test="${not empty unpaidNotice}">
                        <div class="warning">${unpaidNotice}</div>
                    </c:if>
                    <c:if test="${empty unpaidNotice}">
                        <div class="no-warning">You have no unpaid fees.</div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
    </body>
</html>
