<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hostel.model.Maintenance"%>
<%@page import="com.hostel.model.Student"%>
<%
    Student s = (Student)session.getAttribute("studentInfo");
    if(s == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<%
    Maintenance m = (Maintenance) session.getAttribute("maintenanceInfo");
    int requestId = (session.getAttribute("requestId") != null) ? (Integer) session.getAttribute("requestId") : -1;
%>
<head>
    <title>Submit Maintenance Request</title>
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
            padding: 10px;
            font-size: 13px;
        }
        
        .card h1 {
            color: #008000;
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
    <a href="StudentDashboard.do"><i class='bx bx-home'></i> Dashboard</a>
    <a href="LoadStudentApplicatioForm.do"><i class='bx bx-folder-plus'></i> Application</a>
    <a href="CheckApplication.do"><i class='bx bx-user-check'></i> Check Application</a>
    <a href="FeePaymentStudent.jsp"><i class='bx bx-dollar-circle'></i> Fee Payment</a>
    <a href="ListMaintenanceStudent.jsp" class="active"><i class='bx bx-wrench'></i> Maintenance</a>
</div>

<div class="main">
    <div class="topbar">
        <h3>Maintenance / Submit Maintenance Request Success Page</h3>
        
        <div class="dropdown" id="userDropdown">
            <a href="#" class="dropdown-toggle" id="dropdownToggle" style="display: flex; align-items: center; gap: 10px; text-decoration: none;">
                <div class="avatar avatar-online">
                    <img src="assets/images/default_profile.png" alt="Profile" style="width: 40px; height: 40px; border-radius: 50%;" />
                </div>
                <div class="user-info">
                    <% 
                        if (s.getName().length() > 15) { 
                            String user = s.getName().substring(0,15);
                    %>
                    <span><%= user %>...</span>
                    <% } else {%>
                    <span><%= s.getName() %></span>
                    <% }%>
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
        <h4>Submit Maintenance Request Successful</h4>

        <h1>✓ Maintenance Request Submitted</h1>
        <p>Your maintenance request has been successfully submitted.</p>
        <p>Request ID: <%= requestId %></p>
        <p>Status: Pending</p>
        <p>Our team will contact you soon regarding your request.</p>
        
        <table class="payment-details">
            <tr>
                <td><strong>NAME</strong></td><td>: <%= m.getName() %> </td>
                <td><strong>BLOCK</strong></td><td>: <%= m.getBlock() %> </td>
            </tr>
            <tr>
                <td><strong>ROOM</strong></td><td>: <%= m.getRoom() %> </td>
                <td><strong>TYPE</strong></td><td>: <%= m.getType() %> </td>
            </tr>
            <tr>
                <td><strong>DESCRIPTION</strong></td><td>: <%= m.getDesc() %> </td>
                <td><strong>DATE</strong></td><td>: <%= m.getDate() %> </td>
            </tr>
            <tr>
                <td><strong>TIME</strong></td><td>: <%= m.getTime() %> </td>
                <td><strong>STATUS</strong></td><td>: <%= m.getStatus() %> </td>
            </tr>
            <tr>
                <td><strong>STUDENT ID </strong></td><td>: <%= m.getResidentId() %> </td>
                <%
                    com.hostel.model.Staff staff = (com.hostel.model.Staff) session.getAttribute("assignedStaff");
                %>
                <td><strong>STAFF NAME </strong></td><td>: <%= staff != null ? staff.getName() : "Not assigned" %> </td>
            </tr>
        </table>
        
    </div>
</div>
</body>
</html>