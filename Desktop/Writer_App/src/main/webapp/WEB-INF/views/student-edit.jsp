
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Update Student</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 30px 15px;
            min-height: 100vh;
            background: #e8edf3;
            font-family: Arial, sans-serif;
            color: #263445;
        }

        .container {
            max-width: 850px;
        }

        .edit-card {
            background: #ffffff;
            margin: 25px auto;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 12px 35px rgba(35, 51, 70, 0.12);
            border: 1px solid #dce3eb;
        }

        .card-header-custom {
            background: #263b50;
            color: white;
            padding: 28px 35px;
            border-bottom: 5px solid #f39c45;
        }

        .card-header-custom h3 {
            font-size: 25px;
            font-weight: 700;
            margin: 0 0 8px;
        }

        .card-header-custom p {
            color: #cbd5df;
            margin: 0;
            font-size: 14px;
        }

        .form-content {
            padding: 35px;
        }

        .form-label {
            font-size: 14px;
            font-weight: 600;
            color: #34495e;
            margin-bottom: 8px;
        }

        .form-control,
        .form-select {
            min-height: 45px;
            border: 1px solid #d4dde7;
            border-radius: 7px;
            background-color: #f8fafc;
            font-size: 14px;
            padding: 10px 13px;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #f39c45;
            box-shadow: 0 0 0 3px rgba(243, 156, 69, 0.15);
            background: #ffffff;
        }

        .form-control[readonly] {
            background: #e9eef3;
            color: #68798a;
            font-weight: 600;
        }

        .section-title {
            font-size: 15px;
            font-weight: 700;
            color: #263b50;
            margin-bottom: 22px;
            padding-bottom: 10px;
            border-bottom: 1px solid #e4e9ef;
        }

        .button-area {
            margin-top: 32px;
            padding-top: 22px;
            border-top: 1px solid #e4e9ef;
        }

        .btn-save {
            background: #f39c45;
            color: #263445;
            border: none;
            padding: 11px 25px;
            border-radius: 7px;
            font-weight: 700;
            font-size: 14px;
        }

        .btn-save:hover {
            background: #e58a2e;
            color: #263445;
        }

        .btn-cancel {
            background: #e9eef3;
            color: #34495e;
            border: 1px solid #d4dde7;
            padding: 11px 25px;
            border-radius: 7px;
            font-weight: 600;
            font-size: 14px;
        }

        .btn-cancel:hover {
            background: #dce4ec;
            color: #263445;
        }

        @media (max-width: 576px) {
            body {
                padding: 15px 10px;
            }

            .card-header-custom,
            .form-content {
                padding: 22px;
            }

            .card-header-custom h3 {
                font-size: 21px;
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

<div class="container">

    <div class="edit-card">

        <div class="card-header-custom">
            <h3>Update Student</h3>
            <p>Edit student information and save the latest details.</p>
        </div>

        <div class="form-content">

            <div class="section-title">
                Student Information
            </div>

            <form action="${pageContext.request.contextPath}/students/update/${student.id}"
                  method="post">

                <div class="row g-4">

                    <div class="col-md-6">
                        <label class="form-label">Student ID</label>
                        <input type="text" class="form-control"
                               value="${student.id}" readonly>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Student Name</label>
                        <input type="text" name="studentName"
                               class="form-control"
                               value="${student.studentName}" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email"
                               class="form-control"
                               value="${student.email}" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Phone Number</label>
                        <input type="text" name="phone"
                               class="form-control"
                               value="${student.phone}">
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Gender</label>
                        <select name="gender" class="form-select">
                            <option value="Male" ${student.gender == 'Male' ? 'selected' : ''}>Male</option>
                            <option value="Female" ${student.gender == 'Female' ? 'selected' : ''}>Female</option>
                            <option value="Other" ${student.gender == 'Other' ? 'selected' : ''}>Other</option>
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Course</label>
                        <input type="text" name="course"
                               class="form-control"
                               value="${student.course}" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Student Status</label>
                        <select name="status" class="form-select">
                            <option value="ACTIVE" ${student.status == 'ACTIVE' ? 'selected' : ''}>Active</option>
                            <option value="INACTIVE" ${student.status == 'INACTIVE' ? 'selected' : ''}>Inactive</option>
                        </select>
                    </div>

                </div>

                <div class="button-area d-flex gap-3">
                    <button type="submit" class="btn btn-save">
                        Save Changes
                    </button>

                    <a href="${pageContext.request.contextPath}/students"
                       class="btn btn-cancel">
                        Cancel
                    </a>
                </div>

            </form>

        </div>

    </div>

</div>

</body>
</html>
