(function ($, w) {
    var register;
    var $fullName, $username, $email, $phone, $role, $bloodGroup, $password, $confirmPassword, $agreeTerms, $toastContainer, $aLogin, $roleName, $togglePassword, $toggleConfirmPassword, $strengthLabel, $confirmError, $registerForm;
    register = {
        Init: function () {
            $fullName = $('#fullName');
            $username = $('#username');
            $email = $('#email');
            $phone = $('#phone');
            $role = $('#role');
            $bloodGroup = $('#bloodGroup');
            $password = $('#password');
            $confirmPassword = $('#confirmPassword');
            $agreeTerms = $('#agreeTerms');
            $toastContainer = $('#toastContainer');
            $aLogin = $('#aLogin');
            $togglePassword = $('#togglePassword');
            $toggleConfirmPassword = $('#toggleConfirmPassword');
            $strengthLabel = $('#strengthLabel');
            $confirmError = $('#confirmError');
            $registerForm = $('#registerForm');

            var urlParams = new URLSearchParams(window.location.search);
            $roleName = urlParams.get("role");

            $role.val($roleName).prop('disabled', true);
            // Toggle password visibility
            $togglePassword.off('click').on('click', function () {
                const icon = $(this).find('i');
                const isPassword = $password.attr('type') === 'password';

                $password.attr('type', isPassword ? 'text' : 'password');
                icon.toggleClass('bi-eye-slash bi-eye');
            });

            // Toggle Confirm password visibility
            $toggleConfirmPassword.off('click').on('click', function () {
                const icon = $(this).find('i');
                const isPassword = $confirmPassword.attr('type') === 'password';

                $confirmPassword.attr('type', isPassword ? 'text' : 'password');
                icon.toggleClass('bi-eye-slash bi-eye');
            });

            const bars = ['#bar1', '#bar2', '#bar3', '#bar4'];
            const colors = ['#d9534f', '#f0ad4e', '#5bc0de', '#1e8f5c'];
            const labels = ['Weak password', 'Fair password', 'Good password', 'Strong password'];

            // Password strength meter
            $password.on('input', function () {
                const val = $(this).val();
                const score = register.checkStrength(val);

                bars.forEach(function (sel, i) {
                    $(sel).css('background', i < score ? colors[Math.max(score - 1, 0)] : '#e5e8ee');
                });

                $strengthLabel.text(val.length === 0
                    ? 'Use 8+ characters, numbers & symbols'
                    : labels[Math.max(score - 1, 0)]);
            });

            // Live confirm-password check
            $('#confirmPassword, #password').on('input', function () {
                register.validateConfirm();
            });

            // Form submit validation
            $registerForm.off('submit').on('submit', async function (e) {
                e.preventDefault();

                var valid = true;
                var errorMessge = '';
                $(this).find('.custom-input, .custom-select').removeClass('is-invalid');

                // Required fields
                ['fullName', 'username', 'email', 'phone', 'password', 'confirmPassword'].forEach(function (id) {
                    const $el = $('#' + id);
                    if ($el.val().trim() === '') {
                        errorMessge += id + ',';
                        $el.addClass('is-invalid');
                        valid = false;
                    }
                });

                if ($role.val() === null || $role.val() === '') {
                    errorMessge+="role,"
                    $role.addClass('is-invalid');
                    valid = false;
                }

                // Email format
                const emailVal = $email.val().trim();
                if (emailVal && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(emailVal)) {
                    $('#email').addClass('is-invalid');
                    valid = false;
                }

                // Password match
                if (!register.validateConfirm()) {
                    valid = false;
                }

                // Terms
                if (!$('#agreeTerms').is(':checked')) {
                    errorMessge += "agree Terms & Conditions,"
                    valid = false;
                }

                errorMessge = errorMessge.replace(/,\s*$/, "");

                if (!valid) {
                    await toast.showToast($toastContainer, "error", "Error", "Invalid " + errorMessge + ".");
                    return false;
                }

                const $btn = $(this).find('button[type="submit"]');
                const originalHtml = $btn.html();
                $btn.prop('disabled', true).html('<i class="bi bi-arrow-repeat me-2"></i>Creating account...');

                setTimeout(async function () {
                    try {
                        var registerDTO = {};
                        registerDTO.fullname = $fullName.val();
                        registerDTO.username = $username.val();
                        registerDTO.email = $email.val();
                        registerDTO.mobile = $phone.val();
                        registerDTO.rolename = $role.val();
                        registerDTO.bloodgroup = $bloodGroup.val();
                        registerDTO.password = $password.val();
                        registerDTO.confirmpassword = $confirmPassword.val();
                        registerDTO.agree = $("#agreeTerms").is(":checked") ? "Y" : "N";
                        var result = await register.RegisterData(registerDTO);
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
                                await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
                                $btn.prop('disabled', false).html(originalHtml);
                                return false;
                            }
                        }
                    }
                    catch (err) {
                        $btn.prop('disabled', false).html(originalHtml);
                        console.log(err);
                    }

                }, 1200);
            });

            //// Basic form validation + submit handling
            //$loginForm.off('submit').on('submit', async function (e) {
            //    e.preventDefault();

            //    var username = $username.val().trim();
            //    var password = $password.val().trim();
            //    var role = $role;
            //    $('.custom-input').removeClass('is-invalid');

            //    var valid = true;
            //    var errorMessge = '';
            //    if (username === '') {
            //        errorMessge = 'Username';
            //        $username.addClass('is-invalid');
            //        valid = false;
            //    }
            //    if (password === '') {
            //        if (errorMessge != '')
            //            errorMessge += ' and Password';
            //        else
            //            errorMessge += 'Password';
            //        $password.addClass('is-invalid');
            //        valid = false;
            //    }

            //    if (!valid) {
            //        await toast.showToast($toastContainer, "error", "Error", "Invalid " + errorMessge + ".");
            //        return false;
            //    }

            //    const $btn = $(this).find('button[type="submit"]');
            //    const originalHtml = $btn.html();
            //    $btn.prop('disabled', true).html('<i class="bi bi-arrow-repeat me-2"></i>Logging in...');

            //    // Simulate an async login request
            //    setTimeout(async function () {
            //        try {
            //            var result = await index.GetLogin(username, password, role);
            //            if (result != '') {
            //                if (result.ErrorType == "ERROR") {
            //                    await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
            //                    $btn.prop('disabled', false).html(originalHtml);
            //                    return false;
            //                }
            //                else if (result.ErrorType == "WARNING") {
            //                    await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
            //                    $btn.prop('disabled', false).html(originalHtml);
            //                    return false;
            //                }
            //                else if (result.ErrorType == "SUCCESS") {
            //                    setTimeout(function () {
            //                        window.location.href = "../dashboards/MainDashBoard.aspx?sessionid=" + result.ResultData.sessionid;
            //                        $btn.prop('disabled', false).html(originalHtml);
            //                        return false;
            //                    }, 1000);
            //                }
            //            }
            //        }
            //        catch (err) {
            //            $btn.prop('disabled', false).html(originalHtml);
            //            console.log(err);
            //        }

            //    }, 1200);
            //});


            // Role login buttons (Admin / Doctor / Patient)
            //$('.role-btn').on('click', function () {
            //    //const role = $(this).data('role');
            //    //alert(role + ' login selected. Redirect to ' + role.toLowerCase() + ' portal here.');
            //    var role = $(this).data('role');
            //    if (role.toUpperCase() === 'ADMIN')
            //        window.location.href = "AdminLogin.aspx?role=" + role;
            //    else if (role.toUpperCase() === 'DOCTOR')
            //        window.location.href = "DoctorLogin.aspx?role=" + role;
            //    else if (role.toUpperCase() === 'PATIENT')
            //        window.location.href = "PatientLogin.aspx?role=" + role;
            //});

            $aLogin.off('click').on('click', function () {
                if ($roleName.toUpperCase() === 'USER')
                    window.location.href = "index.aspx?role=" + $roleName;
                else if ($roleName.toUpperCase() === 'ADMIN')
                    window.location.href = "AdminLogin.aspx?role=" + $roleName;
                else if ($roleName.toUpperCase() === 'DOCTOR')
                    window.location.href = "DoctorLogin.aspx?role=" + $roleName;
                else if ($roleName.toUpperCase() === 'PATIENT')
                    window.location.href = "PatientLogin.aspx?role=" + $roleName;
            });

        },
        checkStrength: function (pwd) {
            let score = 0;
            if (pwd.length >= 8) score++;
            if (/[A-Z]/.test(pwd) && /[a-z]/.test(pwd)) score++;
            if (/\d/.test(pwd)) score++;
            if (/[^A-Za-z0-9]/.test(pwd)) score++;
            return score;
        },
        validateConfirm: function () {
            const pwd = $password.val();
            const confirm = $confirmPassword.val();
            const match = confirm.length === 0 || pwd === confirm;
            $confirmPassword.toggleClass('is-invalid', !match);
            $confirmError.toggle(!match);
            return match;
        },

        RegisterData: async function (registerDTO) {
            var result = '';
            var jsonText = JSON.stringify({ 'objRegisterDTO': registerDTO });
            try {
                const response = await $.ajax({
                    type: "POST",
                    url: "../services/userService.asmx/RegisterData",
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
    //$.register = window.register = register;
    $(document).ready(function () {
        try {
            register.Init();
        } catch (e) { }
    });

})(jQuery, window);
