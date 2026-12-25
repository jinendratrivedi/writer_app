
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Student Leaderboard</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>

        body {
            margin: 0;
            background: #f5f2fa;
            font-family: Arial, sans-serif;
            color: #30264a;
        }

        /* MAIN CONTAINER */
        .main-container {
            max-width: 1200px;
            margin: 45px auto;
            padding: 0 20px;
        }

        /* HEADER */
        .page-header {
            background: #39265f;
            color: white;
            padding: 30px;
            border-radius: 15px;
            margin-bottom: 25px;
        }

        .page-header h2 {
            font-weight: bold;
            margin-bottom: 8px;
        }

        .page-header p {
            color: #d8cbea;
            margin-bottom: 0;
            font-size: 14px;
        }

        .header-icon {
            width: 65px;
            height: 65px;
            background: #61458e;
            color: #f6d778;
            display: flex;
            justify-content: center;
            align-items: center;
            border-radius: 15px;
            font-size: 30px;
        }

        /* LEADERBOARD CARD */
        .leaderboard-card {
            background: white;
            padding: 27px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(57,38,95,.06);
            border: 1px solid #ebe5f4;
        }

        .section-title {
            color: #39265f;
            font-weight: bold;
            margin-bottom: 7px;
        }

        .section-subtitle {
            color: #9288a4;
            font-size: 13px;
            margin-bottom: 25px;
        }

        /* TABLE */
        .table {
            margin-bottom: 0;
        }

        .table thead th {
            background: #39265f;
            color: white;
            padding: 16px 12px;
            font-size: 13px;
            white-space: nowrap;
            border-color: #514070;
        }

        .table tbody td {
            padding: 16px 12px;
            vertical-align: middle;
            font-size: 14px;
            color: #554b68;
            border-color: #eee9f4;
        }

        .table tbody tr:hover {
            background: #f8f5ff;
        }

        /* RANK */
        .rank-number {
            display: inline-flex;
            justify-content: center;
            align-items: center;
            width: 32px;
            height: 32px;
            background: #eee8f8;
            color: #63458f;
            border-radius: 8px;
            font-weight: bold;
        }

        .rank-first {
            background: #fff1c9;
            color: #b77a00;
        }

        .rank-second {
            background: #e9edf2;
            color: #687789;
        }

        .rank-third {
            background: #fbe5dc;
            color: #b65b35;
        }

        .student-name {
            font-weight: bold;
            color: #39265f;
        }

        .marks-value {
            font-weight: bold;
            color: #39265f;
        }

        .percentage-badge {
            display: inline-block;
            background: #e9e1f8;
            color: #69469d;
            padding: 7px 12px;
            border-radius: 7px;
            font-weight: bold;
            font-size: 12px;
        }

        /* EMPTY MESSAGE */
        .empty-message {
            padding: 35px !important;
            color: #9990a8 !important;
        }

        .empty-message i {
            font-size: 25px;
            display: block;
            margin-bottom: 8px;
        }

        /* BACK BUTTON */
        .back-btn {
            background: #39265f;
            color: white;
            border: none;
            padding: 11px 22px;
            border-radius: 8px;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
        }

        .back-btn:hover {
            background: #60418d;
            color: white;
        }

        /* FOOTER */
        .page-footer {
            color: #a39aae;
            font-size: 12px;
            text-align: center;
            margin-top: 25px;
        }

        /* RESPONSIVE */
        @media(max-width: 768px) {

            .main-container {
                margin-top: 20px;
                padding: 0 12px;
            }

            .page-header {
                padding: 22px;
            }

            .page-header h2 {
                font-size: 22px;
            }

            .header-icon {
                width: 48px;
                height: 48px;
                font-size: 23px;
            }

            .leaderboard-card {
                padding: 16px;
            }

            .table tbody td {
                padding: 12px 10px;
                font-size: 12px;
            }

        }

    </style>
</head>

<body>

<div class="main-container">

    <!-- HEADER -->
    <div class="page-header">

        <div class="d-flex justify-content-between align-items-center">

            <div>
                <h2>
                    <i class="bi bi-trophy-fill text-warning"></i>
                    Student Leaderboard
                </h2>

                <p>
                    Discover the top performing students and their exam results.
                </p>
            </div>

            <div class="header-icon">
                <i class="bi bi-award-fill"></i>
            </div>

        </div>

    </div>

    <!-- LEADERBOARD -->
    <div class="leaderboard-card">

        <div class="mb-3">

            <h4 class="section-title">
                <i class="bi bi-bar-chart-fill"></i>
                Top Performing Students
            </h4>

            <p class="section-subtitle">
                Student ranking based on examination performance.
            </p>

        </div>

        <div class="table-responsive">

            <table class="table table-hover text-center">

                <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Student Name</th>
                        <th>Enrollment Number</th>
                        <th>Exam</th>
                        <th>Marks</th>
                        <th>Percentage</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="student"
                               items="${students}"
                               varStatus="status">

                        <tr>

                            <!-- RANK -->
                            <td>

                                <c:choose>

                                    <c:when test="${status.count == 1}">
                                        <span class="rank-number rank-first">
                                            <i class="bi bi-trophy-fill"></i>
                                        </span>
                                    </c:when>

                                    <c:when test="${status.count == 2}">
                                        <span class="rank-number rank-second">
                                            <i class="bi bi-trophy-fill"></i>
                                        </span>
                                    </c:when>

                                    <c:when test="${status.count == 3}">
                                        <span class="rank-number rank-third">
                                            <i class="bi bi-trophy-fill"></i>
                                        </span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="rank-number">
                                            ${status.count}
                                        </span>
                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <!-- STUDENT NAME -->
                            <td class="student-name">
                                ${student.studentName}
                            </td>

                            <!-- ENROLLMENT -->
                            <td>
                                ${student.enrollmentNumber}
                            </td>

                            <!-- EXAM -->
                            <td>
                                ${student.examName}
                            </td>

                            <!-- MARKS -->
                            <td class="marks-value">
                                ${student.obtainedMarks}/${student.totalMarks}
                            </td>

                            <!-- PERCENTAGE -->
                            <td>

                                <span class="percentage-badge">

                                    <fmt:formatNumber
                                        value="${student.percentage}"
                                        maxFractionDigits="2"/>%

                                </span>

                            </td>

                        </tr>

                    </c:forEach>

                    <!-- EMPTY DATA -->
                    <c:if test="${empty students}">

                        <tr>
                            <td colspan="6" class="empty-message">

                                <i class="bi bi-inbox"></i>

                                No student marks available.

                            </td>
                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>

    </div>

    <!-- BACK BUTTON -->
    <div class="mt-4">

        <a href="${pageContext.request.contextPath}/dashboard"
           class="back-btn">

            <i class="bi bi-arrow-left"></i>
            Back to Dashboard

        </a>

    </div>

    <!-- FOOTER -->
    <div class="page-footer">
        ExamOra - Student Performance Management
    </div>

</div>

</body>
</html>
