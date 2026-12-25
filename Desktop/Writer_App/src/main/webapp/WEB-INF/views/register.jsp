
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Create Account</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: #e8f3f1;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: Arial, sans-serif;
            padding: 30px 15px;
        }

        .register-container {
            background: #ffffff;
            width: 100%;
            max-width: 550px;
            padding: 38px 45px;
            border-radius: 18px;
            border-top: 6px solid #16877e;
            box-shadow: 0 12px 35px rgba(24, 70, 65, 0.12);
        }

        .brand-name {
            text-align: center;
            color: #16877e;
            font-size: 15px;
            font-weight: bold;
            letter-spacing: 3px;
            margin-bottom: 12px;
        }

        .register-title {
            text-align: center;
            color: #183b3b;
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .register-subtitle {
            text-align: center;
            color: #829393;
            font-size: 15px;
            margin-bottom: 30px;
        }

        .form-label {
            font-size: 15px;
            color: #294747;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .form-control,
        .form-select {
            height: 48px;
            border-radius: 8px;
            font-size: 15px;
            padding: 10px 14px;
            margin-bottom: 17px;
            border: 1px solid #d7e5e2;
            background-color: #fbfdfc;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #16877e;
            box-shadow: 0 0 0 0.15rem rgba(22, 135, 126, 0.15);
            background-color: #ffffff;
        }

        .register-btn {
            width: 100%;
            height: 50px;
            background: #16877e;
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 17px;
            font-weight: bold;
            margin-top: 8px;
        }

        .register-btn:hover {
            background: #10665f;
        }

        .login-link {
            text-align: center;
            margin-top: 25px;
            font-size: 15px;
            color: #748585;
        }

        .login-link a {
            color: #16877e;
            text-decoration: none;
            font-weight: bold;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        .alert {
            border-radius: 8px;
            font-size: 14px;
        }

        @media(max-width: 576px) {
            body {
                padding: 15px;
            }

            .register-container {
                padding: 30px 22px;
            }

            .register-title {
                font-size: 27px;
            }

            .register-subtitle {
                font-size: 14px;
            }
        }
    </style>
</head>

<body>

<div class="register-container">

    <div class="brand-name">
        EXAMORA
    </div>

    <h1 class="register-title">Create Account</h1>

    <p class="register-subtitle">
        Register your new account
    </p>

    <c:if test="${param.registered == 'true'}">
        <div class="alert alert-success">
            Registration successful! Please login.
        </div>
    </c:if>

    <c:if test="${not empty registerError}">
        <div class="alert alert-danger">
            <c:out value="${registerError}"/>
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register"
          method="post">

        <label class="form-label">Full Name</label>
        <input type="text"
               name="fullName"
               class="form-control"
               placeholder="Enter Full Name"
               required>

        <label class="form-label">Username</label>
        <input type="text"
               name="username"
               class="form-control"
               placeholder="Enter Username"
               required>

        <label class="form-label">Register As</label>
        <select name="role" class="form-select" required>
            <option value="STUDENT">Student</option>
            <option value="FACULTY">Faculty</option>
        </select>

        <label class="form-label">Email Address</label>
        <input type="email"
               name="email"
               class="form-control"
               placeholder="Enter Email Address"
               required>

        <label class="form-label">Password</label>
        <input type="password"
               name="password"
               class="form-control"
               placeholder="Enter Password"
               minlength="8"
               required>

        <label class="form-label">Confirm Password</label>
        <input type="password"
               name="confirmPassword"
               class="form-control"
               placeholder="Confirm Password"
               minlength="8"
               required>

        <button type="submit" class="register-btn">
            Create My Account
        </button>

    </form>

    <div class="login-link">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login">
            Login Here
        </a>
    </div>

</div>

</body>
</html>
