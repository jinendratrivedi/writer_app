
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Student Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f8f3f1;
            color: #382b30;
        }

        /* Main Container */

        .main {
            padding: 35px;
            margin: auto;
            max-width: 1700px;
        }

        /* Page Heading */

        .heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            gap: 15px;
            background: #ffffff;
            padding: 25px 28px;
            border-radius: 14px;
            border-left: 6px solid #873e54;
            box-shadow: 0 5px 18px rgba(73, 38, 49, 0.05);
        }

        .heading h2 {
            font-size: 32px;
            font-weight: 700;
            color: #592b3b;
            margin-bottom: 8px;
        }

        .heading p {
            color: #8c777e;
            font-size: 15px;
            margin-bottom: 0;
        }

        /* Buttons */

        .btn-primary {
            background: #873e54;
            border-color: #873e54;
            color: #ffffff;
        }

        .btn-primary:hover {
            background: #682d40;
            border-color: #682d40;
            color: #ffffff;
        }

        .btn-primary:focus {
            box-shadow: 0 0 0 3px rgba(135, 62, 84, 0.2);
        }

        /* Statistics Cards */

        .stat-card {
            background: #ffffff;
            border-radius: 13px;
            padding: 25px;
            border: 1px solid #eee1e3;
            box-shadow: 0 5px 16px rgba(73, 38, 49, 0.04);
            height: 100%;
            position: relative;
            overflow: hidden;
        }

        .stat-card::after {
            content: "";
            position: absolute;
            width: 75px;
            height: 75px;
            right: -22px;
            bottom: -25px;
            background: #f8e9ed;
            border-radius: 50%;
        }

        .stat-card h5 {
            font-size: 15px;
            font-weight: 600;
            color: #806b72;
        }

        .stat-card h2 {
            color: #873e54;
            font-size: 35px;
            font-weight: 700;
            margin-top: 13px;
            margin-bottom: 0;
        }

        /* Content Card */

        .content-card {
            margin-top: 27px;
            background: #ffffff;
            border-radius: 14px;
            padding: 28px;
            border: 1px solid #eee1e3;
            box-shadow: 0 5px 18px rgba(73, 38, 49, 0.05);
        }

        .content-card h3 {
            font-size: 23px;
            font-weight: 700;
            color: #592b3b;
        }

        /* Search */

        .search-box {
            margin-bottom: 22px;
        }

        .search-box input {
            height: 46px;
            background: #fcf9f8;
            border: 1px solid #e7d7db;
            font-size: 14px;
        }

        .search-box input:focus,
        .form-control:focus,
        .form-select:focus {
            border-color: #b56b81;
            box-shadow: 0 0 0 3px rgba(135, 62, 84, 0.12);
        }

        .search-box .btn {
            font-size: 14px;
        }

        /* Table */

        .table {
            color: #44353b;
            vertical-align: middle;
            font-size: 14px;
        }

        .table th {
            background: #592b3b;
            color: #ffffff;
            padding: 15px 12px;
            font-weight: 600;
            white-space: nowrap;
            border-color: #754255;
        }

        .table td {
            padding: 14px 12px;
            border-color: #eee4e6;
        }

        .table tbody tr:nth-child(even) td {
            background: #fcf8f8;
        }

        .table-hover tbody tr:hover td {
            background: #f8ebef;
        }

        .status-active {
            background: #d8f0e1;
            color: #267447;
            padding: 7px 12px;
            border-radius: 20px;
        }

        .status-inactive {
            background: #f8dce0;
            color: #a33346;
            padding: 7px 12px;
            border-radius: 20px;
        }

        .btn-outline-primary {
            color: #873e54;
            border-color: #873e54;
        }

        .btn-outline-primary:hover {
            background: #873e54;
            border-color: #873e54;
            color: #ffffff;
        }

        .btn-outline-danger {
            color: #c03950;
            border-color: #c03950;
        }

        .btn-outline-danger:hover {
            background: #c03950;
            color: #ffffff;
        }

        /* Modal */

        .modal-content {
            border: none;
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 15px 40px rgba(45, 20, 29, 0.18);
        }

        .modal-header {
            background: #592b3b;
            color: #ffffff;
            padding: 20px 25px;
            border: none;
        }

        .modal-header .modal-title {
            font-size: 19px;
        }

        .modal-header .btn-close {
            filter: brightness(0) invert(1);
        }

        .modal-body {
            padding: 28px;
            background: #fffdfc;
        }

        .modal-body .form-label {
            font-size: 14px;
            font-weight: 600;
            color: #654452;
            margin-bottom: 8px;
        }

        .modal-body .form-control,
        .modal-body .form-select {
            min-height: 43px;
            border: 1px solid #e5d5da;
            border-radius: 7px;
            background-color: #ffffff;
            font-size: 14px;
        }

        .modal-footer {
            background: #fff8f8;
            border-top: 1px solid #f0e3e6;
            padding: 17px 25px;
        }

        /* Alerts */

        .alert {
            border-radius: 9px;
            padding: 14px 18px;
        }

        /* Responsive */

        @media(max-width: 768px) {

            .main {
                padding: 15px;
            }

            .heading {
                align-items: flex-start;
                flex-direction: column;
                padding: 20px;
            }

            .heading h2 {
                font-size: 25px;
            }

            .heading p {
                font-size: 14px;
            }

            .content-card {
                padding: 17px;
            }

            .stat-card {
                padding: 20px;
            }

            .stat-card h2 {
                font-size: 29px;
            }

            .content-card h3 {
                font-size: 20px;
            }
        }

        @media(max-width: 480px) {

            .heading .btn {
                width: 100%;
            }

            .modal-body {
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<div class="main">

    <!-- PAGE HEADING -->
    <div class="heading">
        <div>
            <h2>
                <i class="bi bi-mortarboard-fill"></i>
                Student Management
            </h2>
            <p>Manage and view student information.</p>
        </div>

        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/dashboard"
               class="btn btn-primary btn-lg">
                <i class="bi bi-arrow-left"></i> Back to Dashboard
            </a>
        </div>
    </div>

    <!-- ALERT MESSAGES -->
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle"></i> ${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show">
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- STATISTICS -->
    <div class="row g-3">

        <div class="col-md-4">
            <div class="stat-card">
                <h5><i class="bi bi-people-fill me-2"></i>Total Students</h5>
                <h2>${totalStudents}</h2>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <h5><i class="bi bi-person-check-fill me-2"></i>Active Students</h5>
                <h2>${activeStudents}</h2>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <h5><i class="bi bi-person-x-fill me-2"></i>Inactive Students</h5>
                <h2>${totalStudents - activeStudents}</h2>
            </div>
        </div>

    </div>

    <!-- STUDENT TABLE -->
    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
            <h3 class="mb-0">All Students</h3>

            <button class="btn btn-primary"
                    data-bs-toggle="modal"
                    data-bs-target="#addStudentModal">
                <i class="bi bi-plus-lg"></i> Add Student
            </button>
        </div>

        <!-- SEARCH -->
        <form action="${pageContext.request.contextPath}/students/search"
              method="get" class="search-box">

            <div class="input-group">
                <input type="text"
                       name="name"
                       class="form-control"
                       placeholder="Search by student name..."
                       value="${searchName}">

                <button class="btn btn-primary" type="submit">
                    <i class="bi bi-search"></i> Search
                </button>

                <a href="${pageContext.request.contextPath}/students"
                   class="btn btn-secondary">
                    Reset
                </a>
            </div>
        </form>

        <!-- TABLE -->
        <div class="table-responsive">
            <table class="table table-bordered table-hover">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Course</th>
                        <th>Status</th>
                        <th style="min-width:150px;">Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="student" items="${students}">
                        <tr>
                            <td>${student.id}</td>
                            <td class="fw-semibold">${student.studentName}</td>
                            <td>${student.email}</td>
                            <td>${student.course}</td>

                            <td>
                                <c:choose>
                                    <c:when test="${student.status == 'ACTIVE'}">
                                        <span class="badge status-active">Active</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge status-inactive">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <!-- UPDATE -->
                                <a href="${pageContext.request.contextPath}/students/edit/${student.id}"
                                   class="btn btn-sm btn-outline-primary"
                                   title="Edit Student">
                                    <i class="bi bi-pencil-square"></i>
                                </a>

                                <!-- DELETE -->
                                <form action="${pageContext.request.contextPath}/students/delete/${student.id}"
                                      method="post"
                                      class="d-inline"
                                      onsubmit="return confirm('Are you sure you want to delete this student?');">

                                    <button type="submit"
                                            class="btn btn-sm btn-outline-danger"
                                            title="Delete Student">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty students}">
                        <tr>
                            <td colspan="6" class="text-center py-5 text-secondary">
                                <i class="bi bi-people fs-1 d-block mb-2"></i>
                                No students found.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>
        </div>

    </div>

</div>

<!-- ADD STUDENT MODAL -->
<div class="modal fade" id="addStudentModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">

            <form action="${pageContext.request.contextPath}/students/save"
                  method="post">

                <div class="modal-header">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-person-plus"></i> Add New Student
                    </h5>
                    <button type="button" class="btn-close"
                            data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Student Name</label>
                            <input type="text" name="studentName"
                                   class="form-control" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <input type="email" name="email"
                                   class="form-control" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Phone</label>
                            <input type="text" name="phone"
                                   class="form-control">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Gender</label>
                            <select name="gender" class="form-select">
                                <option value="">Select Gender</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Course</label>
                            <select name="course" class="form-select" required>
                                <option value="">Select Course</option>
                                <option value="Java">Java</option>
                                <option value="Python">Python</option>
                                <option value="C Programming">C Programming</option>
                                <option value="Full Stack">Full Stack</option>
                                <option value="Spring Boot">Spring Boot</option>
                                <option value="Web Development">Web Development</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-select" required>
                                <option value="ACTIVE">Active</option>
                                <option value="INACTIVE">Inactive</option>
                            </select>
                        </div>

                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary"
                            data-bs-dismiss="modal">Cancel</button>

                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-save"></i> Save Student
                    </button>
                </div>

            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
