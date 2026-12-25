
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Live Now</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            background: #f8f5ef;
            font-family: Arial, sans-serif;
            margin: 0;
            color: #172033;
        }

        .live-container {
            max-width: 750px;
            margin: 90px auto;
            background: #ffffff;
            padding: 45px 35px;
            border-radius: 12px;
            border: 1px solid #e5e1d8;
            box-shadow: 0 12px 35px rgba(23, 32, 51, 0.10);
        }

        .top-label {
            display: inline-block;
            background: #fff0df;
            color: #e87518;
            padding: 8px 18px;
            border-radius: 30px;
            font-size: 13px;
            font-weight: bold;
            letter-spacing: 1px;
            margin-bottom: 18px;
        }

        .live-heading {
            color: #172033;
            font-size: 30px;
            font-weight: bold;
            margin-bottom: 12px;
        }

        .live-description {
            color: #777f8e;
            font-size: 15px;
            margin-bottom: 30px;
        }

        .section-title {
            color: #172033;
            font-size: 19px;
            font-weight: bold;
            margin-bottom: 25px;
        }

        .student-box {
            background: #172033;
            padding: 30px;
            border-radius: 12px;
            margin: 25px 0;
        }

        .student-count {
            color: #ff9b42;
            font-size: 55px;
            font-weight: bold;
            margin: 0;
        }

        .student-text {
            color: #ffffff;
            font-size: 15px;
            margin-top: 8px;
            margin-bottom: 0;
        }

        .live-status {
            color: #e87518;
            font-size: 13px;
            font-weight: bold;
            margin-top: 20px;
        }

        .dashboard-btn {
            background: #e87518;
            color: white;
            padding: 12px 28px;
            border: none;
            border-radius: 7px;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
            margin-top: 10px;
        }

        .dashboard-btn:hover {
            background: #c85d0d;
            color: white;
        }

        @media (max-width: 576px) {
            .live-container {
                margin: 35px 12px;
                padding: 30px 20px;
            }

            .live-heading {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="live-container text-center">

        <div class="top-label">
            ● EXAMORA LIVE
        </div>

        <h2 class="live-heading">LIVE EXAM PORTAL</h2>

        <p class="live-description">
            Welcome to ExamOra Live Examination System.
        </p>

        <hr>

        <h4 class="section-title">Currently Active Exams</h4>

        <div class="student-box">

            <h1 class="student-count">0</h1>

            <p class="student-text">
                Currently Active Students
            </p>

        </div>

        <p class="live-status">
            ● LIVE STATUS : WAITING FOR STUDENTS
        </p>

        <a href="/dashboard" class="dashboard-btn">
            Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>
