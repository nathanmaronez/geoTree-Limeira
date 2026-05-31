<!--- Define o item do menu previamente selecionado --->
<cfparam name="selectedNavItem" default="#fusebox.circuit#" />
<cfset appName = "Censo Arbóreo Limeira" />

<cf_layout title="#appName#">

    <cf_import tags="cf_form,cf_grid">

    <cf_layoutArea id="nav" insertafter=".brand">
        <cf_nav active="#selectedNavItem#">
            <cf_navItem id="home" label="Mapa" href="./">

            <cf_navItem id="tabela" label="Tabela" href="./index.cfm?fuseAction=tabela.main">

            <cfif isDefined("session.user_id") AND len(session.user_id)>
                <cf_navItem id="admin" label="Admin">
                    <cf_nav>
                        <cf_navItem><a href="./admin">Base de Dados</a></cf_navItem>
                        <cf_navItem><a href="./admin/index.cfm?fuseAction=home.userControl"><cfoutput>Controle de Usuários</cfoutput></a></cf_navItem>
                        <cf_navItem><a href="./admin/index.cfm?fuseAction=home.log">Log</a></cf_navItem>
                    </cf_nav>
                </cf_navItem>
            <cfelse>
                <cf_navItem id="admin" label="Admin" href="./admin">
            </cfif>

            <cfif isDefined("session.user_id") AND len(session.user_id)>
                <cf_navItem id="logout" label="Logout" href="./admin/index.cfm?fuseAction=home.logout">
            <cfelse>
                <cf_navItem id="login" label="Login" href="./admin/index.cfm?fuseAction=home.login">
            </cfif>

            <cf_navItem><a id="theme-switch" href="#" title="Light/Dark" data-var-name="ft-theme"><i class="fa-solid fa-circle-half-stroke"></i></a></cf_navItem>
        </cf_nav>
    </cf_layoutArea>

    <cfset variables.key="AIzaSyCtEhoAhzbhh-4IBJny2dxyi3CK5WODBdI">

    <cf_htmlhead>
        <cfoutput>
            <meta charset="utf-8" />
            <link rel="icon" type="image/x-icon" href="./images/icon.png">
            <!--- CSS --->
            <link rel="stylesheet" href="./style.css?<cfoutput>#variables.preventCache#</cfoutput>">
            <link rel="stylesheet" href="./javascript/multiple-select/multiple-select.css" />
        </cfoutput>
    </cf_htmlhead>

    <cfoutput>#fusebox.layout#</cfoutput>


    <script src="./javascript/multiple-select/multiple-select.js"></script>

    <!--- JS --->
    <script src="./index.js?<cfoutput>#variables.preventCache#</cfoutput>"></script>

    <!--- Tema dark --->
    <script src="./javascript/theme-switch/theme-switch.js"></script>

    <!--- qrcode generator --->
    <script type="text/javascript" src="./javascript/jquery-qrcode/jquery.qrcode.min.js"></script>

</cf_layout>
