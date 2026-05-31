<!--- Define o item do menu previamente selecionado --->
<cfparam name="selectedNavItem" default="#fusebox.circuit#" />
<cfset appName = "Censo Arbóreo Limeira" />

<cf_layout title="#appName#">

    <cf_import tags="cf_form,cf_grid">

    <cf_layoutArea id="nav" insertafter=".brand">
        <cf_nav active="#selectedNavItem#">
            <cf_navItem id="" label="Mapa" href="../">

            <cf_navItem id="tabela" label="Tabelas" href="../index.cfm?fuseAction=tabela.main">

            <cf_navItem id="home" label="Admin">
                <cf_nav>
                    <cf_navItem><a href="./">Base de Dados</a></cf_navItem>
                    <cf_navItem><a href="./index.cfm?fuseAction=home.userControl"><cfoutput>Controle de Usuários</cfoutput></a></cf_navItem>
                    <cf_navItem><a href="./index.cfm?fuseAction=home.log">Log</a></cf_navItem>
                </cf_nav>
            </cf_navItem>

            <cfif isDefined("session.user_id") AND len(session.user_id)>
                <cf_navItem id="logout" label="Logout" href="./index.cfm?fuseAction=home.logout">
            <cfelse>
                <cf_navItem id="login" label="Login" href="./index.cfm?fuseAction=home.login">
            </cfif>

            <!--- Tema Dark --->
            <cf_navItem><a id="theme-switch" href="#" title="Light/Dark" data-var-name="ft-theme"><i class="fa-solid fa-circle-half-stroke"></i></a></cf_navItem>
        </cf_nav>
    </cf_layoutArea>

    <cfset variables.preventCache = createUUID()>

    <cf_htmlhead>
        <cfoutput>
            <meta charset="utf-8" />
            <link rel="icon" type="image/x-icon" href="../images/icon.png">
            <!--- CSS --->
            <link rel="stylesheet" href="../style.css?<cfoutput>#variables.preventCache#</cfoutput>">
            <link rel="stylesheet" href="/customtags/javascript/jquery/addons/json-viewer/jquery.json-viewer.css">
        </cfoutput>
    </cf_htmlhead>

    <cfoutput>#fusebox.layout#</cfoutput>

    <!--- JS --->
    <script src="../javascript/admin.js?<cfoutput>#variables.preventCache#</cfoutput>"></script>

    <!--- Tema dark --->
    <script src="../javascript/theme-switch/theme-switch.js"></script><cf_htmlhead>
    <script type="text/javascript" src="/customtags/javascript/jquery/addons/json-viewer/jquery.json-viewer.js"></script>

</cf_layout>
