
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Upcoming Exams</title>

<style>

/* MAIN CARD */

.section-card {
    background: #ffffff;
    border: 1px solid #e5e7eb;
    border-radius: 18px;
    padding: 25px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.05);
    font-family: Arial, sans-serif;
}

/* HEADER */

.exam-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 22px;
}

.exam-header strong {
    font-size: 20px;
    color: #1e293b;
}

.view-all {
    text-decoration: none;
    color: #6366f1;
    background: #eef2ff;
    padding: 8px 15px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: bold;
}

.view-all:hover {
    background: #6366f1;
    color: white;
}

/* EXAM ITEM */

.exam-item {
    background: linear-gradient(120deg, #f8faff, #ffffff);
    border: 1px solid #e2e8f0;
    border-left: 5px solid #6366f1;
    border-radius: 13px;
    padding: 18px;
    margin-bottom: 15px;
    transition: 0.3s;
}

.exam-item:hover {
    transform: translateY(-4px);
    box-shadow: 0 8px 20px rgba(99,102,241,0.12);
    border-left-color: #8b5cf6;
}

/* EXAM NAME */

.exam-name {
    font-size: 17px;
    font-weight: bold;
    color: #1e293b;
    margin-bottom: 15px;
}

/* EXAM DETAILS */

.exam-info {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    align-items: center;
}

.exam-detail {
    background: white;
    border: 1px solid #e2e8f0;
    color: #475569;
    padding: 8px 11px;
    border-radius: 7px;
    font-size: 12px;
}

/* CREATED BADGE */

.tag {
    background: #dcfce7;
    color: #15803d;
    padding: 7px 12px;
    border-radius: 7px;
    font-size: 12px;
    font-weight: bold;
}

/* EMPTY STATE */

.performer {
    text-align: center;
    padding: 40px 15px;
    background: #f8faff;
    border: 1px dashed #c7d2fe;
    border-radius: 13px;
}

.performer i {
    font-size: 45px;
    color: #818cf8;
    display: block;
    margin-bottom: 15px;
}

.performer strong {
    display: block;
    font-size: 17px;
    color: #1e293b;
    margin-bottom: 8px;
}

.performer small {
    display: block;
    color: #64748b;
    margin-bottom: 20px;
}

.leaderboard-btn {
    display: inline-block;
    text-decoration: none;
    background: linear-gradient(135deg, #6366f1, #8b5cf6);
    color: white;
    padding: 11px 18px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: bold;
}

.leaderboard-btn:hover {
    color: white;
    background: #4f46e5;
}

/* MOBILE RESPONSIVE */

@media (max-width: 600px) {

    .section-card {
        padding: 15px;
    }

    .exam-header strong {
        font-size: 17px;
    }

    .exam-info {
        gap: 7px;
    }

    .exam-detail {
        font-size: 11px;
    }

}

</style>

</head>

<body>

<div class="col-lg-7">

    <div class="section-card">

        <!-- HEADER -->

        <div class="exam-header">

            <strong>Upcoming Exams</strong>

            <a href="${pageContext.request.contextPath}/exams"
               class="view-all">
                View All →
            </a>

        </div>

        <!-- EXAM LIST -->

        <c:choose>

            <c:when test="${not empty upcomingExams}">

                <c:forEach var="exam" items="${upcomingExams}">

                    <div class="exam-item">

                        <div class="exam-name">
                            ${exam.examName}
                        </div>

                        <div class="exam-info">

                            <span class="tag">
                                Created
                            </span>

                            <span class="exam-detail">
                                Subject: ${exam.subject}
                            </span>

                            <span class="exam-detail">
                                Duration: ${exam.duration} minutes
                            </span>

                            <span class="exam-detail">
                                Total Marks: ${exam.totalMarks}
                            </span>

                        </div>

                    </div>

                </c:forEach>

            </c:when>

            <!-- NO EXAMS -->

            <c:otherwise>

                <div class="performer">

                    <i class="bi bi-calendar-x"></i>

                    <strong>No Exams Created</strong>

                    <small>
                        Create your first exam to see it here.
                    </small>

                    <a href="${pageContext.request.contextPath}/exam/new"
                       class="leaderboard-btn">

                        + Create New Exam

                    </a>

                </div>

            </c:otherwise>

        </c:choose>

    </div>

</div>

</body>
</html>
