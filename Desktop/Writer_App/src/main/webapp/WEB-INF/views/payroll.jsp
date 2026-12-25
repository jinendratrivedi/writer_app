
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Payroll Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            background: #f5f5ef;
            font-family: Arial, sans-serif;
            color: #243c39;
        }

        .main-content {
            padding: 32px;
        }

        .page-heading {
            color: #174d46;
            font-weight: 700;
        }

        .page-description {
            color: #788783;
            font-size: 14px;
        }

        .add-btn {
            background: #174d46;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 8px;
            font-weight: bold;
        }

        .add-btn:hover {
            background: #103b35;
            color: white;
        }

        .stat-card {
            background: #ffffff;
            padding: 24px;
            border-radius: 13px;
            border: 1px solid #e8ebe5;
            border-bottom: 4px solid #d4a373;
            height: 100%;
            box-shadow: 0 5px 16px rgba(30, 60, 50, 0.04);
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 10px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 23px;
            background: #e7f2ee;
            color: #174d46;
        }

        .stat-card p {
            color: #788783;
            font-size: 14px;
            margin-top: 15px;
            margin-bottom: 5px;
        }

        .stat-card h3 {
            color: #174d46;
            font-size: 30px;
            font-weight: 700;
            margin: 0;
        }

        .content-card {
            background: #ffffff;
            padding: 28px;
            border-radius: 13px;
            border: 1px solid #e8ebe5;
            box-shadow: 0 5px 16px rgba(30, 60, 50, 0.04);
            margin-top: 25px;
        }

        .section-heading {
            color: #174d46;
            font-size: 19px;
            font-weight: 700;
        }

        .section-label {
            color: #d47a56;
            font-size: 13px;
            font-weight: bold;
            letter-spacing: 0.5px;
        }

        .form-label {
            color: #425c56;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-control,
        .form-select {
            border: 1px solid #dce4df;
            border-radius: 7px;
            padding: 11px 13px;
            font-size: 14px;
            background-color: #fcfdfb;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #4b9a88;
            box-shadow: 0 0 0 3px rgba(75, 154, 136, 0.12);
        }

        .form-control::placeholder {
            color: #a1aaa6;
        }

        hr {
            border-color: #e4eae5;
            opacity: 1;
        }

        .amount-preview {
            background: #174d46;
            border-radius: 11px;
            padding: 23px;
            color: white;
        }

        .amount-preview small {
            color: #c5ddd5;
            font-size: 13px;
        }

        .amount-preview h4 {
            font-weight: 700;
            margin-top: 8px;
            margin-bottom: 0;
            color: white;
        }

        #netPreview {
            color: #ffbd91 !important;
        }

        .save-btn {
            background: #d47a56;
            color: white;
            border: none;
            padding: 11px 22px;
            border-radius: 7px;
            font-weight: bold;
        }

        .save-btn:hover {
            background: #bd6340;
            color: white;
        }

        .reset-btn {
            background: #edf1ed;
            color: #40554e;
            border: 1px solid #dce4df;
            padding: 11px 22px;
            border-radius: 7px;
            text-decoration: none;
        }

        .reset-btn:hover {
            background: #dfe8e2;
            color: #174d46;
        }

        .search-btn {
            background: #174d46;
            color: white;
            border: none;
            padding: 10px 16px;
            border-radius: 7px;
        }

        .search-btn:hover {
            background: #103b35;
            color: white;
        }

        .table {
            margin-bottom: 0;
        }

        .table thead th {
            background: #174d46;
            color: white;
            padding: 15px 12px;
            font-size: 13px;
            font-weight: 600;
            white-space: nowrap;
            border: none;
        }

        .table tbody td {
            padding: 15px 12px;
            vertical-align: middle;
            font-size: 13px;
            color: #42554f;
            border-color: #edf0ed;
        }

        .table tbody tr:hover {
            background: #f6faf7;
        }

        .employee-name {
            color: #174d46;
            font-weight: bold;
        }

        .table .btn {
            margin: 2px;
        }

        .badge {
            padding: 7px 11px;
            border-radius: 5px;
            font-weight: 600;
        }

        .alert {
            border-radius: 8px;
        }

        @media(max-width: 768px) {
            .main-content {
                padding: 18px;
            }

            .content-card {
                padding: 20px;
            }

            .stat-card {
                padding: 18px;
            }

            .amount-preview {
                padding: 18px;
            }
        }

        @media(max-width: 480px) {
            .main-content {
                padding: 12px;
            }

            .content-card {
                padding: 15px;
            }

            .page-heading {
                font-size: 23px;
            }

            .add-btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<%@ include file="sidebar.jsp" %>

<div class="main-content">

    <!-- PAGE HEADER -->

    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-4">

        <div>
            <h2 class="page-heading mb-1">Payroll Management</h2>
            <p class="page-description mb-0">
                Manage employee salaries and monthly payments
            </p>
        </div>

        <button class="add-btn"
                onclick="document.getElementById('payrollForm').scrollIntoView({behavior:'smooth'})">
            <i class="bi bi-plus-circle"></i> Add Payroll
        </button>

    </div>


    <!-- ALERT MESSAGES -->

    <c:if test="${param.success == 'true'}">
        <div class="alert alert-success">
            <i class="bi bi-check-circle"></i>
            Payroll record saved successfully.
        </div>
    </c:if>

    <c:if test="${param.deleted == 'true'}">
        <div class="alert alert-success">
            <i class="bi bi-check-circle"></i>
            Payroll record deleted successfully.
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>


    <!-- SUMMARY CARDS -->

    <div class="row g-3">

        <div class="col-md-4">
            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-people"></i>
                </div>

                <p>Total Payroll Records</p>
                <h3>${totalPayroll}</h3>

            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-check-circle"></i>
                </div>

                <p>Paid Records</p>
                <h3>${paidCount}</h3>

            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-clock-history"></i>
                </div>

                <p>Pending Records</p>
                <h3>${pendingCount}</h3>

            </div>
        </div>

    </div>


    <!-- PAYROLL FORM -->

    <div class="content-card" id="payrollForm">

        <h4 class="section-heading mb-4">
            <i class="bi bi-cash-stack"></i>

            <c:choose>
                <c:when test="${not empty payroll.id}">Update Payroll</c:when>
                <c:otherwise>Add New Payroll</c:otherwise>
            </c:choose>
        </h4>


        <form action="${pageContext.request.contextPath}/payroll/save"
              method="post">

            <input type="hidden" name="id" value="${payroll.id}">


            <!-- EMPLOYEE INFORMATION -->

            <p class="section-label">
                <i class="bi bi-person-badge"></i>
                EMPLOYEE INFORMATION
            </p>

            <div class="row g-3">

                <div class="col-md-4">
                    <label class="form-label">Employee Code *</label>

                    <input type="text" name="employeeCode"
                           class="form-control"
                           value="${payroll.employeeCode}" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Employee Name *</label>

                    <input type="text" name="employeeName"
                           class="form-control"
                           value="${payroll.employeeName}" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Designation</label>

                    <input type="text" name="designation"
                           class="form-control"
                           value="${payroll.designation}"
                           placeholder="Java Faculty">
                </div>

                <div class="col-md-4">
                    <label class="form-label">Department</label>

                    <select name="department" class="form-select">
                        <option value="">Select Department</option>
                        <option value="Teaching" ${payroll.department == 'Teaching' ? 'selected' : ''}>Teaching</option>
                        <option value="Development" ${payroll.department == 'Development' ? 'selected' : ''}>Development</option>
                        <option value="Administration" ${payroll.department == 'Administration' ? 'selected' : ''}>Administration</option>
                        <option value="Accounts" ${payroll.department == 'Accounts' ? 'selected' : ''}>Accounts</option>
                        <option value="HR" ${payroll.department == 'HR' ? 'selected' : ''}>HR</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Payroll Month *</label>

                    <select name="payrollMonth" class="form-select" required>
                        <option value="">Select Month</option>

                        <c:forEach items="${['January','February','March','April','May','June','July','August','September','October','November','December']}" var="m">
                            <option value="${m}" ${payroll.payrollMonth == m ? 'selected' : ''}>${m}</option>
                        </c:forEach>

                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Payroll Year *</label>

                    <input type="number" name="payrollYear"
                           class="form-control"
                           min="2000" max="2100"
                           value="${payroll.payrollYear}" required>
                </div>

            </div>


            <hr class="my-4">


            <!-- EARNINGS -->

            <p class="section-label">
                <i class="bi bi-wallet2"></i>
                EARNINGS / ALLOWANCES
            </p>

            <div class="row g-3">

                <div class="col-md-4">
                    <label class="form-label">Basic Salary (₹) *</label>

                    <input type="number" step="0.01" min="0"
                           name="basicSalary" id="basicSalary"
                           class="form-control salary-input"
                           value="${payroll.basicSalary}" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label">HRA (₹)</label>

                    <input type="number" step="0.01" min="0"
                           name="hra" id="hra"
                           class="form-control salary-input"
                           value="${payroll.hra}">
                </div>

                <div class="col-md-4">
                    <label class="form-label">DA (₹)</label>

                    <input type="number" step="0.01" min="0"
                           name="da" id="da"
                           class="form-control salary-input"
                           value="${payroll.da}">
                </div>

                <div class="col-md-4">
                    <label class="form-label">Bonus (₹)</label>

                    <input type="number" step="0.01" min="0"
                           name="bonus" id="bonus"
                           class="form-control salary-input"
                           value="${payroll.bonus}">
                </div>

                <div class="col-md-4">
                    <label class="form-label">Other Allowances (₹)</label>

                    <input type="number" step="0.01" min="0"
                           name="otherAllowance" id="otherAllowance"
                           class="form-control salary-input"
                           value="${payroll.otherAllowance}">
                </div>

            </div>


            <hr class="my-4">


            <!-- DEDUCTIONS -->

            <p class="section-label">
                <i class="bi bi-dash-circle"></i>
                DEDUCTIONS
            </p>

            <div class="row g-3">

                <div class="col-md-4">
                    <label class="form-label">PF (₹)</label>

                    <input type="number" step="0.01" min="0"
                           name="pf" id="pf"
                           class="form-control salary-input"
                           value="${payroll.pf}">
                </div>

                <div class="col-md-4">
                    <label class="form-label">Tax (₹)</label>

                    <input type="number" step="0.01" min="0"
                           name="tax" id="tax"
                           class="form-control salary-input"
                           value="${payroll.tax}">
                </div>

                <div class="col-md-4">
                    <label class="form-label">Other Deductions (₹)</label>

                    <input type="number" step="0.01" min="0"
                           name="otherDeduction" id="otherDeduction"
                           class="form-control salary-input"
                           value="${payroll.otherDeduction}">
                </div>

            </div>


            <!-- SALARY PREVIEW -->

            <div class="amount-preview mt-4">

                <div class="row g-3">

                    <div class="col-md-4">
                        <small>Gross Salary</small>
                        <h4 id="grossPreview">₹0.00</h4>
                    </div>

                    <div class="col-md-4">
                        <small>Total Deductions</small>
                        <h4 id="deductionPreview">₹0.00</h4>
                    </div>

                    <div class="col-md-4">
                        <small>Net Salary</small>
                        <h4 id="netPreview">₹0.00</h4>
                    </div>

                </div>

            </div>


            <hr class="my-4">


            <!-- PAYMENT DETAILS -->

            <p class="section-label">
                <i class="bi bi-credit-card"></i>
                PAYMENT DETAILS
            </p>

            <div class="row g-3">

                <div class="col-md-4">
                    <label class="form-label">Payment Date</label>

                    <input type="date" name="paymentDate"
                           class="form-control"
                           value="${payroll.paymentDate}">
                </div>

                <div class="col-md-4">
                    <label class="form-label">Payment Mode</label>

                    <select name="paymentMode" class="form-select">
                        <option value="">Select Mode</option>
                        <option value="Bank Transfer" ${payroll.paymentMode == 'Bank Transfer' ? 'selected' : ''}>Bank Transfer</option>
                        <option value="UPI" ${payroll.paymentMode == 'UPI' ? 'selected' : ''}>UPI</option>
                        <option value="Cash" ${payroll.paymentMode == 'Cash' ? 'selected' : ''}>Cash</option>
                        <option value="Cheque" ${payroll.paymentMode == 'Cheque' ? 'selected' : ''}>Cheque</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Payment Status</label>

                    <select name="status" class="form-select">
                        <option value="PENDING" ${payroll.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                        <option value="PAID" ${payroll.status == 'PAID' ? 'selected' : ''}>Paid</option>
                        <option value="ON_HOLD" ${payroll.status == 'ON_HOLD' ? 'selected' : ''}>On Hold</option>
                    </select>
                </div>

                <div class="col-12">
                    <label class="form-label">Remarks</label>

                    <textarea name="remarks"
                              class="form-control"
                              rows="2">${payroll.remarks}</textarea>
                </div>

            </div>


            <!-- FORM BUTTONS -->

            <div class="mt-4 d-flex gap-2 flex-wrap">

                <button type="submit" class="save-btn">
                    <i class="bi bi-save"></i> Save Payroll
                </button>

                <a href="${pageContext.request.contextPath}/payroll"
                   class="reset-btn">
                    <i class="bi bi-arrow-counterclockwise"></i> Reset
                </a>

            </div>

        </form>

    </div>


    <!-- PAYROLL RECORDS -->

    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <h4 class="section-heading mb-0">
                <i class="bi bi-table"></i> Payroll Records
            </h4>

            <form action="${pageContext.request.contextPath}/payroll/search"
                  method="get" class="d-flex gap-2">

                <input type="text" name="keyword"
                       class="form-control"
                       placeholder="Search employee, code or month..."
                       value="${searchKeyword}">

                <button class="search-btn" type="submit">
                    <i class="bi bi-search"></i>
                </button>

                <a href="${pageContext.request.contextPath}/payroll"
                   class="btn btn-outline-secondary">
                    Reset
                </a>

            </form>

        </div>


        <div class="table-responsive">

            <table class="table table-hover align-middle">

                <thead>
                    <tr>
                        <th>Employee</th>
                        <th>Department</th>
                        <th>Month</th>
                        <th>Basic</th>
                        <th>Gross</th>
                        <th>Deductions</th>
                        <th>Net Salary</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach items="${payrollList}" var="p">

                        <tr>

                            <td>
                                <strong class="employee-name">${p.employeeName}</strong><br>
                                <small class="text-muted">${p.employeeCode}</small>
                            </td>

                            <td>${p.department}</td>

                            <td>${p.payrollMonth} ${p.payrollYear}</td>

                            <td>₹<fmt:formatNumber value="${p.basicSalary}" minFractionDigits="2"/></td>

                            <td>₹<fmt:formatNumber value="${p.grossSalary}" minFractionDigits="2"/></td>

                            <td>₹<fmt:formatNumber value="${p.totalDeduction}" minFractionDigits="2"/></td>

                            <td class="fw-bold text-success">
                                ₹<fmt:formatNumber value="${p.netSalary}" minFractionDigits="2"/>
                            </td>

                            <td>

                                <c:choose>

                                    <c:when test="${p.status == 'PAID'}">
                                        <span class="badge bg-success">Paid</span>
                                    </c:when>

                                    <c:when test="${p.status == 'ON_HOLD'}">
                                        <span class="badge bg-danger">On Hold</span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark">Pending</span>
                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <td>

                                <a href="${pageContext.request.contextPath}/payroll/edit/${p.id}"
                                   class="btn btn-sm btn-outline-primary"
                                   title="Edit">
                                    <i class="bi bi-pencil"></i>
                                </a>

                                <a href="${pageContext.request.contextPath}/payroll/delete/${p.id}"
                                   class="btn btn-sm btn-outline-danger"
                                   onclick="return confirm('Delete this payroll record?')"
                                   title="Delete">
                                    <i class="bi bi-trash"></i>
                                </a>

                                <button type="button"
                                        class="btn btn-sm btn-outline-dark"
                                        onclick="printSalarySlip(this)"
                                        data-name="${p.employeeName}"
                                        data-code="${p.employeeCode}"
                                        data-designation="${p.designation}"
                                        data-department="${p.department}"
                                        data-month="${p.payrollMonth}"
                                        data-year="${p.payrollYear}"
                                        data-basic="${p.basicSalary}"
                                        data-gross="${p.grossSalary}"
                                        data-deductions="${p.totalDeduction}"
                                        data-net="${p.netSalary}"
                                        data-status="${p.status}">

                                    <i class="bi bi-printer"></i>

                                </button>

                            </td>

                        </tr>

                    </c:forEach>


                    <c:if test="${empty payrollList}">

                        <tr>
                            <td colspan="9" class="text-center text-muted py-4">
                                <i class="bi bi-inbox fs-3 d-block mb-2"></i>
                                No payroll records found.
                            </td>
                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>

    </div>

</div>


<!-- JAVASCRIPT: SALARY CALCULATION AND PRINT -->

<script>

    function amount(id) {
        const value = parseFloat(document.getElementById(id).value);
        return Number.isFinite(value) ? value : 0;
    }

    function updateSalary() {

        const gross =
            amount("basicSalary") +
            amount("hra") +
            amount("da") +
            amount("bonus") +
            amount("otherAllowance");

        const deductions =
            amount("pf") +
            amount("tax") +
            amount("otherDeduction");

        const net = gross - deductions;

        document.getElementById("grossPreview").innerText =
            "₹" + gross.toFixed(2);

        document.getElementById("deductionPreview").innerText =
            "₹" + deductions.toFixed(2);

        document.getElementById("netPreview").innerText =
            "₹" + net.toFixed(2);
    }

    document.querySelectorAll(".salary-input").forEach(input => {
        input.addEventListener("input", updateSalary);
    });

    updateSalary();


    function printSalarySlip(button) {

        const d = button.dataset;
        const money = value => "₹" + Number(value || 0).toFixed(2);

        const slip = `
            <html>
            <head>
                <title>Salary Slip</title>
                <style>
                    body { font-family: Arial; padding: 30px; }
                    h2, p { text-align: center; }
                    table { width: 100%; border-collapse: collapse; margin-top: 25px; }
                    td, th { border: 1px solid #ccc; padding: 12px; text-align: left; }
                    .net { font-weight: bold; font-size: 18px; }
                </style>
            </head>
            <body>
                <h2>ExamOra</h2>
                <p>Employee Salary Slip</p>
                <hr>
                <p><b>Employee:</b> ${escapeHtml(d.name)}
                   &nbsp; <b>Code:</b> ${escapeHtml(d.code)}</p>
                <p><b>Designation:</b> ${escapeHtml(d.designation)}
                   &nbsp; <b>Department:</b> ${escapeHtml(d.department)}</p>
                <p><b>Salary Month:</b> ${escapeHtml(d.month)} ${escapeHtml(d.year)}</p>
                <table>
                    <tr><th>Description</th><th>Amount</th></tr>
                    <tr><td>Basic Salary</td><td>${money(d.basic)}</td></tr>
                    <tr><td>Gross Salary (all earnings)</td><td>${money(d.gross)}</td></tr>
                    <tr><td>Total Deductions</td><td>${money(d.deductions)}</td></tr>
                    <tr class="net"><td>Net Salary</td><td>${money(d.net)}</td></tr>
                    <tr><td>Payment Status</td><td>${escapeHtml(d.status)}</td></tr>
                </table>
                <p style="margin-top:40px">Authorized Signature: __________________</p>
            </body>
            </html>`;

        const win = window.open("", "_blank");

        if (!win) {
            alert("Please allow pop-ups to print the salary slip.");
            return;
        }

        win.document.write(slip);
        win.document.close();
        win.focus();
        win.print();
    }


    function escapeHtml(value) {

        return String(value || "").replace(/[&<>"']/g, char => ({
            "&": "&amp;",
            "<": "&lt;",
            ">": "&gt;",
            '"': "&quot;",
            "'": "&#39;"
        })[char]);

    }

</script>

</body>
</html>
