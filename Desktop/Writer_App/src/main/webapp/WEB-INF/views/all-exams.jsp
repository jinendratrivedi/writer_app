
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <title>All Exams</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        * {
            box-sizing: border-box;
        }

        /* =========================
           MAIN PAGE
        ========================= */

        body {
            margin: 0;
            background: #f1f5f3;
            font-family: 'Segoe UI', Arial, sans-serif;
            color: #1f2937;
        }

        .main-container {
            padding: 35px;
        }

        /* =========================
           PAGE HEADER
        ========================= */

        .page-title {
            font-size: 28px;
            font-weight: 750;
            color: #123c32;
            letter-spacing: -0.5px;
        }

        .page-title i {
            color: #059669;
        }

        .page-subtitle {
            color: #82918b;
            font-size: 14px;
            margin-top: 8px;
        }

        /* =========================
           CREATE BUTTON
        ========================= */

        .create-btn {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            background: #047857;
            color: white;
            padding: 12px 19px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 650;
            box-shadow: 0 5px 14px rgba(4,120,87,0.15);
            transition: 0.3s;
        }

        .create-btn:hover {
            background: #065f46;
            color: white;
            transform: translateY(-3px);
        }

        /* =========================
           EXAM MAIN CARD
        ========================= */

        .exam-card {
            background: white;
            border: 1px solid #e2ebe6;
            border-radius: 13px;
            padding: 27px;
            box-shadow: 0 4px 20px rgba(15,60,45,0.04);
        }

        .exam-card h5 {
            color: #123c32;
            font-size: 19px;
            font-weight: 750;
        }

        .exam-card .record-badge {
            background: #d1fae5;
            color: #047857;
            font-size: 11px;
            padding: 8px 13px;
            border-radius: 6px;
            font-weight: 650;
        }

        /* =========================
           TABLE DESIGN
        ========================= */

        .table {
            border-collapse: separate;
            border-spacing: 0 10px;
            margin-bottom: 0;
        }

        .table thead th {
            background: #123c32;
            color: white;
            padding: 17px 15px;
            font-size: 12px;
            font-weight: 650;
            border: none;
            white-space: nowrap;
        }

        .table thead th:first-child {
            border-radius: 8px 0 0 8px;
        }

        .table thead th:last-child {
            border-radius: 0 8px 8px 0;
        }

        /* TABLE ROWS */

        .table tbody td {
            background: #f8fbf9;
            padding: 17px 15px;
            font-size: 13px;
            color: #52635a;
            vertical-align: middle;
            border-top: 1px solid #e9f0eb;
            border-bottom: 1px solid #e9f0eb;
            transition: 0.25s;
        }

        .table tbody td:first-child {
            border-left: 1px solid #e9f0eb;
            border-radius: 8px 0 0 8px;
        }

        .table tbody td:last-child {
            border-right: 1px solid #e9f0eb;
            border-radius: 0 8px 8px 0;
        }

        .table tbody tr:hover td {
            background: #ecfdf5;
            border-color: #a7f3d0;
        }

        /* =========================
           EXAM ID
        ========================= */

        .exam-id {
            display: inline-block;
            background: #d1fae5;
            color: #047857;
            padding: 7px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 750;
        }

        /* =========================
           EXAM NAME
        ========================= */

        .exam-name {
            color: #123c32;
            font-weight: 700;
        }

        /* =========================
           SUBJECT BADGE
        ========================= */

        .subject-badge {
            background: #e0f2fe;
            color: #0369a1;
            padding: 7px 11px;
            font-size: 11px;
            border-radius: 6px;
            font-weight: 650;
        }

        /* =========================
           DURATION
        ========================= */

        .duration-icon {
            color: #059669;
            margin-right: 5px;
        }

        /* =========================
           EDIT BUTTON
        ========================= */

        .edit-btn {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: #ecfdf5;
            color: #047857;
            border: 1px solid #bbf7d0;
            padding: 8px 12px;
            border-radius: 7px;
            text-decoration: none;
            font-size: 12px;
            font-weight: 650;
            margin-right: 5px;
            transition: 0.3s;
        }

        .edit-btn:hover {
            background: #047857;
            color: white;
            border-color: #047857;
        }

        /* =========================
           DELETE BUTTON
        ========================= */

        .delete-btn {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: #fff1f2;
            color: #e11d48;
            border: 1px solid #fecdd3;
            padding: 8px 12px;
            border-radius: 7px;
            font-size: 12px;
            font-weight: 650;
            transition: 0.3s;
        }

        .delete-btn:hover {
            background: #e11d48;
            color: white;
            border-color: #e11d48;
        }

        /* =========================
           EMPTY STATE
        ========================= */

        .empty-state {
            background: #f8fbf9;
            border: 1px dashed #a7cbb8;
            border-radius: 10px;
            padding: 45px 15px !important;
        }

        .empty-state i {
            color: #059669;
            font-size: 45px;
        }

        .empty-state h6 {
            color: #123c32;
            font-size: 16px;
            font-weight: 700;
            margin-top: 15px;
        }

        .empty-state p {
            color: #82918b;
            font-size: 13px;
        }

        /* =========================
           BACK BUTTON
        ========================= */

        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: #047857;
            text-decoration: none;
            font-size: 14px;
            font-weight: 700;
            transition: 0.3s;
        }

        .back-btn:hover {
            color: #064e3b;
            transform: translateX(-4px);
        }

        /* =========================
           RESPONSIVE DESIGN
        ========================= */

        @media (max-width: 768px) {

            .main-container {
                padding: 18px 12px;
            }

            .exam-card {
                padding: 15px;
            }

            .page-title {
                font-size: 23px;
            }

            .create-btn {
                padding: 10px 14px;
            }

            .table tbody td {
                padding: 13px 11px;
            }

            .edit-btn,
            .delete-btn {
                margin-bottom: 5px;
            }

        }

        @media (max-width: 480px) {

            .page-title {
                font-size: 21px;
            }

            .page-subtitle {
                font-size: 12px;
            }

            .exam-card h5 {
                font-size: 16px;
            }

        }

    </style>

</head>

<body>

<div class="container-fluid main-container">

    <!-- PAGE HEADER -->

    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

        <div>

            <h2 class="page-title">

                <i class="bi bi-journal-check"></i>
                All Exams

            </h2>

            <p class="page-subtitle mb-0">
                View, manage and organize all your examinations.
            </p>

        </div>

        <a href="${pageContext.request.contextPath}/exam/new"
           class="create-btn">

            <i class="bi bi-plus-lg"></i>
            Create New Exam

        </a>

    </div>


    <!-- EXAM TABLE CARD -->

    <div class="exam-card">

        <div class="d-flex justify-content-between align-items-center mb-4">

            <h5 class="mb-0">
                <i class="bi bi-list-check me-2"></i>
                Examination List
            </h5>

            <span class="record-badge">
                All Records
            </span>

        </div>


        <!-- TABLE -->

        <div class="table-responsive">

            <table class="table align-middle">

                <thead>

                    <tr>

                        <th>ID</th>

                        <th>Exam Name</th>

                        <th>Subject</th>

                        <th>Duration</th>

                        <th>Total Marks</th>

                        <th class="text-center">Action</th>

                    </tr>

                </thead>


                <tbody>

                    <!-- DISPLAY ALL EXAMS -->

                    <c:forEach var="exam" items="${exams}">

                        <tr>

                            <!-- EXAM ID -->

                            <td>

                                <span class="exam-id">
                                    ${exam.id}
                                </span>

                            </td>


                            <!-- EXAM NAME -->

                            <td class="exam-name">

                                ${exam.examName}

                            </td>


                            <!-- SUBJECT -->

                            <td>

                                <span class="subject-badge">
                                    ${exam.subject}
                                </span>

                            </td>


                            <!-- DURATION -->

                            <td>

                                <i class="bi bi-clock duration-icon"></i>

                                ${exam.duration} Minutes

                            </td>


                            <!-- TOTAL MARKS -->

                            <td class="exam-name">

                                ${exam.totalMarks}

                            </td>


                            <!-- ACTION BUTTONS -->

                            <td class="text-center">

                                <!-- EDIT -->

                                <a href="${pageContext.request.contextPath}/exam/edit/${exam.id}"
                                   class="edit-btn">

                                    <i class="bi bi-pencil-square"></i>
                                    Edit

                                </a>


                                <!-- DELETE -->

                                <form action="${pageContext.request.contextPath}/exam/delete/${exam.id}"
                                      method="post"
                                      style="display:inline;"
                                      onsubmit="return confirm('Are you sure you want to delete this exam?');">

                                    <button type="submit" class="delete-btn">

                                        <i class="bi bi-trash"></i>
                                        Delete

                                    </button>

                                </form>

                            </td>

                        </tr>

                    </c:forEach>


                    <!-- NO EXAMS FOUND -->

                    <c:if test="${empty exams}">

                        <tr>

                            <td colspan="6" class="text-center empty-state">

                                <i class="bi bi-folder2-open"></i>

                                <h6>No Exams Found</h6>

                                <p>
                                    Create your first exam to get started.
                                </p>

                                <a href="${pageContext.request.contextPath}/exam/new"
                                   class="create-btn">

                                    <i class="bi bi-plus-lg"></i>
                                    Create New Exam

                                </a>

                            </td>

                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>

    </div>


    <!-- BACK TO DASHBOARD -->

    <div class="mt-4">

        <a href="${pageContext.request.contextPath}/dashboard"
           class="back-btn">

            <i class="bi bi-arrow-left"></i>
            Back to Dashboard

        </a>

    </div>

</div>

</body>
</html>
