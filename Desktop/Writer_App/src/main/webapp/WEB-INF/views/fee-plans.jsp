
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Fees Plans</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f7f4ef;
            font-family: Arial, sans-serif;
            color: #292929;
        }

        /* SIDEBAR */
        .sidebar {
            width: 255px;
            min-height: 100vh;
            background: #252525;
            color: white;
            position: fixed;
            top: 0;
            left: 0;
            padding: 28px 18px;
        }

        .sidebar h3 {
            text-align: center;
            font-weight: bold;
            margin-bottom: 38px;
            color: #ffb347;
        }

        .sidebar a {
            display: block;
            text-decoration: none;
            color: #d1d1d1;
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
            background: #e87924;
            color: white;
        }

        /* MAIN CONTENT */
        .main-content {
            margin-left: 255px;
            padding: 35px;
        }

        .page-heading {
            font-weight: 800;
            color: #292929;
        }

        .page-subtitle {
            color: #858585;
            font-size: 14px;
        }

        /* STATISTICS */
        .stat-card {
            background: white;
            padding: 24px;
            border-radius: 12px;
            border-left: 5px solid #e87924;
            box-shadow: 0 5px 18px rgba(0,0,0,.04);
            height: 100%;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 10px;
            background: #fff0df;
            color: #e87924;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
        }

        .stat-card h3 {
            font-weight: bold;
            color: #292929;
            margin-bottom: 0;
        }

        /* CONTENT SECTION */
        .content-card {
            background: white;
            padding: 28px;
            border-radius: 13px;
            margin-top: 30px;
            box-shadow: 0 5px 18px rgba(0,0,0,.04);
        }

        .section-heading {
            font-weight: bold;
            color: #292929;
        }

        /* PLAN CARDS */
        .plan-card {
            background: #fffdf9;
            border: 1px solid #eee5d9;
            border-radius: 12px;
            height: 100%;
            overflow: hidden;
        }

        .plan-top {
            background: #292929;
            color: white;
            padding: 18px 22px;
        }

        .plan-top h4 {
            margin: 0;
            font-size: 19px;
            font-weight: bold;
        }

        .plan-body {
            padding: 23px;
        }

        .plan-label {
            display: inline-block;
            background: #fff0df;
            color: #c35e16;
            padding: 6px 12px;
            border-radius: 5px;
            font-size: 11px;
            font-weight: bold;
            letter-spacing: .5px;
        }

        .plan-price {
            color: #e87924;
            font-weight: 800;
            margin: 18px 0;
        }

        .plan-card ul {
            padding-left: 20px;
            line-height: 2.1;
            color: #666;
            font-size: 14px;
        }

        .plan-card li::marker {
            color: #e87924;
        }

        .plan-divider {
            border-color: #eee5d9;
            margin: 18px 0;
        }

        .active-badge {
            background: #e1f4e8;
            color: #23834b;
            padding: 7px 13px;
            border-radius: 5px;
            font-size: 12px;
            font-weight: bold;
        }

        /* TABLE */
        .table {
            margin-bottom: 0;
        }

        .table thead th {
            background: #292929;
            color: white;
            padding: 15px;
            font-size: 13px;
            white-space: nowrap;
            border: none;
        }

        .table tbody td {
            padding: 15px;
            vertical-align: middle;
            font-size: 14px;
            color: #555;
        }

        .table tbody tr:hover {
            background: #fff8ef;
        }

        .table tbody tr td:first-child {
            font-weight: bold;
            color: #e87924;
        }

        .status {
            padding: 7px 13px;
            border-radius: 5px;
            font-size: 11px;
            font-weight: bold;
        }

        .active-status {
            background: #e1f4e8;
            color: #23834b;
        }

        .inactive-status {
            background: #eeeeee;
            color: #555;
        }

        /* RESPONSIVE */
        @media(max-width: 900px) {
            .sidebar {
                position: relative;
                width: 100%;
                min-height: auto;
            }

            .sidebar h3 {
                margin-bottom: 20px;
            }

            .main-content {
                margin-left: 0;
                padding: 20px;
            }
        }

        @media(max-width: 576px) {
            .content-card {
                padding: 18px;
            }

            .main-content {
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <h3>
        <i class="bi bi-mortarboard-fill"></i> ExamOra
    </h3>

    <a href="${pageContext.request.contextPath}/dashboard">
        <i class="bi bi-speedometer2"></i> Dashboard
    </a>

    <a href="${pageContext.request.contextPath}/students">
        <i class="bi bi-people"></i> Student Management
    </a>

    <a href="${pageContext.request.contextPath}/batches">
        <i class="bi bi-collection"></i> Batches
    </a>

    <a href="${pageContext.request.contextPath}/attendance">
        <i class="bi bi-calendar-check"></i> Attendance
    </a>

    <a href="${pageContext.request.contextPath}/teaching-mode">
        <i class="bi bi-book"></i> Teaching Mode
    </a>

    <a href="${pageContext.request.contextPath}/fees">
        <i class="bi bi-wallet2"></i> Fees
    </a>

    <a href="${pageContext.request.contextPath}/fee-plans" class="active">
        <i class="bi bi-card-list"></i> Fees Plans
    </a>

    <a href="${pageContext.request.contextPath}/payroll">
        <i class="bi bi-wallet2"></i> Payroll
    </a>

    <a href="${pageContext.request.contextPath}/expenses">
        <i class="bi bi-receipt"></i> Expenses
    </a>

</div>

<!-- MAIN CONTENT -->
<div class="main-content">

    <!-- HEADER -->
    <div class="mb-4">

        <h2 class="page-heading">
            <i class="bi bi-wallet2 text-warning"></i>
            Course Fee Plans
        </h2>

        <p class="page-subtitle">
            Manage course fees, batch types and faculty assignments.
        </p>

    </div>

    <!-- STATISTICS -->
    <div class="row g-4">

        <div class="col-md-4">
            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-layers"></i>
                </div>

                <p class="text-muted mt-3 mb-1">Total Plans</p>
                <h3>5</h3>

            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-check-circle"></i>
                </div>

                <p class="text-muted mt-3 mb-1">Active Plans</p>
                <h3>5</h3>

            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-currency-rupee"></i>
                </div>

                <p class="text-muted mt-3 mb-1">Highest Plan Price</p>
                <h3>₹7,00,000</h3>

            </div>
        </div>

    </div>

    <!-- PRICING PLANS -->
    <div class="content-card">

        <h4 class="section-heading mb-2">
            <i class="bi bi-grid text-warning"></i>
            Available Course Fee Plans
        </h4>

        <p class="text-muted mb-4">
            Select a suitable learning batch according to your requirements.
        </p>

        <div class="row g-4">

            <!-- GENERAL -->
            <div class="col-md-6 col-xl-4">

                <div class="plan-card">

                    <div class="plan-top">
                        <h4>General Batch</h4>
                    </div>

                    <div class="plan-body">

                        <span class="plan-label">POPULAR PLAN</span>

                        <h2 class="plan-price">₹5,00,000</h2>

                        <hr class="plan-divider">

                        <ul>
                            <li>Group Classes</li>
                            <li>Study Material</li>
                            <li>Regular Tests</li>
                            <li>Faculty Support</li>
                        </ul>

                        <span class="active-badge">
                            <i class="bi bi-check-circle-fill"></i> Active
                        </span>

                    </div>
                </div>

            </div>

            <!-- CLUB -->
            <div class="col-md-6 col-xl-4">

                <div class="plan-card">

                    <div class="plan-top">
                        <h4>Club Batch</h4>
                    </div>

                    <div class="plan-body">

                        <span class="plan-label">PREMIUM PLAN</span>

                        <h2 class="plan-price">₹7,00,000</h2>

                        <hr class="plan-divider">

                        <ul>
                            <li>Advanced Group Classes</li>
                            <li>Study Material</li>
                            <li>Weekly Tests</li>
                            <li>Priority Faculty Support</li>
                        </ul>

                        <span class="active-badge">
                            <i class="bi bi-check-circle-fill"></i> Active
                        </span>

                    </div>
                </div>

            </div>

            <!-- ONE TO ONE -->
            <div class="col-md-6 col-xl-4">

                <div class="plan-card">

                    <div class="plan-top">
                        <h4>One-to-One</h4>
                    </div>

                    <div class="plan-body">

                        <span class="plan-label">PERSONAL PLAN</span>

                        <h2 class="plan-price">₹2,50,000</h2>

                        <hr class="plan-divider">

                        <ul>
                            <li>Personal Classes</li>
                            <li>Individual Attention</li>
                            <li>Flexible Timings</li>
                            <li>Personal Faculty Support</li>
                        </ul>

                        <span class="active-badge">
                            <i class="bi bi-check-circle-fill"></i> Active
                        </span>

                    </div>
                </div>

            </div>

            <!-- SUPER 50 -->
            <div class="col-md-6 col-xl-4">

                <div class="plan-card">

                    <div class="plan-top">
                        <h4>Super 50</h4>
                    </div>

                    <div class="plan-body">

                        <span class="plan-label">SPECIAL PLAN</span>

                        <h2 class="plan-price">₹3,50,000</h2>

                        <hr class="plan-divider">

                        <ul>
                            <li>Limited 50 Students</li>
                            <li>Competitive Preparation</li>
                            <li>Mock Tests</li>
                            <li>Expert Faculty</li>
                        </ul>

                        <span class="active-badge">
                            <i class="bi bi-check-circle-fill"></i> Active
                        </span>

                    </div>
                </div>

            </div>

            <!-- KIDS -->
            <div class="col-md-6 col-xl-4">

                <div class="plan-card">

                    <div class="plan-top">
                        <h4>Kids Batch</h4>
                    </div>

                    <div class="plan-body">

                        <span class="plan-label">KIDS PLAN</span>

                        <h2 class="plan-price">₹50,000</h2>

                        <hr class="plan-divider">

                        <ul>
                            <li>Basic Computer Education</li>
                            <li>Fun Learning</li>
                            <li>Practical Activities</li>
                            <li>Beginner Friendly</li>
                        </ul>

                        <span class="active-badge">
                            <i class="bi bi-check-circle-fill"></i> Active
                        </span>

                    </div>
                </div>

            </div>

        </div>

    </div>

    <!-- FEE PLAN TABLE -->
    <div class="content-card">

        <h5 class="section-heading mb-4">
            <i class="bi bi-table text-warning"></i>
            Fee Plan Details
        </h5>

        <div class="table-responsive">

            <table class="table table-bordered table-hover"
                   id="plansTable">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Plan Name</th>
                        <th>Batch Type</th>
                        <th>Course Fee</th>
                        <th>Discount</th>
                        <th>Final Fee</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>

                    <tr>
                        <td>1</td>
                        <td>General Batch</td>
                        <td>GENERAL</td>
                        <td>₹5,00,000</td>
                        <td>₹0</td>
                        <td>₹5,00,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

                    <tr>
                        <td>2</td>
                        <td>Club Batch</td>
                        <td>CLUB</td>
                        <td>₹7,00,000</td>
                        <td>₹0</td>
                        <td>₹7,00,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

                    <tr>
                        <td>3</td>
                        <td>One-to-One</td>
                        <td>ONE_TO_ONE</td>
                        <td>₹2,50,000</td>
                        <td>₹0</td>
                        <td>₹2,50,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

                    <tr>
                        <td>4</td>
                        <td>Super 50</td>
                        <td>SUPER_50</td>
                        <td>₹3,50,000</td>
                        <td>₹0</td>
                        <td>₹3,50,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

                    <tr>
                        <td>5</td>
                        <td>Kids Batch</td>
                        <td>KIDS</td>
                        <td>₹50,000</td>
                        <td>₹0</td>
                        <td>₹50,000</td>
                        <td>
                            <span class="status active-status">ACTIVE</span>
                        </td>
                    </tr>

                </tbody>

            </table>

        </div>

    </div>

</div>

</body>
</html>
