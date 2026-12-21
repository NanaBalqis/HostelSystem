<%-- 
    Document   : EditFormStaffAdmin
    Created on : Jun 14, 2025, 10:36:58 AM
    Author     : ArashyZ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.hostel.model.Staff"%>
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
<%
    int userID = Integer.parseInt(request.getParameter("id"));
    String username = System.getenv("HOSTEL_DB_USER");
    String password = System.getenv("HOSTEL_DB_PASSWORD");
    String userType = "";
    String staffID = "";
    String name = "";
    String gender = "";
    String email = "";
    String phoneNum = "";
    String birthDate = "";
    String hireDate = "";
    String address = "";
    String ic = "";
    String job = "";
    float salary = 0;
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
    
    
    String sql = "SELECT u.user_id, u.username, u.password, u.user_type, s.staff_id, s.staff_name, s.staff_gender, s.staff_birthdate"
                + ", s.staff_hiredate, s.salary, s.staff_email, s.staff_phoneNum, s.staff_address, s.staff_ic, s.staff_job"
                + " FROM user u"
                + " JOIN staff s"
                + " ON u.user_id = s.user_id"
                + " WHERE u.user_id = ?";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setInt(1, userID);
    // Use the statement to Select the User attributes
    // FROM the User Table
    ResultSet rs = pstmt.executeQuery();
    if(rs.next()){
        userID = rs.getInt("u.user_id");
        username = rs.getString("u.username");
        password = rs.getString("u.password");
        userType = rs.getString("u.user_type");  
        staffID = rs.getString("s.staff_id");
        name = rs.getString("s.staff_name");
        gender = rs.getString("s.staff_gender");
        birthDate = rs.getString("s.staff_birthdate");
        hireDate = rs.getString("s.staff_hiredate");
        salary = rs.getFloat("s.salary");
        email = rs.getString("s.staff_email");
        phoneNum = rs.getString("s.staff_phoneNum");
        address = rs.getString("s.staff_address");
        ic = rs.getString("s.staff_ic");
        job = rs.getString("s.staff_job");
    }
    
    Staff s = new Staff(userID, username, password, userType, staffID, name, gender, birthDate, hireDate, email, phoneNum, address, ic, job, salary);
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
        <title>Student Edit Form - Kerawang System</title>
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
            <a href="ListMaintenanceRequestAdmin.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
            <a href="ListStudentAdmin.jsp" ><i class='bx bx-user-plus'></i> Student</a>
            <a href="ListStaffAdmin.jsp" class="active" ><i class='bx bx-user-plus'></i> Staff</a>
        </div>
        <div class="main">
            <div class="topbar">
                <h3>Staff / Edit Staff Info</h3>
                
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
                <form method="POST" action="editStaffFormAdmin.do" class="form-grid">
                    <input type="hidden" name="userID" value="<%= s.getUserID() %>">
                    <input type="hidden" name="username" value="<%= s.getUsername() %>">
                    <input type="hidden" name="password" value="<%= s.getPassword() %>">
                    <input type="hidden" name="userType" value="<%= s.getUserType() %>">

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
                        <input type="date" name="hireDate" value="<%= s.getHireDate() %>" required>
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
                        <td> <input type="text" name="address" value="<%= s.getAddress() %>" required>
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
