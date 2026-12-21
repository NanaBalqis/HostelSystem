<%-- 
    Document   : adminDashboard
    Created on : May 24, 2025, 7:08:12 PM
    Author     : ArashyZ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page import="java.util.*" %>
<%@page import="java.sql.*" %>
<%@page import="com.hostel.model.Admin" %>
<%
    Admin a = (Admin)session.getAttribute("adminInfo");
    if (a == null) {
        a = (Admin)session.getAttribute("adminInfo");
    } else {
        session.setAttribute("adminInfo", a);
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <style>
            body { 
                margin: 0; 
                font-family: 'Poppins', sans-serif; 
                background-color: #211D70; color: #333; 
            }
            .sidebar { 
                width: 220px; 
                height: 100vh; 
                background-color: #fff; 
                position: fixed; padding: 20px 0; 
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
                gap: 10px; padding: 12px 20px; 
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
            .card {
                border-radius: 10px;
                padding: 20px;
            }
            .card table {
                width: 100%;
                font-size: 12px;
                background: white;
            }
            .card table td {
                padding: 8px 10px;
            }
            table { 
                width: 100%; 
                border-collapse: collapse; 
                font-size: 13px; 
            }
            th, td { 
                padding: 10px; 
                border: 1px solid #ddd; 
                text-align: left; 
            }
            th { 
                background-color: #f3e9fc; 
                color: #5e0d6c; 
            }
            .btn-apply {
                margin-top: 20px;
                display: flex;
                justify-content: center;
            }
            .btn-apply button {
                background-color: #5e0d6c;
                color: white;
                border: none;
                padding: 8px 20px;
                border-radius: 6px;
                cursor: pointer;
            }
            .alert {
                background-color: #d4edda;
                color: #155724;
                padding: 12px 20px;
                border-radius: 10px;
                margin-bottom: 20px;
                font-size: 12px;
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
            .stats {
                display: flex;
                gap: 20px;
                flex-wrap: wrap;
                margin-bottom: 20px;
            }

            .stat-card {
                background-color: white;
                padding: 20px;
                border-radius: 10px;
                flex: 1 1 180px;
                min-width: 160px;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
                text-align: center;
                transition: transform 0.2s ease;
            }

            .stat-card:hover {
                transform: translateY(-5px);
            }

            .stat-icon {
                font-size: 28px;
                margin-bottom: 10px;
                color: #5e0d6c;
            }

            .stat-label {
                font-size: 13px;
                color: #555;
                margin-bottom: 6px;
            }

            .stat-value {
                font-size: 24px;
                font-weight: bold;
                color: #211D70;
            }
        </style>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Profile Admin - Kerawang System</title>
    </head>
    <body>
        <div class="sidebar">
            <div class="logo">
                <img src="assets/images/logo.png" alt="UiTM Logo">
                <h2>KerawangSystem</h2>
            </div>
            <a href="adminDashboard.jsp" class="active"><i class='bx bx-home'></i> Dashboard</a>
            <a href="ListApplicationRequestAdmin.do"><i class='bx bx-envelope'></i>Application</a>
            <a href="ManageActivityAdmin.do"><i class='bx bx-calendar-event'></i> Activity</a>
            <a href="MeritListAdmin.do"><i class='bx bx-clipboard'></i> Register Merit</a>
            <a href="ListAnnouncementAdmin.jsp"><i class='bx bx-info-circle'></i> Announcement</a>
            <a href="ListBlockAdmin.jsp"><i class='bx bx-building-house'></i> Block</a>
            <a href="ListHostelAdmin.jsp"><i class='bx bx-building-house'></i> Hostel</a>
            <a href="ListMaintenanceRequestAdmin.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
            <a href="ListStudentAdmin.jsp" ><i class='bx bx-user-plus'></i> Student</a>
            <a href="ListStaffAdmin.jsp" ><i class='bx bx-user-plus'></i> Staff</a>
        </div>
        
        <div class="main">
            <div class="topbar">
                <h3>Admin / Dashboard</h3>
                
                <div class="dropdown" id="userDropdown">
                    <a href="#" class="dropdown-toggle" id="dropdownToggle" style="display: flex; align-items: center; gap: 10px; text-decoration: none;">
                        <div class="avatar avatar-online">
                            <img src="assets/images/default_profile.png" alt="Profile" style="width: 40px; height: 40px; border-radius: 50%;" />
                        </div>
                        <div class="user-info">
                            <% 
                                if (a.getName().length() > 15) { 
                                    String user = a.getName().substring(0,15);
                            %>
                            <span><%= user %>...</span>
                            <% } else {%>
                            <span><%= a.getName() %></span>
                            <% }%>
                            <small>Admin</small>
                        </div>
                    </a>
                    <ul class="dropdown-menu" id="dropdownMenu">
                        <a class="dropdown-item" href="editProfileAdmin.jsp">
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
            
            <c:if test="${not empty sessionScope.loginSuccess}">
                <div class="alert">${sessionScope.loginSuccess}</div>
                <c:remove var="loginSuccess" scope="session" />
            </c:if>
                
            <%
                String successMsgs = (String)session.getAttribute("successMsgs");
                if(successMsgs != null) {
            %>
                <div class="alert"><%= successMsgs %></div>
            <%
                    session.removeAttribute("successMsgs");
                }
            %>
                
            <div class="card">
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
                %>
                
             <div class="stats">
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-user-graduate"></i></div>
                    <div class="stat-label">Students</div>
                    <div class="stat-value">
                        <%
                            ResultSet rs = stmt.executeQuery(
                            "SELECT COUNT(*) FROM STUDENT");
                            if (rs.next()) {
                        %>
                        <%= rs.getString("COUNT(*)") %>
                        <% } %>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-user-tie"></i></div>
                    <div class="stat-label">Staff</div>
                    <div class="stat-value">
                        <%
                            rs = stmt.executeQuery(
                            "SELECT COUNT(*) FROM STAFF");
                            if (rs.next()) {
                        %>
                        <%= rs.getString("COUNT(*)") %>
                        <% } %>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-door-open"></i></div>
                    <div class="stat-label">Room</div>
                    <div class="stat-value">
                        <%
                            rs = stmt.executeQuery(
                            "SELECT COUNT(*) FROM HOSTEL");
                            if (rs.next()) {
                        %>
                        <%= rs.getString("COUNT(*)") %>
                        <% } %>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-user"></i></div>
                    <div class="stat-label">Resident</div>
                    <div class="stat-value">
                        <%
                            rs = stmt.executeQuery(
                            "SELECT COUNT(*) FROM RESIDENT");
                            if (rs.next()) {
                        %>
                        <%= rs.getString("COUNT(*)") %>
                        <% } %>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-file-alt"></i></div>
                    <div class="stat-label">Application (Pending)</div>
                    <div class="stat-value">
                        <%
                            rs = stmt.executeQuery(
                            "SELECT COUNT(*) FROM HOSTELAPPLICATION WHERE application_status = 'Pending' ");
                            if (rs.next()) {
                        %>
                        <%= rs.getString("COUNT(*)") %>
                        <% } %>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-tools"></i></div>
                    <div class="stat-label">Maintenance (Pending)</div>
                    <div class="stat-value">
                        <%
                            rs = stmt.executeQuery(
                            "SELECT COUNT(*) FROM MAINTENANCE WHERE maint_status = 'Pending'");
                            if (rs.next()) {
                        %>
                        <%= rs.getString("COUNT(*)") %>
                        <% } %>
                    </div>
                </div>
            </div>            
            
                    
            <%
                    rs = stmt.executeQuery(
                    "SELECT * FROM Announcement ORDER BY 1 DESC LIMIT 5");
                %>
                    <table>
                        <thead>
                            <tr>
                                <th>ANNOUNCEMENT ID</th>
                                <th>ANNOUNCEMENT NAME</th>
                                <th>ANNOUNCEMENT DATE</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                        // Iterate over the ResultSet
                        while (rs.next()) { %>
                            <tr>
                                <td align="center"><%= rs.getInt("ANNOUNCE_ID")%></td>
                                <td align="center"><%= rs.getString("ANNOUNCE_NAME")%></td>
                                <td align="center"><%= rs.getString("ANNOUNCE_DATE")%></td>
                            </tr>
                        <% } %>
                        </tbody>
                    </table>
                
            <br/><br/>
            
            <table>
                <tr>
                    <th><strong>USERNAME</strong></th><td>: <%=a.getUsername()%></td>
                    <th><strong>ADMIN ID</strong></th><td>: <%=a.getAdminID()%></td>
                </tr>
                <tr>
                    <th><strong>NAME</strong></th><td>: <%=a.getName()%></td>
                    <th><strong>EMAIL</strong></th><td>: <%=a.getEmail()%></td>
                </tr>
                <tr>
                    <th><strong>PHONE NUMBER</strong></th><td>: <%=a.getPhoneNum()%></td>
                </tr>
            </table>
            </div>
        </div>
    </body>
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
</html>
