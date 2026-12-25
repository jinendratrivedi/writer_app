
<!DOCTYPE html>
<html>
<head>
    <title>Analytics Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>

        body {
            background: #f3f4f8;
            font-family: Arial, sans-serif;
        }

        .main-container {
            margin-top: 60px;
            max-width: 1100px;
        }

        .header-section {
            background: linear-gradient(135deg, #172554, #6d28d9);
            color: white;
            padding: 35px;
            border-radius: 18px;
            margin-bottom: 35px;
        }

        .header-section h2 {
            font-size: 30px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .header-section p {
            color: #ddd6fe;
            margin-bottom: 0;
        }

        .analytics-card {
            background: white;
            padding: 30px;
            border-radius: 18px;
            border: none;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.06);
            transition: 0.3s;
        }

        .analytics-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.10);
        }

        .card-icon {
            width: 55px;
            height: 55px;
            background: #ede9fe;
            color: #6d28d9;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 25px;
            margin-bottom: 20px;
        }

        .analytics-card h5 {
            color: #64748b;
            font-size: 16px;
            margin-bottom: 12px;
        }

        .analytics-card h2 {
            color: #172554;
            font-size: 36px;
            font-weight: bold;
            margin: 0;
        }

        .card-description {
            color: #94a3b8;
            font-size: 13px;
            margin-top: 10px;
        }

        .back-btn {
            background: #172554;
            color: white;
            padding: 11px 25px;
            border-radius: 9px;
            text-decoration: none;
            display: inline-block;
            margin-top: 30px;
        }

        .back-btn:hover {
            background: #6d28d9;
            color: white;
        }

        @media (max-width: 768px) {
            .main-container {
                margin-top: 25px;
                padding: 15px;
            }

            .header-section {
                padding: 25px;
            }
        }

    </style>
</head>

<body>

<div class="container main-container">

    <!-- Dashboard Header -->
    <div class="header-section">
        <h2>Analytics Dashboard</h2>
        <p>Exam performance overview and statistics</p>
    </div>

    <!-- Analytics Cards -->
    <div class="row">

        <div class="col-md-4 col-sm-6 mb-4">

            <div class="analytics-card">

                <div class="card-icon">
                    &#128202;
                </div>

                <h5>Total Exams</h5>

                <h2>${totalExams}</h2>

                <p class="card-description">
                    Total exams created in the system
                </p>

            </div>

        </div>

    </div>

    <!-- Back Button -->
    <a href="${pageContext.request.contextPath}/dashboard"
       class="back-btn">

        &#8592; Back to Dashboard

    </a>

</div>

</body>
</html>
