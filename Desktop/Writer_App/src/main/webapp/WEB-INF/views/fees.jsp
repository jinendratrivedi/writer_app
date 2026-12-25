
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Fees Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #eef4f3;
            font-family: Arial, sans-serif;
            color: #263b3a;
        }

        /* SIDEBAR */
        .sidebar {
            min-height: 100vh;
            background: #153b3a;
            color: white;
            padding: 28px 17px;
        }

        .sidebar h3 {
            font-weight: bold;
            color: #65d6c2;
            margin-bottom: 38px;
            padding-left: 10px;
        }

        .sidebar a {
            display: block;
            color: #d0e4e1;
            text-decoration: none;
            padding: 13px 15px;
            margin-bottom: 9px;
            border-radius: 8px;
            font-size: 14px;
        }

        .sidebar a i {
            margin-right: 10px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #239b8b;
            color: white;
        }

        /* MAIN CONTENT */
        .main-content {
            padding: 32px;
        }

        .page-title {
            font-weight: 800;
            color: #153b3a;
            margin-bottom: 7px;
        }

        .page-subtitle {
            color: #81918f;
            font-size: 14px;
        }

        /* STATISTICS */
        .stat-card {
            background: white;
            padding: 23px;
            border-radius: 13px;
            border: 1px solid #e1ece9;
            height: 100%;
        }

        .stat-icon {
            width: 45px;
            height: 45px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 11px;
            background: #e0f5ef;
            color: #239b8b;
            font-size: 22px;
            margin-bottom: 17px;
        }

        .stat-card h6 {
            color: #83918f;
            font-size: 13px;
            margin-bottom: 9px;
        }

        .stat-card h3 {
            color: #153b3a;
            font-size: 23px;
            font-weight: bold;
            margin-bottom: 0;
        }

        /* CONTENT CARDS */
        .content-card {
            background: white;
            padding: 27px;
            border-radius: 13px;
            border: 1px solid #e3ecea;
            margin-bottom: 25px;
        }

        .section-title {
            color: #153b3a;
            font-weight: bold;
            font-size: 20px;
        }

        /* FORM */
        .form-label {
            font-weight: 600;
            color: #385452;
            font-size: 14px;
            margin-bottom: 8px;
        }

        .form-control {
            border: 1px solid #dce8e5;
            border-radius: 7px;
            padding: 11px 13px;
            font-size: 14px;
        }

        .form-control:focus {
            border-color: #239b8b;
            box-shadow: 0 0 0 3px rgba(35,155,139,.12);
        }

        textarea.form-control {
            resize: vertical;
        }

        .btn-primary {
            background: #239b8b;
            border: none;
            padding: 10px 22px;
            border-radius: 7px;
        }

        .btn-primary:hover {
            background: #18796d;
        }

        .btn-secondary {
            padding: 10px 22px;
            border-radius: 7px;
        }

        /* SEARCH */
        .search-box {
            max-width: 280px;
        }

        /* TABLE */
        .table {
            margin-bottom: 0;
        }

        .table thead th {
            background: #153b3a;
            color: white;
            padding: 14px 12px;
            font-size: 13px;
            white-space: nowrap;
            border-color: #315957;
        }

        .table tbody td {
            padding: 13px 12px;
            vertical-align: middle;
            font-size: 13px;
            color: #526764;
        }

        .table tbody tr:hover {
            background: #f0faf7;
        }

        .table tbody td:first-child {
            font-weight: bold;
            color: #239b8b;
        }

        .table .btn {
            font-size: 12px;
            padding: 5px 10px;
        }

        /* ALERT */
        .alert {
            border-radius: 8px;
            font-size: 14px;
        }

        /* RESPONSIVE */
        @media(max-width: 767px) {

            .sidebar {
                min-height: auto;
                padding: 20px 15px;
            }

            .sidebar h3 {
                margin-bottom: 20px;
            }

            .main-content {
                padding: 17px;
            }

            .content-card {
                padding: 18px;
            }

            .search-box {
                max-width: 100%;
                width: 100%;
            }

            .records-header {
                align-items: stretch !important;
                flex-direction: column;
                gap: 15px;
            }
        }
    </style>
</head>

<body>

<div class="container-fluid">
    <div class="row">

        <!-- SIDEBAR -->
        <div class="col-md-2 sidebar">

            <h3>
                <i class="bi bi-mortarboard-fill"></i> ExamOra
            </h3>

            <a href="${pageContext.request.contextPath}/dashboard">
                <i class="bi bi-speedometer2"></i>
                Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/student/dashboard">
                <i class="bi bi-people"></i>
                Students
            </a>

            <a href="${pageContext.request.contextPath}/fees" class="active">
                <i class="bi bi-wallet2"></i>
                Fees Management
            </a>

            <a href="${pageContext.request.contextPath}/exams">
                <i class="bi bi-journal-check"></i>
                Exams
            </a>

            <a href="${pageContext.request.contextPath}/login">
                <i class="bi bi-box-arrow-right"></i>
                Logout
            </a>

        </div>

        <!-- MAIN CONTENT -->
        <div class="col-md-10 main-content">

            <!-- HEADER -->
            <div class="mb-4">

                <h2 class="page-title">
                    <i class="bi bi-wallet2"></i>
                    Fees Management
                </h2>

                <p class="page-subtitle">
                    Manage student fees and payments
                </p>

            </div>

            <!-- MESSAGE -->
            <div id="message"></div>

            <!-- STATISTICS -->
            <div class="row g-3 mb-4">

                <div class="col-md-3">
                    <div class="stat-card">

                        <div class="stat-icon">
                            <i class="bi bi-cash-stack"></i>
                        </div>

                        <h6>Total Fees</h6>
                        <h3 id="totalFees">₹0</h3>

                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card">

                        <div class="stat-icon">
                            <i class="bi bi-check-circle"></i>
                        </div>

                        <h6>Total Collection</h6>
                        <h3 class="text-success" id="totalCollection">₹0</h3>

                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card">

                        <div class="stat-icon">
                            <i class="bi bi-clock-history"></i>
                        </div>

                        <h6>Pending Collection</h6>
                        <h3 class="text-danger" id="pendingCollection">₹0</h3>

                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card">

                        <div class="stat-icon">
                            <i class="bi bi-file-earmark-text"></i>
                        </div>

                        <h6>Total Records</h6>
                        <h3 id="totalRecords">0</h3>

                    </div>
                </div>

            </div>

            <!-- ADD FEE FORM -->
            <div class="content-card">

                <h4 class="section-title mb-4" id="formTitle">
                    <i class="bi bi-plus-circle"></i>
                    Add Student Fees
                </h4>

                <form id="feeForm">

                    <input type="hidden" id="feeId">

                    <div class="row g-3">

                        <div class="col-md-6">

                            <label class="form-label">Student Name</label>

                            <input type="text"
                                   class="form-control"
                                   id="studentName"
                                   placeholder="Enter student name"
                                   required>

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Course</label>

                            <input type="text"
                                   class="form-control"
                                   id="course"
                                   placeholder="Enter course"
                                   required>

                        </div>

                        <div class="col-md-4">

                            <label class="form-label">Total Fees (₹)</label>

                            <input type="number"
                                   class="form-control"
                                   id="totalFeesInput"
                                   min="0.01"
                                   step="0.01"
                                   placeholder="Enter total fees"
                                   required>

                        </div>

                        <div class="col-md-4">

                            <label class="form-label">Paid Amount (₹)</label>

                            <input type="number"
                                   class="form-control"
                                   id="paidAmount"
                                   min="0"
                                   step="0.01"
                                   placeholder="Enter paid amount"
                                   required>

                        </div>

                        <div class="col-md-4">

                            <label class="form-label">Payment Date</label>

                            <input type="date"
                                   class="form-control"
                                   id="paymentDate"
                                   required>

                        </div>

                        <div class="col-md-12">

                            <label class="form-label">Remarks</label>

                            <textarea class="form-control"
                                      id="remarks"
                                      rows="2"
                                      placeholder="Enter remarks"></textarea>

                        </div>

                        <div class="col-md-12 mt-4">

                            <button type="submit"
                                    class="btn btn-primary"
                                    id="submitBtn">

                                <i class="bi bi-plus-circle"></i>
                                Add Fee

                            </button>

                            <button type="button"
                                    class="btn btn-secondary"
                                    onclick="resetForm()">

                                <i class="bi bi-arrow-counterclockwise"></i>
                                Reset

                            </button>

                        </div>

                    </div>

                </form>

            </div>

            <!-- FEE RECORDS -->
            <div class="content-card">

                <div class="d-flex justify-content-between align-items-center mb-4 records-header">

                    <h4 class="section-title mb-0">
                        <i class="bi bi-table"></i>
                        Student Fee Records
                    </h4>

                    <input type="text"
                           class="form-control search-box"
                           id="search"
                           placeholder="Search student or course...">

                </div>

                <div class="table-responsive">

                    <table class="table table-bordered table-hover">

                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Student</th>
                            <th>Course</th>
                            <th>Total Fees</th>
                            <th>Paid</th>
                            <th>Pending</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Remarks</th>
                            <th>Action</th>
                        </tr>
                        </thead>

                        <tbody id="feeTable">
                        </tbody>

                    </table>

                </div>

            </div>

        </div>
    </div>
</div>

<script>

    // LOAD DATA FROM BROWSER STORAGE
    let fees = JSON.parse(localStorage.getItem("examoraFees") || "[]");

    // SAVE DATA
    function storeFees() {
        localStorage.setItem("examoraFees", JSON.stringify(fees));
    }

    // FORMAT CURRENCY
    function money(amount) {
        return "₹" + Number(amount || 0).toLocaleString("en-IN", {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        });
    }

    // PREVENT HTML INJECTION
    function escapeHTML(value) {
        return String(value == null ? "" : value).replace(/[&<>"']/g, function(char) {
            return {
                "&": "&amp;",
                "<": "&lt;",
                ">": "&gt;",
                '"': "&quot;",
                "'": "&#39;"
            }[char];
        });
    }

    // PAYMENT STATUS
    function statusOf(fee) {
        let total = Number(fee.total);
        let paid = Number(fee.paid);

        if (paid >= total) {
            return "Paid";
        }

        if (paid === 0) {
            return "Pending";
        }

        return "Partial";
    }

    // SHOW MESSAGE
    function showMessage(message, type) {
        document.getElementById("message").innerHTML =
            "<div class='alert alert-" + type + "'>" +
            escapeHTML(message) +
            "</div>";
    }

    // DISPLAY FEE RECORDS
    function displayFees() {

        let tbody = document.getElementById("feeTable");
        let keyword = document.getElementById("search").value.toLowerCase();

        tbody.innerHTML = "";

        let filtered = fees.filter(function(f) {
            return String(f.student).toLowerCase().includes(keyword) ||
                   String(f.course).toLowerCase().includes(keyword);
        });

        filtered.forEach(function(f) {

            let total = Number(f.total);
            let paid = Number(f.paid);
            let pending = total - paid;

            let status = statusOf(f);

            let badgeClass = "bg-danger";

            if (status === "Paid") {
                badgeClass = "bg-success";
            } else if (status === "Partial") {
                badgeClass = "bg-warning text-dark";
            }

            let row =
                "<tr>" +

                "<td>" + f.id + "</td>" +

                "<td>" + escapeHTML(f.student) + "</td>" +

                "<td>" + escapeHTML(f.course) + "</td>" +

                "<td>" + money(total) + "</td>" +

                "<td class='text-success'>" + money(paid) + "</td>" +

                "<td class='text-danger'>" + money(pending) + "</td>" +

                "<td>" + escapeHTML(f.date) + "</td>" +

                "<td><span class='badge " + badgeClass + "'>" +
                status +
                "</span></td>" +

                "<td>" + escapeHTML(f.remarks) + "</td>" +

                "<td>" +

                "<button type='button' class='btn btn-warning btn-sm mb-1' onclick='editFee(" +
                f.id + ")'>Edit</button> " +

                "<button type='button' class='btn btn-danger btn-sm mb-1' onclick='deleteFee(" +
                f.id + ")'>Delete</button>" +

                "</td>" +

                "</tr>";

            tbody.innerHTML += row;

        });

        if (filtered.length === 0) {
            tbody.innerHTML =
                "<tr><td colspan='10' class='text-center text-muted'>" +
                "No fee records found." +
                "</td></tr>";
        }

        updateStatistics();
    }

    // UPDATE DASHBOARD STATISTICS
    function updateStatistics() {

        let total = 0;
        let collection = 0;

        fees.forEach(function(f) {
            total += Number(f.total);
            collection += Number(f.paid);
        });

        document.getElementById("totalFees").innerText = money(total);

        document.getElementById("totalCollection").innerText =
            money(collection);

        document.getElementById("pendingCollection").innerText =
            money(total - collection);

        document.getElementById("totalRecords").innerText = fees.length;
    }

    // ADD OR UPDATE FEE
    document.getElementById("feeForm").addEventListener("submit", function(event) {

        event.preventDefault();

        let id = document.getElementById("feeId").value;

        let student = document.getElementById("studentName").value.trim();
        let course = document.getElementById("course").value.trim();

        let total = Number(document.getElementById("totalFeesInput").value);
        let paid = Number(document.getElementById("paidAmount").value);

        let date = document.getElementById("paymentDate").value;
        let remarks = document.getElementById("remarks").value.trim();

        if (!student || !course || !date ||
            !Number.isFinite(total) || !Number.isFinite(paid) ||
            total <= 0 || paid < 0 || paid > total) {

            showMessage("Please enter valid fee details. Paid amount cannot exceed total fees.", "danger");
            return;
        }

        let fee = {
            id: id ? Number(id) : Date.now(),
            student: student,
            course: course,
            total: total,
            paid: paid,
            date: date,
            remarks: remarks
        };

        if (id) {

            let index = fees.findIndex(function(f) {
                return f.id === Number(id);
            });

            if (index !== -1) {
                fees[index] = fee;
            }

            showMessage("Fee record updated successfully!", "success");

        } else {

            fees.push(fee);

            showMessage("Fee record added successfully!", "success");
        }

        storeFees();
        resetForm();
        displayFees();

    });

    // EDIT FEE
    function editFee(id) {

        let fee = fees.find(function(f) {
            return f.id === id;
        });

        if (!fee) {
            return;
        }

        document.getElementById("feeId").value = fee.id;
        document.getElementById("studentName").value = fee.student;
        document.getElementById("course").value = fee.course;
        document.getElementById("totalFeesInput").value = fee.total;
        document.getElementById("paidAmount").value = fee.paid;
        document.getElementById("paymentDate").value = fee.date;
        document.getElementById("remarks").value = fee.remarks;

        document.getElementById("formTitle").innerText = "Update Student Fees";
        document.getElementById("submitBtn").innerText = "Update Fee";

        window.scrollTo({
            top: 0,
            behavior: "smooth"
        });
    }

    // DELETE FEE
    function deleteFee(id) {

        if (confirm("Are you sure you want to delete this fee record?")) {

            fees = fees.filter(function(f) {
                return f.id !== id;
            });

            storeFees();
            displayFees();

            showMessage("Fee record deleted successfully!", "success");
        }
    }

    // RESET FORM
    function resetForm() {

        document.getElementById("feeForm").reset();

        document.getElementById("feeId").value = "";

        document.getElementById("formTitle").innerText = "Add Student Fees";

        document.getElementById("submitBtn").innerText = "Add Fee";
    }

    // SEARCH
    document.getElementById("search").addEventListener("input", function() {
        displayFees();
    });

    // INITIAL DISPLAY
    displayFees();

</script>

</body>
</html>
