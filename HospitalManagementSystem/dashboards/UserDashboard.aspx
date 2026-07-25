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
    <link href="../css/dashboards/UserDashboard.css" rel="stylesheet" />
    <link href="../css/toast.css" rel="stylesheet" />

    <!-- jQuery -->
    <script src="../javascript/jquery.min.js"></script>
    <!-- Bootstrap JS Bundle -->
    <script src="../javascript/bootstrap.bundle.min.js"></script>
    <script src="../javascript/main.min.js"></script>
    <!-- Custom JS -->
    <script src="../javascript/dashboards/UserDashboard.js"></script>
    <script src="../javascript/toast.js"></script>
</head>
<body data-theme="user">
    <div class="content">
        <h1 class="page-title">Dashboard</h1>
        <p class="breadcrumb-custom">Home / <span>Dashboard</span></p>

        <!-- Stat cards -->
        <div class="row g-3 mb-3">
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">My Appointments</div>
                        <div class="stat-value">3</div>
                        <div class="stat-sub neutral">Upcoming</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-calendar-check"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">My Reports</div>
                        <div class="stat-value">2</div>
                        <div class="stat-sub neutral">Reports</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-file-earmark-text"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Notifications</div>
                        <div class="stat-value">5</div>
                        <div class="stat-sub neutral">Unread</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-bell-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Messages</div>
                        <div class="stat-value">3</div>
                        <div class="stat-sub neutral">Unread</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-envelope-fill"></i></div>
                </div>
            </div>
        </div>

        <!-- Upcoming appointment + health tips -->
        <div class="row g-3 mb-3">
            <div class="col-lg-6">
                <div class="card-custom h-100">
                    <div class="card-title-custom">Upcoming Appointment</div>
                    <div class="d-flex align-items-center gap-3">
                        <div class="appt-date-box"><span class="day">25</span><span class="month">MAY</span></div>
                        <div class="flex-grow-1">
                            <div class="fw-semibold">General Physician</div>
                            <div class="text-muted small">Dr. Smith &bull; 10:30 AM</div>
                        </div>
                        <button class="btn btn-theme js-view-details">View Details</button>
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="card-custom h-100">
                    <div class="card-title-custom">Health Tips</div>
                    <div class="d-flex align-items-center gap-3">
                        <div class="tip-illustration"><i class="bi bi-cup-straw"></i></div>
                        <div>Drink plenty of water and stay hydrated.</div>
                    </div>
                    <div class="tip-dots"><span class="active"></span><span></span><span></span></div>
                </div>
            </div>
        </div>

        <!-- Recent appointments + calendar -->
        <div class="row g-3">
            <div class="col-lg-8">
                <div class="card-custom h-100">
                    <div class="card-title-custom">Recent Appointments</div>
                    <div class="table-responsive">
                        <table class="table table-custom">
                            <thead>
                                <tr>
                                    <th>Date</th>
                                    <th>Doctor</th>
                                    <th>Department</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>25 May 2024</td>
                                    <td>Dr. Smith</td>
                                    <td>General Medicine</td>
                                    <td><span class="badge-status badge-upcoming">Upcoming</span></td>
                                </tr>
                                <tr>
                                    <td>18 May 2024</td>
                                    <td>Dr. Adams</td>
                                    <td>Cardiology</td>
                                    <td><span class="badge-status badge-completed">Completed</span></td>
                                </tr>
                                <tr>
                                    <td>10 May 2024</td>
                                    <td>Dr. Brown</td>
                                    <td>Dermatology</td>
                                    <td><span class="badge-status badge-completed">Completed</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="calendar-card">
                    <div id="calendarWidget"></div>
                </div>
                <%--<div class="card-custom h-100" id="calendarWidget"></div>--%>
            </div>
        </div>
    </div>
</body>
</html>
