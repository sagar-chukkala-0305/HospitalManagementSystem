(function ($, w) {
    var index;
    var $togglePassword, $password, $loginForm, $username, $password, $toastContainer, $role, $aRegister, $aForgotPassword;
    index = {
        Init: function () {
            $togglePassword = $('#togglePassword');
            $password = $('#password');
            $loginForm = $('#loginForm');
            $username = $('#username');
            $password = $('#password');
            $toastContainer = $('#toastContainer');
            $aRegister = $('#aRegister');
            $aForgotPassword = $('#aForgotPassword');

            var urlParams = new URLSearchParams(window.location.search);
            $role = urlParams.get("role");
            if ($role == null)
                $role = 'user';
            // Toggle password visibility
            $togglePassword.off('click').on('click', function () {
                const icon = $(this).find('i');
                const isPassword = $password.attr('type') === 'password';

                $password.attr('type', isPassword ? 'text' : 'password');
                icon.toggleClass('bi-eye-slash bi-eye');
            });

            // Basic form validation + submit handling
            $loginForm.off('submit').on('submit', async function (e) {
                e.preventDefault();

                var username = $username.val().trim();
                var password = $password.val().trim();
                var role = $role;
                $('.custom-input').removeClass('is-invalid');

                var valid = true;
                var errorMessge = '';
                if (username === '') {
                    errorMessge = 'Username';
                    $username.addClass('is-invalid');
                    valid = false;
                }
                if (password === '') {
                    if (errorMessge != '')
                        errorMessge += ' and Password';
                    else
                        errorMessge += 'Password';
                    $password.addClass('is-invalid');
                    valid = false;
                }

                if (!valid) {
                    await toast.showToast($toastContainer, "error", "Error", "Invalid " + errorMessge + ".");
                    return false;
                }

                const $btn = $(this).find('button[type="submit"]');
                const originalHtml = $btn.html();
                $btn.prop('disabled', true).html('<i class="bi bi-arrow-repeat me-2"></i>Logging in...');

                // Simulate an async login request
                setTimeout(async function () {
                    try {
                        var result = await index.GetLogin(username, password, role);
                        if (result != '') {
                            if (result.ErrorType == "ERROR") {
                                await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
                                $btn.prop('disabled', false).html(originalHtml);
                                return false;
                            }
                            else if (result.ErrorType == "WARNING") {
                                await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
                                $btn.prop('disabled', false).html(originalHtml);
                                return false;
                            }
                            else if (result.ErrorType == "SUCCESS") {
                                setTimeout(function () {
                                    window.location.href = "../dashboards/MainDashBoard.aspx?sessionid=" + result.ResultData.sessionid;
                                    $btn.prop('disabled', false).html(originalHtml);
                                    return false;
                                }, 1000);
                            }
                        }
                    }
                    catch (err) {
                        $btn.prop('disabled', false).html(originalHtml);
                        console.log(err);
                    }

                }, 1200);
            });


            // Role login buttons (Admin / Doctor / Patient)
            $('.role-btn').on('click', function () {
                //const role = $(this).data('role');
                //alert(role + ' login selected. Redirect to ' + role.toLowerCase() + ' portal here.');
                var role = $(this).data('role');
                if (role.toUpperCase() === 'ADMIN')
                    window.location.href = "AdminLogin.aspx?role=" + role;
                else if (role.toUpperCase() === 'DOCTOR')
                    window.location.href = "DoctorLogin.aspx?role=" + role;
                else if (role.toUpperCase() === 'PATIENT')
                    window.location.href = "PatientLogin.aspx?role=" + role;
            });

            $aRegister.off('click').on('click', function () {
                window.location.href = "Register.aspx?role=" + $role;
            });

            $aForgotPassword.off('click').on('click', function () {
                window.location.href = "ForgotPassword.aspx?role=" + $role;
            });
        },

        GetLogin: async function (username, password, role) {
            var result = '';
            var jsonText = JSON.stringify({ 'username': username, 'password': password, 'role': role });
            try {
                const response = await $.ajax({
                    type: "POST",
                    url: "../services/userService.asmx/GetLogin",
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

    };
    //$.index = window.index = index;
    $(document).ready(function () {
        try {
            index.Init();
        } catch (e) { }
    });

})(jQuery, window);
