
<!DOCTYPE html>
<html>
<head>
    <title>Offline Marks Entry</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f8f1ec;
            font-family: Arial, sans-serif;
            color: #34242a;
        }

        .page-container {
            max-width: 850px;
            margin: 55px auto;
            padding: 20px;
        }

        .page-header {
            background: #642d3d;
            color: white;
            padding: 30px;
            border-radius: 14px 14px 0 0;
        }

        .page-header h2 {
            font-size: 27px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .page-header p {
            color: #f0dce1;
            margin: 0;
            font-size: 14px;
        }

        .header-icon {
            font-size: 32px;
            margin-bottom: 12px;
            display: inline-block;
            color: #ffc49e;
        }

        .form-card {
            background: white;
            padding: 35px;
            border-radius: 0 0 14px 14px;
            box-shadow: 0 12px 30px rgba(75, 35, 45, 0.10);
        }

        .form-heading {
            color: #642d3d;
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 25px;
        }

        .form-label {
            color: #49343b;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 9px;
        }

        .form-control {
            padding: 13px;
            border: 1px solid #e6d8d9;
            border-radius: 7px;
            background: #fffdfc;
            font-size: 15px;
        }

        .form-control:focus {
            border-color: #b45e70;
            box-shadow: 0 0 0 3px rgba(180, 94, 112, 0.12);
        }

        .mb-3 {
            margin-bottom: 22px !important;
        }

        .button-group {
            display: flex;
            gap: 12px;
            margin-top: 28px;
            flex-wrap: wrap;
        }

        .save-btn {
            background: #642d3d;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 7px;
            font-weight: bold;
        }

        .save-btn:hover {
            background: #4d2130;
            color: white;
        }

        .back-btn {
            background: #f4e5df;
            color: #642d3d;
            border: 1px solid #e8d2cc;
            padding: 12px 22px;
            border-radius: 7px;
            font-weight: bold;
            text-decoration: none;
        }

        .back-btn:hover {
            background: #ead4cc;
            color: #642d3d;
        }

        @media(max-width: 576px) {
            .page-container {
                margin: 20px auto;
                padding: 12px;
            }

            .page-header {
                padding: 23px 20px;
            }

            .form-card {
                padding: 23px 18px;
            }

            .page-header h2 {
                font-size: 22px;
            }

            .button-group {
                flex-direction: column;
            }

            .save-btn,
            .back-btn {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>

<body>

<div class="page-container">

    <div class="page-header">

        <div class="header-icon">
            <i class="bi bi-pencil-square"></i>
        </div>

        <h2>Offline Marks Entry</h2>

        <p>
            Enter marks obtained by students in offline examinations.
        </p>

    </div>

    <div class="form-card">

        <h4 class="form-heading">
            <i class="bi bi-file-earmark-text"></i>
            Student Examination Details
        </h4>

        <form action="${pageContext.request.contextPath}/offline-marks/save"
              method="post">

            <div class="mb-3">
                <label class="form-label">Student Name</label>

                <input type="text"
                       name="studentName"
                       class="form-control"
                       placeholder="Enter student name"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Enrollment Number</label>

                <input type="text"
                       name="enrollmentNumber"
                       class="form-control"
                       placeholder="Enter enrollment number"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Exam Name</label>

                <input type="text"
                       name="examName"
                       class="form-control"
                       placeholder="Enter examination name"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Total Marks</label>

                <input type="number"
                       name="totalMarks"
                       class="form-control"
                       placeholder="Enter total marks"
                       min="1"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Obtained Marks</label>

                <input type="number"
                       name="obtainedMarks"
                       class="form-control"
                       placeholder="Enter obtained marks"
                       min="0"
                       required>
            </div>

            <div class="button-group">

                <button type="submit" class="save-btn">
                    <i class="bi bi-save"></i>
                    Save Marks
                </button>

                <a href="${pageContext.request.contextPath}/dashboard"
                   class="back-btn">
                    <i class="bi bi-arrow-left"></i>
                    Back to Dashboard
                </a>

            </div>

        </form>

    </div>

</div>

</body>
</html>
