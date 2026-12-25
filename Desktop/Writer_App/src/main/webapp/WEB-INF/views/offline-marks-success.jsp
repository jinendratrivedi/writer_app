
<!DOCTYPE html>
<html>
<head>
    <title>Marks Saved Successfully</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #eaf1f8;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .success-container {
            width: 100%;
            max-width: 650px;
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 12px 35px rgba(20, 45, 75, 0.12);
        }

        .success-header {
            background: #172f50;
            color: white;
            text-align: center;
            padding: 35px 20px;
        }

        .success-icon {
            width: 65px;
            height: 65px;
            background: #d8f8ed;
            color: #07976e;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 35px;
            font-weight: bold;
            margin: 0 auto 18px;
        }

        .success-header h2 {
            font-size: 27px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .success-header p {
            color: #c5d6e8;
            margin: 0;
            font-size: 14px;
        }

        .result-content {
            padding: 35px;
        }

        .result-title {
            color: #172f50;
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 22px;
        }

        .result-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 14px 15px;
            margin-bottom: 10px;
            background: #f3f7fb;
            border-left: 4px solid #1b9aaa;
            border-radius: 6px;
            gap: 12px;
        }

        .result-label {
            color: #627386;
            font-size: 14px;
            font-weight: bold;
        }

        .result-value {
            color: #172f50;
            font-size: 15px;
            font-weight: bold;
            text-align: right;
            overflow-wrap: anywhere;
        }

        .percentage-row {
            background: #e5f7f4;
            border-left-color: #07976e;
        }

        .percentage-row .result-value {
            color: #07815f;
            font-size: 20px;
        }

        .button-area {
            display: flex;
            gap: 12px;
            margin-top: 28px;
        }

        .custom-btn {
            flex: 1;
            padding: 13px;
            text-align: center;
            text-decoration: none;
            border-radius: 7px;
            font-size: 14px;
            font-weight: bold;
        }

        .enter-btn {
            background: #1b9aaa;
            color: white;
        }

        .enter-btn:hover {
            background: #147b89;
            color: white;
        }

        .dashboard-btn {
            background: #172f50;
            color: white;
        }

        .dashboard-btn:hover {
            background: #10223b;
            color: white;
        }

        @media(max-width: 500px) {
            .result-content {
                padding: 22px 16px;
            }

            .success-header h2 {
                font-size: 22px;
            }

            .result-row {
                padding: 12px 10px;
            }

            .result-label,
            .result-value {
                font-size: 13px;
            }

            .button-area {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<div class="success-container">

    <div class="success-header">

        <div class="success-icon">
            ✓
        </div>

        <h2>Marks Submitted Successfully!</h2>

        <p>Your examination marks have been saved.</p>

    </div>

    <div class="result-content">

        <h4 class="result-title">Student Result Summary</h4>

        <div class="result-row">
            <span class="result-label">Student Name</span>
            <span class="result-value">${studentName}</span>
        </div>

        <div class="result-row">
            <span class="result-label">Enrollment Number</span>
            <span class="result-value">${enrollmentNumber}</span>
        </div>

        <div class="result-row">
            <span class="result-label">Exam Name</span>
            <span class="result-value">${examName}</span>
        </div>

        <div class="result-row">
            <span class="result-label">Total Marks</span>
            <span class="result-value">${totalMarks}</span>
        </div>

        <div class="result-row">
            <span class="result-label">Obtained Marks</span>
            <span class="result-value">${obtainedMarks}</span>
        </div>

        <div class="result-row percentage-row">
            <span class="result-label">Percentage</span>
            <span class="result-value">${percentage}%</span>
        </div>

        <div class="button-area">

            <a href="${pageContext.request.contextPath}/offline-marks"
               class="custom-btn enter-btn">
                + Enter More Marks
            </a>

            <a href="${pageContext.request.contextPath}/dashboard"
               class="custom-btn dashboard-btn">
                Dashboard
            </a>

        </div>

    </div>

</div>

</body>
</html>
