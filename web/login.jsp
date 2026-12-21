<%-- 
    Document   : login
    Created on : May 24, 2025, 2:03:51 AM
    Author     : aiynaa
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Kerawang System</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: url('assets/images/hostel-bg.png') no-repeat center center fixed;
            background-size: cover;
        }

        .header {
            background-color: #5e0d6c;
            color: white;
            text-align: center;
            padding: 25px;
            font-size: 28px;
            border-radius: 0 0 200px 200px;
            font-weight: bold;
            position: relative;
        }

        .back-btn {
            position: absolute;
            left: 25px;
            top: 50%;
            transform: translateY(-50%);
            width: 32px;
            height: 32px;
            background-color: #211D70;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            border-radius: 50%;
            text-decoration: none;
            transition: background-color 0.3s;
        }

        .back-btn:hover {
            background-color: #2a26a3;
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
            height: auto;
            position: relative;
        }

        .card {
            position: relative;
            background-color: #211D70;
            padding: 40px 30px;
            border-radius: 20px;
            width: 320px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.5);
            overflow: hidden;
        }

        .card .dec-1 {
            position: absolute;
            bottom: 70%;
            width: 250px;
            margin-left: -10%;
            pointer-events: none;
        }

        .card .dec-2 {
            position: absolute;
            top: 60%;
            right: 0;
            width: 150px;
            pointer-events: none;
        }

        .card input[type="text"],
        .card input[type="password"] {
            width: 100%;
            box-sizing: border-box;
            padding: 14px 20px;
            margin: 10px 0;
            border-radius: 25px;
            border: none;
            font-size: 14px;
            background-color: rgba(255, 255, 255, 0.15);
            color: white;
        }

        .card input::placeholder {
            color: #eeeeee;
        }

        .card button {
            width: 120px;
            padding: 12px 0;
            border-radius: 25px;
            font-size: 14px;
            font-weight: bold;
            border: none;
            background-color: white;
            color: #211D70;
            cursor: pointer;
            display: block;
            margin: 20px auto 0 auto;
            transition: background 0.3s;
        }

        .card button:hover {
            background-color: #f0f0f0;
        }

        .remember-me {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 13px;
            color: #ccc;
            margin: 10px 0 15px;
        }

        .remember-me a {
            color: #ccc;
            text-decoration: none;
        }

        .remember-me a:hover {
            color: white;
        }

        .footer {
            position: fixed;
            bottom: 0;
            width: 100%;
            height: 80px;
            background-color: #211D70;
            border-radius: 50px 50px 0 0;
            overflow: hidden;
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

    <div class="header">
        <a href="index.html" class="back-btn"><i class='bx bx-arrow-back'></i></a>
        Login To Your Account
    </div>

    <div class="logo">
        <img src="assets/images/logo.png" alt="UiTM Logo">
    </div>

    <c:if test="${not empty errorMsgs}">
        <br>
        <font color = red>
        <ul>
            <c:forEach var="message" items="${errorMsgs}">
                <li>${message}</li>
            </c:forEach>
        </ul>
        </font>
    </c:if>
    <div class="container">
        <div class="card">
            <img src="assets/images/contact-dec-01.png" class="dec-1" alt="">
            <img src="assets/images/contact-dec-02.png" class="dec-2" alt="">

            <form action="login.do" method="post">
                <input type="text" name="username" placeholder="Username..." required>
                <input type="password" name="password" placeholder="Password..." required>
                <div class="remember-me">
                    <div>
                        <input type="checkbox" id="remember" name="remember">
                        <label for="remember">Remember Me</label>
                    </div>
                    <a href="forgotPassword.jsp">Forgot Password?</a>
                </div>

                <button type="submit">Login</button>
            </form>
        </div>
    </div>

    <div class="footer">
        <img src="assets/images/contact-dec-01.png" class="dec-1" alt="Decoration 1">
    </div>

</body>
</html>

