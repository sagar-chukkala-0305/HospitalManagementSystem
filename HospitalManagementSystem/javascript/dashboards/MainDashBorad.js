(function ($, w) {
    var maindashboard;
    var $sessionData, $maindashboard, $loginProfile, $toastContainer, $sessionid, $loginProfileusername, $loginProfilerolename, $sidebarNav, $spanid, $spanprofile;
    maindashboard = {
        Init: async function () {
            $maindashboard = $('#maindashboard');
            $loginProfile = $('#loginProfile');
            $toastContainer = $('#toastContainer');
            $loginProfileusername = $('#loginProfileusername');
            $loginProfilerolename = $('#loginProfilerolename');
            $sidebarNav = $('#sidebarNav');
            $spanid = $('#spanid');
            $spanprofile = $('#spanprofile');

            var urlParams = new URLSearchParams(window.location.search);
            $sessionid = urlParams.get("sessionid");


            try {
                var result = await maindashboard.SessionData($sessionid);
                if (result != '') {
                    if (result.ErrorType == "ERROR") {
                        await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
                        return false;
                    }
                    else if (result.ErrorType == "WARNING") {
                        await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
                        return false;
                    }
                    else if (result.ErrorType == "SUCCESS") {
                        $sessionData = result.ResultData;
                    }
                }
            }
            catch (err) {
                console.log(err);
            }


            if ($sessionData != null) {
                $loginProfile.attr({ 'src': `https://ui-avatars.com/api/?name=${encodeURIComponent($sessionData.username)}&background=ffffff&color=1f5fbf&bold=true` });
                $loginProfileusername.html($sessionData.username);
                $loginProfilerolename.html($sessionData.rolename);
                $maindashboard.attr("data-theme", $sessionData.rolename.toLowerCase());

                $spanid.html($sessionData.username);
                $spanprofile.attr({ 'src': `https://ui-avatars.com/api/?name=${encodeURIComponent($sessionData.username)}&background=e9f1fd&color=1f5fbf&bold=true` });

                if ($sessionData.rolename.toLowerCase() == "user")
                    await maindashboard.LoadUserMenu($sessionid);
                else if ($sessionData.rolename.toLowerCase() == "admin")
                    await maindashboard.LoadAdminMenu($sessionid);
                else if ($sessionData.rolename.toLowerCase() == "doctor")
                    await maindashboard.LoadDoctorMenu($sessionid);
                else if ($sessionData.rolename.toLowerCase() == "patient")
                    await maindashboard.LoadPatientMenu($sessionid);
            }

            $(document).on("click", "#sidebarNav .nav-link", function (e) {

                // Logout
                if ($(this).attr("id") === "btnLogout") {
                    window.top.location.href = "../index.aspx";
                    return;
                }

                e.preventDefault();

                $("#sidebarNav .nav-link").removeClass("active");
                $(this).addClass("active");

                var url = $(this).data("url");

                $("#contentFrame").attr("src", url);
            });

            $('#sidebarToggle').on('click', function () {
                if ($(window).width() < 992) {
                    $('#sidebar').toggleClass('show');
                    $('#sidebarBackdrop').toggleClass('show');
                } else {
                    $('#sidebar').toggleClass('collapsed');
                    $('#mainWrapper').toggleClass('expanded');
                }
            });

            $('#sidebarBackdrop').on('click', function () {
                $('#sidebar').removeClass('show');
                $(this).removeClass('show');
            });
        },

        SessionData: async function ($sessionid) {
            var result = '';
            var jsonText = JSON.stringify({});
            try {
                const response = await $.ajax({
                    type: "POST",
                    url: "../services/userService.asmx/SessionData",
                    headers: { "sessionid": $sessionid },
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    data: jsonText,
                });
                result = response.d;
                if (result != '')
                    result = JSON.parse(result);
                return result;
            }
            catch (e) {
                return '';
            }

        },
        LoadUserMenu: async function (sessionid) {

            var menu = `
        <a href="#" class="nav-link active" data-url="../dashboards/UserDashboard.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-grid-fill"></i> Dashboard
        </a>

        <a href="#" class="nav-link" data-url="../appointments/Appointments.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-calendar-check"></i> Appointments
        </a>

        <a href="#" class="nav-link" data-url="../reports/Reports.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-file-earmark-text"></i> Reports
        </a>

        <a href="#" class="nav-link" data-url="../profile/Profile.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-person"></i> Profile
        </a>
       
        <a href="#" class="nav-link" data-url="../profile/ChangePassword.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-key"></i> Change Password
        </a>
        
        <a href="#" class="nav-link" data-url="../notifications/Notifications.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-bell"></i> Notifications
        </a>

        <a href="#" class="nav-link" data-url="../support/Support.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-life-preserver"></i> Support
        </a>

        <a href="#" class="nav-link" id="btnLogout">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
        `;

            $sidebarNav.html(menu);

            var firstUrl = $sidebarNav.find(".nav-link.active").data("url");
            $("#contentFrame").attr("src", firstUrl);
        },
        LoadAdminMenu: function (sessionid) {

        var menu = `
        <a href="#" class="nav-link active"
           data-url="../dashboards/AdminDashboard.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-grid-fill"></i> Dashboard
        </a>

        <a href="#" class="nav-link"
           data-url="../users/UsersManagement.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-people"></i> Users Management
        </a>

        <a href="#" class="nav-link"
           data-url="../doctors/DoctorsManagement.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-person-badge"></i> Doctors Management
        </a>

        <a href="#" class="nav-link"
           data-url="../departments/Departments.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-diagram-3"></i> Departments
        </a>

        <a href="#" class="nav-link"
           data-url="../appointments/Appointments.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-calendar-check"></i> Appointments
        </a>

        <a href="#" class="nav-link"
           data-url="../patients/Patients.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-person-lines-fill"></i> Patients
        </a>

        <a href="#" class="nav-link"
           data-url="../reports/Reports.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-bar-chart"></i> Reports
        </a>

        <a href="#" class="nav-link"
           data-url="../settings/Settings.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-gear"></i> Settings
        </a>

        <a href="#" class="nav-link" id="btnLogout">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
        `;

        $sidebarNav.html(menu);

        var firstUrl = $sidebarNav.find(".nav-link.active").data("url");
        $("#contentFrame").attr("src", firstUrl);
        },
        LoadDoctorMenu: function (sessionid) {

        var menu = `
        <a href="#" class="nav-link active"
           data-url="../dashboards/DoctorDashboard.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-grid-fill"></i> Dashboard
        </a>

        <a href="#" class="nav-link"
           data-url="../appointments/Appointments.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-calendar-check"></i> Appointments
        </a>

        <a href="#" class="nav-link"
           data-url="../patients/Patients.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-people"></i> Patients
        </a>

        <a href="#" class="nav-link"
           data-url="../prescriptions/Prescription.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-file-medical"></i> Prescription
        </a>

        <a href="#" class="nav-link"
           data-url="../schedule/Schedule.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-clock-history"></i> Schedule
        </a>

        <a href="#" class="nav-link"
           data-url="../reports/Reports.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-bar-chart"></i> Reports
        </a>

        <a href="#" class="nav-link"
           data-url="../profile/Profile.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-person"></i> Profile
        </a>

        <a href="#" class="nav-link" id="btnLogout">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
        `;

        $sidebarNav.html(menu);

        var firstUrl = $sidebarNav.find(".nav-link.active").data("url");
        $("#contentFrame").attr("src", firstUrl);
        },
        LoadPatientMenu: function (sessionid) {

        var menu = `
        <a href="#" class="nav-link active"
           data-url="../dashboards/PatientDashboard.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-grid-fill"></i> Dashboard
        </a>

        <a href="#" class="nav-link"
           data-url="../appointments/Appointments.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-calendar-check"></i> Appointments
        </a>

        <a href="#" class="nav-link"
           data-url="../reports/Reports.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-file-earmark-text"></i> Reports
        </a>

        <a href="#" class="nav-link"
           data-url="../prescriptions/Prescriptions.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-file-medical"></i> Prescriptions
        </a>

        <a href="#" class="nav-link"
           data-url="../medicalhistory/MedicalHistory.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-heart-pulse"></i> Medical History
        </a>

        <a href="#" class="nav-link"
           data-url="../profile/Profile.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-person"></i> Profile
        </a>

        <a href="#" class="nav-link"
           data-url="../profile/ChangePassword.aspx?sessionid=${encodeURIComponent(sessionid)}">
            <i class="bi bi-key"></i> Change Password
        </a>

        <a href="#" class="nav-link" id="btnLogout">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
        `;

        $sidebarNav.html(menu);

        var firstUrl = $sidebarNav.find(".nav-link.active").data("url");
        $("#contentFrame").attr("src", firstUrl);
        },
    };
    //$.maindashboard = window.maindashboard = maindashboard;
    $(document).ready(function () {
        try {
            maindashboard.Init();
        } catch (e) { }
    });

})(jQuery, window);
