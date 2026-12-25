
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Question Bank</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #eeeafd;
            margin: 0;
            padding: 35px 20px;
            color: #292344;
        }

        .container {
            width: 95%;
            max-width: 1400px;
            margin: auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(48, 35, 90, 0.10);
        }

        h1 {
            color: #39266f;
            font-size: 30px;
            margin-bottom: 10px;
        }

        p {
            color: #77718b;
            font-size: 15px;
        }

        .add-btn {
            display: inline-block;
            background: #6c4bc3;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 8px;
            margin: 15px 0 25px;
            font-weight: bold;
        }

        .add-btn:hover {
            background: #51359e;
        }

        h2 {
            color: #39266f;
            font-size: 22px;
            margin-bottom: 18px;
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
            border-radius: 10px;
        }

        table {
            width: 100%;
            min-width: 1000px;
            border-collapse: collapse;
        }

        th {
            background: #39266f;
            color: white;
            padding: 15px 12px;
            text-align: left;
            font-size: 14px;
        }

        td {
            padding: 14px 12px;
            border-bottom: 1px solid #e8e3f3;
            color: #514b65;
            font-size: 14px;
        }

        tr:nth-child(even) {
            background: #f8f6ff;
        }

        tr:hover {
            background: #eee9fc;
        }

        .edit-btn,
        .delete-btn {
            display: inline-block;
            padding: 8px 12px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 13px;
            font-weight: bold;
            margin: 2px;
        }

        .edit-btn {
            background: #e6ddff;
            color: #51359e;
        }

        .delete-btn {
            background: #ffe1e5;
            color: #c52e48;
        }

        .empty-box {
            background: #f8f6ff;
            border: 1px dashed #b9a8e8;
            padding: 25px;
            text-align: center;
            border-radius: 10px;
            margin-bottom: 20px;
        }

        .empty-box h3 {
            color: #51359e;
            margin-top: 0;
        }

        .back-btn {
            display: inline-block;
            margin-top: 25px;
            color: #6c4bc3;
            text-decoration: none;
            font-weight: bold;
        }

        .back-btn:hover {
            color: #39266f;
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Question Bank</h1>

    <p>Manage all your examination questions here.</p>

    <a class="add-btn"
       href="${pageContext.request.contextPath}/questionbank/add">
       + Add New Question
    </a>

    <h2>All Questions</h2>

    <c:if test="${empty questions}">
        <div class="empty-box">
            <h3>No Questions Available!</h3>
            <p>Please click Add New Question to create your first question.</p>
        </div>
    </c:if>

    <c:if test="${not empty questions}">

        <div class="table-wrapper">

            <table>

                <tr>
                    <th>ID</th>
                    <th>Subject</th>
                    <th>Question</th>
                    <th>Option A</th>
                    <th>Option B</th>
                    <th>Option C</th>
                    <th>Option D</th>
                    <th>Correct Answer</th>
                    <th>Action</th>
                </tr>

                <c:forEach var="q" items="${questions}">

                    <tr>
                        <td>${q.id}</td>
                        <td>${q.subject}</td>
                        <td>${q.question}</td>
                        <td>${q.optionA}</td>
                        <td>${q.optionB}</td>
                        <td>${q.optionC}</td>
                        <td>${q.optionD}</td>
                        <td>${q.correctAnswer}</td>

                        <td>
                            <a href="${pageContext.request.contextPath}/questionbank/edit/${q.id}"
                               class="edit-btn">
                                Edit
                            </a>

                            <a href="${pageContext.request.contextPath}/questionbank/delete/${q.id}"
                               class="delete-btn"
                               onclick="return confirm('Are you sure you want to delete this question?')">
                                Delete
                            </a>
                        </td>
                    </tr>

                </c:forEach>

            </table>

        </div>

    </c:if>

    <a class="back-btn"
       href="${pageContext.request.contextPath}/home">
       ← Back to Home
    </a>

</div>

</body>
</html>
