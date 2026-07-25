(function ($, w) {
    var forgotpassword;
    var $resetEmail, $emailError, $aLogin, $otp1, $otp2, $otp3, $otp4, $resendCode, $backToStep1, $newPassword, $confirmNewPassword, $resetError, $toastContainer, $aLogin1, $roleName, $toggleNewPassword, $toggleConfirmNewPassword,
        $emailForm, $sentEmailLabel, $otpForm, $otpError, $resetForm, $resetError, $strengthLabel, $confirmError, $registerForm;
    forgotpassword = {
        Init: function () {
            $resetEmail = $('#resetEmail');
            $emailError = $('#emailError');
            $aLogin = $('#aLogin');
            $otp1 = $('#otp1');
            $otp2 = $('#otp2');
            $otp3 = $('#otp3');
            $otp4 = $('#otp4');
            $resendCode = $('#resendCode');
            $backToStep1 = $('#backToStep1');
            $newPassword = $('#newPassword');
            $confirmNewPassword = $('#confirmNewPassword');
            $resetError = $('#resetError');
            $toastContainer = $('#toastContainer');
            $aLogin1 = $('#aLogin1');
            $toggleNewPassword = $('#toggleNewPassword');
            $toggleConfirmNewPassword = $('#toggleConfirmNewPassword');
            $emailForm = $('#emailForm');
            $sentEmailLabel = $('#sentEmailLabel');
            $otpForm = $('#otpForm');
            $otpError = $('#otpError');
            $resetForm = $('#resetForm');
            $resetError = $('#resetError');
            //$strengthLabel = $('#strengthLabel');
            //$confirmError = $('#confirmError');
            //$registerForm = $('#registerForm');

            var urlParams = new URLSearchParams(window.location.search);
            $roleName = urlParams.get("role");

            // Toggle password visibility
            $toggleNewPassword.off('click').on('click', function () {
                const icon = $(this).find('i');
                const isPassword = $newPassword.attr('type') === 'password';

                $newPassword.attr('type', isPassword ? 'text' : 'password');
                icon.toggleClass('bi-eye-slash bi-eye');
            });

            // Toggle Confirm password visibility
            $toggleConfirmNewPassword.off('click').on('click', function () {
                const icon = $(this).find('i');
                const isPassword = $confirmNewPassword.attr('type') === 'password';

                $confirmNewPassword.attr('type', isPassword ? 'text' : 'password');
                icon.toggleClass('bi-eye-slash bi-eye');
            });

            $emailForm.off('submit').on('submit', async function (e) {
                e.preventDefault();
                const email = $resetEmail.val().trim();
                const valid = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);

                $resetEmail.toggleClass('is-invalid', !valid);
                $emailError.toggle(!valid);
                if (!valid) {
                    await toast.showToast($toastContainer, "error", "Error", "Please enter a valid email address. ");
                    return false;
                }

                const $btn = $(this).find('button[type="submit"]');
                const originalHtml = $btn.html();
                $btn.prop('disabled', true).html('<i class="bi bi-arrow-repeat me-2"></i>Sending...');

                setTimeout(async function () {
                    $btn.prop('disabled', false).html(originalHtml);
                    $sentEmailLabel.text(email);
                    var result = await forgotpassword.SendVerificationCode(email);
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
                            forgotpassword.goToStep(2);
                            $otp1.focus();
                            return false;
                        }
                    }

                }, 1000);
            });

            $('.otp-input').on('input', function () {
                const val = $(this).val().replace(/[^0-9]/g, '');
                $(this).val(val);
                if (val.length === 1) {
                    $(this).removeClass('is-invalid').next('.otp-input').focus();
                }
            });

            $('.otp-input').on('keydown', function (e) {
                if (e.key === 'Backspace' && $(this).val() === '') {
                    $(this).prev('.otp-input').focus();
                }
            });

            $backToStep1.on('click', function (e) {
                e.preventDefault();
                forgotpassword.goToStep(1);
            });

            $resendCode.off('click').on('click', async function (e) {
                e.preventDefault();
                const email = $resetEmail.val().trim();
                const valid = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);

                $resetEmail.toggleClass('is-invalid', !valid);
                $emailError.toggle(!valid);
                if (!valid) {
                    await toast.showToast($toastContainer, "error", "Error", "Please enter a valid email address. ");
                    return false;
                }

                //const $btn = $(this).find('button[type="submit"]');
                //const originalHtml = $btn.html();
                //$btn.prop('disabled', true).html('<i class="bi bi-arrow-repeat me-2"></i>Sending...');

                setTimeout(async function () {
                    //$btn.prop('disabled', false).html(originalHtml);
                    $sentEmailLabel.text(email);
                    var result = await forgotpassword.SendVerificationCode(email);
                    if (result != '') {
                        if (result.ErrorType == "ERROR") {
                            await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
                            //$btn.prop('disabled', false).html(originalHtml);
                            return false;
                        }
                        else if (result.ErrorType == "WARNING") {
                            await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
                            //$btn.prop('disabled', false).html(originalHtml);
                            return false;
                        }
                        else if (result.ErrorType == "SUCCESS") {
                            await toast.showToast($toastContainer, result.ErrorType, result.ErrorType, result.ErrorDescription);
                            //$btn.prop('disabled', false).html(originalHtml);
                            forgotpassword.goToStep(2);
                            $otp1.focus();
                            return false;
                        }
                    }

                }, 1000);
            });

            $otpForm.off('submit').on('submit', function (e) {
                e.preventDefault();
                const code = $otp1.val() + $otp2.val() + $otp3.val() + $otp4.val();
                const valid = code.length === 4;

                $('.otp-input').toggleClass('is-invalid', !valid);
                $otpError.toggle(!valid);
                if (!valid)
                    return false;

                const $btn = $(this).find('button[type="submit"]');
                const originalHtml = $btn.html();
                $btn.prop('disabled', true).html('<i class="bi bi-arrow-repeat me-2"></i>Verifying...');

                setTimeout(async function () {
                    var result = await forgotpassword.VerificationCode(code);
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
                            forgotpassword.goToStep(3);
                            return false;
                        }
                    }
                }, 900);
            });

            $resetForm.on('submit', function (e) {
                e.preventDefault();
                const email = $resetEmail.val().trim();
                const pwd = $newPassword.val();
                const confirm = $confirmNewPassword.val();

                $('#newPassword, #confirmNewPassword').removeClass('is-invalid');

                let valid = true;
                if (pwd.length < 8) {
                    $newPassword.addClass('is-invalid');
                    valid = false;
                }
                if (pwd !== confirm || confirm === '') {
                    $confirmNewPassword.addClass('is-invalid');
                    valid = false;
                }
                $resetError.toggle(!valid);
                if (!valid)
                    return false;

                const $btn = $(this).find('button[type="submit"]');
                const originalHtml = $btn.html();
                $btn.prop('disabled', true).html('<i class="bi bi-arrow-repeat me-2"></i>Resetting...');

                setTimeout(async function () {
                    var result = await forgotpassword.UpdatePassword(email, pwd);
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
                            forgotpassword.goToStep(4);
                            return false;
                        }
                    }
                }, 1000);
            });
            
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
            $aLogin1.off('click').on('click', function () {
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
        
        goToStep: function (stepNum) {
            $('.step-panel').removeClass('active');
            $('#step' + stepNum).addClass('active');

            // Update step dots (only 3 dots map to steps 1-3; step 4 keeps dot3 as done)
            const target = Math.min(stepNum, 3);
            for (let i = 1; i <= 3; i++) {
                const $dot = $('#dot' + i);
                $dot.removeClass('active done');
                if (i < target) $dot.addClass('done');
                else if (i === target) $dot.addClass(stepNum === 4 ? 'done' : 'active');
            }
            $('#line1').toggleClass('done', target > 1 || stepNum === 4);
            $('#line2').toggleClass('done', target > 2 || stepNum === 4);

            // Hide the step track entirely on the success screen
            $('.step-track').toggle(stepNum !== 4);
        },


        SendVerificationCode: async function (email) {
            var result = '';
            var jsonText = JSON.stringify({ 'email': email });
            try {
                const response = await $.ajax({
                    type: "POST",
                    url: "../services/userService.asmx/SendVerificationCode",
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
        VerificationCode: async function (otp) {
            var result = '';
            var jsonText = JSON.stringify({ 'otp': otp });
            try {
                const response = await $.ajax({
                    type: "POST",
                    url: "../services/userService.asmx/VerificationCode",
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
        UpdatePassword: async function (email, password) {
            var result = '';
            var jsonText = JSON.stringify({ 'email': email, 'password': password });
            try {
                const response = await $.ajax({
                    type: "POST",
                    url: "../services/userService.asmx/UpdatePassword",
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
    //$.forgotpassword = window.forgotpassword = forgotpassword;
    $(document).ready(function () {
        try {
            forgotpassword.Init();
        } catch (e) { }
    });

})(jQuery, window);
