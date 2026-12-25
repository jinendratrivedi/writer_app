
<%@ include file="sidebar.jsp" %>

<style>

    body {
        background: #f1f5f3;
        font-family: Arial, sans-serif;
        color: #263b33;
    }

    .main-content {
        padding: 30px;
    }

    .page-heading {
        margin-bottom: 25px;
    }

    .page-heading h2 {
        color: #203d32;
        font-size: 27px;
        font-weight: bold;
    }

    .page-heading p {
        color: #82948a;
        font-size: 14px;
    }

    .card-box {
        background: #ffffff;
        padding: 25px;
        border-radius: 13px;
        margin-bottom: 22px;
        border: 1px solid #e0eae4;
        box-shadow: 0 5px 18px rgba(30, 70, 48, 0.06);
    }

    .form-label {
        color: #385747;
        font-weight: 600;
        font-size: 14px;
    }

    .form-control,
    .form-select {
        border: 1px solid #dce7df;
        border-radius: 7px;
        padding: 11px;
        font-size: 14px;
    }

    .form-control:focus,
    .form-select:focus {
        border-color: #37966a;
        box-shadow: 0 0 0 3px rgba(55, 150, 106, 0.10);
    }

    .btn-filter {
        background: #24764f;
        color: white;
        border: none;
        border-radius: 7px;
        padding: 11px 18px;
        font-weight: 600;
    }

    .btn-filter:hover {
        background: #195c3c;
        color: white;
    }

    .btn-reset {
        background: #e9efeb;
        color: #385747;
        border: 1px solid #dce7df;
        border-radius: 7px;
        padding: 11px 18px;
        font-weight: 600;
        text-decoration: none;
    }

    .btn-reset:hover {
        background: #dce9e0;
        color: #203d32;
    }

    .summary-card {
        background: white;
        border-radius: 13px;
        padding: 23px;
        border: 1px solid #e0eae4;
        height: 100%;
        box-shadow: 0 5px 18px rgba(30, 70, 48, 0.05);
    }

    .summary-card p {
        color: #82948a;
        font-size: 14px;
        margin-bottom: 12px;
    }

    .summary-card h3 {
        color: #263b33;
        font-weight: bold;
        margin: 0;
        font-size: 27px;
    }

    .summary-icon {
        width: 42px;
        height: 42px;
        border-radius: 10px;
        display: flex;
        justify-content: center;
        align-items: center;
        font-size: 20px;
        margin-bottom: 15px;
    }

    .records-icon {
        background: #e5f1e9;
        color: #24764f;
    }

    .paid-icon {
        background: #dff3e8;
        color: #198754;
    }

    .pending-icon {
        background: #fff1d8;
        color: #d18a12;
    }

    .report-title {
        color: #203d32;
        font-size: 20px;
        font-weight: bold;
    }

    .btn-print {
        background: white;
        color: #24764f;
        border: 1px solid #24764f;
        border-radius: 7px;
        padding: 9px 16px;
        font-weight: 600;
    }

    .btn-print:hover {
        background: #24764f;
        color: white;
    }

    .table {
        vertical-align: middle;
        margin-bottom: 0;
        font-size: 13px;
    }

    .table thead th {
        background: #203d32;
        color: white;
        padding: 14px 12px;
        border: none;
        white-space: nowrap;
        font-weight: 600;
    }

    .table tbody td {
        padding: 14px 12px;
        color: #52665b;
        border-color: #e8efea;
    }

    .table tbody tr:nth-child(even) {
        background: #f7faf8;
    }

    .table tbody tr:hover {
        background: #edf6f0;
    }

    .amount {
        color: #24764f;
        font-weight: bold;
        white-space: nowrap;
    }

    .empty-row {
        color: #82948a;
        padding: 25px !important;
    }

    .back-btn {
        background: #203d32;
        color: white;
        border: none;
        border-radius: 7px;
        padding: 11px 20px;
        text-decoration: none;
        display: inline-block;
        font-weight: 600;
    }

    .back-btn:hover {
        background: #152b22;
        color: white;
    }

    @media (max-width: 768px) {

        .main-content {
            padding: 18px;
        }

        .card-box {
            padding: 18px;
        }

        .page-heading h2 {
            font-size: 23px;
        }

    }

    @media print {

        body {
            background: white;
        }

        .sidebar,
        .btn-print,
        .back-btn,
        .filter-section {
            display: none !important;
        }

        .main-content {
            margin: 0;
            padding: 0;
        }

        .card-box,
        .summary-card {
            box-shadow: none;
            border: 1px solid #ddd;
        }

        .table thead th {
            background: #ddd !important;
            color: black !important;
        }

    }

</style>


<div class="main-content">

    <!-- PAGE HEADING -->

    <div class="page-heading">

        <h2>
            <i class="bi bi-graph-up-arrow me-2"></i>
            Expense Reports
        </h2>

        <p>
            Monthly and category-wise expense analysis
        </p>

    </div>


    <!-- FILTER SECTION -->

    <div class="card-box filter-section">

        <h5 class="fw-bold mb-4">
            <i class="bi bi-funnel me-2"></i>
            Filter Expense Report
        </h5>

        <form action="${pageContext.request.contextPath}/expenses/reports"
              method="get"
              class="row g-3">

            <div class="col-md-4">

                <label class="form-label">
                    Month
                </label>

                <input type="month"
                       name="month"
                       class="form-control"
                       value="${selectedMonth}">

            </div>


            <div class="col-md-4">

                <label class="form-label">
                    Category
                </label>

                <select name="category" class="form-select">

                    <option value="">All Categories</option>

                    <c:forEach items="${['Rent','Faculty Salary','Electricity','Internet','Marketing','Stationery','Software','Maintenance','Equipment','Travel','Food','Transport','Cleaning','Other']}"
                               var="cat">

                        <option value="${cat}"
                            ${selectedCategory == cat ? 'selected' : ''}>
                            ${cat}
                        </option>

                    </c:forEach>

                </select>

            </div>


            <div class="col-md-4 d-flex align-items-end gap-2">

                <button type="submit" class="btn btn-filter">
                    <i class="bi bi-search me-1"></i>
                    Filter Report
                </button>

                <a href="${pageContext.request.contextPath}/expenses/reports"
                   class="btn-reset">

                    Reset

                </a>

            </div>

        </form>

    </div>


    <!-- SUMMARY CARDS -->

    <div class="row g-3 mb-2">

        <!-- RECORDS -->

        <div class="col-md-4">

            <div class="summary-card">

                <div class="summary-icon records-icon">
                    <i class="bi bi-receipt"></i>
                </div>

                <p>Total Records</p>

                <h3>${recordCount}</h3>

            </div>

        </div>


        <!-- PAID EXPENSES -->

        <div class="col-md-4">

            <div class="summary-card">

                <div class="summary-icon paid-icon">
                    <i class="bi bi-check-circle"></i>
                </div>

                <p>Paid Expenses</p>

                <h3 class="text-success">

                    ₹<fmt:formatNumber value="${paidAmount}"
                                       minFractionDigits="2"/>

                </h3>

            </div>

        </div>


        <!-- PENDING EXPENSES -->

        <div class="col-md-4">

            <div class="summary-card">

                <div class="summary-icon pending-icon">
                    <i class="bi bi-clock-history"></i>
                </div>

                <p>Pending Expenses</p>

                <h3 class="text-warning">

                    ₹<fmt:formatNumber value="${pendingAmount}"
                                       minFractionDigits="2"/>

                </h3>

            </div>

        </div>

    </div>


    <!-- EXPENSE REPORT TABLE -->

    <div class="card-box">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">

            <div>

                <h4 class="report-title mb-1">
                    Expense Report
                </h4>

                <small class="text-muted">
                    Complete expense transaction details
                </small>

            </div>

            <button onclick="window.print()"
                    class="btn btn-print">

                <i class="bi bi-printer me-2"></i>
                Print Report

            </button>

        </div>


        <div class="table-responsive mt-4">

            <table class="table table-bordered">

                <thead>

                    <tr>
                        <th>Date</th>
                        <th>Title</th>
                        <th>Category</th>
                        <th>Vendor</th>
                        <th>Amount</th>
                        <th>Payment Status</th>
                        <th>Approval Status</th>
                    </tr>

                </thead>


                <tbody>

                    <c:forEach items="${expenseList}" var="e">

                        <tr>

                            <td>${e.expenseDate}</td>

                            <td class="fw-semibold">
                                ${e.expenseTitle}
                            </td>

                            <td>${e.category}</td>

                            <td>${e.vendorName}</td>

                            <td class="amount">

                                ₹<fmt:formatNumber value="${e.amount}"
                                                   minFractionDigits="2"/>

                            </td>

                            <td>${e.paymentStatus}</td>

                            <td>${e.approvalStatus}</td>

                        </tr>

                    </c:forEach>


                    <c:if test="${empty expenseList}">

                        <tr>

                            <td colspan="7" class="text-center empty-row">

                                <i class="bi bi-inbox fs-3 d-block mb-2"></i>

                                No report data found.

                            </td>

                        </tr>

                    </c:if>

                </tbody>

            </table>

        </div>

    </div>


    <!-- BACK BUTTON -->

    <a href="${pageContext.request.contextPath}/expenses"
       class="back-btn">

        <i class="bi bi-arrow-left me-2"></i>
        Back to Expenses

    </a>

</div>

</body>
</html>

