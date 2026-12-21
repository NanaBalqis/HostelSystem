<%-- 
    Document   : ListApplicationRequestStaff
    Created on : Jun 14, 2025, 3:12:48 PM
    Author     : AMIRUL
--%>


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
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
    int currentPage = request.getAttribute("currentPage") != null
        ? (Integer) request.getAttribute("currentPage") : 1;
    int totalPages = request.getAttribute("totalPages") != null
        ? (Integer) request.getAttribute("totalPages") : 1;
    String currentSearch = request.getParameter("search") != null
        ? request.getParameter("search") : "";
%>

<!DOCTYPE html>
<html>
<head>
    <title>Application Request - Kerawang System</title>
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
        }
        .card {
            background: white;
            border-radius: 10px;
            padding: 20px;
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
        .approve-btn {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 12px;
        }
        .reject-btn {
            background-color: #FF0000;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 12px;
        }
        .view-btn {
            float: right;
            background-color: #5e0d6c; 
            color: white; 
            border: none; 
            padding: 6px 12px; 
            border-radius: 5px; 
            cursor: pointer; 
            font-size: 12px;
            margin-bottom: 10px;
            margin-left: 10px;
        }
        .add-btn {
            float: right;
            background-color: #4CAF50; 
            color: white; 
            border: none; 
            padding: 6px 12px; 
            border-radius: 5px; 
            cursor: pointer; 
            font-size: 12px;
            margin-bottom: 10px;
            margin-left: 10px;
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
        .search-box input[type="text"] { 
            width: 98%; 
            padding: 10px; 
            border-radius: 6px; 
            border: 1px solid #ccc; 
            font-size: 13px; 
            margin-bottom: 15px; 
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
        .view-btn-page {
            background-color: #211D70;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 12px;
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
    <a href="ListApplicationRequestAdmin.do" class="active" ><i class='bx bx-envelope'></i>Application</a>
    <a href="ManageActivityAdmin.do"><i class='bx bx-calendar-event'></i> Activity</a>
    <a href="MeritListAdmin.do"><i class='bx bx-clipboard'></i> Register Merit</a>
    <a href="ListAnnouncementAdmin.jsp"><i class='bx bx-info-circle'></i> Announcement</a>
    <a href="ListBlockAdmin.jsp"><i class='bx bx-building-house'></i> Block</a>
    <a href="ListHostelAdmin.jsp"><i class='bx bx-building-house'></i> Hostel</a>
    <a href="ListMaintenanceRequestAdmin.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
    <a href="ListStudentAdmin.jsp" ><i class='bx bx-user-plus'></i> Student</a>
    <a href="ListStaffAdmin.jsp"><i class='bx bx-user-plus'></i> Staff</a>
</div>

<div class="main">
    <div class="topbar">
        <h3>Application Request List</h3>
        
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

    <c:if test="${not empty errorMsgs}">
        <div style="background-color: #f8d7da; color: #721c24; padding: 12px; border-radius: 8px; margin-bottom: 15px;">
            ${errorMsgs}
        </div>
    </c:if>

    <c:if test="${not empty param.success}">
        <div style="background-color: #d4edda; color: #155724; padding: 12px; border-radius: 8px; margin-bottom: 15px;">
            ${param.success}
        </div>
    </c:if>

    <c:if test="${not empty param.error}">
        <div style="background-color: #f8d7da; color: #721c24; padding: 12px; border-radius: 8px; margin-bottom: 15px;">
            ${param.error}
        </div>
    </c:if>

    <div class="card">
        <div class="search-box">
            <form method="get" action="ListApplicationRequestAdmin.do">
                <input type="text" name="search" placeholder="Search student ID or status..." value="${param.search}" />
            </form>
        </div>
        <form action="ApproveAllApplicationAdmin.do" method="post">
            <c:forEach var="application" items="${applications}">
                <input type="hidden" name="application_id" value="${application.applicationId}" />
                <input type="hidden" name="student_id" value="${application.studentID}" />
            </c:forEach>
            <button type="submit" class="approve-btn" style="margin-bottom: 15px;"><strong>Approve All</strong></button>
        </form>
        <button class="view-btn" onclick="location.href='ListApplicationAdmin.jsp'"><strong>View All Application</strong></button>
        <button class="view-btn" onclick="location.href='ListResidentAdmin.jsp'"><strong>View Resident</strong></button>
        <button class="add-btn" onclick="location.href='AddApplicationAdmin.jsp'"><strong>Add New Application</strong></button>
        
        <table>
            <thead>
                <tr>
                    <th>Application ID</th>
                    <th>Submit Date</th>
                    <th>Semester</th>
                    <th>Merit Score</th>
                    <th>Status</th>
                    <th>Student ID</th>
                    <th>Staff ID</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="application" items="${applications}">
                    <tr>
                        <td>${application.applicationId}</td>
                        <td>${application.submitDate}</td>
                        <td>${application.semester}</td>
                        <td>${application.totalMerit}</td>
                        <td>
                            <c:choose>
                                <c:when test="${fn:toLowerCase(application.applicationStatus) == 'assign'}">
                                    <span style="color: green;">${application.applicationStatus}</span>
                                </c:when>
                                <c:when test="${fn:toLowerCase(application.applicationStatus) == 'rejected'}">
                                    <span style="color: red;">${application.applicationStatus}</span>
                                </c:when>
                                <c:when test="${fn:toLowerCase(application.applicationStatus) == 'appeal'}">
                                    <span style="color: #EFBF04;">${application.applicationStatus}</span>
                                </c:when>
                                <c:otherwise>
                                    <span style="color: orange;">${application.applicationStatus}</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>${application.studentID}</td>
                        <td>${application.staffID}</td>
                        <td>
                            <form action="ApproveApplicationAdmin.do" method="post" style="display:inline">
                                <input type="hidden" name="application_id" value="${application.applicationId}" />
                                <input type="hidden" name="student_id" value="${application.studentID}" />
                                <button type="submit" class="approve-btn"><strong>Approve</strong></button>
                            </form>
                            <form action="RejectApplicationAdmin.do" method="post" style="display:inline">
                                <input type="hidden" name="application_id" value="${application.applicationId}" />
                                <button type="submit" class="reject-btn"><strong>Reject</strong></button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <div style="text-align: center; margin-top: 20px;">
        <%
            for (int i = 1; i <= totalPages; i++) {
                String btnColor = (currentPage == i) ? "#5e0d6c" : "#211D70";
        %>
            <a href="ListApplicationRequestAdmin.do?page=<%= i %><%= currentSearch.isEmpty() ? "" : "&search=" + java.net.URLEncoder.encode(currentSearch, "UTF-8") %>">
                <button class="view-btn-page" style="margin: 2px; background-color: <%= btnColor %>;">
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
