
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Question Saved</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            background: #eaf1f8;
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .success-box {
            width: 100%;
            max-width: 650px;
            padding: 45px 40px;
            background: #ffffff;
            border-radius: 18px;
            text-align: center;
            border-top: 6px solid #13a89e;
            box-shadow: 0 12px 35px rgba(20, 45, 75, 0.12);
        }

        .success-icon {
            width: 85px;
            height: 85px;
            margin: 0 auto 22px;
            background: #d8f5ef;
            color: #0c968b;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 45px;
            font-weight: bold;
        }

        h2 {
            color: #172e4d;
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .description {
            color: #78869a;
            font-size: 15px;
            margin-bottom: 30px;
        }

        .question-details {
            background: #f2f7fb;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 25px;
            text-align: left;
            border: 1px solid #e0eaf2;
        }

        .detail-row {
            margin-bottom: 15px;
            color: #44566c;
            font-size: 15px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        .detail-row:last-child {
            margin-bottom: 0;
        }

        .detail-row strong {
            color: #172e4d;
        }

        .btn {
            padding: 12px 20px;
            margin: 7px;
            border-radius: 7px;
            font-size: 14px;
            font-weight: bold;
            text-decoration: none;
        }

        .btn-add {
            background: #13a89e;
            color: white;
            border: 1px solid #13a89e;
        }

        .btn-add:hover {
            background: #0c8179;
            color: white;
        }

        .btn-view {
            background: #172e4d;
            color: white;
            border: 1px solid #172e4d;
        }

        .btn-view:hover {
            background: #29466b;
            color: white;
        }

        @media (max-width: 576px) {
            .success-box {
                padding: 30px 20px;
            }

            h2 {
                font-size: 23px;
            }

            .button-area .btn {
                display: block;
                width: 100%;
                margin: 10px 0;
            }
        }
    </style>
</head>

<body>

<div class="success-box">

    <div class="success-icon">
        &#10003;
    </div>

    <h2>Question Saved Successfully!</h2>

    <p class="description">
        Your question has been successfully added to the Question Bank.
    </p>

    <div class="question-details">

        <div class="detail-row">
            <strong>Subject:</strong>
            ${subject}
        </div>

        <div class="detail-row">
            <strong>Question:</strong>
            ${question}
        </div>

    </div>

    <div class="button-area">

        <a href="${pageContext.request.contextPath}/questionbank/add"
           class="btn btn-add">
           + Add Another Question
        </a>

        <a href="${pageContext.request.contextPath}/questionbank/list"
           class="btn btn-view">
           View Question Bank
        </a>

    </div>

</div>

</body>
</html>
