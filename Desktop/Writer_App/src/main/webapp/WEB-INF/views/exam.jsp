
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Create New Exam | Testing Institute</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        body {
            background: #f8f1ed;
            font-family: Arial, sans-serif;
            color: #352b2b;
            min-height: 100vh;
            padding: 25px 0;
        }

        .page-wrapper {
            max-width: 850px;
            margin: 20px auto;
            padding: 0 15px;
        }

        .top-link {
            color: #87635d;
            text-decoration: none;
            font-size: 14px;
        }

        .top-link:hover {
            color: #8e3545;
        }

        .page-title {
            color: #512b32;
            font-size: 25px;
            font-weight: bold;
            margin-top: 20px;
        }

        .page-description {
            color: #917d78;
            font-size: 14px;
        }

        .form-card {
            background: #ffffff;
            border-radius: 14px;
            overflow: hidden;
            border: 1px solid #eadbd6;
            box-shadow: 0 10px 30px rgba(91, 48, 48, 0.08);
        }

        .form-header {
            background: #713744;
            color: white;
            padding: 30px;
            border-bottom: 5px solid #e9a58f;
        }

        .header-icon {
            width: 58px;
            height: 58px;
            background: #ffffff;
            color: #713744;
            border-radius: 12px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 27px;
        }

        .form-header h2 {
            font-size: 25px;
            font-weight: bold;
            margin-bottom: 7px;
        }

        .form-header p {
            color: #f2dce0;
            font-size: 13px;
            margin: 0;
        }

        .form-body {
            padding: 35px;
        }

        .section-heading {
            color: #713744;
            font-size: 16px;
            font-weight: bold;
            margin-bottom: 25px;
            padding-bottom: 12px;
            border-bottom: 1px solid #f0e3df;
        }

        .form-label {
            color: #594346;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 9px;
        }

        .required {
            color: #d34c55;
        }

        .input-group-text {
            background: #fbf1ee;
            color: #984e5b;
            border: 1px solid #eadbd6;
            padding: 12px 15px;
        }

        .form-control {
            border: 1px solid #eadbd6;
            padding: 12px 14px;
            font-size: 14px;
            border-radius: 7px;
        }

        .input-group .form-control {
            border-radius: 0 7px 7px 0;
        }

        .input-group .input-group-text {
            border-radius: 7px 0 0 7px;
        }

        .form-control:focus {
            border-color: #a85b69;
            box-shadow: 0 0 0 3px rgba(168, 91, 105, 0.12);
        }

        .form-control::placeholder {
            color: #b5a6a2;
        }

        .help-text {
            color: #9b8985;
            font-size: 12px;
            margin-top: 7px;
        }

        .form-footer {
            border-top: 1px solid #f0e3df;
            padding-top: 25px;
            margin-top: 30px;
        }

        .save-btn {
            background: #713744;
            color: white;
            border: none;
            border-radius: 7px;
            padding: 14px;
            font-size: 15px;
            font-weight: bold;
        }

        .save-btn:hover {
            background: #552632;
            color: white;
        }

        .draft-btn {
            background: #e9a58f;
            color: #542b31;
            border: none;
            border-radius: 7px;
            padding: 14px;
            font-size: 15px;
            font-weight: bold;
        }

        .draft-btn:hover {
            background: #db8e78;
            color: #542b31;
        }

        .back-btn {
            display: block;
            text-align: center;
            text-decoration: none;
            background: #fbf5f2;
            color: #713744;
            border: 1px solid #eadbd6;
            border-radius: 7px;
            padding: 13px;
            font-weight: 600;
        }

        .back-btn:hover {
            background: #f3e6e1;
            color: #552632;
        }

        .footer-text {
            color: #9b8985;
            font-size: 12px;
        }

        @media (max-width: 576px) {

            .page-wrapper {
                margin: 10px auto;
            }

            .form-header {
                padding: 22px;
            }

            .form-body {
                padding: 22px 18px;
            }

            .form-header h2 {
                font-size: 21px;
            }

            .header-icon {
                width: 48px;
                height: 48px;
                font-size: 22px;
            }

        }

    </style>

</head>

<body>

<div class="page-wrapper">

    <!-- PAGE HEADING -->

    <a href="${pageContext.request.contextPath}/dashboard"
       class="top-link">

        <i class="bi bi-arrow-left"></i>
        Back to Dashboard

    </a>

    <h4 class="page-title">
        Examination Management
    </h4>

    <p class="page-description mb-4">
        Create and configure a new examination.
    </p>


    <!-- MAIN FORM CARD -->

    <div class="form-card">

        <!-- HEADER -->

        <div class="form-header">

            <div class="d-flex align-items-center gap-3">

                <div class="header-icon">
                    <i class="bi bi-journal-plus"></i>
                </div>

                <div>

                    <h2>Create New Exam</h2>

                    <p>
                        Fill in the details to create your examination.
                    </p>

                </div>

            </div>

        </div>


        <!-- FORM BODY -->

        <div class="form-body">

            <form action="${pageContext.request.contextPath}/exam/save"
                  method="post">

                <div class="section-heading">

                    <i class="bi bi-pencil-square me-2"></i>
                    Basic Exam Information

                </div>


                <!-- EXAM NAME -->

                <div class="mb-4">

                    <label class="form-label">
                        Exam Name <span class="required">*</span>
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-file-text"></i>
                        </span>

                        <input type="text"
                               name="examName"
                               class="form-control"
                               placeholder="Enter exam name"
                               required
                               maxlength="100">

                    </div>

                </div>


                <!-- SUBJECT -->

                <div class="mb-4">

                    <label class="form-label">
                        Subject <span class="required">*</span>
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-book"></i>
                        </span>

                        <input type="text"
                               name="subject"
                               class="form-control"
                               placeholder="Enter subject name"
                               required
                               maxlength="100">

                    </div>

                </div>


                <!-- EXAM DATE -->

                <div class="mb-4">

                    <label class="form-label">
                        Exam Date
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-calendar-event"></i>
                        </span>

                        <input type="date"
                               name="examDate"
                               class="form-control">

                    </div>

                </div>


                <!-- DURATION -->

                <div class="mb-4">

                    <label class="form-label">
                        Duration (Minutes) <span class="required">*</span>
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-clock"></i>
                        </span>

                        <input type="number"
                               name="duration"
                               class="form-control"
                               placeholder="Example: 60"
                               min="1"
                               required>

                    </div>

                    <p class="help-text">
                        Enter the total examination time in minutes.
                    </p>

                </div>


                <!-- TOTAL MARKS -->

                <div class="mb-4">

                    <label class="form-label">
                        Total Marks <span class="required">*</span>
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="bi bi-award"></i>
                        </span>

                        <input type="number"
                               name="totalMarks"
                               class="form-control"
                               placeholder="Example: 100"
                               min="1"
                               required>

                    </div>

                </div>


                <!-- BUTTONS -->

                <div class="form-footer">

                    <div class="row g-3">

                        <div class="col-md-6">

                            <button type="submit"
                                    formaction="${pageContext.request.contextPath}/exam/save"
                                    class="btn save-btn w-100">

                                <i class="bi bi-calendar-check me-2"></i>
                                Schedule Exam

                            </button>

                        </div>


                        <div class="col-md-6">

                            <button type="submit"
                                    formaction="${pageContext.request.contextPath}/exam/save-draft"
                                    class="btn draft-btn w-100">

                                <i class="bi bi-file-earmark me-2"></i>
                                Save as Draft

                            </button>

                        </div>


                        <div class="col-12">

                            <a href="${pageContext.request.contextPath}/dashboard"
                               class="back-btn">

                                <i class="bi bi-arrow-left me-2"></i>
                                Back to Dashboard

                            </a>

                        </div>

                    </div>

                </div>

            </form>

        </div>

    </div>


    <!-- FOOTER -->

    <p class="text-center footer-text mt-4">

        <i class="bi bi-shield-check text-success"></i>

        Testing Institute — Examination Management System

    </p>

</div>

</body>
</html>
