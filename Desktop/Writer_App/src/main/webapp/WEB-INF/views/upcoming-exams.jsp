
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Draft Exams</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #eef0f7;
            font-family: Arial, sans-serif;
            color: #25243a;
        }

        .main-container {
            max-width: 1150px;
            margin: auto;
        }

        .header {
            background: #30265c;
            color: white;
            padding: 35px;
            border-radius: 12px;
            border-left: 7px solid #8b7cf6;
        }

        .header h2 {
            font-size: 30px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .header p {
            color: #d7d2f0;
        }

        .section-heading {
            font-weight: bold;
            color: #30265c;
        }

        .total-badge {
            background: #e0dcff;
            color: #5141a3;
            padding: 10px 18px;
            border-radius: 8px;
            font-weight: bold;
        }

        .draft-card {
            background: #ffffff;
            padding: 24px;
            border-radius: 12px;
            margin-bottom: 24px;
            border: 1px solid #e1def0;
            box-shadow: 0 5px 18px rgba(48, 38, 92, 0.06);
            height: calc(100% - 24px);
        }

        .draft-label {
            background: #eeeaff;
            color: #5945b5;
            padding: 7px 13px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .exam-id {
            color: #85829a;
            font-size: 13px;
        }

        .exam-title {
            color: #30265c;
            font-weight: bold;
            margin-top: 20px;
            min-height: 25px;
        }

        .details {
            background: #f7f6fc;
            padding: 14px;
            border-radius: 8px;
            margin-top: 18px;
        }

        .details p {
            margin-bottom: 12px;
            font-size: 14px;
            color: #55536a;
        }

        .details p:last-child {
            margin-bottom: 0;
        }

        .details strong {
            color: #30265c;
        }

        .card-actions {
            border-top: 1px solid #eeeaf7;
            padding-top: 18px;
            margin-top: 20px;
        }

        .btn-edit {
            background: #5141a3;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 6px;
        }

        .btn-edit:hover {
            background: #392b80;
            color: white;
        }

        .btn-delete {
            background: #ffe7eb;
            color: #c12d4b;
            border: none;
            padding: 8px 20px;
            border-radius: 6px;
        }

        .btn-delete:hover {
            background: #c12d4b;
            color: white;
        }

        .empty-box {
            background: white;
            padding: 45px 25px;
            text-align: center;
            border-radius: 12px;
            border: 1px dashed #aaa2d0;
        }

        .empty-box h5 {
            color: #30265c;
            font-weight: bold;
        }

        .empty-box p {
            color: #77748b;
        }

        .btn-create {
            background: #5141a3;
            color: white;
            padding: 10px 22px;
            border-radius: 7px;
            text-decoration: none;
        }

        .btn-create:hover {
            background: #392b80;
            color: white;
        }

        .btn-dashboard {
            background: #ffffff;
            color: #5141a3;
            border: 1px solid #5141a3;
            padding: 10px 20px;
            border-radius: 7px;
            text-decoration: none;
        }

        .btn-dashboard:hover {
            background: #5141a3;
            color: white;
        }

        @media (max-width: 576px) {
            .header {
                padding: 25px 20px;
            }

            .header h2 {
                font-size: 24px;
            }

            .draft-card {
                padding: 18px;
            }

            .section-heading {
                font-size: 19px;
            }
        }
    </style>
</head>

<body>

<div class="container py-5 main-container">

    <!-- Header -->
    <div class="header mb-5">
        <h2>📝 Draft Exams</h2>
        <p class="mb-0">Manage and update your saved examination drafts.</p>
    </div>

    <!-- Section Heading -->
    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">

        <h4 class="section-heading mb-0">Your Draft Exams</h4>

        <span class="total-badge">
            Total Drafts: ${draftCount}
        </span>

    </div>

    <!-- Draft Exam Conditions -->
    <c:choose>

        <!-- Empty Draft List -->
        <c:when test="${empty exams}">

            <div class="empty-box">

                <h5>No Draft Exams Available!</h5>

                <p class="mt-2">
                    Save an exam as a draft to display it here.
                </p>

                <a href="${pageContext.request.contextPath}/exam/new"
                   class="btn-create d-inline-block mt-3">
                    + Create New Exam
                </a>

            </div>

        </c:when>

        <!-- Draft Exam List -->
        <c:otherwise>

            <div class="row">

                <c:forEach var="exam" items="${exams}">

                    <div class="col-md-6 col-lg-4">

                        <div class="draft-card">

                            <!-- Card Header -->
                            <div class="d-flex justify-content-between align-items-center">

                                <span class="draft-label">DRAFT</span>

                                <small class="exam-id">
                                    ID: ${exam.id}
                                </small>

                            </div>

                            <!-- Exam Name -->
                            <h5 class="exam-title">
                                <c:out value="${exam.examName}"/>
                            </h5>

                            <!-- Exam Details -->
                            <div class="details">

                                <p>
                                    <strong>Subject:</strong>
                                    <c:out value="${exam.subject}"/>
                                </p>

                                <p>
                                    <strong>Exam Date:</strong>
                                    ${exam.examDate}
                                </p>

                                <p>
                                    <strong>Duration:</strong>
                                    ${exam.duration} Minutes
                                </p>

                                <p>
                                    <strong>Total Marks:</strong>
                                    ${exam.totalMarks}
                                </p>

                            </div>

                            <!-- Action Buttons -->
                            <div class="card-actions d-flex gap-2">

                                <a href="${pageContext.request.contextPath}/exam/edit/${exam.id}"
                                   class="btn btn-edit btn-sm">
                                    Edit
                                </a>

                                <a href="${pageContext.request.contextPath}/exam/delete-draft/${exam.id}"
                                   class="btn btn-delete btn-sm"
                                   onclick="return confirm('Delete this draft?');">
                                    Delete
                                </a>

                            </div>

                        </div>

                    </div>

                </c:forEach>

            </div>

        </c:otherwise>

    </c:choose>

    <!-- Dashboard Button -->
    <a href="${pageContext.request.contextPath}/dashboard"
       class="btn-dashboard d-inline-block mt-3">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>
