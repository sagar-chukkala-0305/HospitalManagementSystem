<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>Hospital Management System | Forgot Password</title>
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
    <script src="javascript/index/ForgotPassword.js"></script>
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
                <div class="col-lg-6 d-flex">
                    <div class="info-panel">
                        <h1 class="info-title">Account<br>
                            Recovery</h1>
                        <div class="info-divider"></div>
                        <p class="info-tagline">We'll help you get back into<br>
                            your account in a few steps.</p>

                        <ul class="feature-list list-unstyled">
                            <li>
                                <span class="feature-icon"><i class="bi bi-envelope-check-fill"></i></span>
                                <span>Verify Your Email</span>
                            </li>
                            <li>
                                <span class="feature-icon"><i class="bi bi-shield-lock-fill"></i></span>
                                <span>Enter Verification Code</span>
                            </li>
                            <li>
                                <span class="feature-icon"><i class="bi bi-key-fill"></i></span>
                                <span>Set a New Password</span>
                            </li>
                        </ul>
                    </div>
                </div>

                <!-- Right card -->
                <div class="col-lg-6 d-flex justify-content-center justify-content-lg-end">
                    <div class="login-card">

                        <!-- Step indicator -->
                        <div class="step-track">
                            <div class="step-dot active" id="dot1">1</div>
                            <div class="step-line" id="line1"></div>
                            <div class="step-dot" id="dot2">2</div>
                            <div class="step-line" id="line2"></div>
                            <div class="step-dot" id="dot3">3</div>
                        </div>

                        <!-- STEP 1: Enter email -->
                        <div class="step-panel active" id="step1">
                            <div class="text-center mb-3">
                                <div class="icon-circle-lg"><i class="bi bi-envelope-open-fill"></i></div>
                                <h2 class="login-title">Forgot Password?</h2>
                                <p class="login-subtitle">Enter your registered email and we'll<br>
                                    send you a verification code</p>
                            </div>

                            <form id="emailForm" novalidate>
                                <div class="mb-2 input-group-custom">
                                    <span class="input-icon"><i class="bi bi-envelope-fill"></i></span>
                                    <input type="email" class="form-control custom-input" id="resetEmail" placeholder="Email Address" required>
                                </div>
                                <div class="field-error" id="emailError">Please enter a valid email address.</div>

                                <button type="submit" class="btn btn-login w-100 mt-3">
                                    <i class="bi bi-send-fill me-2"></i>Send Verification Code
             
                                </button>
                            </form>

                            <p class="text-center mt-4 mb-0">
                                <a id="aLogin" class="back-link"><i class="bi bi-arrow-left"></i>Back to Login</a>
                            </p>
                        </div>

                        <!-- STEP 2: OTP verification -->
                        <div class="step-panel" id="step2">
                            <div class="text-center mb-3">
                                <div class="icon-circle-lg"><i class="bi bi-shield-lock-fill"></i></div>
                                <h2 class="login-title">Enter Verification Code</h2>
                                <p class="login-subtitle">We've sent a 4-digit code to<br>
                                    <span id="sentEmailLabel" class="fw-semibold text-dark"></span></p>
                            </div>

                            <form id="otpForm" novalidate>
                                <div class="otp-row mb-2">
                                    <input type="text" maxlength="1" class="otp-input" id="otp1">
                                    <input type="text" maxlength="1" class="otp-input" id="otp2">
                                    <input type="text" maxlength="1" class="otp-input" id="otp3">
                                    <input type="text" maxlength="1" class="otp-input" id="otp4">
                                </div>
                                <div class="field-error text-center" id="otpError">Please enter the 4-digit code.</div>

                                <p class="text-center small text-muted mt-3 mb-0">
                                    Didn't receive the code? <a class="forgot-link" id="resendCode">Resend</a>
                                </p>

                                <button type="submit" class="btn btn-login w-100 mt-3">
                                    <i class="bi bi-check2-circle me-2"></i>Verify Code
             
                                </button>
                            </form>

                            <p class="text-center mt-4 mb-0">
                                <a class="back-link" id="backToStep1"><i class="bi bi-arrow-left"></i>Change Email</a>
                            </p>
                        </div>

                        <!-- STEP 3: Reset password -->
                        <div class="step-panel" id="step3">
                            <div class="text-center mb-3">
                                <div class="icon-circle-lg"><i class="bi bi-key-fill"></i></div>
                                <h2 class="login-title">Set New Password</h2>
                                <p class="login-subtitle">Your new password must be different<br>
                                    from previously used passwords</p>
                            </div>

                            <form id="resetForm" novalidate>
                                <div class="mb-3 input-group-custom">
                                    <span class="input-icon"><i class="bi bi-lock-fill"></i></span>
                                    <input type="password" class="form-control custom-input" id="newPassword" placeholder="New Password" required>
                                    <span class="toggle-password" data-target="newPassword" id="toggleNewPassword"><i class="bi bi-eye-slash"></i></span>
                                </div>

                                <div class="mb-2 input-group-custom">
                                    <span class="input-icon"><i class="bi bi-lock-fill"></i></span>
                                    <input type="password" class="form-control custom-input" id="confirmNewPassword" placeholder="Confirm New Password" required>
                                    <span class="toggle-password" data-target="confirmNewPassword" id="toggleConfirmNewPassword"><i class="bi bi-eye-slash"></i></span>
                                </div>
                                <div class="field-error" id="resetError">Passwords do not match.</div>

                                <button type="submit" class="btn btn-login w-100 mt-3">
                                    <i class="bi bi-check-circle-fill me-2"></i>Reset Password
             
                                </button>
                            </form>
                        </div>

                        <!-- STEP 4: Success -->
                        <div class="step-panel text-center" id="step4">
                            <div class="icon-circle-lg success"><i class="bi bi-check-lg"></i></div>
                            <h2 class="login-title">Password Reset!</h2>
                            <p class="login-subtitle mb-4">Your password has been reset successfully.<br>
                                You can now log in with your new password.</p>
                            <a id="aLogin1" class="btn btn-login w-100">
                                <i class="bi bi-box-arrow-in-right me-2"></i>Back to Login
                            </a>
                        </div>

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
