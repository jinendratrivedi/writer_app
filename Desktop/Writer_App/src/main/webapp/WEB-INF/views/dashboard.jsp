
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: 'Inter', sans-serif;
    background: #f5f1e9;
    color: #292b2d;
}

a {
    text-decoration: none;
}

/* SIDEBAR */

.sidebar {
    width: 250px;
    height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
    background: #252729;
    color: white;
    overflow-y: auto;
    z-index: 1000;
}

.brand {
    padding: 25px 20px;
    display: flex;
    align-items: center;
    gap: 12px;
    border-bottom: 1px solid #414345;
}

.brand-icon {
    width: 43px;
    height: 43px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #f16b50;
    color: white;
    font-size: 23px;
}

.brand h6 {
    margin: 0;
    font-size: 19px;
    font-weight: 800;
}

.brand small {
    color: #aaa;
    font-size: 10px;
}

.profile {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 20px;
    border-bottom: 1px solid #414345;
}

.avatar {
    height: 42px;
    width: 42px;
    min-width: 42px;
    border-radius: 50%;
    background: #f16b50;
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 800;
}

.profile small {
    color: #bbb;
}

.menu-title {
    color: #999;
    font-size: 10px;
    letter-spacing: 2px;
    font-weight: 800;
    padding: 22px 20px 10px;
}

.menu {
    margin: 0 12px;
}

.menu a {
    color: #c5c5c5;
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 12px;
    margin-bottom: 5px;
    border-radius: 8px;
    font-size: 12px;
    font-weight: 600;
    transition: .2s;
}

.menu a:hover,
.menu a.active {
    color: white;
    background: #f16b50;
}

.menu i {
    font-size: 17px;
}

/* MAIN */

.main {
    margin-left: 250px;
    min-height: 100vh;
}

.topbar {
    height: 70px;
    background: white;
    border-bottom: 1px solid #e7e0d5;
    padding: 0 30px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    position: sticky;
    top: 0;
    z-index: 900;
}

.topbar h6 {
    font-weight: 800;
    margin: 0;
    color: #292b2d;
}

.topbar-right {
    display: flex;
    align-items: center;
    gap: 15px;
}

.notification {
    color: #777;
    font-size: 21px;
}

.content {
    padding: 30px;
    max-width: 1600px;
    margin: auto;
}

/* HEADING */

.admin-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 35px;
    gap: 15px;
}

.admin-heading h1 {
    font-size: 32px;
    font-weight: 800;
    color: #292b2d;
    margin-bottom: 8px;
}

.admin-heading p {
    font-size: 14px;
    color: #888;
    margin: 0;
}

.notification-btn {
    background: #f16b50;
    color: white;
    border: none;
    border-radius: 8px;
    padding: 12px 18px;
    font-size: 13px;
    font-weight: 600;
}

.notification-btn:hover {
    background: #d9533a;
    color: white;
}

/* OVERVIEW CARDS */

.overview-card {
    background: white;
    border: 1px solid #ebe5dc;
    border-radius: 12px;
    padding: 25px;
    min-height: 180px;
    display: block;
    color: #292b2d;
    box-shadow: 0 4px 12px rgba(0,0,0,.035);
    transition: .25s;
}

.overview-card:hover {
    transform: translateY(-4px);
    border-color: #f16b50;
    color: #292b2d;
}

.overview-card i {
    display: inline-flex;
    width: 48px;
    height: 48px;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    background: #fff0eb;
    color: #f16b50;
    font-size: 23px;
    margin-bottom: 18px;
}

.overview-card h2 {
    font-size: 29px;
    font-weight: 800;
    margin-bottom: 7px;
}

.overview-card p {
    color: #888;
    font-size: 13px;
    margin: 0;
}

/* MANAGEMENT */

.management-card {
    background: white;
    border: 1px solid #ebe5dc;
    border-radius: 12px;
    padding: 25px;
    margin-bottom: 30px;
    box-shadow: 0 4px 12px rgba(0,0,0,.035);
}

.management-card h4 {
    font-size: 19px;
    font-weight: 800;
    margin-bottom: 23px;
    color: #292b2d;
}

.module-btn {
    display: block;
    text-align: center;
    padding: 17px 10px;
    border: 1px solid #ddd4c8;
    border-radius: 8px;
    color: #444;
    font-size: 13px;
    font-weight: 600;
    transition: .2s;
}

.module-btn i {
    color: #f16b50;
}

.module-btn:hover {
    background: #f16b50;
    border-color: #f16b50;
    color: white;
}

.module-btn:hover i {
    color: white;
}

/* STATISTICS */

.stat-card {
    display: block;
    color: white;
    min-height: 155px;
    padding: 22px;
    border-radius: 12px;
    position: relative;
    overflow: hidden;
    transition: .25s;
}

.stat-card:hover {
    transform: translateY(-4px);
    color: white;
}

.stat-card p {
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 1px;
    margin: 0;
}

.stat-card h2 {
    font-size: 33px;
    font-weight: 800;
    margin: 18px 0 5px;
}

.stat-card small {
    font-size: 11px;
}

.stat-icon {
    position: absolute;
    top: 18px;
    right: 18px;
    height: 43px;
    width: 43px;
    border-radius: 10px;
    background: rgba(255,255,255,.2);
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 21px;
}

.purple {
    background: #e36b50;
}

.green {
    background: #279b83;
}

.blue {
    background: #497f9c;
}

.orange {
    background: #c58b38;
}

/* SECTION CARDS */

.section-card {
    background: white;
    border: 1px solid #ebe5dc;
    border-radius: 12px;
    padding: 23px;
    box-shadow: 0 4px 12px rgba(0,0,0,.035);
    margin-bottom: 22px;
}

.section-title {
    font-size: 15px;
    font-weight: 800;
    color: #292b2d;
    margin-bottom: 22px;
}

.chart-container {
    position: relative;
    width: 100%;
    height: 290px;
}

/* QUICK ACTIONS */

.quick-action {
    display: block;
    text-align: center;
    padding: 20px 10px;
    border: 1px solid #eee8df;
    border-radius: 10px;
    transition: .2s;
    height: 100%;
}

.quick-action:hover {
    background: #fff0eb;
    border-color: #f16b50;
    transform: translateY(-3px);
}

.quick-action i {
    display: block;
    font-size: 25px;
    margin-bottom: 10px;
    color: #f16b50;
}

.quick-action span {
    font-size: 11px;
    font-weight: 700;
    color: #444;
}

.qa1 { background: #fff5f0; }
.qa2 { background: #f4f0e8; }
.qa3 { background: #edf4f5; }
.qa4 { background: #edf5ef; }
.qa5 { background: #fff7e8; }
.qa6 { background: #f1f1f1; }

/* PERFORMER */

.performer {
    min-height: 290px;
    display: flex;
    justify-content: center;
    align-items: center;
    flex-direction: column;
    color: #999;
    text-align: center;
}

.performer i {
    font-size: 45px;
    margin-bottom: 15px;
    color: #d2c7b9;
}

.performer strong {
    font-size: 16px;
    color: #555;
}

.performer small {
    margin-top: 8px;
    font-size: 12px;
}

.leaderboard-btn {
    background: #292b2d;
    color: white;
    padding: 11px 20px;
    border-radius: 7px;
    margin-top: 22px;
    font-size: 12px;
    font-weight: 700;
}

.leaderboard-btn:hover {
    color: white;
    background: #f16b50;
}

/* SUMMARY */

.summary-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 14px;
    margin-bottom: 11px;
    border-radius: 8px;
    background: #f8f5ef;
}

.summary-item h3 {
    font-size: 23px;
    font-weight: 800;
    margin: 0;
}

.footer {
    text-align: center;
    color: #999;
    font-size: 11px;
    padding: 20px 0 5px;
}

/* RESPONSIVE */

@media(max-width:768px) {

    .sidebar {
        width: 65px;
    }

    .brand {
        padding: 15px 10px;
        justify-content: center;
    }

    .brand h6,
    .brand small,
    .profile div:not(.avatar),
    .menu-title,
    .menu a span {
        display: none;
    }

    .profile {
        justify-content: center;
        padding: 14px 5px;
    }

    .menu {
        margin: 5px;
        padding: 3px;
    }

    .menu a {
        justify-content: center;
        padding: 13px 5px;
    }

    .main {
        margin-left: 65px;
    }

    .topbar {
        padding: 10px 13px;
        height: 65px;
    }

    .content {
        padding: 16px 12px;
    }

    .admin-heading {
        align-items: flex-start;
        flex-direction: column;
        margin-bottom: 25px;
    }

    .admin-heading h1 {
        font-size: 25px;
    }

    .overview-card {
        min-height: 155px;
        padding: 18px;
    }

    .overview-card h2 {
        font-size: 25px;
    }

    .management-card {
        padding: 18px;
    }

    .module-btn {
        font-size: 12px;
        padding: 14px 7px;
    }

    .stat-card {
        min-height: 140px;
        padding: 16px;
    }

    .stat-card h2 {
        font-size: 27px;
    }

    .section-card {
        padding: 16px;
    }

    .chart-container {
        height: 250px;
    }
}

</style>
</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

    <div class="brand">
        <div class="brand-icon">
            <i class="bi bi-mortarboard-fill"></i>
        </div>
        <div>
            <h6>ExamOra</h6>
            <small>The Future of Examinations</small>
        </div>
    </div>

    <div class="profile">
        <div class="avatar user-avatar">A</div>
        <div>
            <strong class="username-display" style="font-size:13px;">
                ${empty sessionScope.username ? 'Admin' : sessionScope.username}
            </strong>
            <br>
            <small class="greeting-text">Welcome</small>
        </div>
    </div>

    <div class="menu-title">ACADEMIC</div>

    <div class="menu">
        <a href="${pageContext.request.contextPath}/dashboard" class="active">
            <i class="bi bi-grid"></i><span>Dashboard</span>
        </a>

        <a href="${pageContext.request.contextPath}/students">
            <i class="bi bi-mortarboard"></i><span>Students</span>
        </a>

        <a href="${pageContext.request.contextPath}/batches">
            <i class="bi bi-collection"></i><span>Batches</span>
        </a>

        <a href="${pageContext.request.contextPath}/attendance">
            <i class="bi bi-calendar-check"></i><span>Attendance</span>
        </a>
    </div>

    <div class="menu-title">FINANCE</div>

    <div class="menu">
        <a href="${pageContext.request.contextPath}/fees">
            <i class="bi bi-currency-rupee"></i><span>Fees</span>
        </a>

        <a href="${pageContext.request.contextPath}/fee-plans">
            <i class="bi bi-wallet2"></i><span>Fee Plans</span>
        </a>

        <a href="${pageContext.request.contextPath}/payroll">
            <i class="bi bi-credit-card"></i><span>Payroll</span>
        </a>

        <a href="${pageContext.request.contextPath}/expenses">
            <i class="bi bi-graph-down"></i><span>Expenses</span>
        </a>
    </div>

    <div class="menu-title">MANAGEMENT</div>

    <div class="menu">
        <a href="${pageContext.request.contextPath}/exams">
            <i class="bi bi-file-earmark-text"></i><span>All Exams</span>
        </a>

        <a href="${pageContext.request.contextPath}/exams/drafts">
            <i class="bi bi-file-earmark"></i><span>Draft Exams</span>
        </a>

        <a href="${pageContext.request.contextPath}/questionbank">
            <i class="bi bi-book"></i><span>Question Bank</span>
        </a>

        <a href="${pageContext.request.contextPath}/analytics">
            <i class="bi bi-bar-chart"></i><span>Reports</span>
        </a>
    </div>

</div>

<!-- MAIN -->

<div class="main">

    <!-- TOPBAR -->

    <div class="topbar">

        <h6>
            <i class="bi bi-grid-1x2-fill me-2" style="color:#f16b50;"></i>
            ExamOra Admin Panel
        </h6>

        <div class="topbar-right">
            <i class="bi bi-bell notification"></i>

            <div class="avatar user-avatar">A</div>

            <div class="d-none d-sm-block">
                <strong class="username-display" style="font-size:12px;">
                    ${empty sessionScope.username ? 'Admin' : sessionScope.username}
                </strong>
                <br>
                <small class="text-secondary">Administrator</small>
            </div>
        </div>

    </div>

    <!-- CONTENT -->

    <div class="content">

        <!-- ADMIN HEADING -->

        <div class="admin-heading">
            <div>
                <h1>Admin Dashboard</h1>
                <p>Welcome to ExamOra Management System</p>
            </div>

            <a href="${pageContext.request.contextPath}/notifications"
               class="notification-btn">
                <i class="bi bi-bell me-1"></i>
                Notifications
            </a>
        </div>

        <!-- OVERVIEW CARDS -->

        <div class="row g-4 mb-4">

            <div class="col-xl-3 col-md-6 col-sm-6">
                <a href="${pageContext.request.contextPath}/students"
                   class="overview-card">
                    <i class="bi bi-people"></i>
                    <h2><c:out value="${totalStudents}" default="0"/></h2>
                    <p>Total Students</p>
                </a>
            </div>

            <div class="col-xl-3 col-md-6 col-sm-6">
                <a href="${pageContext.request.contextPath}/batches"
                   class="overview-card">
                    <i class="bi bi-collection"></i>
                    <h2><c:out value="${totalBatches}" default="0"/></h2>
                    <p>Total Batches</p>
                </a>
            </div>

            <div class="col-xl-3 col-md-6 col-sm-6">
                <a href="${pageContext.request.contextPath}/fees"
                   class="overview-card">
                    <i class="bi bi-currency-rupee"></i>
                    <h2>₹<c:out value="${totalFeesCollected}" default="0"/></h2>
                    <p>Total Fees Collected</p>
                </a>
            </div>

            <div class="col-xl-3 col-md-6 col-sm-6">
                <a href="${pageContext.request.contextPath}/attendance"
                   class="overview-card">
                    <i class="bi bi-person-check"></i>
                    <h2><c:out value="${todaysAttendance}" default="0"/></h2>
                    <p>Today's Attendance</p>
                </a>
            </div>

        </div>

        <!-- MANAGEMENT MODULES -->

        <div class="management-card">

            <h4>Management Modules</h4>

            <div class="row g-3">

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/students"
                       class="module-btn">
                        <i class="bi bi-people me-1"></i>
                        Manage Students
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/batches"
                       class="module-btn">
                        <i class="bi bi-layers me-1"></i>
                        Manage Batches
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/attendance"
                       class="module-btn">
                        <i class="bi bi-calendar-check me-1"></i>
                        Manage Attendance
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/fees"
                       class="module-btn">
                        <i class="bi bi-cash-stack me-1"></i>
                        Manage Fees
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/fee-plans"
                       class="module-btn">
                        <i class="bi bi-wallet me-1"></i>
                        Fee Plans
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/payroll"
                       class="module-btn">
                        <i class="bi bi-credit-card me-1"></i>
                        Payroll
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="${pageContext.request.contextPath}/expenses"
                       class="module-btn">
                        <i class="bi bi-graph-down me-1"></i>
                        Expenses
                    </a>
                </div>

            </div>
        </div>

        <!-- EXAM STATISTICS -->

        <div class="row g-4 mb-4">

            <div class="col-xl-3 col-md-6 col-sm-6">
                <a href="${pageContext.request.contextPath}/exams"
                   class="stat-card purple">
                    <p>TOTAL EXAMS</p>
                    <h2><c:out value="${totalExams}" default="0"/></h2>
                    <small>All examinations</small>
                    <i class="bi bi-file-earmark-text stat-icon"></i>
                </a>
            </div>

            <div class="col-xl-3 col-md-6 col-sm-6">
                <a href="${pageContext.request.contextPath}/exams/live"
                   class="stat-card green">
                    <p>LIVE NOW</p>
                    <h2><c:out value="${liveExams}" default="0"/></h2>
                    <small>Currently active</small>
                    <i class="bi bi-play-circle stat-icon"></i>
                </a>
            </div>

            <div class="col-xl-3 col-md-6 col-sm-6">
                <a href="${pageContext.request.contextPath}/exams/scheduled"
                   class="stat-card blue">
                    <p>SCHEDULED EXAMS</p>
                    <h2><c:out value="${scheduledCount}" default="0"/></h2>
                    <small>Upcoming examinations</small>
                    <i class="bi bi-calendar-event stat-icon"></i>
                </a>
            </div>

            <div class="col-xl-3 col-md-6 col-sm-6">
                <a href="${pageContext.request.contextPath}/exams/drafts"
                   class="stat-card orange">
                    <p>DRAFT EXAMS</p>
                    <h2><c:out value="${draftCount}" default="0"/></h2>
                    <small>Unpublished examinations</small>
                    <i class="bi bi-file-earmark-text stat-icon"></i>
                </a>
            </div>

        </div>

        <!-- PIE AND BAR CHARTS -->

        <div class="row g-4 mb-4">

            <div class="col-lg-5">
                <div class="section-card h-100">

                    <div class="section-title">
                        <i class="bi bi-pie-chart-fill me-2" style="color:#f16b50;"></i>
                        Exam Status Pie Chart
                    </div>

                    <div class="chart-container">
                        <canvas id="examPieChart"></canvas>
                    </div>

                </div>
            </div>

            <div class="col-lg-7">
                <div class="section-card h-100">

                    <div class="section-title">
                        <i class="bi bi-bar-chart-fill me-2" style="color:#279b83;"></i>
                        Exam Status Bar Chart
                    </div>

                    <div class="chart-container">
                        <canvas id="examBarChart"></canvas>
                    </div>

                </div>
            </div>

        </div>

        <!-- QUICK ACTIONS -->

        <div class="section-card">

            <div class="section-title">
                <i class="bi bi-lightning-charge-fill me-2" style="color:#c58b38;"></i>
                Quick Actions
            </div>

            <div class="row g-3">

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/exam/new"
                       class="quick-action qa1">
                        <i class="bi bi-plus-circle"></i>
                        <span>New Exam</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/questionbank"
                       class="quick-action qa2">
                        <i class="bi bi-book"></i>
                        <span>Question Bank</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/exams"
                       class="quick-action qa3">
                        <i class="bi bi-clipboard2-data"></i>
                        <span>All Exams</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/analytics"
                       class="quick-action qa4">
                        <i class="bi bi-bar-chart-line"></i>
                        <span>Analytics</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/leaderboard"
                       class="quick-action qa5">
                        <i class="bi bi-trophy"></i>
                        <span>Leaderboard</span>
                    </a>
                </div>

                <div class="col-xl-2 col-md-4 col-6">
                    <a href="${pageContext.request.contextPath}/offline-marks"
                       class="quick-action qa6">
                        <i class="bi bi-pencil-square"></i>
                        <span>Offline Marks</span>
                    </a>
                </div>

            </div>
        </div>

        <!-- PERFORMANCE AND SUMMARY -->

        <div class="row g-4">

            <div class="col-lg-6">
                <div class="section-card h-100">

                    <div class="section-title">
                        <i class="bi bi-award-fill me-2" style="color:#c58b38;"></i>
                        Top Performers
                    </div>

                    <div class="performer">
                        <i class="bi bi-people"></i>
                        <strong>No Data Available</strong>
                        <small>Student performance will appear here.</small>

                        <a href="${pageContext.request.contextPath}/leaderboard"
                           class="leaderboard-btn">
                            <i class="bi bi-trophy me-1"></i>
                            View Leaderboard
                        </a>
                    </div>

                </div>
            </div>

            <div class="col-lg-6">
                <div class="section-card h-100">

                    <div class="d-flex justify-content-between align-items-center mb-4">

                        <div class="section-title mb-0">
                            <i class="bi bi-speedometer2 me-2" style="color:#f16b50;"></i>
                            Exam Management Summary
                        </div>

                        <span class="badge rounded-pill"
                              style="background:#fff0eb;color:#f16b50;">
                            Overview
                        </span>

                    </div>

                    <div class="summary-item">
                        <div>
                            <strong>Total Examinations</strong><br>
                            <small class="text-secondary">All created exams</small>
                        </div>

                        <h3 style="color:#f16b50;">
                            <c:out value="${totalExams}" default="0"/>
                        </h3>
                    </div>

                    <div class="summary-item">
                        <div>
                            <strong>Scheduled Exams</strong><br>
                            <small class="text-secondary">Upcoming examinations</small>
                        </div>

                        <h3 style="color:#497f9c;">
                            <c:out value="${scheduledCount}" default="0"/>
                        </h3>
                    </div>

                    <div class="summary-item">
                        <div>
                            <strong>Draft Exams</strong><br>
                            <small class="text-secondary">Unpublished examinations</small>
                        </div>

                        <h3 style="color:#c58b38;">
                            <c:out value="${draftCount}" default="0"/>
                        </h3>
                    </div>

                    <div class="summary-item">
                        <div>
                            <strong>Completed Exams</strong><br>
                            <small class="text-secondary">Finished examinations</small>
                        </div>

                        <h3 style="color:#279b83;">
                            <c:out value="${completedCount}" default="0"/>
                        </h3>
                    </div>

                    <a href="${pageContext.request.contextPath}/exams"
                       class="btn w-100 py-2 text-white"
                       style="background:#f16b50;">
                        <i class="bi bi-arrow-right-circle me-2"></i>
                        Manage All Examinations
                    </a>

                </div>
            </div>

        </div>

        <div class="footer">
            © 2026 ExamOra. All Rights Reserved. | Admin Dashboard
        </div>

    </div>
</div>

<!-- JAVASCRIPT -->

<script>

const scheduled = Number('${scheduledCount}') || 0;
const draft = Number('${draftCount}') || 0;
const completed = Number('${completedCount}') || 0;

const labels = ['Scheduled', 'Draft', 'Completed'];
const values = [scheduled, draft, completed];

const colors = ['#497f9c', '#c58b38', '#279b83'];

// PIE CHART

new Chart(document.getElementById('examPieChart'), {
    type: 'pie',
    data: {
        labels: labels,
        datasets: [{
            data: values,
            backgroundColor: colors,
            borderColor: '#ffffff',
            borderWidth: 3,
            hoverOffset: 10
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
            legend: {
                position: 'bottom'
            },
            tooltip: {
                callbacks: {
                    label: function(context) {
                        return context.label + ': ' + context.raw + ' exams';
                    }
                }
            }
        }
    }
});

// BAR CHART

new Chart(document.getElementById('examBarChart'), {
    type: 'bar',
    data: {
        labels: labels,
        datasets: [{
            label: 'Number of Exams',
            data: values,
            backgroundColor: colors,
            borderRadius: 8,
            maxBarThickness: 65
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        scales: {
            y: {
                beginAtZero: true,
                ticks: {
                    precision: 0
                }
            }
        },
        plugins: {
            legend: {
                display: false
            }
        }
    }
});

// USER PROFILE AND GREETING

function updateUserProfile() {

    const usernameElement = document.querySelector('.username-display');

    let username = usernameElement
        ? usernameElement.textContent.trim()
        : 'Admin';

    if (!username) {
        username = 'Admin';
    }

    const firstLetter = username.charAt(0).toUpperCase();

    document.querySelectorAll('.user-avatar').forEach(function(avatar) {
        avatar.textContent = firstLetter;
    });

    const hour = new Date().getHours();
    let greeting;

    if (hour >= 5 && hour < 12) {
        greeting = 'Good morning ☀️';
    } else if (hour >= 12 && hour < 17) {
        greeting = 'Good afternoon 🌤️';
    } else if (hour >= 17 && hour < 21) {
        greeting = 'Good evening 🌆';
    } else {
        greeting = 'Good night 🌙';
    }

    document.querySelectorAll('.greeting-text').forEach(function(element) {
        element.textContent = greeting;
    });
}

updateUserProfile();

</script>

</body>
</html>
