<%-- 
    Document   : addApplicationAdmin
    Created on : May 25, 2025, 9:09:07 AM
    Author     : ArashyZ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*" %>
<%@ page import="com.hostel.model.Student"%>
<%@page import="com.hostel.model.Admin" %>
<%
    Admin a = (Admin)session.getAttribute("adminInfo");
    if (a == null) {
        a = (Admin)session.getAttribute("adminInfo");
    } else {
        session.setAttribute("adminInfo", a);
    }
%>
<%
    int userID = 0;
    String username = System.getenv("HOSTEL_DB_USER");
    String password = System.getenv("HOSTEL_DB_PASSWORD");
    String userType = "";
    String studentID = "";
    String name = "";
    String gender = "";
    String email = "";
    String phoneNum = "";
    String birthDate = "";
    String address = "";
    String ic = "";
    String course = "";
    String part = "";
    float cgpa = 0;
%>
<!DOCTYPE html>
<html>
    <head>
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
            }
            .card {
                background: white;
                border-radius: 10px;
                padding: 20px;
            }
            .card table {
                width: 100%;
                font-size: 12px;
            }
            .card table td {
                padding: 8px 10px;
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
            .add-btn {
                float: right;
                background-color: #5e0d6c; 
                color: white; 
                border: none; 
                padding: 6px 12px; 
                border-radius: 5px; 
                cursor: pointer; 
                font-size: 12px;
                margin-bottom: 10px;
            }
            .search-box input[type="text"] { 
                width: 98%; 
                padding: 10px; 
                border-radius: 6px; 
                border: 1px solid #ccc; 
                font-size: 13px; 
                margin-bottom: 15px; 
            }
            select {
                padding: 2px 14px;
                border: 1px solid #ccc;
                border-radius: 6px;
                background: #D3D3D3;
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
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Application - Kerawang System</title>
    </head>
    <body>
        <div class="sidebar">
            <div class="logo">
                <img src="assets/images/logo.png" alt="UiTM Logo">
                <h2>KerawangSystem</h2>
            </div>
            <a href="adminDashboard.jsp"><i class='bx bx-home'></i> Dashboard</a>
            <a href="ListApplicationRequestAdmin.do" class="active"><i class='bx bx-envelope'></i>Application</a>
            <a href="ManageActivityAdmin.do"><i class='bx bx-calendar-event'></i> Activity</a>
            <a href="MeritListAdmin.do"><i class='bx bx-clipboard'></i> Register Merit</a>
            <a href="ListAnnouncementAdmin.jsp"><i class='bx bx-info-circle'></i> Announcement</a>
            <a href="ListBlockAdmin.jsp"><i class='bx bx-building-house'></i> Block</a>
            <a href="ListHostelAdmin.jsp"><i class='bx bx-building-house'></i> Hostel</a>
            <a href="ListMaintenanceRequestAdmin.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
            <a href="ListStudentAdmin.jsp"  ><i class='bx bx-user-plus'></i> Student</a>
            <a href="ListStaffAdmin.jsp"><i class='bx bx-user-plus'></i> Staff</a>
        </div>
        <div class="main">
            <div class="topbar">
                <h3>Application / Add Application</h3>
                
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
            <div class="card">
                <form method="get" action="AddApplicationAdmin.jsp" class="search-box">
                    <input type="text" name="search" placeholder="Search Student ID..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>" />
                    <button type="submit" class="add-btn" style="margin-left:10px;"><strong>Search</strong></button>
                </form>
                <%
                    try {
                        String driver = "com.mysql.jdbc.Driver";
                        String dbCon = System.getenv("HOSTEL_DB_URL");
                        Class.forName(driver);
                        String usr = System.getenv("HOSTEL_DB_USER"), pass = System.getenv("HOSTEL_DB_PASSWORD");
                        Connection conn = DriverManager.getConnection(dbCon, usr, pass);

                        Statement stmt = conn.createStatement();

                        String search = request.getParameter("search");

                        String query = "";

                        if (search != null && !search.trim().isEmpty()) {
                            query = "SELECT u.username, u.password, u.user_type, "
                                    + " s.student_id, s.student_name, s.student_gender, s.student_email, s.student_phoneNum, "
                                    + " s.student_birthdate, s.student_address, s.student_ic, "
                                    + " s.student_course, s.student_part, s.student_cgpa "
                                    + " FROM user u "
                                    + " JOIN student s "
                                    + " ON u.user_id = s.user_id "
                                    + " WHERE s.student_id = "+search;
                        }
                        ResultSet rs = stmt.executeQuery(query);
                        if (rs.next()){
                            username = rs.getString("u.username");
                            password = rs.getString("u.password");
                            userType = rs.getString("u.user_type");
                            studentID = rs.getString("s.student_id");
                            name = rs.getString("s.student_name");
                            gender = rs.getString("s.student_gender");
                            email = rs.getString("s.student_email");
                            phoneNum = rs.getString("s.student_phoneNum");
                            birthDate = rs.getString("s.student_birthdate");
                            address = rs.getString("s.student_address");
                            ic = rs.getString("s.student_ic");
                            course = rs.getString("s.student_course");
                            part = rs.getString("s.student_part");
                            cgpa = rs.getFloat("s.student_cgpa");
                        }
                        
                        Student s = new Student(userID, username, password, userType, studentID, name,
                                gender, address, birthDate, course, cgpa, part, phoneNum, ic, email);
                %>                
                <% if ( s != null) { %>
                    <table>
                        <tr>
                            <td><strong>NAME</strong></td><td>: <%= s.getName() %></td>
                            <td><strong>STUDENT EMAIL</strong></td><td>: <%= s.getEmail()%></td>
                        </tr>
                        <tr>
                            <td><strong>STUDENT ID</strong></td><td>: <%= s.getStudentId()%></td>
                            <td><strong>SEMESTER</strong></td><td>: <%= s.getPart() %></td>
                        </tr>
                        <tr>
                            <td><strong>ADDRESS</strong></td><td colspan="3">: <%= s.getAddress() %></td>
                        </tr>
                        <tr>
                            <td><strong>FACULTY</strong></td><td>: Faculty of Computer, Mathematic and Informatic</td>
                            <td><strong>COURSE</strong></td><td>: Bachelor of Computer Science Hons.</td>
                        </tr>
                        <tr>
                            <td><strong>COURSE CODE</strong></td><td>: <%= s.getCourse()%></td>
                            <td><strong>CAMPUS</strong></td><td>: UiTM Kuala Terengganu (Chendering)</td>
                        </tr>
                    </table>

                    <div class="btn-apply">
                        <%
                            rs = stmt.executeQuery(
                                    "SELECT student_id FROM HostelApplication"
                                    + " WHERE student_id = " +s.getStudentId());
                            if(rs.next()) {
                        %>
                            <button class="btn-apply" style="background: gray; cursor: not-allowed;" disabled>
                                You already applied for hostel
                            </button>
                            <% } else {%>
                                <form action="SubmitStudentApplicationAdmin.do" method="post">
                                    <table>
                                        <tr>
                                            <td><strong>STAFF ID</strong></td>
                                            <td>:
                                                <select name = "staffID">
                                                <%
                                                    rs = stmt.executeQuery(
                                                    "SELECT staff_id FROM Staff");
                                                %>
                                                <%
                                                // Iterate over the ResultSet
                                                    while (rs.next()) { %>
                                                        <option value="<%= rs.getString("staff_ID")%>"><%= rs.getString("staff_ID")%></option>
                                                    <% } %>
                                            </select>
                                            </td>
                                    </table>
                                    <input type="hidden" name="studentID" value="<%= s.getStudentId() %>">
                                    <input type="hidden" name="semester" value="<%= s.getPart()%>">
                                    <button type="submit"><strong>Apply</strong></button>
                                </form>
                            <% } %>
                    </div>
                <% } else {%>
                    No Student ID found
                <% } %>
                <%
                    rs.close(); 
                    stmt.close(); 
                    conn.close();
                %>
                <%
                    } catch (Exception e) {
                        out.println("<p style='color: white;'>" + e.getMessage() + "</p>");
                    }
                %>
            </div>
        </div>
    </body>
</html>