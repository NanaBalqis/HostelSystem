<%-- 
    Document   : EditFormMaintenanceAdmin
    Created on : Jun 20, 2025, 10:35:45 PM
    Author     : AMIRUL
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hostel.model.Maintenance"%>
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
<%
    int id = Integer.parseInt(request.getParameter("id"));
    String name = "";
    String block = "";
    String room = "";
    String type = "";
    String desc = "";
    String date = "";
    String time = "";
    String status = "";
    String student_id = "";
    String staff_id = "";
%>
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
    
    
    String sql = "SELECT * From Maintenance Where Maint_id = ? ";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setInt(1, id);
    // Use the statement to Select the User attributes
    // FROM the User Table
    ResultSet rs = pstmt.executeQuery();
    if(rs.next()){
        name = rs.getString("maint_name");
        block = rs.getString("maint_block");;
        room = rs.getString("maint_room");;
        type = rs.getString("maint_type");;
        desc = rs.getString("maint_desc");;
        date = rs.getString("maint_date");;
        time = rs.getString("maint_time");;
        status = rs.getString("maint_status");;
        student_id = rs.getString("student_id");;
        staff_id = rs.getString("Staff_id");;
    }
    Maintenance m = new Maintenance(id,name, block, room, type, desc, date, time, status, student_id, staff_id);
%>
<html>
<head>
    <title>Edit Maintenance Request</title>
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
                padding: 15px;
                font-size: 12px;
                overflow-y: auto;
                flex-grow: 1;
            }

            .form-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 10px;
            }

            .form-group {
                display: flex;
                flex-direction: column;
                font-size: 14px;
            }

            .form-group label {
                margin-bottom: 3px;
            }

            .form-group input {
                padding: 10px 14px;
                border: 1px solid #ccc;
                border-radius: 6px;
                background: #D3D3D3;
            }
            
            .form-group textarea {
                padding: 10px 14px;
                border: 1px solid #ccc;
                border-radius: 6px;
                background: #D3D3D3;
            }
            
            .form-group select {
                padding: 10px 14px;
                border: 1px solid #ccc;
                border-radius: 6px;
                background: #D3D3D3;
            }

            .btn-submit {
                grid-column: span 2;
                display: flex;
                justify-content: center;
                gap: 10px;
                margin-top: 10px;
            }

            .btn-submit button {
                padding: 6px 12px;
                font-size: 14px;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                width: 90px;
            }

            .update-btn { background-color: #4CAF50; color: white; }
            .reset-btn { background-color: #FF4D4D; color: white; }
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
        <h3>Maintenance / Edit Maintenance Request</h3>
        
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

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="error"><%= request.getAttribute("errorMessage") %></div>
        <% } %>

        <form method="post" action="editMaintenanceAdmin.do" class="form-grid">
            <div class="form-group">
                <label>ID:</label>
                <input type="text" name="id" value="<%= m.getId() %>" readonly>
            </div>
            
            <div class="form-group">
                <label>Name:</label>
                <input type="text" name="name" value="<%= m.getName() %>" required>
            </div>

            <div class="form-group">
                <label>Block:</label>
                <input type="text" name="block"  value="<%= m.getBlock() %>" required>
            </div>

            <div class="form-group">
                <label>Room:</label>
                <input type="text" name="room"  value="<%= m.getRoom() %>" required>
            </div>

            <div class="form-group">
                <label>Type:</label>
                <select name="type" required>
                    <option value="" <%= ("".equals(m.getType())) ? "selected" : "" %>>--Select--</option>
                    <option value="Plumbing" <%= ("Plumbing".equals(m.getType())) ? "selected" : "" %>>Plumbing</option>
                    <option value="Electrical" <%= ("Electrical".equals(m.getType())) ? "selected" : "" %>>Electrical</option>
                    <option value="Furniture" <%= ("Furniture".equals(m.getType())) ? "selected" : "" %>>Furniture</option>
                    <option value="Others" <%= ("Others".equals(m.getType())) ? "selected" : "" %>>Others</option>
                </select>
            </div>

            <div class="form-group" style="grid-column: span 2;">
                <label>Description:</label>
                <textarea name="desc" rows="3" required><%= m.getDesc() %></textarea>
            </div>

            <div class="form-group">
                <label>Date:</label>
                <input type="date" name="date"  value="<%= m.getDate()%>" required>
            </div>

            <div class="form-group">
                <label>Time:</label>
                <input type="time" name="time"  value="<%= m.getTime()%>" required>
            </div>
            
            <div class="form-group">
                <label>Status:</label>
                <select name="status">
                    <option value="" <%= ("".equals(m.getType())) ? "selected" : "" %>>--Select--</option>
                    <option value="Pending" <%= ("Pending".equals(m.getType())) ? "selected" : "" %>>Pending</option>
                    <option value="In Progress" <%= ("In Progress".equals(m.getType())) ? "selected" : "" %>>In Progress</option>
                    <option value="Rejected" <%= ("Rejected".equals(m.getType())) ? "selected" : "" %>>Rejected</option>
                    <option value="Complete" <%= ("Complete".equals(m.getType())) ? "selected" : "" %>>Complete</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Student ID:</label>
                <input type="text" name="studentID" value="<%= m.getResidentId()%>" required>
            </div>
            
            <div class="form-group">
                <label>Staff ID:</label>
                <input type="text" name="staffID" value="<%= m.getStaffId()%>" readonly>
            </div>
                
            <div class="btn-submit">
                <button type="submit" class="update-btn"><strong>Submit</strong></button>
                <button type="reset" class="reset-btn"><strong>Reset</strong></button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
<%
    // Close the ResultSet
    rs.close();
    // Close the Statement
    pstmt.close();
    // Close the Connection
    conn.close();
    } catch (SQLException sqle) {
        out.println(sqle.getMessage());
    } catch (Exception e) {
        out.println(e.getMessage());
    }
%>