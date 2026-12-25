
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ExamOra - Update Exam</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body {
    background: #eef3ed;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: Arial, sans-serif;
    padding: 30px 15px;
}

.form-box {
    background: #ffffff;
    padding: 35px;
    border-radius: 18px;
    width: 100%;
    max-width: 480px;
    border: 1px solid #dce7dc;
    box-shadow: 0 8px 25px rgba(25, 70, 40, 0.12);
}

.form-header {
    text-align: center;
    margin-bottom: 28px;
}

.form-header .icon {
    background: #e2f0e5;
    color: #247342;
    width: 60px;
    height: 60px;
    border-radius: 15px;
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 0 auto 15px;
    font-size: 28px;
}

h2 {
    color: #194d30;
    font-weight: bold;
    margin-bottom: 8px;
}

.subtitle {
    color: #829087;
    font-size: 14px;
}

.form-label {
    color: #344d3c;
    font-weight: 600;
    margin-bottom: 7px;
}

.form-control {
    height: 45px;
    border: 1px solid #d5e1d7;
    border-radius: 8px;
    margin-bottom: 17px;
    padding: 10px 13px;
}

.form-control:focus {
    border-color: #398456;
    box-shadow: 0 0 0 3px rgba(57, 132, 86, 0.12);
}

.btn-update {
    width: 100%;
    background: #247342;
    color: white;
    padding: 12px;
    border: none;
    border-radius: 8px;
    font-weight: bold;
    margin-top: 5px;
}

.btn-update:hover {
    background: #195b32;
    color: white;
}

.back-link {
    color: #247342;
    text-decoration: none;
    font-weight: 600;
    font-size: 14px;
}

.back-link:hover {
    color: #143e25;
    text-decoration: underline;
}

@media (max-width: 500px) {
    .form-box {
        padding: 25px 20px;
    }
}

</style>

</head>

<body>

<div class="form-box">

    <div class="form-header">

        <div class="icon">
            ✎
        </div>

        <h2>Update Exam</h2>

        <p class="subtitle">
            Edit your exam information below
        </p>

    </div>

    <form action="${pageContext.request.contextPath}/exam/update"
          method="post">

        <input type="hidden" name="id" value="${exam.id}">

        <label class="form-label">Exam Name</label>

        <input type="text"
               name="examName"
               value="${exam.examName}"
               class="form-control"
               placeholder="Enter exam name"
               required>


        <label class="form-label">Subject</label>

        <input type="text"
               name="subject"
               value="${exam.subject}"
               class="form-control"
               placeholder="Enter subject"
               required>


        <label class="form-label">Exam Date</label>

        <input type="date"
               name="examDate"
               value="${exam.examDate}"
               class="form-control"
               required>


        <label class="form-label">Duration (Minutes)</label>

        <input type="number"
               name="duration"
               value="${exam.duration}"
               class="form-control"
               placeholder="Enter duration"
               required>


        <label class="form-label">Total Marks</label>

        <input type="number"
               name="totalMarks"
               value="${exam.totalMarks}"
               class="form-control"
               placeholder="Enter total marks"
               required>


        <button type="submit" class="btn-update">
            Update Exam
        </button>

    </form>

    <div class="text-center mt-4">
        <a href="${pageContext.request.contextPath}/exams"
           class="back-link">
            ← Back to All Exams
        </a>
    </div>

</div>

</body>
</html>
