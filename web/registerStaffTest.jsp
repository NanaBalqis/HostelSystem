<%-- 
    Document   : registerStaffTest
    Created on : May 24, 2025, 6:45:01 PM
    Author     : ArashyZ
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register As Staff - Kerawang System</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: url('assets/images/hostel-bg.jpg') no-repeat center center fixed;
            background-size: cover;
        }

        .header {
            background-color: #5e0d6c;
            color: white;
            text-align: center;
            padding: 20px;
            font-size: 22px;
            border-radius: 0 0 100px 200px;
            font-weight: bold;
            position: relative;
        }

        .back-btn {
            position: absolute;
            left: 25px;
            top: 50%;
            transform: translateY(-50%);
            width: 30px;
            height: 30px;
            background-color: #211D70;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            border-radius: 50%;
            text-decoration: none;
        }

        .logo {
            text-align: center;
            padding: 15px 0;
        }

        .logo img {
            height: 70px;
        }

        .container {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 0 15px;
        }

        .card {
            background-color: #211D70;
            padding: 30px;
            border-radius: 20px;
            width: 600px;
            max-width: 95vw;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.5);
            position: relative;
            box-sizing: border-box;
        }

        .card .dec-1 {
            position: absolute;
            bottom: 72%;
            width: 250px;
            margin-left: -4%;
        }

        .card .dec-2 {
            position: absolute;
            bottom: 0;
            right: 0;
            width: 130px;
        }

        .card .dec-1,
        .card .dec-2 {
            pointer-events: none;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px 20px;
        }

        .form-grid input {
            width: 100%;
            padding: 12px 20px;
            border-radius: 25px;
            border: none;
            font-size: 12px;
            background-color: rgba(255, 255, 255, 0.15);
            color: white;
            box-sizing: border-box;
        }

        .form-grid input::placeholder {
            color: #eeeeee;
        }

        .card button {
            width: 120px;
            padding: 12px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: bold;
            border: none;
            background-color: white;
            color: #211D70;
            cursor: pointer;
            display: block;
            margin: 30px auto 0;
        }

        .footer {
            position: fixed;
            bottom: 0;
            width: 100%;
            height: 80px;
            background-color: #211D70;
            border-radius: 50px 50px 0 0;
        }

        .footer .dec-1 {
            opacity: 0.6;
            filter: sepia(1) hue-rotate(25deg) saturate(5) brightness(1.2);
            position: absolute;
            width: 250px;
            margin-left: 200px;
            transform: translateX(-50%);
        }
    </style>
</head>
<body>

<!-- Header -->
<div class="header">
    <a href="login.jsp" class="back-btn"><i class='bx bx-arrow-back'></i></a>
    Register As Staff
</div>

<!-- Logo -->
<div class="logo">
    <img src="assets/images/logo.png" alt="UiTM Logo">
</div>

<!-- Form Container -->
<div class="container">
    <div class="card">
        <img src="assets/images/contact-dec-01.png" class="dec-1" alt="Decoration">
        <img src="assets/images/contact-dec-02.png" class="dec-2" alt="Decoration">

        <form action="registerStaff.do" method="post">
            <div class="form-grid">
                <input type="text" name="username" placeholder="Enter username..." required>
                <input type="text" name="name" placeholder="Enter Name.." required>
                <input type="text" name="staffID" placeholder="Enter Staff ID.." required>
                <input type="email" name="email" placeholder="Enter Staff Email.." required>
                <input type="text" name="phoneNum" placeholder="Enter Phone Number.." required>
                <input type="password" name="password" placeholder="Enter Password.." required>
                <input type="password" name="conPass" placeholder="Enter Confirm Password.." required>
                <input type="date" name="birthDate" required>
                <input type="date" name="hireDate" required>
                <input type="text" name="address" placeholder="Enter Address" required>
                <input type="text" name="ic" placeholder="Enter IC" required>
                <input type="text" name="job" placeholder="Enter Job" required>
                <input type="number" name="salary" value="0" required>
            </div>
            <button type="submit">Register</button>
        </form>
    </div>
</div>

<!-- Footer -->
<div class="footer">
    <img src="assets/images/contact-dec-01.png" class="dec-1" alt="Decoration">
</div>

</body>
</html>
