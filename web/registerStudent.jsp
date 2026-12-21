<%-- 
    Document   : registerStudent
    Created on : Jun 9, 2025, 2:28:28 AM
    Author     : aiynaa
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register As Student - Kerawang System</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <style>
        html, body {
            margin: 0;
            padding: 0;
            height: 100%;
            font-family: 'Poppins', sans-serif;
            background: url('assets/images/hostel-bg.png') no-repeat center center fixed;
            background-size: cover;
            overflow: hidden;
        }

        .header {
            background-color: #5e0d6c;
            color: white;
            padding: 10px;
            text-align: center;
            font-size: 22px;
            border-radius: 0 0 200px 200px;
            font-weight: bold;
            position: relative;
        }

        .back-btn {
            position: absolute;
            left: 25px;
            top: 40%;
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
            position: absolute;
            top: 10%;
            right: 25px;
            margin-right: 50px;
        }

        .logo img {
            height: 50px;
        }

        .container {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 50px 15px;
            box-sizing: border-box;
        }

        .card {
            background-color: #211D70;
            padding: 30px;
            border-radius: 20px;
            width: 900px;
            max-height: 100%;
            overflow-y: auto;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.5);
            position: relative;
            box-sizing: border-box;
        }

        .card .dec-1, .card .dec-2 {
            pointer-events: none;
            position: absolute;
        }

        .card .dec-1 {
            bottom: 80%;
            width: 250px;
            margin-left: -4%;
        }

        .card .dec-2 {
            bottom: 0;
            right: 0;
            width: 130px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px 15px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            color: white;
            font-size: 13px;
        }

        .form-group label {
            font-size: 12px;
            margin-bottom: 4px;
            font-weight: 500;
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
            margin: 20px auto 0;
        }
    </style>
    <script>
        function validateForm() {
            const name = document.forms[0]["name"].value.trim();
            const studentID = document.forms[0]["studentID"].value.trim();
            const email = document.forms[0]["email"].value.trim();
            const phone = document.forms[0]["phoneNum"].value.trim();
            const ic = document.forms[0]["ic"].value.trim();

            const nameRegex = /^(?=.*\b(bin|binti)\b)(?=.*\s).+$/i;
            const emailRegex = /^[a-zA-Z0-9._%+-]+@student\.uitm\.edu\.my$/;
            const phoneRegex = /^0\d{9,10}$/;
            const icRegex = /^\d{12}$/;
            const idRegex = /^\d{10}$/;

            if (!nameRegex.test(name)) {
                alert("Name must be a full name.");
                return false;
            }
            if (!idRegex.test(studentID)) {
                alert("Student ID must be exactly 10 digits.");
                return false;
            }
            if (!emailRegex.test(email)) {
                alert("Email must end with @student.uitm.edu.my");
                return false;
            }
            if (!phoneRegex.test(phone)) {
                alert("Phone number must start with 0 and be 10–11 digits.");
                return false;
            }
            if (!icRegex.test(ic)) {
                alert("IC number must be exactly 12 digits.");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>

<div class="header">
    <a href="index.html" class="back-btn"><i class='bx bx-arrow-back'></i></a>
    Register As Student
    <div class="logo">
        <img src="assets/images/logo.png" alt="UiTM Logo">
    </div>
</div>

<div class="container">
    <div class="card">
        <c:if test="${not empty errorMsgs}">
            <br>
            <font color="red">
                <ul>
                    <c:forEach var="message" items="${errorMsgs}">
                        <li>${message}</li>
                    </c:forEach>
                </ul>
            </font>
        </c:if>

        <img src="assets/images/contact-dec-01.png" class="dec-1" alt="Decoration">
        <img src="assets/images/contact-dec-02.png" class="dec-2" alt="Decoration">

        <form action="RegisterStudent.do" method="post" onsubmit="return validateForm();">
            <div class="form-grid">

                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" name="name" value="${param.name}" required>
                </div>

                <div class="form-group">
                    <label for="studentID">Student ID</label>
                    <input type="text" name="studentID" value="${param.studentID}" required>
                </div>

                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" name="email" value="${param.email}" required>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <div style="display: flex; color: white;">
                        <label><input type="radio" name="gender" value="Male" required> Male</label>
                        <label><input type="radio" name="gender" value="Female" required> Female</label>
                    </div>
                </div>

                <div class="form-group">
                    <label for="phoneNum">Phone Number</label>
                    <input type="text" name="phoneNum" value="${param.phoneNum}" required>
                </div>

                <div class="form-group">
                    <label for="birthDate">Birth Date</label>
                    <input type="date" name="birthDate" value="${param.birthDate}" required>
                </div>

                <div class="form-group">
                    <label for="address">Address</label>
                    <input type="text" name="address" value="${param.address}" required>
                </div>

                <div class="form-group">
                    <label for="ic">IC Number</label>
                    <input type="text" name="ic" value="${param.ic}" required>
                </div>

                <div class="form-group">
                    <label for="course">Course</label>
                    <select name="course" required style="padding: 12px 20px; border-radius: 25px; border: none; background-color: rgba(255, 255, 255, 0.15); color: white;">
                        <option value="" required style="color: black;">-- Select Course --</option>
                        <option value="CS230" ${param.course == 'CS230' ? 'selected' : ''} required style="color: black;">CS230</option>
                        <option value="CS270" ${param.course == 'CS270' ? 'selected' : ''} required style="color: black;">CS270</option>
                        <option value="CS264" ${param.course == 'CS264' ? 'selected' : ''} required style="color: black;">CS264</option>
                        <option value="CS110" ${param.course == 'CS110' ? 'selected' : ''} required style="color: black;">CS110</option>
                        <option value="CS267" ${param.course == 'CS267' ? 'selected' : ''} required style="color: black;">CS267</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="part">Part</label>
                    <select name="part" required style="padding: 12px 20px; border-radius: 25px; border: none; background-color: rgba(255,255,255,0.15); color: white;">
                        <option value="" required style="color: black;">-- Select Part --</option>
                        <c:forEach var="i" begin="1" end="7">
                            <option value="${i}" ${param.part == i ? 'selected' : ''} required style="color: black;">Part ${i}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label for="cgpa">CGPA</label>
                    <input type="text" name="cgpa" value="${param.cgpa}" required>
                </div>

                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" name="username" value="${param.username}" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" name="password" value="${param.password}" required>
                </div>

                <div class="form-group">
                    <label for="conPass">Confirm Password</label>
                    <input type="password" name="conPass" value="${param.conPass}" required>
                </div>

            </div>

            <button type="submit">Register</button>
        </form>
    </div>
</div>
</body>
</html>
