
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f0f3f1;
            font-family: Arial, sans-serif;
            color: #26332d;
        }

        .admin-layout {
            display: flex;
            min-height: 100vh;
        }

        /* SIDEBAR */

        .admin-sidebar {
            width: 270px;
            min-height: 100vh;
            background: #17251f;
            color: white;
            flex-shrink: 0;
        }

        .sidebar-profile {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 25px 20px;
            border-bottom: 1px solid #304138;
        }

        .admin-avatar {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            background: #218c68;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: bold;
            color: white;
        }

        .sidebar-profile h3 {
            margin: 0 0 5px;
            font-size: 17px;
            font-weight: bold;
        }

        .sidebar-profile p {
            margin: 0;
            color: #a7b8ad;
            font-size: 13px;
        }

        .sidebar-section {
            padding: 14px 15px;
        }

        .sidebar-section h4 {
            color: #91a59a;
            font-size: 11px;
            letter-spacing: 2px;
            margin: 15px 10px;
            font-weight: bold;
        }

        .sidebar-menu {
            padding: 5px;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 14px 13px;
            margin-bottom: 5px;
            border-radius: 8px;
            text-decoration: none;
            color: #c1cec5;
            font-size: 14px;
            font-weight: 600;
        }

        .sidebar-menu a i {
            font-size: 19px;
            width: 23px;
        }

        .sidebar-menu a:hover {
            background: #293c32;
            color: #ffffff;
        }

        .sidebar-menu a.active {
            background: #218c68;
            color: white;
        }

        /* MAIN CONTENT */

        .main-content {
            flex: 1;
            min-width: 0;
            padding: 32px;
        }

        .page-heading h2 {
            color: #1c3328;
            font-size: 28px;
        }

        .page-heading p {
            color: #829087;
            font-size: 14px;
        }

        .notification-btn {
            background: #218c68;
            color: white;
            border: none;
            border-radius: 7px;
            padding: 11px 18px;
            font-weight: bold;
        }

        .notification-btn:hover {
            background: #176c50;
            color: white;
        }

        /* STATISTICS CARDS */

        .dashboard-card {
            display: block;
            background: white;
            border-radius: 12px;
            padding: 23px;
            border: 1px solid #e3eae5;
            border-left: 5px solid #218c68;
            height: 100%;
            text-decoration: none;
            color: #26332d;
            box-shadow: 0 3px 12px rgba(27, 53, 39, 0.04);
        }

        .dashboard-card i {
            font-size: 27px;
            color: #218c68;
        }

        .dashboard-card h3 {
            margin-top: 17px;
            margin-bottom: 5px;
            font-size: 27px;
            font-weight: bold;
            color: #1c3328;
        }

        .dashboard-card p {
            color: #829087;
            font-size: 14px;
            margin-bottom: 0;
        }

        /* MANAGEMENT MODULES */

        .welcome-card {
            background: white;
            border: 1px solid #e3eae5;
            border-radius: 12px;
            padding: 27px;
            margin-top: 28px;
            box-shadow: 0 3px 12px rgba(27, 53, 39, 0.04);
        }

        .welcome-card h4 {
            color: #1c3328;
            font-size: 20px;
        }

        .module-btn {
            display: block;
            background: #f3f8f5;
            color: #246448;
            border: 1px solid #dce9e0;
            border-radius: 8px;
            padding: 16px 10px;
            text-decoration: none;
            text-align: center;
            font-size: 14px;
            font-weight: bold;
        }

        .module-btn i {
            margin-right: 6px;
            font-size: 17px;
        }

        .module-btn:hover {
            background: #218c68;
            color: white;
            border-color: #218c68;
        }

        .welcome-message {
            background: #e8f4ed;
            border-left: 5px solid #218c68;
        }

        .welcome-message p {
            color: #6c8074;
            font-size: 14px;
            line-height: 1.7;
        }

        /* RESPONSIVE */

        @media(max-width: 768px) {
            .admin-sidebar {
                width: 220px;
            }

            .main-content {
                padding: 20px 15px;
            }

            .sidebar-menu a {
                padding: 12px 9px;
                gap: 9px;
            }
        }

        @media(max-width: 500px) {
            .admin-layout {
                flex-direction: column;
            }

            .admin-sidebar {
                width: 100%;
                min-height: auto;
            }

            .sidebar-section {
                padding: 8px 12px;
            }

            .sidebar-menu {
                display: flex;
                flex-wrap: wrap;
                gap: 5px;
            }

            .sidebar-menu a {
                flex: 1 1 140px;
                margin-bottom: 0;
            }

            .main-content {
                width: 100%;
                padding: 18px 12px;
            }

            .page-heading h2 {
                font-size: 23px;
            }

            .welcome-card {
                padding: 20px 15px;
            }
        }
    </style>
</head>

<body>

<c:set var="currentPath" value="${pageContext.request.servletPath}" />

<div class="admin-layout">

    <!-- SIDEBAR -->
    <aside class="admin-sidebar">

        <div class="sidebar-profile">

            <div class="admin-avatar">A</div>

            <div>
                <h3>Admin</h3>
                <p>Good morning 🌞</p>
            </div>

        </div>

        <!-- ACADEMIC -->
        <div class="sidebar-section">

            <h4>ACADEMIC</h4>

            <div class="sidebar-menu">

                <a href="${pageContext.request.contextPath}/dashboard"
                   class="${currentPath eq '/dashboard' ? 'active' : ''}">
                    <i class="bi bi-grid"></i>
                    <span>Dashboard</span>
                </a>

                <a href="${pageContext.request.contextPath}/students"
                   class="${currentPath eq '/students' ? 'active' : ''}">
                    <i class="bi bi-mortarboard"></i>
                    <span>Students</span>
                </a>

                <a href="${pageContext.request.contextPath}/batches"
                   class="${currentPath eq '/batches' ? 'active' : ''}">
                    <i class="bi bi-layers"></i>
                    <span>Batches</span>
                </a>

                <a href="${pageContext.request.contextPath}/attendance"
                   class="${currentPath eq '/attendance' ? 'active' : ''}">
                    <i class="bi bi-clipboard-check"></i>
                    <span>Attendance</span>
                </a>

            </div>

        </div>

        <!-- FINANCE -->
        <div class="sidebar-section">

            <h4>FINANCE</h4>

            <div class="sidebar-menu">

                <a href="${pageContext.request.contextPath}/fees"
                   class="${currentPath eq '/fees' ? 'active' : ''}">
                    <i class="bi bi-currency-rupee"></i>
                    <span>Fees</span>
                </a>

                <a href="${pageContext.request.contextPath}/fee-plans"
                   class="${currentPath eq '/fee-plans' ? 'active' : ''}">
                    <i class="bi bi-wallet2"></i>
                    <span>Fee Plans</span>
                </a>

                <a href="${pageContext.request.contextPath}/payroll"
                   class="${currentPath eq '/payroll' ? 'active' : ''}">
                    <i class="bi bi-credit-card"></i>
                    <span>Payroll</span>
                </a>

                <a href="${pageContext.request.contextPath}/expenses"
                   class="${currentPath eq '/expenses' ? 'active' : ''}">
                    <i class="bi bi-graph-down"></i>
                    <span>Expenses</span>
                </a>

            </div>

        </div>

    </aside>

    <!-- MAIN CONTENT -->
    <main class="main-content">

        <!-- HEADER -->
        <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">

            <div class="page-heading">
                <h2 class="fw-bold">Admin Dashboard</h2>

                <p class="mb-0">
                    Welcome to ExamOra Management System
                </p>
            </div>

            <a href="${pageContext.request.contextPath}/notifications"
               class="btn notification-btn">
                <i class="bi bi-bell"></i>
                Notifications
            </a>

        </div>

        <!-- DASHBOARD CARDS -->
        <div class="row g-4">

            <div class="col-md-6 col-xl-3">
                <a href="${pageContext.request.contextPath}/students"
                   class="dashboard-card">

                    <i class="bi bi-people"></i>

                    <h3>
                        <c:out value="${totalStudents}" default="0"/>
                    </h3>

                    <p>Total Students</p>

                </a>
            </div>

            <div class="col-md-6 col-xl-3">
                <a href="${pageContext.request.contextPath}/batches"
                   class="dashboard-card">

                    <i class="bi bi-collection"></i>

                    <h3>
                        <c:out value="${totalBatches}" default="0"/>
                    </h3>

                    <p>Total Batches</p>

                </a>
            </div>

            <div class="col-md-6 col-xl-3">
                <a href="${pageContext.request.contextPath}/fees"
                   class="dashboard-card">

                    <i class="bi bi-currency-rupee"></i>

                    <h3>
                        ₹<c:out value="${totalFees}" default="0"/>
                    </h3>

                    <p>Total Fees Collected</p>

                </a>
            </div>

            <div class="col-md-6 col-xl-3">
                <a href="${pageContext.request.contextPath}/attendance"
                   class="dashboard-card">

                    <i class="bi bi-person-check"></i>

                    <h3>
                        <c:out value="${todayAttendance}" default="0"/>
                    </h3>

                    <p>Today's Attendance</p>

                </a>
            </div>

        </div>

        <!-- QUICK ACCESS -->
        <div class="welcome-card">

            <h4 class="fw-bold mb-4">
                Management Modules
            </h4>

            <div class="row g-3">

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/students"
                       class="module-btn">
                        <i class="bi bi-people"></i>
                        Manage Students
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/batches"
                       class="module-btn">
                        <i class="bi bi-layers"></i>
                        Manage Batches
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/attendance"
                       class="module-btn">
                        <i class="bi bi-calendar-check"></i>
                        Manage Attendance
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/fees"
                       class="module-btn">
                        <i class="bi bi-cash"></i>
                        Manage Fees
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/fee-plans"
                       class="module-btn">
                        <i class="bi bi-wallet"></i>
                        Fee Plans
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/payroll"
                       class="module-btn">
                        <i class="bi bi-credit-card"></i>
                        Payroll
                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/expenses"
                       class="module-btn">
                        <i class="bi bi-graph-down"></i>
                        Expenses
                    </a>
                </div>

            </div>

        </div>

        <!-- WELCOME -->
        <div class="welcome-card welcome-message">

            <h4 class="fw-bold">
                Welcome to ExamOra
            </h4>

            <p class="mb-0">
                Manage students, batches, attendance, fees, payroll
                and expenses from one place.
            </p>

        </div>

    </main>

</div>

</body>
</html>
