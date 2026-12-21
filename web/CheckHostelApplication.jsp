<%-- 
    Document   : CheckHostelApplication
    Created on : Jun 18, 2025, 12:22:44 PM
    Author     : aiynaa
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
    <title>Check Application</title>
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
        .alert {
            margin-top: 15px;
            padding: 10px;
            border-radius: 8px;
            font-size: 13px;
            text-align: center;
        }
        .success {
            background-color: #d4edda;
            color: #155724;
        }
        .error {
            background-color: #f8d7da;
            color: #721c24;
        }
        .appeal-btn {
            background-color: #ff8800;
            color: white;
            border: none;
            margin: 10px;
            padding: 6px 12px;
            border-radius: 5px;
            cursor: pointer;
        }
        
        .view-btn {
            background-color: #211D70;
            color: white;
            border: none;
            margin: 10px;
            padding: 6px 12px;
            border-radius: 5px;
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
    <a href="CheckApplication.do" class="active"><i class='bx bx-user-check'></i> Check Application</a>
    <a href="FeePaymentStudent.jsp"><i class='bx bx-dollar-circle'></i> Fee Payment</a>
    <a href="ListMaintenanceStudent.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
</div>

<div class="main">
    <div class="topbar">
        <h3>Check / Check Application</h3>
        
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
        <h4>Hostel Application Result</h4>

        <c:if test="${not empty student}">
            <table>
                <tr>
                    <td><strong>NAME</strong></td><td>: ${student.name}</td>
                    <td><strong>STUDENT EMAIL</strong></td><td>: ${student.email}</td>
                </tr>
                <tr>
                    <td><strong>STUDENT ID</strong></td><td>: ${student.studentId}</td>
                    <td><strong>SEMESTER</strong></td><td>: ${student.part}</td>
                </tr>
                <tr>
                    <td><strong>ADDRESS</strong></td><td colspan="3">: ${student.address}</td>
                </tr>
                <tr>
                    <td><strong>FACULTY</strong></td><td>: Faculty of Computer, Mathematic and Informatic</td>
                    <td><strong>COURSE</strong></td><td>: Bachelor of Computer Science Hons.</td>
                </tr>
                <tr>
                    <td><strong>COURSE CODE</strong></td><td>: ${student.course}</td>
                    <td><strong>CAMPUS</strong></td><td>: UiTM Kuala Terengganu (Chendering)</td>
                </tr>
                <c:if test="${hostelInfo.status == 'Assign'}">
                    <tr>
                        <td><strong>COLLEGE</strong></td><td>: Kerawang (${hostelInfo.college})</td>
                        <td><strong>ROOM</strong></td><td>: ${hostelInfo.hostelId}</td>
                    </tr>
                </c:if>
            </table>

            <c:choose>
                <c:when test="${hostelInfo.status == 'Assign'}">
                    <div class="alert success">Your Application for Hostel is Successful!</div>
                    <div style="text-align: center; margin-top: 10px;">
                        <c:if test="${not empty hostelInfo.roomImage}">
                            <a href="${hostelInfo.roomImage}" target="_blank">
                                <button class="view-btn"><strong>View Room Location</strong></button>
                            </a>
                        </c:if>
                    </div>
                </c:when>
                <c:when test="${hostelInfo.status == 'Rejected'}">
                    <div class="alert error">Your Application for Hostel was Rejected.</div>
                    <form action="AppealApplication.do" method="post" style="text-align:center;">
                        <input type="hidden" name="student_id" value="${student.studentId}" />
                        <button type="submit" class="appeal-btn"><strong>Submit Appeal</strong></button>
                    </form>
                </c:when>
                <c:otherwise>
                    <div class="alert">Your application is still being processed.</div>
                </c:otherwise>
            </c:choose>
        </c:if>
        <c:if test="${empty student}">
            <div class="alert error">Student information not found.</div>
        </c:if>
    </div>
</div>
</body>
</html>
