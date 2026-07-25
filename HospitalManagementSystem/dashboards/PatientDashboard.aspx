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
    <link href="../css/dashboards/PatientDashboard.css" rel="stylesheet" />
    <link href="../css/toast.css" rel="stylesheet" />

    <!-- jQuery -->
    <script src="../javascript/jquery.min.js"></script>
    <!-- Bootstrap JS Bundle -->
    <script src="../javascript/bootstrap.bundle.min.js"></script>
    <script src="../javascript/main.min.js"></script>
    <!-- Custom JS -->
    <script src="../javascript/dashboards/PatientDashboard.js"></script>
    <script src="../javascript/toast.js"></script>
</head>
<body data-theme="patient">
    <div class="content">
        <h1 class="page-title">Dashboard</h1>
        <p class="breadcrumb-custom">Home / <span>Dashboard</span></p>

        <!-- Stat cards -->
        <div class="row g-3 mb-3">
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Upcoming Appointments</div>
                        <div class="stat-value">2</div>
                        <div class="stat-sub neutral">Next: 25 May 2024</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-calendar-check-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">My Reports</div>
                        <div class="stat-value">3</div>
                        <div class="stat-sub neutral">View Reports</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-file-earmark-text-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Prescriptions</div>
                        <div class="stat-value">4</div>
                        <div class="stat-sub neutral">View Prescriptions</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-file-medical-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Medical History</div>
                        <div class="stat-value">5</div>
                        <div class="stat-sub neutral">Records</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-heart-pulse-fill"></i></div>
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
                            <div class="fw-semibold">Cardiologist</div>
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
                        <div class="tip-illustration"><i class="bi bi-person-walking"></i></div>
                        <div>Eat healthy food and exercise regularly.</div>
                    </div>
                    <div class="tip-dots"><span class="active"></span><span></span><span></span></div>
                </div>
            </div>
        </div>

        <!-- Recent reports + calendar -->
        <div class="row g-3">
            <div class="col-lg-8">
                <div class="card-custom h-100">
                    <div class="card-title-custom">Recent Reports</div>
                    <div class="table-responsive">
                        <table class="table table-custom">
                            <thead>
                                <tr>
                                    <th>Report Name</th>
                                    <th>Date</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Blood Test</td>
                                    <td>20 May 2024</td>
                                    <td><span class="badge-status badge-normal">Normal</span></td>
                                </tr>
                                <tr>
                                    <td>X-Ray Chest</td>
                                    <td>18 May 2024</td>
                                    <td><span class="badge-status badge-normal">Normal</span></td>
                                </tr>
                                <tr>
                                    <td>ECG</td>
                                    <td>15 May 2024</td>
                                    <td><span class="badge-status badge-normal">Normal</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="card-custom h-100" id="calendarWidget"></div>
            </div>
        </div>
    </div>
</body>
</html>
