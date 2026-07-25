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
    <link href="../css/dashboards/DoctorDashboard.css" rel="stylesheet" />
    <link href="../css/toast.css" rel="stylesheet" />

    <!-- jQuery -->
    <script src="../javascript/jquery.min.js"></script>
    <!-- Bootstrap JS Bundle -->
    <script src="../javascript/bootstrap.bundle.min.js"></script>
    <script src="../javascript/main.min.js"></script>
    <!-- Custom JS -->
    <script src="../javascript/dashboards/DoctorDashboard.js"></script>
    <script src="../javascript/toast.js"></script>
</head>
<body data-theme="doctor">
    <div class="content">
        <h1 class="page-title">Dashboard</h1>
        <p class="breadcrumb-custom">Home / <span>Dashboard</span></p>

        <!-- Stat cards -->
        <div class="row g-3 mb-3">
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Today's Appointments</div>
                        <div class="stat-value">12</div>
                        <div class="stat-sub">+3 from yesterday</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-calendar-check-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Total Patients</div>
                        <div class="stat-value">320</div>
                        <div class="stat-sub">+15 this month</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-people-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Prescriptions</div>
                        <div class="stat-value">85</div>
                        <div class="stat-sub">+10 this month</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-file-medical-fill"></i></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="card-custom stat-card">
                    <div>
                        <div class="stat-label">Reports</div>
                        <div class="stat-value">45</div>
                        <div class="stat-sub">+5 this month</div>
                    </div>
                    <div class="stat-icon"><i class="bi bi-file-earmark-bar-graph-fill"></i></div>
                </div>
            </div>
        </div>

        <!-- Today's appointments + patient overview -->
        <div class="row g-3 mb-3">
            <div class="col-lg-7">
                <div class="card-custom h-100">
                    <div class="card-title-custom">Today's Appointments</div>
                    <div class="table-responsive">
                        <table class="table table-custom">
                            <thead>
                                <tr>
                                    <th>Time</th>
                                    <th>Patient</th>
                                    <th>Reason</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>09:00 AM</td>
                                    <td>John Doe</td>
                                    <td>General Checkup</td>
                                    <td><span class="badge-status badge-confirmed">Confirmed</span></td>
                                </tr>
                                <tr>
                                    <td>10:00 AM</td>
                                    <td>Sarah Johnson</td>
                                    <td>Heart Problem</td>
                                    <td><span class="badge-status badge-confirmed">Confirmed</span></td>
                                </tr>
                                <tr>
                                    <td>11:00 AM</td>
                                    <td>Michael Brown</td>
                                    <td>Regular Checkup</td>
                                    <td><span class="badge-status badge-pending">Pending</span></td>
                                </tr>
                                <tr>
                                    <td>12:00 PM</td>
                                    <td>Emily Davis</td>
                                    <td>Follow Up</td>
                                    <td><span class="badge-status badge-confirmed">Confirmed</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <div class="col-lg-5">
                <div class="card-custom h-100">
                    <div class="card-title-custom">Patient Overview</div>
                    <div class="d-flex align-items-center gap-4">
                        <canvas id="patientDonut" width="140" height="140"></canvas>
                        <div>
                            <div class="legend-item"><span class="legend-dot" style="background: #6f42c1;"></span>New Patients</div>
                            <div class="legend-item"><span class="legend-dot" style="background: #c9b8e8;"></span>Returning Patients</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Recent patients + doctor schedule -->
        <div class="row g-3">
            <div class="col-lg-7">
                <div class="card-custom h-100">
                    <div class="card-title-custom">Recent Patients</div>
                    <div class="table-responsive">
                        <table class="table table-custom">
                            <thead>
                                <tr>
                                    <th>Patient Name</th>
                                    <th>Age</th>
                                    <th>Problem</th>
                                    <th>Last Visit</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>John Doe</td>
                                    <td>35</td>
                                    <td>Chest Pain</td>
                                    <td>25 May 2024</td>
                                </tr>
                                <tr>
                                    <td>Sarah Johnson</td>
                                    <td>29</td>
                                    <td>High BP</td>
                                    <td>24 May 2024</td>
                                </tr>
                                <tr>
                                    <td>Michael Brown</td>
                                    <td>42</td>
                                    <td>Arrhythmia</td>
                                    <td>23 May 2024</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <div class="col-lg-5">
                <div class="card-custom h-100">
                    <div class="card-title-custom text-center">Doctor Schedule</div>
                    <div class="text-center text-muted small mb-2">25 May 2024</div>
                    <div class="schedule-item">
                        <span class="schedule-dot"></span>
                        <div>
                            <div class="schedule-time">09:00 AM - 01:00 PM</div>
                            <div class="schedule-label">OPD</div>
                        </div>
                    </div>
                    <div class="schedule-item">
                        <span class="schedule-dot"></span>
                        <div>
                            <div class="schedule-time">02:00 PM - 05:00 PM</div>
                            <div class="schedule-label">Rounds</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
