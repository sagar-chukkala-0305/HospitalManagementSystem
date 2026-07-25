<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Hospital Management System | Login</title>
    <!-- Bootstrap 5 CSS -->
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons -->
    <link href="css/bootstrap-icons.min.css" rel="stylesheet" />
    <!-- Google Font -->
    <link href="css/css2.css" rel="stylesheet" />
    <!-- Custom CSS -->
    <link href="css/index/index.css" rel="stylesheet" />
    <link href="css/toast.css" rel="stylesheet" />

    <!-- jQuery -->
    <script src="javascript/jquery.min.js"></script>
    <!-- Bootstrap JS Bundle -->
    <script src="javascript/bootstrap.bundle.min.js"></script>
    <!-- Custom JS -->
    <script src="javascript/index/index.js"></script>
    <script src="javascript/toast.js"></script>
</head>
<body>
    <!-- Top bar -->
    <header class="topbar">
        <div class="container-fluid px-4 d-flex align-items-center justify-content-between">
            <div class="brand d-flex align-items-center gap-2">
                <div class="brand-icon">
                    <i class="bi bi-suit-heart-fill"></i>
                </div>
                <div class="brand-text">
                    <span class="brand-title">HOSPITAL</span>
                    <span class="brand-sub">MANAGEMENT SYSTEM</span>
                </div>
            </div>
            <div class="support d-none d-md-flex align-items-center gap-2">
                <i class="bi bi-headset support-icon"></i>
                <div class="support-text">
                    <div class="fw-semibold">24/7 Support</div>
                    <div>+1 939 265 8728</div>
                </div>
            </div>
        </div>
    </header>

    <!-- Toast container -->
    <div class="toast-container-custom" id="toastContainer"></div>

    <!-- Main section -->
    <main class="hero">
        <div class="hero-bg"></div>
        <div class="hero-overlay"></div>

        <div class="container-fluid h-100">
            <div class="row h-100 align-items-center g-0">

                <!-- Left info panel -->
                <div class="col-lg-6 d-flex">
                    <div class="info-panel">
                        <h1 class="info-title">Hospital<br>
                            Management System</h1>
                        <div class="info-divider"></div>
                        <p class="info-tagline">
                            Better Care. Better Health.<br>
                            Better Life.
                        </p>

                        <ul class="feature-list list-unstyled">
                            <li>
                                <span class="feature-icon"><i class="bi bi-people-fill"></i></span>
                                <span>Patient Management</span>
                            </li>
                            <li>
                                <span class="feature-icon"><i class="bi bi-calendar-check-fill"></i></span>
                                <span>Appointment Scheduling</span>
                            </li>
                            <li>
                                <span class="feature-icon"><i class="bi bi-bar-chart-fill"></i></span>
                                <span>Reports &amp; Analytics</span>
                            </li>
                        </ul>
                    </div>
                </div>

                <!-- Right login card -->
                <div class="col-lg-6 d-flex justify-content-center justify-content-lg-end">
                    <div class="login-card">
                        <div class="text-center mb-3">
                            <div class="login-icon mx-auto">
                                <i class="bi bi-suit-heart-fill"></i>
                            </div>
                            <h2 class="login-title">Welcome Back!</h2>
                            <p class="login-subtitle">Please login to your account</p>
                        </div>

                        <form id="loginForm" novalidate>
                            <div class="mb-3 input-group-custom">
                                <span class="input-icon"><i class="bi bi-person-fill"></i></span>
                                <input type="text" class="form-control custom-input" id="username" placeholder="Username" required>
                            </div>

                            <div class="mb-2 input-group-custom">
                                <span class="input-icon"><i class="bi bi-lock-fill"></i></span>
                                <input type="password" class="form-control custom-input" id="password" placeholder="Password" required>
                                <span class="toggle-password" id="togglePassword"><i class="bi bi-eye-slash"></i></span>
                            </div>

                            <div class="d-flex justify-content-between align-items-center my-3">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="rememberMe">
                                    <label class="form-check-label small" for="rememberMe">Remember Me</label>
                                </div>
                                <a id="aForgotPassword" class="small forgot-link">Forgot Password?</a>
                            </div>

                            <button type="submit" class="btn btn-login w-100">
                                <i class="bi bi-box-arrow-in-right me-2"></i>Login
           
                            </button>
                        </form>

                        <div class="divider-or my-4">
                            <span>OR</span>
                        </div>

                        <%--<div class="row g-2 role-row">
                            <div class="col-4">
                                <button type="button" class="btn role-btn w-100" data-role="Admin">
                                    <i class="bi bi-shield-lock-fill role-icon text-primary"></i>
                                    <span>Admin<br>
                                        Login</span>
                                </button>
                            </div>
                            <div class="col-4">
                                <button type="button" class="btn role-btn w-100" data-role="Doctor">
                                    <i class="bi bi-person-badge-fill role-icon text-success"></i>
                                    <span>Doctor<br>
                                        Login</span>
                                </button>
                            </div>
                            <div class="col-4">
                                <button type="button" class="btn role-btn w-100" data-role="Patient">
                                    <i class="bi bi-person-fill role-icon text-warning"></i>
                                    <span>Patient<br>
                                        Login</span>
                                </button>
                            </div>
                        </div>--%>

                        <p class="text-center mt-4 mb-0 small register-text">
                            Don't have an account? <a id="aRegister" class="register-link">Register Here</a>
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="footer text-center">
        &copy; 2026 Hospital Management System. All rights reserved.
    </footer>

</body>
</html>
