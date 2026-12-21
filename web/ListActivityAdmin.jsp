<%-- 
    Document   : ListActivityAdmin
    Created on : Jun 14, 2025, 10:37:09 PM
    Author     : ArashyZ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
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
            .topbar { 
                background-color: white; 
                padding: 12px 20px; 
                border-radius: 10px; 
                margin-bottom: 20px; 
                color: #333; 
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
            .edit-btn { background-color: #ffc107; color: black; }
            .delete-btn { background-color: #ff4d4d; color: white; }
            .add-btn {
                float: right;
                background-color: #5e0d6c; 
                color: white; 
                border: none; 
                padding: 6px 12px; 
                border-radius: 5px; 
                cursor: pointer; 
                font-size: 12px;
                margin-bottom: 10px;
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
            .activity-table {
                width: 100%;
                border-collapse: collapse;
                font-size: 13px;
                margin-top: 15px;
            }
            .activity-table th, .activity-table td {
                border: 1px solid #ddd;
                padding: 10px;
                text-align: left;
            }
            .activity-table th {
                background-color: #f3e9fc;
                color: #5e0d6c;
            }
            .action-buttons button {
                padding: 6px 10px;
                margin-right: 5px;
                font-size: 12px;
                border: none;
                border-radius: 6px;
                cursor: pointer;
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
        </style>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Activity List - Kerawang System</title>
    </head>
    <body>
        <div class="sidebar">
            <div class="logo">
                <img src="assets/images/logo.png" alt="UiTM Logo">
                <h2>KerawangSystem</h2>
            </div>
            <a href="adminDashboard.jsp"><i class='bx bx-home'></i> Dashboard</a>
            <a href="ListApplicationRequestAdmin.do"><i class='bx bx-envelope'></i>Application</a>
            <a href="ManageActivityAdmin.do" class="active" ><i class='bx bx-calendar-event'></i> Activity</a>
            <a href="MeritListAdmin.do"><i class='bx bx-clipboard'></i> Register Merit</a>
            <a href="ListAnnouncementAdmin.jsp"><i class='bx bx-info-circle'></i> Announcement</a>
            <a href="ListBlockAdmin.jsp"><i class='bx bx-building-house'></i> Block</a>
            <a href="ListHostelAdmin.jsp"><i class='bx bx-building-house'></i> Hostel</a>
            <a href="ListMaintenanceRequestAdmin.jsp"><i class='bx bx-wrench'></i> Maintenance</a>
            <a href="ListStudentAdmin.jsp" ><i class='bx bx-user-plus'></i> Student</a>
            <a href="ListStaffAdmin.jsp"><i class='bx bx-user-plus'></i> Staff</a>
            <a href="editProfileAdmin.jsp" ><i class='bx bx-edit'></i> Edit Profile</a>
            <a href="<%= request.getContextPath() %>/logout.do" class="logout" style="color: red;"><i class='bx bx-log-out-circle'></i>Logout</a>
        </div>
        <div class="main">
            <div class="topbar">
                <h3>Activity / Activity List</h3>
            </div>
            <div class="card">
                <button class="add-btn" onclick="location.href='addActivity.jsp'">
                    Add New Activity
                </button>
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
                    Statement stmt = conn.createStatement();
                    // Use the statement to Select the User attributes
                    // FROM the User Table
                    ResultSet rs = stmt.executeQuery(
                    "SELECT * FROM ACTIVITY");
                %>
                <table>
                    <tr>
                        <th>ACTIVITY ID</th>
                        <th>ACTIVITY NAME</th>
                        <th>ACTIVITY DESCRIPTION</th>
                        <th>ACTIVITY TYPE</th>
                        <th>ACTIVITY DATE</th>
                        <th>ACTIVITY VENUE</th>
                        <th>ORGANISER</th>
                        <th>MERIT SCORE</th>
                    </tr>
                    <%
                    // Iterate over the ResultSet
                    while (rs.next()) { %>
                        <tr>
                            <td><%= rs.getInt("ACTIVITY_ID")%></td>
                            <td><%= rs.getString("ACTIVITY_NAME")%></td>
                            <td><%= rs.getString("ACTIVITY_DESC")%></td>
                            <td><%= rs.getString("ACTIVITY_TYPE")%></td>
                            <td><%= rs.getString("ACTIVITY_DATE")%></td>
                            <td><%= rs.getString("ACTIVITY_VENUE")%></td>
                            <td><%= rs.getString("ORGANISER")%></td>
                            <td><%= rs.getFloat("MERIT_SCORE")%></td>
                        </tr>
                    <% } %>
                </table>
                <%
                    // Close the ResultSet
                    rs.close();
                    // Close the Statement
                    stmt.close();
                    // Close the Connection
                    conn.close();
                    } catch (SQLException sqle) {
                        out.println(sqle.getMessage());
                    } catch (Exception e) {
                        out.println(e.getMessage());
                    }
                %>
            </div>
        </div>
    </body>
</html>
