
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Expenses</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>

        body {
            background: #edf2f8;
            font-family: Arial, sans-serif;
            color: #25364d;
        }

        .main-content {
            padding: 30px;
        }

        /* PAGE HEADER */

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 28px;
        }

        .page-header h2 {
            color: #193653;
            font-size: 27px;
            font-weight: bold;
        }

        .page-header p {
            color: #8493a5;
            font-size: 14px;
            margin-bottom: 0;
        }

        .report-btn {
            background: #ffffff;
            color: #1769aa;
            border: 1px solid #b9d8f1;
            border-radius: 8px;
            padding: 11px 18px;
            font-weight: 600;
            text-decoration: none;
        }

        .report-btn:hover {
            background: #1769aa;
            color: white;
        }

        /* ALERTS */

        .alert {
            border-radius: 9px;
            border: none;
            font-size: 14px;
        }

        /* DASHBOARD CARDS */

        .stat-card {
            background: #ffffff;
            padding: 23px;
            border-radius: 12px;
            border: 1px solid #e0e8f1;
            height: 100%;
            box-shadow: 0 5px 18px rgba(34, 65, 100, 0.05);
        }

        .stat-card h3 {
            font-size: 25px;
            font-weight: bold;
            color: #193653;
            margin-top: 10px;
            margin-bottom: 5px;
        }

        .stat-card p {
            color: #8493a5;
            font-size: 13px;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 11px;
            font-size: 23px;
        }

        .icon-blue {
            background: #e3effc;
            color: #2476c2;
        }

        .icon-green {
            background: #e1f4eb;
            color: #209566;
        }

        .icon-orange {
            background: #fff0df;
            color: #dc8a25;
        }

        .icon-purple {
            background: #eee8fb;
            color: #7955bc;
        }

        /* CONTENT CARDS */

        .content-card {
            background: #ffffff;
            padding: 25px;
            border-radius: 12px;
            margin-top: 25px;
            border: 1px solid #e0e8f1;
            box-shadow: 0 5px 18px rgba(34, 65, 100, 0.05);
        }

        .section-heading {
            color: #193653;
            font-weight: bold;
            font-size: 19px;
            margin-bottom: 23px;
            padding-bottom: 14px;
            border-bottom: 1px solid #e9eef4;
        }

        /* FORM */

        .form-label {
            color: #344b65;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-control,
        .form-select {
            border: 1px solid #dce5ef;
            border-radius: 7px;
            padding: 11px 12px;
            font-size: 13px;
            color: #35475d;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #328bd0;
            box-shadow: 0 0 0 3px rgba(50, 139, 208, 0.10);
        }

        textarea.form-control {
            resize: vertical;
        }

        .form-control::placeholder {
            color: #a7b2bf;
        }

        .save-btn {
            background: #1769aa;
            color: white;
            border: none;
            border-radius: 7px;
            padding: 11px 22px;
            font-weight: 600;
        }

        .save-btn:hover {
            background: #104e82;
            color: white;
        }

        .reset-btn {
            background: #e9eef5;
            color: #42566e;
            border: 1px solid #d8e1ec;
            border-radius: 7px;
            padding: 11px 22px;
            text-decoration: none;
            font-weight: 600;
        }

        .reset-btn:hover {
            background: #dce6f0;
            color: #25364d;
        }

        .small-note {
            color: #8795a6;
            font-size: 11px;
            margin-top: 5px;
        }

        /* TABLE */

        .table {
            vertical-align: middle;
            font-size: 13px;
            margin-bottom: 0;
        }

        .table thead th {
            background: #193653;
            color: white;
            border: none;
            padding: 14px 12px;
            white-space: nowrap;
            font-weight: 600;
        }

        .table tbody td {
            padding: 13px 12px;
            border-color: #e8edf3;
            color: #52657b;
        }

        .table tbody tr:nth-child(even) {
            background: #f7f9fc;
        }

        .table tbody tr:hover {
            background: #edf5fc;
        }

        .table strong {
            color: #253e59;
        }

        .table small {
            color: #91a0af;
        }

        .table .badge {
            font-size: 11px;
            padding: 6px 9px;
            border-radius: 5px;
        }

        /* ACTION BUTTONS */

        .action-btn {
            width: 30px;
            height: 30px;
            display: inline-flex;
            justify-content: center;
            align-items: center;
        }

        .action-buttons {
            min-width: 155px;
        }

        /* SEARCH */

        .search-form {
            max-width: 480px;
        }

        .search-form .form-control {
            min-width: 170px;
        }

        /* RECURRING SECTION */

        .recurring-note {
            background: #edf5fc;
            border-left: 4px solid #328bd0;
            padding: 12px 15px;
            color: #526d88;
            font-size: 12px;
            border-radius: 5px;
        }

        /* RESPONSIVE */

        @media(max-width: 768px) {

            .main-content {
                padding: 15px;
            }

            .content-card {
                padding: 17px;
            }

            .page-header h2 {
                font-size: 23px;
            }

            .search-form {
                width: 100%;
                max-width: 100%;
            }

            .search-form .form-control {
                min-width: 0;
            }

        }

    </style>

</head>

<body>

<%@ include file="sidebar.jsp" %>

<div class="main-content">

    <!-- PAGE HEADER -->

    <div class="page-header">

        <div>

            <h2>
                <i class="bi bi-wallet2 me-2"></i>
                Expense Management
            </h2>

            <p>
                Manage institute expenses, receipts and approvals
            </p>

        </div>

        <a href="${pageContext.request.contextPath}/expenses/reports"
           class="report-btn">

            <i class="bi bi-bar-chart-line me-2"></i>
            Reports

        </a>

    </div>


    <!-- SUCCESS AND ERROR MESSAGES -->

    <c:if test="${param.success == 'true'}">
        <div class="alert alert-success">
            <i class="bi bi-check-circle me-2"></i>
            Expense saved successfully.
        </div>
    </c:if>

    <c:if test="${param.deleted == 'true'}">
        <div class="alert alert-success">
            <i class="bi bi-check-circle me-2"></i>
            Expense deleted successfully.
        </div>
    </c:if>

    <c:if test="${param.approved == 'true'}">
        <div class="alert alert-success">
            <i class="bi bi-check-circle me-2"></i>
            Expense approved successfully.
        </div>
    </c:if>

    <c:if test="${param.rejected == 'true'}">
        <div class="alert alert-warning">
            <i class="bi bi-exclamation-circle me-2"></i>
            Expense rejected.
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">
            <i class="bi bi-exclamation-triangle me-2"></i>
            ${error}
        </div>
    </c:if>


    <!-- DASHBOARD CARDS -->

    <div class="row g-3">

        <!-- EXPENSE RECORDS -->

        <div class="col-md-3">

            <div class="stat-card">

                <div class="stat-icon icon-blue">
                    <i class="bi bi-receipt"></i>
                </div>

                <p class="mt-3 mb-0">Expense Records</p>

                <h3>${totalExpenses}</h3>

            </div>

        </div>


        <!-- PAID AMOUNT -->

        <div class="col-md-3">

            <div class="stat-card">

                <div class="stat-icon icon-green">
                    <i class="bi bi-cash-stack"></i>
                </div>

                <p class="mt-3 mb-0">Paid Amount (shown list)</p>

                <h3>
                    ₹<fmt:formatNumber value="${totalAmount}" minFractionDigits="2"/>
                </h3>

                <small class="text-muted">
                    ${paidCount} paid records overall
                </small>

            </div>

        </div>


        <!-- PENDING AMOUNT -->

        <div class="col-md-3">

            <div class="stat-card">

                <div class="stat-icon icon-orange">
                    <i class="bi bi-hourglass-split"></i>
                </div>

                <p class="mt-3 mb-0">Pending Amount (shown list)</p>

                <h3>
                    ₹<fmt:formatNumber value="${pendingAmount}" minFractionDigits="2"/>
                </h3>

                <small class="text-muted">
                    ${pendingCount} pending records overall
                </small>

            </div>

        </div>


        <!-- APPROVAL COUNT -->

        <div class="col-md-3">

            <div class="stat-card">

                <div class="stat-icon icon-purple">
                    <i class="bi bi-clipboard-check"></i>
                </div>

                <p class="mt-3 mb-0">Awaiting Approval</p>

                <h3>${approvalCount}</h3>

            </div>

        </div>

    </div>


    <!-- ADD EXPENSE FORM -->

    <div class="content-card" id="expenseForm">

        <h4 class="section-heading">

            <i class="bi bi-plus-square me-2"></i>

            <c:choose>

                <c:when test="${not empty expense.id}">
                    Edit Expense
                </c:when>

                <c:otherwise>
                    Add New Expense
                </c:otherwise>

            </c:choose>

        </h4>


        <form action="${pageContext.request.contextPath}/expenses/save"
              method="post"
              enctype="multipart/form-data">

            <input type="hidden" name="id" value="${expense.id}">

            <div class="row g-3">


                <!-- EXPENSE TITLE -->

                <div class="col-md-4">

                    <label class="form-label">
                        Expense Title *
                    </label>

                    <input type="text"
                           name="expenseTitle"
                           class="form-control"
                           value="${expense.expenseTitle}"
                           placeholder="Enter expense title"
                           required>

                </div>


                <!-- CATEGORY -->

                <div class="col-md-4">

                    <label class="form-label">
                        Category *
                    </label>

                    <select name="category"
                            class="form-select"
                            required>

                        <option value="">Select Category</option>

                        <c:forEach items="${['Rent','Faculty Salary','Electricity','Internet','Marketing','Stationery','Software','Maintenance','Equipment','Travel','Food','Transport','Cleaning','Other']}"
                                   var="cat">

                            <option value="${cat}"
                                ${expense.category == cat ? 'selected' : ''}>
                                ${cat}
                            </option>

                        </c:forEach>

                    </select>

                </div>


                <!-- AMOUNT -->

                <div class="col-md-4">

                    <label class="form-label">
                        Amount (₹) *
                    </label>

                    <input type="number"
                           name="amount"
                           class="form-control"
                           step="0.01"
                           min="0.01"
                           value="${expense.amount}"
                           placeholder="Enter amount"
                           required>

                </div>


                <!-- VENDOR -->

                <div class="col-md-4">

                    <label class="form-label">
                        Vendor / Payee
                    </label>

                    <input type="text"
                           name="vendorName"
                           class="form-control"
                           value="${expense.vendorName}"
                           placeholder="Enter vendor name">

                </div>


                <!-- INVOICE -->

                <div class="col-md-4">

                    <label class="form-label">
                        Invoice Number
                    </label>

                    <input type="text"
                           name="invoiceNumber"
                           class="form-control"
                           value="${expense.invoiceNumber}"
                           placeholder="Enter invoice number">

                </div>


                <!-- DATE -->

                <div class="col-md-4">

                    <label class="form-label">
                        Expense Date *
                    </label>

                    <input type="date"
                           name="expenseDate"
                           class="form-control"
                           value="${expense.expenseDate}"
                           required>

                </div>


                <!-- PAYMENT MODE -->

                <div class="col-md-4">

                    <label class="form-label">
                        Payment Mode
                    </label>

                    <select name="paymentMode" class="form-select">

                        <option value="">Select Mode</option>

                        <c:forEach items="${['Cash','UPI','Bank Transfer','Cheque','Card']}"
                                   var="mode">

                            <option value="${mode}"
                                ${expense.paymentMode == mode ? 'selected' : ''}>
                                ${mode}
                            </option>

                        </c:forEach>

                    </select>

                </div>


                <!-- PAYMENT STATUS -->

                <div class="col-md-4">

                    <label class="form-label">
                        Payment Status
                    </label>

                    <select name="paymentStatus" class="form-select">

                        <option value="PENDING"
                            ${expense.paymentStatus == 'PENDING' ? 'selected' : ''}>
                            Pending
                        </option>

                        <option value="PAID"
                            ${expense.paymentStatus == 'PAID' ? 'selected' : ''}>
                            Paid
                        </option>

                        <option value="CANCELLED"
                            ${expense.paymentStatus == 'CANCELLED' ? 'selected' : ''}>
                            Cancelled
                        </option>

                    </select>

                </div>


                <!-- APPROVED BY -->

                <div class="col-md-4">

                    <label class="form-label">
                        Approved By
                    </label>

                    <input type="text"
                           class="form-control"
                           value="${expense.approvedBy}"
                           readonly
                           placeholder="Approval pending">

                    <small class="small-note">
                        Approval is handled from the expense list.
                    </small>

                </div>


                <!-- RECEIPT -->

                <div class="col-md-6">

                    <label class="form-label">
                        Receipt / Invoice (PDF, JPG, PNG)
                    </label>

                    <input type="file"
                           name="receipt"
                           class="form-control"
                           accept=".pdf,.jpg,.jpeg,.png">

                    <c:if test="${not empty expense.receiptPath}">

                        <small class="text-success">
                            <i class="bi bi-check-circle me-1"></i>
                            An existing receipt is attached.
                        </small>

                    </c:if>

                </div>


                <!-- RECURRING -->

                <div class="col-md-6">

                    <label class="form-label">
                        Recurring Expense?
                    </label>

                    <select name="recurring"
                            id="recurring"
                            class="form-select">

                        <option value="false"
                            ${!expense.recurring ? 'selected' : ''}>
                            No
                        </option>

                        <option value="true"
                            ${expense.recurring ? 'selected' : ''}>
                            Yes
                        </option>

                    </select>

                </div>


                <!-- FREQUENCY -->

                <div class="col-md-6" id="frequencyBox">

                    <label class="form-label">
                        Recurring Frequency
                    </label>

                    <select name="recurringFrequency"
                            class="form-select">

                        <option value="">Select Frequency</option>

                        <option value="WEEKLY"
                            ${expense.recurringFrequency == 'WEEKLY' ? 'selected' : ''}>
                            Weekly
                        </option>

                        <option value="MONTHLY"
                            ${expense.recurringFrequency == 'MONTHLY' ? 'selected' : ''}>
                            Monthly
                        </option>

                        <option value="QUARTERLY"
                            ${expense.recurringFrequency == 'QUARTERLY' ? 'selected' : ''}>
                            Quarterly
                        </option>

                        <option value="YEARLY"
                            ${expense.recurringFrequency == 'YEARLY' ? 'selected' : ''}>
                            Yearly
                        </option>

                    </select>

                </div>


                <!-- DESCRIPTION -->

                <div class="col-12">

                    <label class="form-label">
                        Description
                    </label>

                    <textarea name="description"
                              class="form-control"
                              rows="2"
                              placeholder="Enter expense description">${expense.description}</textarea>

                </div>


                <!-- REMARKS -->

                <div class="col-12">

                    <label class="form-label">
                        Remarks
                    </label>

                    <textarea name="remarks"
                              class="form-control"
                              rows="2"
                              placeholder="Enter additional remarks">${expense.remarks}</textarea>

                </div>

            </div>


            <!-- FORM BUTTONS -->

            <div class="mt-4 d-flex gap-2 flex-wrap">

                <button type="submit" class="btn save-btn">

                    <i class="bi bi-save me-2"></i>
                    Save Expense

                </button>

                <a href="${pageContext.request.contextPath}/expenses"
                   class="reset-btn">

                    <i class="bi bi-arrow-counterclockwise me-1"></i>
                    Reset

                </a>

            </div>

        </form>

    </div>


    <!-- RECURRING EXPENSES -->

    <div class="content-card">

        <h4 class="section-heading">

            <i class="bi bi-arrow-repeat me-2"></i>
            Recurring Expenses

        </h4>


        <div class="table-responsive">

            <table class="table">

                <thead>

                    <tr>
                        <th>Expense</th>
                        <th>Category</th>
                        <th>Amount</th>
                        <th>Frequency</th>
                    </tr>

                </thead>


                <tbody>

                    <c:forEach items="${recurringExpenses}" var="r">

                        <tr>

                            <td>${r.expenseTitle}</td>

                            <td>${r.category}</td>

                            <td class="fw-bold">
                                ₹<fmt:formatNumber value="${r.amount}" minFractionDigits="2"/>
                            </td>

                            <td>
                                ${r.recurringFrequency}
                            </td>

                        </tr>

                    </c:forEach>


                    <c:if test="${empty recurringExpenses}">

                        <tr>

                            <td colspan="4"
                                class="text-center text-muted py-4">

                                <i class="bi bi-inbox fs-4 d-block mb-2"></i>
                                No recurring expenses.

                            </td>

                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>


        <div class="recurring-note mt-3">

            <i class="bi bi-info-circle me-2"></i>

            Recurring expenses are tracked here; this version does not automatically create future monthly entries.

        </div>

    </div>


    <!-- ALL EXPENSES -->

    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <h4 class="section-heading mb-0 pb-0 border-0">
                <i class="bi bi-list-ul me-2"></i>
                All Expenses
            </h4>


            <!-- SEARCH FORM -->

            <form action="${pageContext.request.contextPath}/expenses/search"
                  method="get"
                  class="d-flex gap-2 search-form">

                <input type="text"
                       name="keyword"
                       class="form-control"
                       placeholder="Search expense..."
                       value="${searchKeyword}">

                <button class="btn btn-primary" type="submit">
                    <i class="bi bi-search"></i>
                </button>

                <a href="${pageContext.request.contextPath}/expenses"
                   class="btn btn-outline-secondary">

                    Reset

                </a>

            </form>

        </div>


        <!-- EXPENSE TABLE -->

        <div class="table-responsive">

            <table class="table table-hover">

                <thead>

                    <tr>

                        <th>Expense</th>
                        <th>Category</th>
                        <th>Date</th>
                        <th>Amount</th>
                        <th>Payment</th>
                        <th>Approval</th>
                        <th>Receipt</th>
                        <th>Actions</th>

                    </tr>

                </thead>


                <tbody>

                    <c:forEach items="${expenseList}" var="e">

                        <tr>

                            <td>

                                <strong>${e.expenseTitle}</strong>
                                <br>

                                <small>${e.vendorName}</small>

                            </td>


                            <td>
                                ${e.category}
                            </td>


                            <td>
                                ${e.expenseDate}
                            </td>


                            <td class="fw-bold text-primary">

                                ₹<fmt:formatNumber value="${e.amount}"
                                                   minFractionDigits="2"/>

                            </td>


                            <!-- PAYMENT STATUS -->

                            <td>

                                <c:choose>

                                    <c:when test="${e.paymentStatus == 'PAID'}">

                                        <span class="badge bg-success">
                                            Paid
                                        </span>

                                    </c:when>

                                    <c:when test="${e.paymentStatus == 'CANCELLED'}">

                                        <span class="badge bg-secondary">
                                            Cancelled
                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="badge bg-warning text-dark">
                                            Pending
                                        </span>

                                    </c:otherwise>

                                </c:choose>

                            </td>


                            <!-- APPROVAL STATUS -->

                            <td>

                                <c:choose>

                                    <c:when test="${e.approvalStatus == 'APPROVED'}">

                                        <span class="badge bg-success">
                                            Approved
                                        </span>

                                    </c:when>

                                    <c:when test="${e.approvalStatus == 'REJECTED'}">

                                        <span class="badge bg-danger">
                                            Rejected
                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="badge bg-warning text-dark">
                                            Pending
                                        </span>

                                    </c:otherwise>

                                </c:choose>


                                <c:if test="${not empty e.approvedBy}">

                                    <br>
                                    <small>${e.approvedBy}</small>

                                </c:if>

                            </td>


                            <!-- RECEIPT -->

                            <td>

                                <c:if test="${not empty e.receiptPath}">

                                    <a href="${pageContext.request.contextPath}/expenses/receipt/${e.id}"
                                       target="_blank"
                                       class="btn btn-sm btn-outline-secondary">

                                        <i class="bi bi-file-earmark"></i>
                                        View

                                    </a>

                                </c:if>

                            </td>


                            <!-- ACTIONS -->

                            <td>

                                <div class="d-flex gap-1 action-buttons">

                                    <!-- EDIT -->

                                    <a href="${pageContext.request.contextPath}/expenses/edit/${e.id}"
                                       class="btn btn-sm btn-outline-primary action-btn"
                                       title="Edit">

                                        <i class="bi bi-pencil"></i>

                                    </a>


                                    <!-- APPROVE AND REJECT -->

                                    <c:if test="${e.approvalStatus == 'PENDING'}">

                                        <form method="post"
                                              action="${pageContext.request.contextPath}/expenses/approve/${e.id}">

                                            <input type="hidden"
                                                   name="approvedBy"
                                                   value="Admin">

                                            <button class="btn btn-sm btn-outline-success action-btn"
                                                    type="submit"
                                                    title="Approve">

                                                <i class="bi bi-check-lg"></i>

                                            </button>

                                        </form>


                                        <form method="post"
                                              action="${pageContext.request.contextPath}/expenses/reject/${e.id}">

                                            <input type="hidden"
                                                   name="approvedBy"
                                                   value="Admin">

                                            <button class="btn btn-sm btn-outline-warning action-btn"
                                                    type="submit"
                                                    title="Reject">

                                                <i class="bi bi-x-lg"></i>

                                            </button>

                                        </form>

                                    </c:if>


                                    <!-- DELETE -->

                                    <form method="post"
                                          action="${pageContext.request.contextPath}/expenses/delete/${e.id}"
                                          onsubmit="return confirm('Delete this expense?')">

                                        <button class="btn btn-sm btn-outline-danger action-btn"
                                                type="submit"
                                                title="Delete">

                                            <i class="bi bi-trash"></i>

                                        </button>

                                    </form>

                                </div>

                            </td>

                        </tr>

                    </c:forEach>


                    <!-- EMPTY EXPENSE LIST -->

                    <c:if test="${empty expenseList}">

                        <tr>

                            <td colspan="8"
                                class="text-center text-muted py-4">

                                <i class="bi bi-inbox fs-3 d-block mb-2"></i>

                                No expenses found.

                            </td>

                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>

    </div>

</div>


<!-- RECURRING EXPENSE JAVASCRIPT -->

<script>

    const recurring = document.getElementById("recurring");

    const frequencyBox = document.getElementById("frequencyBox");


    function toggleFrequency() {

        frequencyBox.style.display =
            recurring.value === "true" ? "block" : "none";

    }


    recurring.addEventListener("change", toggleFrequency);

    toggleFrequency();

</script>

</body>
</html>
