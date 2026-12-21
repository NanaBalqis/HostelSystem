<%-- 
    Document   : editProfileStaff
    Created on : May 24, 2025, 8:30:27 AM
    Author     : ArashyZ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.hostel.model.Staff"%>
<!DOCTYPE html>
<%
    Staff s = (Staff)session.getAttribute("staffInfo");
    if(s == null) {
        out.println("No staff information found. Please log in again");
        return;
    }
%>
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
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Profile Staff - Kerawang System</title>
    </head>
    <body>
        <div class="sidebar">
            <div class="logo">
                <img src="assets/images/logo.png" alt="UiTM Logo">
                <h2>KerawangSystem</h2>
            </div>
            <a href="staffDashboard.jsp"><i class='bx bx-home'></i> Dashboard</a>
            <!--<a href="#"><i class='bx bx-edit'></i>Application</a>-->
            <a href="ListApplicationRequestStaff.do"><i class='bx bx-envelope'></i> Application Request</a>
            <a href="ManageActivity.do"><i class='bx bx-calendar-event'></i> Activity</a>
            <a href="MeritList.do"><i class='bx bx-clipboard'></i> Register Merit</a>
            <a href="ListAnnouncementStaff.jsp"><i class='bx bx-info-circle'></i> Announcement</a>
            <a href="ListMaintenanceRequestStaff.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
        </div>
        <div class="main">
            <div class="topbar">
                <h3>Staff / Edit Profile Staff</h3>
                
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
                            <small>Staff</small>
                        </div>
                    </a>
                    <ul class="dropdown-menu" id="dropdownMenu">
                        <a class="dropdown-item" href="editProfileStaff.jsp">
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
                <form method="POST" action="updateStaff.do"  class="form-grid">
                    <input type="hidden" name="userID" value="<%= s.getUserID() %>" >
                    
                    <div class="form-group">
                        <label>Username</label>
                        <input type="text" name="username" value="<%= s.getUsername() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Password</label>
                        <input type="password" name="password" value="<%= s.getPassword() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Staff ID</label>
                        <input type="text" name="staffID" value="<%= s.getStaffID() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Name</label>
                        <input type="text" name="name" value="<%= s.getName() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Gender</label>
                        <input type="text" name="gender" value="<%= s.getGender() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Birth Date</label>
                        <input type="date" name="birthDate" value="<%= s.getBirthDate() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Hire Date</label>
                        <input type="date" name="birthDate" value="<%= s.getHireDate() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Salary</label>
                        <input type="text" name="salary" value="<%= String.format("%.2f", s.getSalary()) %>" required>
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="email" value="<%= s.getEmail() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Phone Number</label>
                        <input type="text" name="phoneNum" value="<%= s.getPhoneNum() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Address</label>
                        <input type="text" name="address" value="<%= s.getAddress() %>" required>
                    </div>
                    <div class="form-group">
                        <label>IC No.</label>
                        <input type="text" name="ic" value="<%= s.getIC() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Job</label>
                        <input type="text" name="job" value="<%= s.getJob() %>" required>
                    </div>
                    
                    <div class="btn-submit">
                        <button type="submit" class="update-btn"><strong>Update</strong></button>
                        <button type="reset" class="reset-btn"><strong>Reset</strong></button>
                    </div>
                    
                </form>
            </div>
        </div>
    </body>
</html>
