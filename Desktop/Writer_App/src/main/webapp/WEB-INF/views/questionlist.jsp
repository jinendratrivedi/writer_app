
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Question Bank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            background: #f5f1e9;
            font-family: Arial, sans-serif;
            color: #292929;
        }

        .container-fluid {
            margin-top: 40px;
            margin-bottom: 40px;
        }

        .main-card {
            background: #ffffff;
            padding: 30px;
            border: 1px solid #e7dfd1;
            border-radius: 18px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.07);
        }

        h2 {
            color: #282828;
            font-weight: bold;
            margin-bottom: 10px;
            font-size: 30px;
        }

        .subtitle {
            color: #77716a;
            text-align: center;
            margin-bottom: 30px;
        }

        .title-line {
            width: 65px;
            height: 4px;
            background: #ed8b23;
            border-radius: 5px;
            margin: 12px auto 15px;
        }

        .table-responsive {
            border-radius: 10px;
            overflow-x: auto;
        }

        table {
            margin-top: 15px;
            min-width: 1000px;
        }

        .table {
            border-color: #e7dfd1;
        }

        .table thead th {
            background: #292929;
            color: #ffffff;
            padding: 15px 12px;
            font-size: 14px;
            font-weight: bold;
            white-space: nowrap;
            border-color: #454545;
        }

        .table tbody td {
            padding: 14px 12px;
            vertical-align: middle;
            color: #49443e;
            font-size: 14px;
        }

        .table-striped > tbody > tr:nth-of-type(odd) > * {
            background: #faf7f1;
        }

        .table tbody tr:hover > * {
            background: #fff0dc;
        }

        .total-box {
            display: inline-block;
            background: #fff0dc;
            color: #a95608;
            padding: 12px 18px;
            border-left: 4px solid #ed8b23;
            border-radius: 6px;
            margin-top: 15px;
        }

        .btn {
            padding: 11px 18px;
            border-radius: 7px;
            font-weight: bold;
            font-size: 14px;
        }

        .btn-dashboard {
            background: #292929;
            color: white;
            border: 1px solid #292929;
        }

        .btn-dashboard:hover {
            background: #454545;
            color: white;
        }

        .btn-add {
            background: #ed8b23;
            color: white;
            border: 1px solid #ed8b23;
        }

        .btn-add:hover {
            background: #c96e10;
            color: white;
        }

        .button-area {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        .empty-message {
            color: #bd3545 !important;
            font-weight: bold;
            padding: 20px !important;
        }

        @media (max-width: 768px) {
            .container-fluid {
                margin-top: 20px;
                padding-left: 12px;
                padding-right: 12px;
            }

            .main-card {
                padding: 18px;
            }

            h2 {
                font-size: 25px;
            }

            .button-area {
                flex-direction: column;
            }

            .button-area .btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<div class="container-fluid px-4">

    <div class="main-card">

        <h2 class="text-center">
            Question Bank
        </h2>

        <div class="title-line"></div>

        <p class="subtitle">
            View and manage all your examination questions.
        </p>

        <!-- Question Table -->
        <div class="table-responsive">

            <table class="table table-bordered table-striped">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Subject</th>
                        <th>Question</th>
                        <th>Option A</th>
                        <th>Option B</th>
                        <th>Option C</th>
                        <th>Option D</th>
                        <th>Correct Answer</th>
                        <th>Attachment</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="q" items="${questions}">
                        <tr>
                            <td><c:out value="${q.id}"/></td>
                            <td><c:out value="${q.subject}"/></td>
                            <td><c:out value="${q.question}"/></td>
                            <td><c:out value="${q.optionA}"/></td>
                            <td><c:out value="${q.optionB}"/></td>
                            <td><c:out value="${q.optionC}"/></td>
                            <td><c:out value="${q.optionD}"/></td>
                            <td><c:out value="${q.correctAnswer}"/></td>
                            <td><c:out value="${q.fileName}"/></td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty questions}">
                        <tr>
                            <td colspan="9" class="text-center empty-message">
                                No Questions Found
                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

        </div>

        <!-- Total Questions -->
        <div class="total-box">
            <strong>
                Total Questions:
                <c:out value="${questions.size()}" default="0"/>
            </strong>
        </div>

        <!-- Dashboard and Add Buttons -->
        <div class="button-area">

            <a href="${pageContext.request.contextPath}/dashboard"
               class="btn btn-dashboard">
                &larr; Back to Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/questionbank/add"
               class="btn btn-add">
                + Add Question
            </a>

        </div>

    </div>

</div>

</body>
</html>
