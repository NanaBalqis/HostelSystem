<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.hostel.model.Student" %>
<%@ page language="java" import="java.sql.*" %>
<%@ page import="com.hostel.model.Fee" %>
<%
    Student s = (Student)session.getAttribute("studentInfo");
%>
<%
    int id = 0;
    String status = "";
    String feeDate = "";
    float price = 0;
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
    String sql = "SELECT f.fee_id , f.fee_status , f.fee_date, f.price"
            + " FROM fee f "
            + " JOIN resident r "
            + " ON f.fee_id = r.fee_id "
            + " JOIN hostelapplication h "
            + " ON r.application_id = h.application_id "
            + " WHERE h.student_id = ? ";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, s.getStudentId());
    // Use the statement to Select the User attributes
    // FROM the User Table
    ResultSet rs = pstmt.executeQuery();
    if(rs.next()){
        id = rs.getInt("f.fee_id");
        status = rs.getString("f.fee_status");
        feeDate = rs.getString("f.fee_date");
        price = rs.getFloat("f.price");       
    }
    
    Fee f = new Fee (id, status, feeDate, "", "", price);
%>
<html>
<head>
    <title>FEE PAYMENT</title>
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
        .pay-now-btn {
            margin-top: 20px;
            text-align: center;
        }
        .pay-now-btn button {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }
        .pay-now-btn button:hover {
            background-color: #45a049;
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
        <h3>Fee Payment</h3>
        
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

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div style="color: red; padding: 10px; margin-bottom: 15px; background: #ffeeee;">
                <%= request.getAttribute("errorMessage") %>
            </div>
        <% } %>

        <form method="post" action="feePayment.do">
            <%
                if(f.getStatus().equalsIgnoreCase("Paid")) {
                    sql = "SELECT fee_method, pay_date FROM Fee WHERE fee_id = ?";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setInt(1, f.getId());
                    // Use the statement to Select the User attributes
                    // FROM the User Table
                    rs = pstmt.executeQuery();
                    if(rs.next()){
                        f.setMethod(rs.getString("fee_method"));
                        f.setPayDate(rs.getString("pay_date"));
                    }
                }
            %>
            
            <input type="hidden" name="studentId" value="<%= s.getStudentId() %>" readonly>

            <div class="form-group">
                <label>Fee ID</label>
                <input type="text" name="feeId" value="<%= f.getId() %>" readonly>
            </div>

            <%if(f.getStatus().equalsIgnoreCase("Paid")) { %>
            <div class="form-group">
                <label>Payment Method</label>
                <input type="text" name="paymentMethod" value ="<%= f.getMethod() %>" readonly>
            </div>
            <% } else { %>
            <div class="form-group">
                <label>Payment Method</label>
                <select name="paymentMethod" required>
                    <option value="">-- Select Method --</option>
                    <option value="VISA">VISA Card</option>
                    <option value="MASTER">Master Card</option>
                    <option value="ONLINE">Online Banking</option>
                </select>
            </div>
            <% } %>
            
            <div class="form-group">
                <label>Fee Date</label>
                <input type="text" name="feeDate" value ="<%= f.getFeeDate() %>" readonly>
            </div>

            <input type="hidden" name="payDate" accept="" value="<%= java.time.LocalDate.now() %>" required>

            <div class="form-group">
                <label>Amount (RM)</label>
                <input type="text" name="price" value="<%= String.format("%.2f", f.getPrice()) %>" readonly>
            </div>

            <div class="form-group">
                <label>Status</label>
                <input type="text" name="status" value="<%= status %>" readonly>
            </div>

            <%if(f.getStatus().equalsIgnoreCase("Paid")) { %>
            <div class="pay-now-btn">
                <button disabled><strong>Fee has been paid</strong></button>
            </div>
            <% } else { %>
            <div class="pay-now-btn">
                <button type="submit"><strong>Pay Now</strong></button>
            </div>
            <% } %>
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