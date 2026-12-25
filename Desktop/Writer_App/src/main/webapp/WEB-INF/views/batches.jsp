
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Batch Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>

        body {
            margin: 0;
            background: #eef2f7;
            font-family: Arial, sans-serif;
            color: #26344a;
        }

        .main {
            padding: 30px;
            max-width: 1600px;
            margin: auto;
        }

        /* HEADER */

        .page-heading {
            background: #ffffff;
            padding: 25px 30px;
            border-radius: 14px;
            border-bottom: 4px solid #f59e0b;
            margin-bottom: 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
        }

        .page-heading h2 {
            font-size: 27px;
            font-weight: 800;
            color: #17365d;
            margin-bottom: 7px;
        }

        .page-heading p {
            color: #8290a3;
            margin: 0;
            font-size: 14px;
        }

        .back-btn {
            background: #17365d;
            color: white;
            padding: 11px 18px;
            border-radius: 8px;
            text-decoration: none;
        }

        .back-btn:hover {
            background: #f59e0b;
            color: #17365d;
        }

        /* STATISTICS */

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 13px;
            border: 1px solid #e4eaf1;
            position: relative;
            overflow: hidden;
            min-height: 145px;
        }

        .stat-card::after {
            content: "";
            position: absolute;
            width: 6px;
            height: 100%;
            background: #f59e0b;
            right: 0;
            top: 0;
        }

        .stat-card h5 {
            color: #8290a3;
            font-size: 14px;
            font-weight: 600;
        }

        .stat-card h2 {
            color: #17365d;
            font-size: 34px;
            font-weight: 800;
            margin-top: 13px;
        }

        .stat-icon {
            font-size: 25px;
            color: #f59e0b;
        }

        /* CONTENT BOX */

        .card-box {
            background: white;
            border-radius: 14px;
            padding: 27px;
            margin-bottom: 25px;
            border: 1px solid #e4eaf1;
        }

        .section-heading {
            color: #17365d;
            font-weight: 700;
            font-size: 21px;
            margin-bottom: 25px;
        }

        /* FORM */

        .form-label {
            font-weight: 600;
            font-size: 13px;
            color: #34465e;
        }

        .form-control,
        .form-select {
            padding: 12px;
            border: 1px solid #dce3ed;
            border-radius: 8px;
            background-color: #fafbfd;
            font-size: 14px;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #f59e0b;
            box-shadow: 0 0 0 3px rgba(245,158,11,0.12);
        }

        .btn-primary {
            background: #17365d;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
        }

        .btn-primary:hover {
            background: #f59e0b;
            color: #17365d;
        }

        .btn-success {
            background: #16865d;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
        }

        .btn-secondary {
            border-radius: 8px;
            padding: 10px 20px;
        }

        /* TABLE */

        .table {
            margin-bottom: 0;
        }

        .table thead th {
            background: #17365d;
            color: white;
            padding: 15px;
            font-size: 13px;
            font-weight: 600;
            white-space: nowrap;
            border: none;
        }

        .table tbody td {
            padding: 14px;
            font-size: 13px;
            color: #43536a;
            border-color: #edf0f5;
            vertical-align: middle;
        }

        .table tbody tr:hover {
            background: #fff9ed;
        }

        .table tbody tr:nth-child(even) {
            background-color: #fafbfd;
        }

        .badge {
            padding: 7px 12px;
            font-size: 11px;
            border-radius: 20px;
        }

        /* ACTION BUTTONS */

        .action-btn {
            border: none;
            padding: 7px 11px;
            border-radius: 7px;
            color: white;
            margin-right: 4px;
        }

        .edit-btn {
            background: #2563eb;
        }

        .edit-btn:hover {
            background: #1746ae;
            color: white;
        }

        .delete-btn {
            background: #e05252;
        }

        .delete-btn:hover {
            background: #b92d2d;
        }

        /* SEARCH */

        .search-box {
            background: #f7f9fc;
            border: 1px solid #e4eaf1;
            margin-bottom: 20px;
        }

        .database-badge {
            background: #fff2d8;
            color: #a65d00;
            padding: 9px 14px;
            border-radius: 20px;
            font-size: 12px;
        }

        /* FOOTER */

        .footer {
            color: #8793a4;
            font-size: 13px;
            margin-top: 25px;
        }

        @media(max-width: 768px) {

            .main {
                padding: 15px;
            }

            .page-heading {
                align-items: flex-start;
                flex-direction: column;
                padding: 20px;
            }

            .card-box {
                padding: 17px;
            }

            .page-heading h2 {
                font-size: 22px;
            }

        }

    </style>
</head>

<body>

<div class="main">

    <!-- PAGE HEADER -->

    <div class="page-heading">

        <div>
            <h2>
                <i class="bi bi-collection-fill"></i>
                Batch Management
            </h2>

            <p>Add, update, delete and manage your batches.</p>
        </div>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="back-btn">
            <i class="bi bi-arrow-left"></i>
            Back to Dashboard
        </a>

    </div>


    <!-- SUCCESS MESSAGE -->

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">
            <c:out value="${success}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>


    <!-- ERROR MESSAGE -->

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show">
            <c:out value="${error}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>


    <!-- STATISTICS -->

    <div class="row g-4 mb-4">

        <div class="col-md-6">

            <div class="stat-card">

                <i class="bi bi-collection stat-icon"></i>

                <h5 class="mt-3">Total Batches</h5>

                <h2>${totalBatches}</h2>

            </div>

        </div>


        <div class="col-md-6">

            <div class="stat-card">

                <i class="bi bi-check-circle stat-icon"></i>

                <h5 class="mt-3">Active Batches</h5>

                <h2>${activeBatches}</h2>

            </div>

        </div>

    </div>


    <!-- ADD / UPDATE FORM -->

    <div class="card-box">

        <c:choose>

            <c:when test="${not empty batch.id}">

                <h4 class="section-heading">
                    <i class="bi bi-pencil-square text-warning"></i>
                    Update Batch
                </h4>

            </c:when>

            <c:otherwise>

                <h4 class="section-heading">
                    <i class="bi bi-plus-circle text-warning"></i>
                    Add New Batch
                </h4>

            </c:otherwise>

        </c:choose>


        <c:choose>

            <c:when test="${not empty batch.id}">
                <form action="${pageContext.request.contextPath}/batches/update/${batch.id}"
                      method="post">
            </c:when>

            <c:otherwise>
                <form action="${pageContext.request.contextPath}/batches/save"
                      method="post">
            </c:otherwise>

        </c:choose>


            <div class="row g-3">

                <div class="col-md-4">

                    <label class="form-label">Batch Name</label>

                    <input type="text"
                           name="batchName"
                           class="form-control"
                           value="<c:out value='${batch.batchName}'/>"
                           placeholder="Enter batch name"
                           required>

                </div>


                <div class="col-md-4">

                    <label class="form-label">Course</label>

                    <input type="text"
                           name="courseName"
                           class="form-control"
                           value="<c:out value='${batch.courseName}'/>"
                           placeholder="Java / Python / Full Stack"
                           required>

                </div>


                <div class="col-md-4">

                    <label class="form-label">Faculty</label>

                    <input type="text"
                           name="trainerName"
                           class="form-control"
                           value="<c:out value='${batch.trainerName}'/>"
                           placeholder="Faculty name"
                           required>

                </div>


                <div class="col-md-3">

                    <label class="form-label">Start Date</label>

                    <input type="date"
                           name="startDate"
                           class="form-control"
                           value="${batch.startDate}"
                           required>

                </div>


                <div class="col-md-3">

                    <label class="form-label">End Date</label>

                    <input type="date"
                           name="endDate"
                           class="form-control"
                           value="${batch.endDate}"
                           required>

                </div>


                <div class="col-md-3">

                    <label class="form-label">Start Time</label>

                    <input type="time"
                           name="startTime"
                           class="form-control"
                           value="${batch.startTime}"
                           required>

                </div>


                <div class="col-md-3">

                    <label class="form-label">End Time</label>

                    <input type="time"
                           name="endTime"
                           class="form-control"
                           value="${batch.endTime}"
                           required>

                </div>


                <div class="col-md-4">

                    <label class="form-label">Number of Students</label>

                    <input type="number"
                           name="capacity"
                           class="form-control"
                           value="${batch.capacity}"
                           min="1"
                           placeholder="Enter student capacity"
                           required>

                </div>


                <div class="col-md-4">

                    <label class="form-label">Teaching Mode</label>

                    <select name="teachingMode" class="form-select" required>

                        <option value="">Select Mode</option>

                        <option value="Online"
                            ${batch.teachingMode == 'Online' ? 'selected' : ''}>
                            Online
                        </option>

                        <option value="Offline"
                            ${batch.teachingMode == 'Offline' ? 'selected' : ''}>
                            Offline
                        </option>

                        <option value="Hybrid"
                            ${batch.teachingMode == 'Hybrid' ? 'selected' : ''}>
                            Hybrid
                        </option>

                    </select>

                </div>


                <div class="col-md-4">

                    <label class="form-label">Status</label>

                    <select name="status" class="form-select" required>

                        <option value="">Select Status</option>

                        <option value="Active"
                            ${batch.status == 'Active' ? 'selected' : ''}>
                            Active
                        </option>

                        <option value="Inactive"
                            ${batch.status == 'Inactive' ? 'selected' : ''}>
                            Inactive
                        </option>

                    </select>

                </div>


                <div class="col-12 mt-4">

                    <c:choose>

                        <c:when test="${not empty batch.id}">

                            <button type="submit" class="btn btn-success px-4">
                                <i class="bi bi-check-circle"></i>
                                Update Batch
                            </button>

                            <a href="${pageContext.request.contextPath}/batches"
                               class="btn btn-secondary px-4">
                                Cancel
                            </a>

                        </c:when>

                        <c:otherwise>

                            <button type="submit" class="btn btn-primary px-4">
                                <i class="bi bi-plus-circle"></i>
                                Add Batch
                            </button>

                            <button type="reset" class="btn btn-secondary px-4">
                                Clear
                            </button>

                        </c:otherwise>

                    </c:choose>

                </div>

            </div>

        </form>

    </div>


    <!-- BATCH TABLE -->

    <div class="card-box">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <h4 class="section-heading mb-0">
                <i class="bi bi-table"></i>
                Batch Information
            </h4>

            <span class="database-badge">
                <i class="bi bi-database-check"></i>
                Database Records
            </span>

        </div>


        <!-- SEARCH -->

        <input type="text"
               id="searchBatch"
               class="form-control search-box"
               placeholder="Search batch, course, faculty or status...">


        <!-- TABLE -->

        <div class="table-responsive">

            <table class="table table-bordered table-striped align-middle"
                   id="batchTable">

                <thead>

                    <tr>
                        <th>Batch ID</th>
                        <th>Batch Name</th>
                        <th>Course</th>
                        <th>Faculty</th>
                        <th>Timing</th>
                        <th>Students</th>
                        <th>Teaching Mode</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>

                </thead>


                <tbody>

                    <c:forEach var="b" items="${batches}">

                        <tr>

                            <td>${b.id}</td>

                            <td>
                                <strong>
                                    <c:out value="${b.batchName}"/>
                                </strong>
                            </td>

                            <td>
                                <c:out value="${b.courseName}"/>
                            </td>

                            <td>
                                <c:out value="${b.trainerName}"/>
                            </td>

                            <td>
                                ${b.startTime} - ${b.endTime}
                            </td>

                            <td>
                                ${b.capacity}
                            </td>


                            <td>

                                <c:choose>

                                    <c:when test="${b.teachingMode == 'Online'}">
                                        <span class="badge bg-primary">Online</span>
                                    </c:when>

                                    <c:when test="${b.teachingMode == 'Offline'}">
                                        <span class="badge bg-success">Offline</span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark">Hybrid</span>
                                    </c:otherwise>

                                </c:choose>

                            </td>


                            <td>

                                <c:choose>

                                    <c:when test="${b.status == 'Active'}">
                                        <span class="badge bg-success">Active</span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="badge bg-danger">Inactive</span>
                                    </c:otherwise>

                                </c:choose>

                            </td>


                            <td class="text-nowrap">

                                <a href="${pageContext.request.contextPath}/batches/edit/${b.id}"
                                   class="action-btn edit-btn">
                                    <i class="bi bi-pencil-square"></i>
                                </a>


                                <form action="${pageContext.request.contextPath}/batches/delete/${b.id}"
                                      method="post"
                                      style="display:inline;"
                                      onsubmit="return confirm('Are you sure you want to delete this batch?');">

                                    <button type="submit" class="action-btn delete-btn">
                                        <i class="bi bi-trash"></i>
                                    </button>

                                </form>

                            </td>

                        </tr>

                    </c:forEach>


                    <c:if test="${empty batches}">

                        <tr>

                            <td colspan="9" class="text-center text-muted py-5">

                                <i class="bi bi-inbox fs-2 d-block mb-2"></i>

                                No batches found. Add your first batch above.

                            </td>

                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>

    </div>


    <!-- FOOTER -->

    <div class="text-center footer">
        © 2026 ExamOra. All Rights Reserved.
    </div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


<script>

    // SEARCH BATCHES

    document.getElementById("searchBatch").addEventListener("keyup", function () {

        let searchValue = this.value.toLowerCase();

        document.querySelectorAll("#batchTable tbody tr").forEach(function(row) {

            let rowText = row.innerText.toLowerCase();

            row.style.display = rowText.includes(searchValue) ? "" : "none";

        });

    });

</script>

</body>
</html>
