
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #e9efec;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 25px;
        }

        .container {
            background: #ffffff;
            width: 100%;
            max-width: 540px;
            padding: 40px;
            border-radius: 16px;
            text-align: center;
            border-top: 6px solid #087f5b;
            box-shadow: 0 15px 45px rgba(20, 45, 35, 0.12);
        }

        h1 {
            color: #087f5b;
            margin-bottom: 25px;
            font-size: 36px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        h2 {
            color: #202b27;
            font-size: 25px;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #7b8580;
            margin-bottom: 28px;
            font-size: 14px;
        }

        .roles {
            display: flex;
            gap: 10px;
            margin-bottom: 25px;
        }

        .role-btn {
            flex: 1;
            padding: 13px 5px;
            background: #f4f7f5;
            border: 1px solid #dce5df;
            border-radius: 8px;
            color: #45534c;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .role-btn.active {
            background: #087f5b;
            border-color: #087f5b;
            color: white;
        }

        label {
            display: block;
            text-align: left;
            margin: 17px 0 8px;
            color: #34443c;
            font-size: 14px;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 14px;
            border: 1px solid #dce5df;
            border-radius: 8px;
            font-size: 15px;
            background: #f8faf9;
            outline: none;
        }

        input:focus, select:focus {
            border-color: #087f5b;
            background: white;
        }

        .main-btn {
            width: 100%;
            padding: 15px;
            margin-top: 22px;
            border: none;
            border-radius: 8px;
            background: #087f5b;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .main-btn:hover {
            background: #066647;
        }

        .register-btn {
            width: 100%;
            padding: 13px;
            margin-top: 10px;
            border: 1px solid #087f5b;
            border-radius: 8px;
            background: #f0f8f4;
            color: #087f5b;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .register-btn:hover {
            background: #dcefe5;
        }

        .message {
            color: #d62828;
            background: #fff0f0;
            padding: 10px;
            border-radius: 6px;
            margin: 15px 0;
            font-size: 14px;
        }

        .success {
            color: #087f5b;
            background: #e8f6ee;
            padding: 10px;
            border-radius: 6px;
            margin: 15px 0;
            font-size: 14px;
        }

        .hidden {
            display: none;
        }

        .back-btn {
            margin-top: 18px;
            border: none;
            background: none;
            color: #087f5b;
            cursor: pointer;
            font-size: 15px;
            font-weight: bold;
        }

        .back-btn:hover {
            text-decoration: underline;
        }

        hr {
            margin: 28px 0;
            border: 0;
            border-top: 1px solid #e3e9e5;
        }

        @media(max-width: 480px) {
            body {
                padding: 12px;
            }

            .container {
                padding: 28px 18px;
            }

            h1 {
                font-size: 30px;
            }

            h2 {
                font-size: 22px;
            }

            .role-btn {
                font-size: 12px;
                padding: 12px 3px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <h1>ExamOra</h1>

    <!-- LOGIN SECTION -->

    <div id="loginSection">

        <h2>Welcome Back!</h2>

        <p class="subtitle">Select your login type</p>

        <form action="${pageContext.request.contextPath}/login"
              method="post">

            <input type="hidden"
                   name="role"
                   id="selectedRole"
                   value="STUDENT">

            <div class="roles">

                <button type="button"
                        class="role-btn active"
                        id="studentBtn"
                        onclick="selectRole('STUDENT')">
                    Student
                </button>

                <button type="button"
                        class="role-btn"
                        id="facultyBtn"
                        onclick="selectRole('FACULTY')">
                    Faculty
                </button>

                <button type="button"
                        class="role-btn"
                        id="adminBtn"
                        onclick="selectRole('ADMIN')">
                    Admin
                </button>

            </div>

            <label>Username</label>

            <input type="text"
                   name="username"
                   placeholder="Enter username"
                   required>

            <label>Password</label>

            <input type="password"
                   name="password"
                   placeholder="Enter password"
                   required>

            <c:if test="${not empty error}">
                <p class="message">${error}</p>
            </c:if>

            <c:if test="${param.registered == 'true'}">
                <p class="success">
                    Registration successful! Please login.
                </p>
            </c:if>

            <button type="submit" class="main-btn">
                Login
            </button>

        </form>

        <hr>

        <p>Don't have an account?</p>

        <button type="button"
                class="register-btn"
                onclick="showStudentRegister()">
            Register New Student Account
        </button>

        <button type="button"
                class="register-btn"
                onclick="showFacultyRegister()">
            Register New Faculty Account
        </button>

    </div>


    <!-- STUDENT REGISTRATION -->

    <div id="studentRegisterSection" class="hidden">

        <h2>Student Registration</h2>

        <p class="subtitle">
            Create your student account
        </p>

        <form action="${pageContext.request.contextPath}/student/register"
              method="post">

            <label>Full Name</label>

            <input type="text"
                   name="fullName"
                   placeholder="Enter full name"
                   required>

            <label>Email</label>

            <input type="email"
                   name="email"
                   placeholder="Enter email"
                   required>

            <label>Username</label>

            <input type="text"
                   name="username"
                   placeholder="Create username"
                   required>

            <label>Password</label>

            <input type="password"
                   name="password"
                   placeholder="Create password"
                   required>

            <label>Confirm Password</label>

            <input type="password"
                   name="confirmPassword"
                   placeholder="Confirm password"
                   required>

            <c:if test="${registerType == 'STUDENT' and not empty registerError}">
                <p class="message">${registerError}</p>
            </c:if>

            <button type="submit" class="main-btn">
                Register Student
            </button>

        </form>

        <button type="button"
                class="back-btn"
                onclick="showLogin()">
            Back to Login
        </button>

    </div>


    <!-- FACULTY REGISTRATION -->

    <div id="facultyRegisterSection" class="hidden">

        <h2>Faculty Registration</h2>

        <p class="subtitle">
            Create your faculty account
        </p>

        <form action="${pageContext.request.contextPath}/register"
              method="post">

            <label>Full Name</label>

            <input type="text"
                   name="fullName"
                   placeholder="Enter full name"
                   required>

            <label>Email</label>

            <input type="email"
                   name="email"
                   placeholder="Enter email"
                   required>

            <label>Username</label>

            <input type="text"
                   name="username"
                   placeholder="Create username"
                   required>

            <label>Password</label>

            <input type="password"
                   name="password"
                   placeholder="Create password"
                   required>

            <label>Confirm Password</label>

            <input type="password"
                   name="confirmPassword"
                   placeholder="Confirm password"
                   required>

            <c:if test="${registerType == 'FACULTY' and not empty registerError}">
                <p class="message">${registerError}</p>
            </c:if>

            <button type="submit" class="main-btn">
                Register Faculty
            </button>

        </form>

        <button type="button"
                class="back-btn"
                onclick="showLogin()">
            Back to Login
        </button>

    </div>

</div>


<!-- JAVASCRIPT -->

<script>

    function selectRole(role) {

        document.getElementById("selectedRole").value = role;

        document.getElementById("studentBtn").classList.remove("active");
        document.getElementById("facultyBtn").classList.remove("active");
        document.getElementById("adminBtn").classList.remove("active");

        if (role === "STUDENT") {
            document.getElementById("studentBtn").classList.add("active");
        }

        else if (role === "FACULTY") {
            document.getElementById("facultyBtn").classList.add("active");
        }

        else if (role === "ADMIN") {
            document.getElementById("adminBtn").classList.add("active");
        }
    }


    function hideAllSections() {

        document.getElementById("loginSection").classList.add("hidden");

        document.getElementById("studentRegisterSection").classList.add("hidden");

        document.getElementById("facultyRegisterSection").classList.add("hidden");
    }


    function showLogin() {

        hideAllSections();

        document.getElementById("loginSection").classList.remove("hidden");
    }


    function showStudentRegister() {

        hideAllSections();

        document.getElementById("studentRegisterSection").classList.remove("hidden");
    }


    function showFacultyRegister() {

        hideAllSections();

        document.getElementById("facultyRegisterSection").classList.remove("hidden");
    }


    // OPEN CORRECT REGISTRATION PAGE AFTER VALIDATION ERROR

    <c:if test="${registerType == 'STUDENT'}">
        showStudentRegister();
    </c:if>

    <c:if test="${registerType == 'FACULTY'}">
        showFacultyRegister();
    </c:if>

</script>

</body>
</html>
