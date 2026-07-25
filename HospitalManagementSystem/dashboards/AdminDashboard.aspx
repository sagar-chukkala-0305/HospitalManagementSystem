<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Hospital Management System | Dashboards</title>
    <!-- Bootstrap 5 CSS -->
    <link href="../css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons -->
    <link href="../css/bootstrap-icons.min.css" rel="stylesheet" />
    <!-- Google Font -->
    <link href="../css/css2.css" rel="stylesheet" />
    <link href="../css/main.min.css" rel="stylesheet" />
    <!-- Custom CSS -->
    <link href="../css/dashboards/AdminDashboard.css" rel="stylesheet" />
    <link href="../css/toast.css" rel="stylesheet" />

    <!-- jQuery -->
    <script src="../javascript/jquery.min.js"></script>
    <!-- Bootstrap JS Bundle -->
    <script src="../javascript/bootstrap.bundle.min.js"></script>
    <script src="../javascript/main.min.js"></script>
    <!-- Custom JS -->
    <script src="../javascript/dashboards/AdminDashboard.js"></script>
    <script src="../javascript/toast.js"></script>
</head>
<body data-theme="admin">
    <div class="content">
        <h1 class="page-title">Dashboard</h1>
        <p class="breadcrumb-custom">Home / <span>Dashboard</span></p>

        <!-- Stat cards -->
        <div class="row g-3 mb-3">
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Total Patients</div>
                        <div class="stat-value">1,250</div>
                        <div class="stat-sub">+12% this month</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-people-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Total Doctors</div>
                        <div class="stat-value">48</div>
                        <div class="stat-sub">+8% this month</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-person-badge-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Total Appointments</div>
                        <div class="stat-value">2,356</div>
                        <div class="stat-sub">+15% this month</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-calendar-check-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Total Departments</div>
                        <div class="stat-value">24</div>
                        <div class="stat-sub">+6% this month</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-building-fill"></i></div>
                </div>
            </div>
        </div>

        <!-- Chart + recent patients -->
        <div class="row g-3 mb-3">
            <div class="col-lg-7">
                <div class="card-custom h-100">
                    <div class="card-title-custom">Appointments Overview</div>
                    <canvas id="appointmentsChart" height="140"></canvas>
                </div>
            </div>
            <div class="col-lg-5">
                <div class="card-custom h-100">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <div class="card-title-custom mb-0">Recent Patients</div>
                        <a href="#" class="view-all-link js-view-all">View All</a>
                    </div>
                    <div class="d-flex flex-column gap-3">
                        <div class="person-cell justify-content-between w-100">
                            <div class="d-flex align-items-center gap-2">
                                <img src="https://ui-avatars.com/api/?name=Michael+Brown&background=e8f8f0&color=1e8f5c" alt="">
                                <div>
                                    <div class="person-name">Michael Brown</div>
                                    <div class="person-sub">michael@example.com</div>
                                </div>
                            </div>
                            <div class="person-sub">25 May 2024</div>
                        </div>
                        <div class="person-cell justify-content-between w-100">
                            <div class="d-flex align-items-center gap-2">
                                <img src="https://ui-avatars.com/api/?name=Sarah+Johnson&background=e8f8f0&color=1e8f5c" alt="">
                                <div>
                                    <div class="person-name">Sarah Johnson</div>
                                    <div class="person-sub">sarah@example.com</div>
                                </div>
                            </div>
                            <div class="person-sub">24 May 2024</div>
                        </div>
                        <div class="person-cell justify-content-between w-100">
                            <div class="d-flex align-items-center gap-2">
                                <img src="https://ui-avatars.com/api/?name=David+Wilson&background=e8f8f0&color=1e8f5c" alt="">
                                <div>
                                    <div class="person-name">David Wilson</div>
                                    <div class="person-sub">david@example.com</div>
                                </div>
                            </div>
                            <div class="person-sub">23 May 2024</div>
                        </div>
                        <div class="person-cell justify-content-between w-100">
                            <div class="d-flex align-items-center gap-2">
                                <img src="https://ui-avatars.com/api/?name=Emily+Davis&background=e8f8f0&color=1e8f5c" alt="">
                                <div>
                                    <div class="person-name">Emily Davis</div>
                                    <div class="person-sub">emily@example.com</div>
                                </div>
                            </div>
                            <div class="person-sub">22 May 2024</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>


        <!-- System summary -->
        <div class="row g-3">
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Active Users</div>
                        <div class="stat-value">320</div>
                        <div class="stat-sub neutral">Online</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-person-check-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Pending Appointments</div>
                        <div class="stat-value">45</div>
                        <div class="stat-sub neutral">Pending</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-hourglass-split"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Today's Appointments</div>
                        <div class="stat-value">85</div>
                        <div class="stat-sub neutral">Today</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-calendar-day-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Revenue (This Month)</div>
                        <div class="stat-value">$25,680</div>
                        <div class="stat-sub">+10%</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-graph-up-arrow"></i></div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
