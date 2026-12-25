
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Draft Exams</title>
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
            font-family: Arial, sans-serif;
            background: #f0eff8;
            color: #252442;
        }

        /* HEADER */

        .header {
            background: #252442;
            color: white;
            padding: 25px 35px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h2 {
            font-size: 25px;
            font-weight: bold;
            margin: 0;
        }

        .header p {
            color: #c4c1e0;
            font-size: 13px;
            margin: 6px 0 0;
        }

        .header-icon {
            width: 48px;
            height: 48px;
            background: #8172e9;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
        }

        /* MAIN CONTAINER */

        .main-container {
            max-width: 1150px;
            margin: 40px auto;
            padding: 0 20px;
        }

        /* PAGE TITLE */

        .page-heading {
            margin-bottom: 25px;
        }

        .page-heading h3 {
            font-size: 27px;
            font-weight: bold;
            color: #252442;
            margin-bottom: 8px;
        }

        .page-heading p {
            color: #85839d;
            font-size: 14px;
        }

        /* INFO CARD */

        .info-card {
            background: white;
            padding: 22px;
            border-radius: 12px;
            border-left: 5px solid #8172e9;
            box-shadow: 0 4px 15px rgba(40, 35, 90, 0.05);
            margin-bottom: 25px;
        }

        .info-card h5 {
            font-size: 16px;
            font-weight: bold;
            margin-bottom: 6px;
        }

        .info-card p {
            font-size: 13px;
            color: #85839d;
            margin: 0;
        }

        /* TABLE CARD */

        .table-card {
            background: white;
            padding: 25px;
            border-radius: 14px;
            box-shadow: 0 5px 20px rgba(40, 35, 90, 0.06);
        }

        .table-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .table-heading h5 {
            font-size: 18px;
            font-weight: bold;
            margin: 0;
        }

        .draft-badge {
            background: #f0edff;
            color: #7464d8;
            padding: 7px 13px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        /* TABLE */

        .table {
            vertical-align: middle;
            margin-bottom: 20px;
        }

        .table thead th {
            background: #252442;
            color: white;
            padding: 15px;
            font-size: 13px;
            font-weight: 600;
            border: none;
            white-space: nowrap;
        }

        .table tbody td {
            padding: 16px 15px;
            font-size: 13px;
            color: #55536e;
            border-bottom: 1px solid #eeeef5;
        }

        .table tbody tr:hover {
            background: #f8f7ff;
        }

        .id-badge {
            background: #eeecfa;
            color: #7464d8;
            padding: 6px 10px;
            border-radius: 6px;
            font-weight: bold;
        }

        .exam-name {
            color: #252442;
            font-weight: bold;
        }

        .date-icon {
            color: #8172e9;
            margin-right: 6px;
        }

        /* EMPTY MESSAGE */

        .empty-message {
            text-align: center;
            padding: 35px;
            color: #9996ad;
        }

        .empty-message i {
            font-size: 35px;
            display: block;
            margin-bottom: 10px;
            color: #aaa5d0;
        }

        /* BUTTON */

        .back-btn {
            background: #8172e9;
            color: white;
            border: none;
            padding: 11px 20px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: bold;
            transition: 0.2s;
        }

        .back-btn:hover {
            background: #6555ce;
            color: white;
        }

        /* FOOTER */

        .footer {
            text-align: center;
            color: #9996ad;
            font-size: 12px;
            margin-top: 30px;
            padding-bottom: 20px;
        }

        /* RESPONSIVE */

        @media(max-width: 600px) {

            .header {
                padding: 20px;
            }

            .header h2 {
                font-size: 20px;
            }

            .main-container {
                margin-top: 25px;
                padding: 0 12px;
            }

            .page-heading h3 {
                font-size: 23px;
            }

            .table-card {
                padding: 15px;
            }

            .table-heading {
                align-items: flex-start;
                gap: 10px;
                flex-direction: column;
            }

        }

    </style>

</head>

<body>

    <!-- HEADER -->

    <div class="header">

        <div>
            <h2>
                <i class="bi bi-mortarboard-fill me-2"></i>
                ExamOra
            </h2>

            <p>Examination Management System</p>
        </div>

        <div class="header-icon">
            <i class="bi bi-file-earmark-text"></i>
        </div>

    </div>

    <!-- MAIN CONTENT -->

    <div class="main-container">

        <!-- PAGE TITLE -->

        <div class="page-heading">

            <h3>
                <i class="bi bi-file-earmark me-2"></i>
                Draft Exams
            </h3>

            <p>View all examinations that are currently saved as drafts.</p>

        </div>

        <!-- INFORMATION CARD -->

        <div class="info-card">

            <h5>
                <i class="bi bi-info-circle me-2" style="color:#8172e9;"></i>
                Draft Examination Details
            </h5>

            <p>
                The following examinations are saved as drafts and have not yet been published.
            </p>

        </div>

        <!-- TABLE CARD -->

        <div class="table-card">

            <div class="table-heading">

                <h5>
                    <i class="bi bi-list-ul me-2" style="color:#8172e9;"></i>
                    Draft Exam List
                </h5>

                <span class="draft-badge">
                    <i class="bi bi-file-earmark me-1"></i>
                    Draft Records
                </span>

            </div>

            <div class="table-responsive">

                <table class="table table-hover">

                    <thead>

                        <tr>
                            <th>ID</th>
                            <th>Exam Name</th>
                            <th>Exam Date</th>
                        </tr>

                    </thead>

                    <tbody>

                        <c:forEach var="exam" items="${exams}">

                            <tr>

                                <td>
                                    <span class="id-badge">
                                        ${exam.id}
                                    </span>
                                </td>

                                <td>
                                    <span class="exam-name">
                                        <i class="bi bi-file-text me-2"
                                           style="color:#8172e9;"></i>
                                        ${exam.examName}
                                    </span>
                                </td>

                                <td>
                                    <i class="bi bi-calendar-event date-icon"></i>
                                    ${exam.examDate}
                                </td>

                            </tr>

                        </c:forEach>

                    </tbody>

                </table>

            </div>

            <!-- BACK BUTTON -->

            <a href="/dashboard" class="btn back-btn">
                <i class="bi bi-arrow-left me-2"></i>
                Back to Dashboard
            </a>

        </div>

        <!-- FOOTER -->

        <div class="footer">
            © 2026 ExamOra. All Rights Reserved.
        </div>

    </div>

</body>
</html>
