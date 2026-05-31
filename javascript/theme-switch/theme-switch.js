$(document).ready(function () {

    if (localStorage) {
        let varName = $('#theme-switch').data('var-name') || 'ft-theme';
        $('html').addClass(localStorage.getItem(varName));

        $('#theme-switch').on('click', function (ev) {
            ev.preventDefault();

            if (localStorage.getItem(varName) == 'dark') {
                localStorage.setItem(varName, 'light');
            } else {
                localStorage.setItem(varName, 'dark');
            }
            $('html').toggleClass('light').toggleClass('dark');
        });
    }
});