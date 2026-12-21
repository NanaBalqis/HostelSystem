<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hostel.model.Fee" %>
<%@ page import="com.hostel.model.Student" %>
<html>
<%
    Fee f = (Fee) session.getAttribute("feeInfo");
    Student s = (Student) session.getAttribute("studentInfo");
%>
<head>
    <title>Fee Payment Success</title>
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
            padding: 5px;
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

        .form-group select {
            padding: 10px 14px;
            border: 1px solid #ccc;
            border-radius: 6px;
            background: #D3D3D3;
        }
        .success-header {
            color: #4CAF50;
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }
        .success-icon {
            font-size: 24px;
            margin-right: 10px;
        }
        .payment-details {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        .payment-details td {
            padding: 10px;
            border-bottom: 1px solid #eee;
        }
        .payment-details tr:last-child td {
            border-bottom: none;
        }
        .btn-dashboard {
            text-align: center;
            margin-top: 20px;
        }
        .btn-dashboard button {
            background-color: #5e0d6c;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .btn-dashboard button:hover {
            background-color: #4a0a57;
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
    <a href="FeePaymentStudent.jsp" class="active"><i class='bx bx-dollar-circle'></i> Fee Payment</a>
    <a href="ListMaintenanceStudent.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
</div>

<div class="main">
    <div class="topbar">
        <h3>Payment Confirmation</h3>
        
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
        <div class="success-header">
            <i class='bx bx-check-circle success-icon'></i>
            <h2>Fee Payment Successful</h2>
        </div>
        
        <table class="payment-details">
            <tr>
                <td><strong>Student ID</strong></td>
                <td><%= s.getStudentId() %></td>
            </tr>
            <tr>
                <td><strong>Fee ID</strong></td>
                <td><%= f.getId()  %></td>
            </tr>
            <tr>
                <td><strong>Payment Method</strong></td>
                <td><%= f.getMethod()  %></td>
            </tr>
            <tr>
                <td><strong>Payment Status</strong></td>
                <td><%= f.getStatus() %></td>
            </tr>
            <tr>
                <td><strong>Fee Date</strong></td>
                <td><%= f.getFeeDate()  %></td>
            </tr>
            <tr>
                <td><strong>Payment Date</strong></td>
                <td><%= f.getPayDate() %></td>
            </tr>
            <tr>
                <td><strong>Amount Paid</strong></td>
                <td>RM <%= String.format("%.2f", f.getPrice()) %></td>
            </tr>
        </table>
        
        <div class="btn-dashboard">
            <button onclick="window.location.href='studentDashboard.jsp'">Return to Dashboard</button>
        </div>
    </div>
</div>
</body>
</html>