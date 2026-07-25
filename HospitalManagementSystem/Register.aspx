<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Hospital Management System | Register</title>
    <!-- Bootstrap 5 CSS -->
    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons -->
    <link href="css/bootstrap-icons.min.css" rel="stylesheet" />
    <!-- Google Font -->
    <link href="css/css2.css" rel="stylesheet" />
    <!-- Custom CSS -->
    <link href="css/index/RegisterAndForgot.css" rel="stylesheet" />
    <link href="css/toast.css" rel="stylesheet" />

    <!-- jQuery -->
    <script src="javascript/jquery.min.js"></script>
    <!-- Bootstrap JS Bundle -->
    <script src="javascript/bootstrap.bundle.min.js"></script>
    <!-- Custom JS -->
    <script src="javascript/index/Register.js"></script>
    <script src="javascript/toast.js"></script>
</head>
<body>
    <!-- Top bar -->
    <header class="topbar">
        <div class="container-fluid px-4 d-flex align-items-center justify-content-between">
            <div class="brand d-flex align-items-center gap-2">
                <div class="brand-icon"><i class="bi bi-suit-heart-fill"></i></div>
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
                <div class="col-lg-5 d-flex">
                    <div class="info-panel">
                        <h1 class="info-title">Join Our<br>
                            Hospital Network</h1>
                        <div class="info-divider"></div>
                        <p class="info-tagline">
                            Create your account to access<br>
                            care whenever you need it.
                        </p>

                        <ul class="feature-list list-unstyled">
                            <li>
                                <span class="feature-icon"><i class="bi bi-calendar2-check-fill"></i></span>
                                <span>Book Appointments Online</span>
                            </li>
                            <li>
                                <span class="feature-icon"><i class="bi bi-file-earmark-medical-fill"></i></span>
                                <span>Access Reports &amp; Prescriptions</span>
                            </li>
                            <li>
                                <span class="feature-icon"><i class="bi bi-shield-check"></i></span>
                                <span>Secure &amp; Confidential Records</span>
                            </li>
                        </ul>
                    </div>
                </div>

                <!-- Right register card -->
                <div class="col-lg-7 d-flex justify-content-center justify-content-lg-end">
                    <div class="login-card register-card">
                        <div class="text-center mb-3">
                            <div class="login-icon mx-auto"><i class="bi bi-person-plus-fill"></i></div>
                            <h2 class="login-title">Create Account</h2>
                            <p class="login-subtitle">Fill in your details to get started</p>
                        </div>

                        <form id="registerForm" novalidate>

                            <div class="row g-3">
                                <!-- Full Name -->
                                <div class="col-md-6">
                                    <div class="input-group-custom">
                                        <span class="input-icon"><i class="bi bi-person-fill"></i></span>
                                        <input type="text" class="form-control custom-input" id="fullName" placeholder="Full Name" required>
                                    </div>
                                    <div class="field-error">Please enter your full name.</div>
                                </div>

                                <!-- Username -->
                                <div class="col-md-6">
                                    <div class="input-group-custom">
                                        <span class="input-icon"><i class="bi bi-at"></i></span>
                                        <input type="text" class="form-control custom-input" id="username" placeholder="Username" required>
                                    </div>
                                    <div class="field-error">Please choose a username.</div>
                                </div>

                                <!-- Email -->
                                <div class="col-md-6">
                                    <div class="input-group-custom">
                                        <span class="input-icon"><i class="bi bi-envelope-fill"></i></span>
                                        <input type="email" class="form-control custom-input" id="email" placeholder="Email Address" required>
                                    </div>
                                    <div class="field-error">Please enter a valid email.</div>
                                </div>

                                <!-- Phone -->
                                <div class="col-md-6">
                                    <div class="input-group-custom">
                                        <span class="input-icon"><i class="bi bi-telephone-fill"></i></span>
                                        <input type="tel" class="form-control custom-input" id="phone" placeholder="Phone Number" required>
                                    </div>
                                    <div class="field-error">Please enter your phone number.</div>
                                </div>

                                <!-- Role -->
                                <div class="col-md-6">
                                    <div class="input-group-custom">
                                        <span class="input-icon"><i class="bi bi-person-badge-fill"></i></span>
                                        <select class="form-select custom-select" id="role" required>
                                            <option value="" selected disabled>Register As</option>
                                            <option value="user">User</option>
                                            <option value="patient">Patient</option>
                                            <option value="doctor">Doctor</option>
                                            <option value="admin">Admin</option>
                                        </select>
                                        <span class="select-caret"><i class="bi bi-chevron-down"></i></span>
                                    </div>
                                    <div class="field-error">Please select a role.</div>
                                </div>

                                <!-- Blood Group (extra hospital-relevant field) -->
                                <div class="col-md-6">
                                    <div class="input-group-custom">
                                        <span class="input-icon"><i class="bi bi-droplet-fill"></i></span>
                                        <select class="form-select custom-select" id="bloodGroup">
                                            <option value="" selected disabled>Blood Group (optional)</option>
                                            <option value="A+">A+</option>
                                            <option value="A-">A-</option>
                                            <option value="B+">B+</option>
                                            <option value="B-">B-</option>
                                            <option value="AB+">AB+</option>
                                            <option value="AB-">AB-</option>
                                            <option value="O+">O+</option>
                                            <option value="O-">O-</option>
                                        </select>
                                        <span class="select-caret"><i class="bi bi-chevron-down"></i></span>
                                    </div>
                                </div>

                                <!-- Password -->
                                <div class="col-md-6">
                                    <div class="input-group-custom">
                                        <span class="input-icon"><i class="bi bi-lock-fill"></i></span>
                                        <input type="password" class="form-control custom-input" id="password" placeholder="Password" required>
                                        <span class="toggle-password" data-target="password" id="togglePassword"><i class="bi bi-eye-slash"></i></span>
                                    </div>
                                    <div class="strength-meter">
                                        <div class="strength-bar" id="bar1"></div>
                                        <div class="strength-bar" id="bar2"></div>
                                        <div class="strength-bar" id="bar3"></div>
                                        <div class="strength-bar" id="bar4"></div>
                                    </div>
                                    <div class="strength-label" id="strengthLabel">Use 8+ characters, numbers &amp; symbols</div>
                                </div>

                                <!-- Confirm Password -->
                                <div class="col-md-6">
                                    <div class="input-group-custom">
                                        <span class="input-icon"><i class="bi bi-lock-fill"></i></span>
                                        <input type="password" class="form-control custom-input" id="confirmPassword" placeholder="Confirm Password" required>
                                        <span class="toggle-password" data-target="confirmPassword" id="toggleConfirmPassword"><i class="bi bi-eye-slash"></i></span>
                                    </div>
                                    <div class="field-error" id="confirmError">Passwords do not match.</div>
                                </div>
                            </div>

                            <div class="form-check mt-4 terms-row">
                                <input class="form-check-input" type="checkbox" id="agreeTerms" required>
                                <label class="form-check-label" for="agreeTerms">
                                    I agree to the <a href="#">Terms &amp; Conditions</a> and <a href="#">Privacy Policy</a>
                                </label>
                            </div>

                            <button type="submit" class="btn btn-login w-100 mt-3">
                                <i class="bi bi-person-check-fill me-2"></i>Create Account
           
                            </button>
                        </form>

                        <p class="text-center mt-4 mb-0 small register-text">
                            Already have an account? <a id="aLogin" class="register-link">Login Here</a>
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
