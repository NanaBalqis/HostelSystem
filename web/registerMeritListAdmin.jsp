<%-- 
    Document   : registerMeritListAdmin
    Created on : Jun 14, 2025, 2:26:18 AM
    Author     : aiynaa
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page import="com.hostel.model.Admin" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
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
        .register-btn { 
            background-color: #4CAF50; 
            color: white; 
            border: none; 
            padding: 6px 12px; 
            border-radius: 5px; 
            cursor: pointer; 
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
        .action-buttons button {
            padding: 6px 10px;
            margin-right: 5px;
            font-size: 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        main-content .search-pagination-wrapper {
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
        .view-btn {
            background-color: #211D70;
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
        <h3>Find / Register Merit</h3>
        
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

    <c:if test="${not empty errorMsgs}">
        <div style="background-color: #f8d7da; color: #721c24; padding: 12px; border-radius: 8px; margin-bottom: 15px;">
            <ul style="margin: 0; padding-left: 20px;">
                <c:forEach var="message" items="${errorMsgs}">
                    <li>${message}</li>
                </c:forEach>
            </ul>
        </div>
        <c:remove var="successMsg" scope="session" />
    </c:if>
    <div class="card">
        <div class="search-box">
            <form method="get" action="MeritListAdmin.do">
                <input type="text" name="search" placeholder="Search Student..." value="${param.search}" />
            </form>
        </div>

        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Student ID</th>
                    <th>Total Merit</th>
                    <th>Action</th>
                </tr>
            </thead>
            <%
                List<com.hostel.model.Student> students = (List<com.hostel.model.Student>) request.getAttribute("studentList");
                int currentPage = request.getParameter("page") != null ? Integer.parseInt(request.getParameter("page")) : 1;
                int recordsPerPage = 5;
                int start = (currentPage - 1) * recordsPerPage;
                int end = Math.min(start + recordsPerPage, students.size());
                int totalPages = (int) Math.ceil((double) students.size() / recordsPerPage);
                Map<String, Integer> meritMap = (Map<String, Integer>) request.getAttribute("meritMap");
            %>
            <tbody>
            <%
                for (int i = start; i < end; i++) {
                    com.hostel.model.Student student = students.get(i);
                    int rowNo = i + 1;
            %>
                <tr>
                    <td><%= rowNo %></td>
                    <td><%= student.getName() %></td>
                    <td><%= student.getStudentId() %></td>
                    <td><%= meritMap.getOrDefault(student.getStudentId(), 0) %></td>
                    <td class="action-buttons">
                        <form action="ListMeritStudentAdmin.jsp" method="get" style="display: inline;">
                            <input type="hidden" name="id" value="<%= student.getStudentId() %>">
                            <input type="hidden" name="student_name" value="<%= student.getName() %>">
                            <button type="submit" class="view-btn"><strong>View</strong></button>
                        </form>
                        <form action="RegisterMeritAdmin.do" method="get" style="display: inline;">
                            <input type="hidden" name="student_id" value="<%= student.getStudentId() %>" />
                            <input type="hidden" name="student_name" value="<%= student.getName() %>" />
                            <input type="hidden" name="student_email" value="<%= student.getEmail() %>" />
                            <button type="submit" class="register-btn"><strong>Register Merit</strong></button>
                        </form>
                    </td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
        <div style="text-align: center; margin-top: 20px;">
        <%
            String currentSearch = request.getParameter("search") != null ? request.getParameter("search") : "";
            for (int i = 1; i <= totalPages; i++) {
                String btnColor = (currentPage == i) ? "#5e0d6c" : "#211D70";
        %>
            <a href="MeritListAdmin.do?page=<%= i %><%= currentSearch.isEmpty() ? "" : "&search=" + java.net.URLEncoder.encode(currentSearch, "UTF-8") %>">
                <button class="view-btn" style="margin: 2px; background-color: <%= btnColor %>;">
                    <%= i %>
                </button>
            </a>
        <%
            }
        %>
        </div>
    </div>
</div>
</body>
</html>