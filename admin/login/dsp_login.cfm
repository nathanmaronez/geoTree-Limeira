<cf_htmlhead>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
</cf_htmlhead>

<cfparam name="appName" default="Login"/>
<cfparam name="Request.progSeq" default="0">

<cfif isDefined("session.loggedIn") AND session.loggedIn EQ true>
    <cflocation url="../admin" addtoken="no">
</cfif>

<cf_layout title="#appName#">

    <cf_layoutArea id="nav" insertafter=".brand">
        <cf_nav active="login">
            <cf_navItem id="" label="Mapa" href="../">

            <cf_navItem id="tabela" label="Tabelas" href="../index.cfm?fuseAction=tabela.main">

            <cf_navItem id="admin" label="Admin" href="./">

            <cf_navItem id="login" label="Login" href="./index.cfm?fuseAction=home.login">

            <cf_navItem><a id="theme-switch" href="#" title="Light/Dark" data-var-name="ft-theme"><i class="fa-solid fa-circle-half-stroke"></i></a></cf_navItem>
        </cf_nav>
    </cf_layoutArea>

    <cf_layoutArea id="headerContent" insertafter="##nav" class="pull-right">
    </cf_layoutArea>

    <cf_htmlhead>
        <link rel="icon" type="image/x-icon" href="../images/icon.png">
    </cf_htmlhead>
    <style>
        .form-actions{
            margin: 0;
            padding: 0;
            padding-top: 15px;
        }
        #btnSubmit-loginForm, #btnReset-loginForm {
            width: 30%;
            font-size: 16px;
        }
        legend{
            font-size: 26px !important;
            font-weight: bold !important;
        }
        .required-fields-msg{
            display: none;
        }
    </style>
    <center>
        <div class="well" style="width: 25%; margin-top: 8%; padding: 0 !important;">
             <cf_form ajax silent action="" method="post" id="loginForm" title="Login">
                <cf_input type="email" name="email" id="email" label="Email" newline required>
                <cf_input type="password" name="password" id="password" label="Senha" required>
            </cf_form>
        </div>
    </center>
    <!--- Tema dark --->
    <script src="../javascript/theme-switch/theme-switch.js"></script>

</cf_layout>

<script src="https://cdnjs.cloudflare.com/ajax/libs/crypto-js/4.1.1/crypto-js.min.js"></script>

<script type="text/javascript" language="javascript">
    function hash(text) {
        return CryptoJS.SHA256(text).toString(CryptoJS.enc.Hex);
    }
    $(document).ready(function () { // Execute after the DOM is ready
        // Form Submission Login
        $(document).on('submitend.cf_form', '#loginForm', function (event, data) {
            let email = hash($('#email').val());
            let password = hash($('#password').val());
            let url = `./login/act_login.cfm?email=${email}&password=${password}`;
            $.ajax({
				url: url,
				type: 'POST',
				error: function (jqXHR, textStatus, errorThrown) {
					errorThrown = jqXHR.getResponseHeader("customMessage") || errorThrown;
					$(document).trigger('error.application', errorThrown);
				},
				success: function (responseData) {
                    if (responseData.trim() === "firstAccess") {
                        // redirect to the definitive password setup page
                        window.location.href = './login/dsp_definitive_pwd.cfm';
                    } else {
                        $(document).trigger('success.application', responseData.trim());
                        // Redirect to the home page after successful login
                        window.location.href = '../admin';
                    }
                }
            });
        });
    });
</script>
