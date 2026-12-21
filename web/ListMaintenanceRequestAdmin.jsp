<%-- 
    Document   : ListMaintenanceRequestStaff
    Created on : Jun 20, 2025, 01:17:32 AM
    Author     : AMIRUL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*" %>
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
                background: white; 
                border-radius: 10px; 
                padding: 20px; 
            }
            .search-box input[type="text"] { 
                width: 98%; 
                padding: 10px; 
                border-radius: 6px; 
                border: 1px solid #ccc; 
                font-size: 13px; 
                margin-bottom: 15px; 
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
            .edit-btn { 
                background-color: #A020F0; 
                color: white; 
                border: none; 
                padding: 6px 12px; 
                border-radius: 5px; 
                cursor: pointer; 
                font-size: 12px; 
            }
            .alert {
                background-color: #d4edda;
                color: #155724;
                padding: 12px 20px;
                border-radius: 10px;
                margin-bottom: 20px;
                font-size: 12px;
            }
            .view-btn {
                background-color: #211D70;
                color: white;
                border: none;
                padding: 6px 12px;
                border-radius: 5px;
                cursor: pointer;
                font-size: 12px;
            }
            .activity-table {
                width: 100%;
                border-collapse: collapse;
                font-size: 13px;
                margin-top: 15px;
            }
            .activity-table th, .activity-table td {
                border: 1px solid #ddd;
                padding: 10px;
                text-align: left;
            }
            .activity-table th {
                background-color: #f3e9fc;
                color: #5e0d6c;
            }
            .action-buttons button {
                padding: 6px 10px;
                margin-right: 5px;
                font-size: 12px;
                border: none;
                border-radius: 6px;
                cursor: pointer;
            }
            .main-content .search-pagination-wrapper {
                align-items: center;
                display: flex;
                justify-content: space-between;
                margin-bottom: 10px;
            }

            .search-pagination-wrapper .search-box input[type="text"] {
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 13px;
                padding: 8px;
                width: 250px;
            }

            .pagination {
                display: flex;
                gap: 5px;
            }

            .pagination button {
                background-color: #5e0d6c;
                border: none;
                border-radius: 5px;
                color: white;
                cursor: pointer;
                font-size: 12px;
                padding: 4px 10px;
            }

            .pagination button.active {
                background-color: #ffb703;
                color: black;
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
        <title>Maintenance List - Kerawang System</title>
    </head>
    <body>
        <div class="sidebar">
            <div class="logo">
                <img src="assets/images/logo.png" alt="UiTM Logo">
                <h2>KerawangSystem</h2>
            </div>
            <a href="adminDashboard.jsp"><i class='bx bx-home'></i> Dashboard</a>
            <a href="ListApplicationRequestAdmin.do"><i class='bx bx-envelope'></i>Application</a>
            <a href="ManageActivityAdmin.do"><i class='bx bx-calendar-event'></i> Activity</a>
            <a href="MeritListAdmin.do"><i class='bx bx-clipboard'></i> Register Merit</a>
            <a href="ListAnnouncementAdmin.jsp"><i class='bx bx-info-circle'></i> Announcement</a>
            <a href="ListBlockAdmin.jsp"><i class='bx bx-building-house'></i> Block</a>
            <a href="ListHostelAdmin.jsp"><i class='bx bx-building-house'></i> Hostel</a>
            <a href="ListMaintenanceRequestAdmin.jsp" class="active" ><i class='bx bx-wrench'></i> Maintenance</a>
            <a href="ListStudentAdmin.jsp"  ><i class='bx bx-user-plus'></i> Student</a>
            <a href="ListStaffAdmin.jsp"><i class='bx bx-user-plus'></i> Staff</a>
        </div>
        <div class="main">
            <div class="topbar">
                <h3>Maintenance / Maintenance List</h3>
                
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
                
                <form method="get" action="ListMaintenanceRequestAdmin.jsp" class="search-box">
                    <input type="text" name="search" placeholder="Search Maintenance Description, Type or Status..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>" />
                    <button type="submit" class="add-btn" style="margin-left:10px;"><strong>Search</strong></button>
                </form>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>NAME</th>
                            <th>BLOCK</th>
                            <th>ROOM</th>
                            <th>TYPE</th>
                            <th>DESCRIPTION</th>
                            <th>DATE</th>
                            <th>TIME</th>
                            <th>STATUS</th>
                            <th>STUDENT ID</th>
                            <th>STAFF ID</th>
                            <th>ACTION</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        try {
                            String driver = "com.mysql.jdbc.Driver";
                            String dbCon = System.getenv("HOSTEL_DB_URL");
                            Class.forName(driver);
                            String usr = System.getenv("HOSTEL_DB_USER"), pass = System.getenv("HOSTEL_DB_PASSWORD");
                            Connection conn = DriverManager.getConnection(dbCon, usr, pass);

                            Statement stmt = conn.createStatement();

                            String search = request.getParameter("search");

                            String query = "SELECT * FROM Maintenance";

                            if (search != null && !search.trim().isEmpty()) {
                                query += " WHERE maint_desc LIKE '%" + search + "%' OR maint_status LIKE '%" + search +  "%' OR maint_type LIKE '%" + search + "%' ";
                            }
                            ResultSet rs = stmt.executeQuery(query);

                            int count = 0;
                            int currentPage = request.getParameter("page") != null ? Integer.parseInt(request.getParameter("page")) : 1;
                            int offset = (currentPage - 1) * 5;

                            rs.last();

                            int total = rs.getRow();
                            rs.beforeFirst();

                            while (rs.next() && count < offset + 5) {
                                if (count >= offset) {
                    %>
                        <tr>
                            <td><%= rs.getInt("maint_id")%></td>
                            <td><%= rs.getString("maint_name")%></td>
                            <td><%= rs.getString("maint_block")%></td>
                            <td><%= rs.getString("maint_room")%></td>
                            <td><%= rs.getString("maint_type")%></td>
                            <td><%= rs.getString("maint_desc")%></td>
                            <td><%= rs.getString("maint_date")%></td>
                            <td><%= rs.getString("maint_time")%></td>
                            <% if ( rs.getString("MAINT_STATUS").equalsIgnoreCase("Complete") ) { %>
                            <td style="color: green;"><strong><%= rs.getString("MAINT_STATUS")%></strong></td>
                            <% } else if ( rs.getString("MAINT_STATUS").equalsIgnoreCase("Pending") ) { %>
                                <td style="color: orange;"><strong><%= rs.getString("MAINT_STATUS")%></strong></td>
                            <% } else if ( rs.getString("MAINT_STATUS").equalsIgnoreCase("In Progress") ) { %>
                                <td style="color: #EFBF04;"><strong><%= rs.getString("MAINT_STATUS")%></strong></td>
                            <% } else { %>
                                <td style="color: red;"><strong><%= rs.getString("MAINT_STATUS")%></strong></td>
                            <% } %>
                            <td><%= rs.getString("student_id")%></td>
                            <td><%= rs.getString("staff_id")%></td>
                            <td>
                                <form action="EditFormMaintenanceAdmin.jsp" method="get">
                                    <input type="hidden" name="id" value="<%= rs.getInt("maint_id")%>">
                                    <button type="submit" class="edit-btn"><strong>Edit</strong></button>
                                </form>
                            </td>
                        </tr>
                    </tbody>
                    <%
                            }
                            count++;
                        }
                        int totalPages = (int) Math.ceil(total / 5.0);
                        rs.close(); stmt.close(); conn.close();
                %>
                </table>
                <div style="text-align: center; margin-top: 20px;">
                    <% for (int i = 1; i <= totalPages; i++) { 
                        String btnColor = (currentPage == i) ? "#5e0d6c" : "#211D70";
                    %>
                        <a href="ListMaintenanceRequestAdmin.jsp?page=<%= i %><%= (search != null ? "&search=" + search : "") %>">
                            <button class="view-btn" style="margin: 2px; background-color: <%= btnColor %>;">
                                <%= i %>
                            </button>
                        </a>
                    <% } %>
                </div>
                <%
                    } catch (Exception e) {
                        out.println("<p style='color: white;'>" + e.getMessage() + "</p>");
                    }
                %>
            </div>
        </div>
    </body>
</html>
