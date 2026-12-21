<%-- 
    Document   : registerMeritFormAdmin
    Created on : Jun 14, 2025, 2:29:23 AM
    Author     : aiynaa
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
    <title>Register Merit - Kerawang System</title>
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
        .card {
            background: white;
            border-radius: 10px;
            padding: 20px;
        }
        .form-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 15px;
        }
        input[type="text"], input[type="number"], select {
            padding: 10px 14px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
            width: 100%;
            box-sizing: border-box;
        }
        input[readonly] {
            background-color: #f8f8f8;
        }
        .btn-submit {
            display: flex;
            justify-content: flex-end;
        }
        .btn-submit button {
            background-color: #5e0d6c;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }
        .message {
            margin-bottom: 15px;
            padding: 10px;
            border-radius: 6px;
        }
        .success { background-color: #e6ffe6; color: green; }
        .error { background-color: #ffe6e6; color: red; }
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
    <a href="MeritListAdmin.do" class="active" ><i class='bx bx-clipboard'></i> Register Merit</a>
    <a href="ListAnnouncementAdmin.jsp"><i class='bx bx-info-circle'></i> Announcement</a>
    <a href="ListBlockAdmin.jsp"><i class='bx bx-building-house'></i> Block</a>
    <a href="ListHostelAdmin.jsp"><i class='bx bx-building-house'></i> Hostel</a>
    <a href="ListMaintenanceRequestAdmin.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
    <a href="ListStudentAdmin.jsp"  ><i class='bx bx-user-plus'></i> Student</a>
    <a href="ListStaffAdmin.jsp"><i class='bx bx-user-plus'></i> Staff</a>
</div>
<div class="main">
    <div class="topbar">
        <h3>Forms / Register Merit</h3>
        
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
        <c:if test="${not empty errorMsgs}">
            <div class="message error">
                <ul>
                    <c:forEach var="msg" items="${errorMsgs}">
                        <li>${msg}</li>
                    </c:forEach>
                </ul>
            </div>
        </c:if>
        <form action="RegisterMeritAdmin.do" method="post" class="form-grid">
            <input type="text" name="studentName" value="${studentName}" readonly />
            <input type="text" name="studentId" value="${studentId}" readonly />
            <input type="text" name="studentEmail" value="${studentEmail}" readonly />
            <select id="activitySelect" name="activityId" required>
                <option value="">-- Choose activity --</option>
                <c:forEach var="activity" items="${activityList}">
                    <option value="${activity.id}" data-merit="${activity.merit_score}">${activity.name}</option>
                </c:forEach>
            </select>
            <input type="number" id="meritScore" name="merit_score" min="0" max="100" placeholder="Merit Score" required />
            <div class="btn-submit">
                <button type="submit"><strong>Register</strong></button>
            </div>
        </form>
    </div>
</div>
<script>
    document.getElementById("activitySelect").addEventListener("change", function () {
        const selected = this.options[this.selectedIndex];
        const score = selected.getAttribute("data-merit");
        document.getElementById("meritScore").value = score || "";
    });
</script>
</body>
</html>
