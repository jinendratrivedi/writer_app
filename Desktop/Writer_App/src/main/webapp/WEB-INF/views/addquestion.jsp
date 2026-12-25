
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>

    <title>Add New Question</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            margin: 0;
            padding: 30px;
            color: #1e293b;
        }

        /* MAIN CONTAINER */

        .container {
            max-width: 750px;
            margin: 20px auto;
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 8px 30px rgba(0,0,0,0.07);
        }

        /* HEADER */

        .form-header {
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            padding: 28px 35px;
            color: white;
        }

        .form-header h2 {
            margin: 0;
            font-size: 24px;
        }

        .form-header p {
            margin: 9px 0 0;
            font-size: 13px;
            color: #e0e7ff;
        }

        /* FORM BODY */

        .form-body {
            padding: 30px 35px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 9px;
        }

        /* INPUT FIELDS */

        input, textarea, select {
            width: 100%;
            padding: 13px 15px;
            border: 1px solid #dbe1eb;
            border-radius: 9px;
            font-size: 14px;
            color: #334155;
            background: #fbfcff;
            outline: none;
            transition: 0.3s;
        }

        input:focus,
        textarea:focus,
        select:focus {
            border-color: #6366f1;
            background: white;
            box-shadow: 0 0 0 3px rgba(99,102,241,0.10);
        }

        textarea {
            resize: vertical;
            min-height: 110px;
        }

        input::placeholder,
        textarea::placeholder {
            color: #a0a9b8;
        }

        /* OPTIONS SECTION */

        .options-title {
            font-size: 16px;
            font-weight: bold;
            color: #1e293b;
            margin: 28px 0 18px;
            padding-bottom: 12px;
            border-bottom: 1px solid #e9edf5;
        }

        .option-box {
            background: #f8faff;
            border: 1px solid #e5eaf5;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 13px;
        }

        .option-label {
            font-size: 13px;
            font-weight: bold;
            color: #6366f1;
            margin-bottom: 9px;
        }

        .option-box input {
            background: white;
        }

        /* CORRECT ANSWER */

        .answer-section {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            border-radius: 11px;
            padding: 18px;
            margin-top: 25px;
        }

        .answer-section label {
            color: #15803d;
        }

        /* BUTTONS */

        .button-group {
            display: flex;
            gap: 12px;
            margin-top: 28px;
        }

        button {
            padding: 13px 22px;
            border: none;
            border-radius: 9px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .save {
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            color: white;
            flex: 1;
        }

        .save:hover {
            background: #4338ca;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(79,70,229,0.25);
        }

        .reset {
            background: #f1f5f9;
            color: #475569;
        }

        .reset:hover {
            background: #e2e8f0;
        }

        /* BACK LINK */

        .back {
            display: inline-block;
            margin-top: 25px;
            text-decoration: none;
            color: #6366f1;
            font-size: 14px;
            font-weight: bold;
        }

        .back:hover {
            color: #4338ca;
        }

        /* RESPONSIVE */

        @media (max-width: 600px) {

            body {
                padding: 12px;
            }

            .form-header {
                padding: 23px;
            }

            .form-body {
                padding: 22px;
            }

            .form-header h2 {
                font-size: 20px;
            }

            .button-group {
                flex-direction: column;
            }

            .save, .reset {
                width: 100%;
            }

        }

    </style>

</head>

<body>

<%@ include file="sidebar.jsp" %>

<div class="container">

    <!-- HEADER -->

    <div class="form-header">

        <h2>+ Add New Question</h2>

        <p>Create a new question for your examination question bank.</p>

    </div>

    <!-- FORM -->

    <div class="form-body">

        <form action="${pageContext.request.contextPath}/questionbank/save"
              method="post">

            <!-- SUBJECT -->

            <div class="form-group">

                <label>Subject Name</label>

                <input type="text"
                       name="subject"
                       placeholder="Enter Subject Name"
                       required>

            </div>

            <!-- QUESTION -->

            <div class="form-group">

                <label>Question</label>

                <textarea name="question"
                          rows="4"
                          placeholder="Write your question here..."
                          required></textarea>

            </div>

            <!-- OPTIONS -->

            <div class="options-title">
                Multiple Choice Options
            </div>

            <div class="option-box">

                <div class="option-label">OPTION A</div>

                <input type="text"
                       name="optionA"
                       placeholder="Enter Option A"
                       required>

            </div>

            <div class="option-box">

                <div class="option-label">OPTION B</div>

                <input type="text"
                       name="optionB"
                       placeholder="Enter Option B"
                       required>

            </div>

            <div class="option-box">

                <div class="option-label">OPTION C</div>

                <input type="text"
                       name="optionC"
                       placeholder="Enter Option C"
                       required>

            </div>

            <div class="option-box">

                <div class="option-label">OPTION D</div>

                <input type="text"
                       name="optionD"
                       placeholder="Enter Option D"
                       required>

            </div>

            <!-- CORRECT ANSWER -->

            <div class="answer-section">

                <label>Correct Answer</label>

                <select name="correctAnswer" required>

                    <option value="">Select Correct Answer</option>

                    <option value="A">Option A</option>

                    <option value="B">Option B</option>

                    <option value="C">Option C</option>

                    <option value="D">Option D</option>

                </select>

            </div>

            <!-- BUTTONS -->

            <div class="button-group">

                <button type="submit" class="save">
                    Save Question
                </button>

                <button type="reset" class="reset">
                    Reset
                </button>

            </div>

        </form>

        <a class="back"
           href="${pageContext.request.contextPath}/questionbank/list">

            ← Back to Question Bank

        </a>

    </div>

</div>

</body>
</html>
