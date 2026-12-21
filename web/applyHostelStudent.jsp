<%-- 
    Document   : applyHostelStudent
    Created on : Jun 13, 2025, 12:58:54 AM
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
    <title>Hostel Application</title>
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
    <a href="LoadStudentApplicatioForm.do" class="active"><i class='bx bx-folder-plus'></i> Application</a>
    <a href="CheckApplication.do"><i class='bx bx-user-check'></i> Check Application</a>
    <a href="FeePaymentStudent.jsp"><i class='bx bx-dollar-circle'></i> Fee Payment</a>
    <a href="ListMaintenanceStudent.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
</div>

<div class="main">
    <div class="topbar">
        <h3>Forms / Application</h3>
        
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
    <c:if test="${not empty errorMsgs}">
        <div style="color: red; background: #ffe6e6; padding: 10px; border-radius: 6px; margin-bottom: 10px;">
            ${errorMsgs}
        </div>
    </c:if>

    <c:if test="${not empty successMsg}">
        <div style="color: green; background: #e6ffe6; padding: 10px; border-radius: 6px; margin-bottom: 10px;">
            ${successMsg}
        </div>
    </c:if>

    <h4>Hostel Application</h4>

    <c:if test="${applicationClosed}">
        <div style="color: red; background: #ffe6e6; padding: 15px; border-radius: 6px; margin-bottom: 20px; text-align: center;">
            <i class='bx bx-error-circle' style="font-size: 24px; vertical-align: middle;"></i>
            <span style="vertical-align: middle;">${deadlineMessage}</span>
        </div>
    </c:if>

    <c:if test="${not empty student && !applicationClosed}">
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
        </table>

        <div class="btn-apply">
            <c:choose>
                <c:when test="${alreadyApplied}">
                    <button class="btn-apply" style="background: gray; cursor: not-allowed;" disabled>
                        You already applied for hostel
                    </button>
                </c:when>
                <c:otherwise>
                    <form action="SubmitStudentApplication.do" method="post">
                        <input type="hidden" name="studentID" value="${student.studentId}">
                        <input type="hidden" name="semester" value="${student.part}">
                        <button type="submit"><strong>Apply</strong></button>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>
    </c:if>

    <c:if test="${empty student && !applicationClosed}">
        <p style="color: red;">Student information could not be loaded.</p>
    </c:if>
</div>
</div>

</body>
</html>
