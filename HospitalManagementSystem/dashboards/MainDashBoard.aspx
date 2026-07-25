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
    <!-- Custom CSS -->
    <link href="../css/dashboards/MainDashBoard.css" rel="stylesheet" />
    <link href="../css/toast.css" rel="stylesheet" />

    <!-- jQuery -->
    <script src="../javascript/jquery.min.js"></script>
    <!-- Bootstrap JS Bundle -->
    <script src="../javascript/bootstrap.bundle.min.js"></script>
    <!-- Custom JS -->
    <script src="../javascript/dashboards/MainDashBorad.js"></script>
    <script src="../javascript/toast.js"></script>
</head>
<body id="maindashboard">
    <!-- Toast container -->
    <div class="toast-container-custom" id="toastContainer"></div>

    <div class="sidebar-backdrop" id="sidebarBackdrop"></div>

    <!-- Sidebar -->
    <aside class="sidebar" id="sidebar">
        <div class="sidebar-brand">
            <div class="sidebar-brand-icon"><i class="bi bi-suit-heart-fill"></i></div>
            <div class="sidebar-brand-text">
                <span class="sidebar-brand-title">HOSPITAL</span>
                <span class="sidebar-brand-sub">MANAGEMENT SYSTEM</span>
            </div>
        </div>

        <div class="sidebar-profile">
            <img id="loginProfile">
            <div class="sidebar-profile-name" id="loginProfileusername"></div>
            <div class="sidebar-profile-role" id="loginProfilerolename"></div>
        </div>
        <nav class="sidebar-nav" id="sidebarNav"></nav>
    </aside>

    <div class="main-wrapper" id="mainWrapper">

        <!-- Topbar -->
        <header class="topbar">
            <button class="hamburger-btn" id="sidebarToggle"><i class="bi bi-list"></i></button>
            <div class="topbar-right">
                <div class="topbar-bell"><i class="bi bi-bell"></i><span class="dot"></span></div>
                <div class="topbar-user">
                    <span id="spanid"></span>
                    <img id="spanprofile">
                </div>
            </div>
        </header>

        <div class="content">
            <iframe id="contentFrame" width="100%" height="700" frameborder="0" style="max-height:655px"></iframe>
        </div>
    </div>
</body>
</html>
