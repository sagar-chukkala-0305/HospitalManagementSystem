(function ($, w) {

    var toast = {

        Init: async function () {

            // Optional Test
            // await this.showToast($("#toastContainer"), "success", "Success", "Welcome");

        },

        showToast: async function ($toastContainer, type, title, message) {

            const self = this;

            const icons = {
                success: "fa-check-circle",
                error: "fa-times-circle",
                warning: "fa-exclamation-triangle",
                info: "fa-info-circle"
            };

            const toastElement = document.createElement("div");

            toastElement.className = "toast-custom";

            toastElement.innerHTML = `
                <div class="toast-icon ${type}">
                    <i class="fas ${icons[type] || icons.info}"></i>
                </div>

                <div class="toast-body">
                    <strong>${title}</strong>
                    <small>${message}</small>
                </div>

                <button class="toast-close">&times;</button>
            `;

            $toastContainer.append(toastElement);

            requestAnimationFrame(function () {
                toastElement.classList.add("show");
            });

            return new Promise(function (resolve) {

                const timer = setTimeout(async function () {

                    await self.removeToast(toastElement);
                    resolve();

                }, 5000);

                $(toastElement).find(".toast-close").on("click", async function (e) {

                    e.stopPropagation();

                    clearTimeout(timer);

                    await self.removeToast(toastElement);

                    resolve();

                });

            });

        },

        removeToast: async function (toastElement) {

            return new Promise(function (resolve) {

                toastElement.classList.remove("show");

                setTimeout(function () {

                    if (toastElement.parentNode) {
                        toastElement.parentNode.removeChild(toastElement);
                    }

                    resolve();

                }, 400);

            });

        }

    };

    // Make globally accessible
    w.toast = toast;

    $(document).ready(async function () {

        try {

            await toast.Init();

        }
        catch (e) {

            console.error(e);

        }

    });

})(jQuery, window);