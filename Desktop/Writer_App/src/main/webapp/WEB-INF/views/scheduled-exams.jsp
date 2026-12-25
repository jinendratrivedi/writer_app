
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Scheduled Exams - ExamOra</title>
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
            background: #f8f1ed;
            font-family: Arial, sans-serif;
            color: #392b30;
        }

        .main-card {
            background: #ffffff;
            border-radius: 18px;
            padding: 32px;
            border-top: 6px solid #963e59;
            box-shadow: 0 10px 30px rgba(75, 35, 48, 0.09);
        }

        .page-title {
            color: #652d43;
            font-size: 29px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .page-subtitle {
            color: #8d7b80;
            font-size: 15px;
        }

        .schedule-btn {
            background: #963e59;
            color: white;
            border: 1px solid #963e59;
            padding: 11px 18px;
            border-radius: 8px;
            font-weight: bold;
        }

        .schedule-btn:hover {
            background: #742d44;
            color: white;
        }

        .exam-card {
            background: #fffdfc;
            border: 1px solid #ead9dc;
            border-radius: 13px;
            padding: 23px;
            height: 100%;
            box-shadow: 0 4px 12px rgba(75, 35, 48, 0.04);
        }

        .exam-badge {
            background: #f6e3e9;
            color: #963e59;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .exam-date {
            color: #a34c68;
            font-weight: bold;
            font-size: 14px;
        }

        .exam-name {
            color: #512b3b;
            font-size: 19px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .exam-subject {
            color: #927f85;
            font-size: 14px;
        }

        .exam-card hr {
            border-color: #ead9dc;
            margin: 18px 0;
        }

        .exam-info {
            color: #64545a;
            font-size: 14px;
            margin-bottom: 13px;
        }

        .exam-info strong {
            color: #512b3b;
        }

        .edit-btn {
            background: #f4e5e9;
            color: #963e59;
            border: 1px solid #e8cbd4;
            border-radius: 6px;
            padding: 7px 15px;
            font-weight: bold;
        }

        .edit-btn:hover {
            background: #963e59;
            color: white;
        }

        .delete-btn {
            background: #fff0ed;
            color: #c34a43;
            border: 1px solid #f0cfca;
            border-radius: 6px;
            padding: 7px 15px;
            font-weight: bold;
        }

        .delete-btn:hover {
            background: #c34a43;
            color: white;
        }

        .empty-alert {
            background: #fdf1e8;
            color: #87532f;
            border: 1px solid #f0d8c3;
            border-radius: 10px;
            padding: 20px;
        }

        .dashboard-btn {
            background: #493a40;
            color: white;
            border: 1px solid #493a40;
            border-radius: 8px;
            padding: 10px 18px;
            font-weight: bold;
        }

        .dashboard-btn:hover {
            background: #30252a;
            color: white;
        }

        @media (max-width: 576px) {
            .main-card {
                padding: 22px 16px;
            }

            .page-title {
                font-size: 24px;
            }

            .schedule-btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<div class="container py-5">

    <div class="main-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <div>
                <h2 class="page-title">Scheduled Exams</h2>
                <p class="page-subtitle mb-0">
                    All upcoming examinations
                </p>
            </div>

            <a href="${pageContext.request.contextPath}/exam/new"
               class="btn schedule-btn">
                + Schedule Exam
            </a>

        </div>

        <c:choose>

            <c:when test="${empty exams}">

                <div class="empty-alert">
                    <strong>No upcoming scheduled exams found.</strong>
                    <br>
                    Click Schedule Exam to create one.
                </div>

            </c:when>

            <c:otherwise>

                <div class="row g-4">

                    <c:forEach var="exam" items="${exams}">

                        <div class="col-md-6 col-lg-4">

                            <div class="exam-card">

                                <div class="d-flex justify-content-between align-items-center mb-3">

                                    <span class="exam-badge">
                                        Upcoming
                                    </span>

                                    <span class="exam-date">
                                        <c:out value="${exam.examDate}"/>
                                    </span>

                                </div>

                                <h5 class="exam-name">
                                    <c:out value="${exam.examName}"/>
                                </h5>

                                <p class="exam-subject">
                                    <c:out value="${exam.subject}"/>
                                </p>

                                <hr>

                                <p class="exam-info">
                                    <strong>Duration:</strong>
                                    <c:out value="${exam.duration}"/> minutes
                                </p>

                                <p class="exam-info">
                                    <strong>Total Marks:</strong>
                                    <c:out value="${exam.totalMarks}"/>
                                </p>

                                <div class="d-flex gap-2 mt-3">

                                    <a href="${pageContext.request.contextPath}/exam/edit/${exam.id}"
                                       class="btn btn-sm edit-btn">
                                        Edit
                                    </a>

                                    <a href="${pageContext.request.contextPath}/exam/delete/${exam.id}"
                                       class="btn btn-sm delete-btn"
                                       onclick="return confirm('Delete this exam?')">
                                        Delete
                                    </a>

                                </div>

                            </div>

                        </div>

                    </c:forEach>

                </div>

            </c:otherwise>

        </c:choose>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn dashboard-btn mt-4">
            ← Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>
