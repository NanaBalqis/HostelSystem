<%-- 
    Document   : registerStaff
    Created on : May 24, 2025, 1:56:07 PM
    Author     : aiynaa
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register As Staff - Kerawang System</title>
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
    <script>
        function validateForm() {
            const name = document.forms[0]["name"].value.trim();
            const staffID = document.forms[0]["staffID"].value.trim();
            const email = document.forms[0]["email"].value.trim();
            const phone = document.forms[0]["phoneNum"].value.trim();
            const ic = document.forms[0]["ic"].value.trim();
            const job = document.forms[0]["job"].value.trim();

            const nameRegex = /^(?=.*\b(bin|binti)\b)(?=.*\s).+$/i;
            const emailRegex = /^[a-zA-Z0-9._%+-]+@staff\.uitm\.edu\.my$/;
            const phoneRegex = /^0\d{9,10}$/;
            const icRegex = /^\d{12}$/;
            const idRegex = /^\d{10}$/;

            if (!nameRegex.test(name)) {
                alert("Name must be a full name.");
                return false;
            }
            if (!idRegex.test(staffID)) {
                alert("Staff ID must be exactly 10 digits.");
                return false;
            }
            if (!emailRegex.test(email)) {
                alert("Email must end with @staff.uitm.edu.my.");
                return false;
            }
            if (!phoneRegex.test(phone)) {
                alert("Phone number must start with 0 and contain 10–11 digits.");
                return false;
            }
            if (!icRegex.test(ic)) {
                alert("IC number must be exactly 12 digits.");
                return false;
            }

            if (document.getElementById("jobSelect").value === "Other" && job === "") {
                alert("Please enter your job title.");
                return false;
            }

            return true;
        }

        function toggleJobInput(select) {
            const jobInput = document.getElementById("jobInput");
            if (select.value === "Other") {
                jobInput.style.display = "block";
            } else {
                jobInput.style.display = "none";
                document.getElementsByName("job")[0].value = select.value;
            }
        }
    </script>
</head>
<body>

<div class="header">
    <a href="index.html" class="back-btn"><i class='bx bx-arrow-back'></i></a>
    Register As Staff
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

        <form action="registerStaff.do" method="post" onsubmit="return validateForm(); return toggleJobInput(select); ">
            <div class="form-grid">

                <div class="form-group">
                    <label for="name">Name</label>
                    <input type="text" name="name" placeholder="Your Name.." value="${param.name}" required>
                </div>

                <div class="form-group">
                    <label for="staffID">Staff ID</label>
                    <input type="text" name="staffID" placeholder="Staff ID.." value="${param.staffID}" required>
                </div>

                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" name="email" placeholder="Email.." value="${param.email}" required>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <div style="display: flex; align-items: center; color: white;">
                        <label><input type="radio" name="gender" value="Male" required> Male</label>
                        <label><input type="radio" name="gender" value="Female" required> Female</label>
                    </div>
                </div>

                <div class="form-group">
                    <label for="phoneNum">Phone Number</label>
                    <input type="text" name="phoneNum" placeholder="Phone Number.." value="${param.phoneNum}" required>
                </div>

                <div class="form-group">
                    <label for="birthDate">Birth Date</label>
                    <input type="date" name="birthDate" value="${param.birthDate}" required>
                </div>

                <div class="form-group">
                    <label for="hireDate">Hire Date</label>
                    <input type="date" name="hireDate" value="${param.hireDate}" required>
                </div>

                <div class="form-group">
                    <label for="address">Address</label>
                    <input type="text" name="address" placeholder="Address.." value="${param.address}" required>
                </div>

                <div class="form-group">
                    <label for="ic">IC Number</label>
                    <input type="text" name="ic" placeholder="IC Number.." value="${param.ic}" required>
                </div>

                <div class="form-group">
                    <label for="jobSelect" >Job Title</label>
                    <select id="jobSelect" onchange="toggleJobInput(this)" style="padding: 12px 20px; border-radius: 25px; border: none; background-color: rgba(255,255,255,0.15); color: white;" required>
                        <option value="" style="color: black;">-- Select Job --</option>
                        <c:forEach var="title" items="${jobList}">
                            <option value="${title}" ${param.job == title ? 'selected' : ''} style="color: black;">${title}</option>
                        </c:forEach>
                        <option value="Other" style="color: black;">Other</option>
                    </select>
                    <input type="text" name="job" placeholder="Enter Job Title" id="jobInput" style="margin-top: 10px; display:none; padding: 12px 20px; border-radius: 25px; border: none; font-size: 12px; background-color: rgba(255,255,255,0.15); color: white">
                </div>

                <div class="form-group">
                    <label for="salary">Salary</label>
                    <input type="number" name="salary" placeholder="Salary.." value="${param.salary}" required>
                </div>

                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" name="username" placeholder="Username.." value="${param.username}" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" name="password" placeholder="Password.." value="${param.password}" required>
                </div>

                <div class="form-group">
                    <label for="conPass">Confirm Password</label>
                    <input type="password" name="conPass" placeholder="Confirm Password.." value="${param.conPass}" required>
                </div>
            </div>

            <button type="submit" value="Register">Register</button>
        </form>
    </div>
</div>
</body>
</html>
