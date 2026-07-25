(function ($, w) {
    var userdashboard;
    var $toastContainer;
    userdashboard = {
        Init: function () {
            $toastContainer = $('#toastContainer');
            //var calendarEl = document.getElementById("calendarWidget");
            //var calendar = new FullCalendar.Calendar(calendarEl, {
            //    initialView: "dayGridMonth",
            //    height: 350,
            //    headerToolbar: {
            //        left: "prev,next",
            //        center: "title",
            //        right: ""
            //    }
            //});
            //calendar.render();
            var calendarEl = document.getElementById("calendarWidget");

            var calendar = new FullCalendar.Calendar(calendarEl, {

                initialView: "dayGridMonth",

                height: "auto",

                fixedWeekCount: false,

                showNonCurrentDates: false,

                firstDay: 0,

                selectable: true,

                headerToolbar: {
                    left: "title",
                    center: "",
                    right: "prev,next"
                },

                dayHeaderFormat: {
                    weekday: "short"
                },

                dateClick: function (info) {

                    $(".fc-daygrid-day").removeClass("fc-selected-day");

                    $(info.dayEl).addClass("fc-selected-day");

                    console.log(info.dateStr);

                }

            });

            calendar.render();
        },

    };
    //$.userdashboard = window.userdashboard = userdashboard;
    $(document).ready(function () {
        try {
            userdashboard.Init();
        } catch (e) { }
    });

})(jQuery, window);
