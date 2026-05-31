<cf_htmlhead>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
</cf_htmlhead>

<cfparam name="appName" default="Login"/>
<cfparam name="Request.progSeq" default="0">

<cf_layout title="#appName#">

    <cf_layoutArea id="nav" insertafter=".brand">
        <cf_nav>
            <cf_navItem><a id="theme-switch" href="#" title="Light/Dark" data-var-name="ft-theme"><i class="fa-solid fa-circle-half-stroke"></i></a></cf_navItem>
        </cf_nav>
    </cf_layoutArea>

    <cf_layoutArea id="headerContent" insertafter="##nav" class="pull-right">
    </cf_layoutArea>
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
        .error {
            color: red;
            font-size: 13px;
            margin-bottom: 10px;
        }
    </style>
    <!--- Tema dark --->
    <script src="../../javascript/theme-switch/theme-switch.js"></script>

</cf_layout>

<center>
    <div class="well" style="width: 25%; margin-top: 8%; padding: 0 !important;">
        <div id="erro" class="error"></div>
        <cf_form ajax silent action="" method="post" id="senhaForm" title="Redefinir Senha">
            <!--- <input type="hidden" name="user_id" id="user_id" value="<cfoutput>#Hash(session.user_email, "SHA-256")#</cfoutput>" /> --->
            <input type="hidden" name="user_email" id="user_email" value="<cfoutput>#Hash(session.user_email, "SHA-256")#</cfoutput>" />
            <cf_input type="password" name="novaSenha" id="novaSenha" label="Nova Senha" required newline>
            <cf_input type="password" name="confirmaSenha" id="confirmaSenha" label="Confirmação da Nova Senha" required newline>
        </cf_form>
    </div>
</center>

<script src="https://cdnjs.cloudflare.com/ajax/libs/crypto-js/4.1.1/crypto-js.min.js"></script>

<script type="text/javascript" language="javascript">
    $(document).ready(function () { // Execute after the DOM is ready
        // Form Submission Login
        $(document).on('submitend.cf_form', '#senhaForm', function (event, data) {
            if (!validarSenha()) {
                return;
            }
            let user_email = $('#user_email').val();
            let user_pswd = hash($('#novaSenha').val());
            let url = `./act_pswd_upd.cfm?user_email=${user_email}&user_pswd=${user_pswd}`;
            $.ajax({
				url: url,
				type: 'POST',
				error: function (jqXHR, textStatus, errorThrown) {
					errorThrown = jqXHR.getResponseHeader("customMessage") || errorThrown;
					$(document).trigger('error.application', errorThrown);
				},
				success: function (responseData) {
                    $(document).trigger('success.application', responseData);
                    // Redirect to the home page after successful login
                    window.location.href = '../';
                }
            });
        });
    });

    function hash(text) {
        return CryptoJS.SHA256(text).toString(CryptoJS.enc.Hex);
    }

    function validarSenha() {
        const senha = document.getElementById("novaSenha").value;
        const confirmacao = document.getElementById("confirmaSenha").value;
        const regexSenhaForte = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$/;

        let mensagemErro = "";

        if (!regexSenhaForte.test(senha)) {
            mensagemErro += "A senha deve ter no mínimo 8 caracteres, incluindo maiúsculas, minúsculas, números e caracteres especiais.<br>";
        }

        if (senha !== confirmacao) {
            mensagemErro += "A confirmação deve ser igual à nova senha.<br>";
        }

        if (mensagemErro !== "") {
            document.getElementById("erro").innerHTML = mensagemErro;
            return false;
        }

        return true;
    }
</script>
