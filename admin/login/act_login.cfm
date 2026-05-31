<cfparam name="url.email" default="">
<cfparam name="url.password" default="">

<cftry>
    <!--- Consulta ao PostgreSQL --->
    <cfquery name="qUser" datasource="geotree">
        SELECT user_id, user_name, user_email, user_profile_id, user_pswd
        FROM users
        WHERE encode(sha256("user_email"::bytea), 'hex') = <cfqueryparam value="#url.email#" cfsqltype="cf_sql_varchar">
        AND user_pswd = <cfqueryparam value="#UCase(url.password)#" cfsqltype="cf_sql_varchar">
        AND user_status = true
    </cfquery>

    <cfif qUser.recordCount EQ 1>
        <!--- Cria sessão --->
        <cfset session.allowed = true>
        <cfif qUser.user_profile_id EQ 1>
            <cfset session.isAdmin = true>
        </cfif>
        <cfif qUser.user_profile_id EQ 2>
            <cfset session.isReadonly = true>
        </cfif>
        <cfif qUser.user_profile_id EQ 3>
            <cfset session.isEditor = true>
        </cfif>
        <cfset session.user_id = qUser.user_id>
        <cfset session.user_name = qUser.user_name>
        <cfset session.user_email = qUser.user_email>
        <cfset session.user_profile_id = qUser.user_profile_id>

        <cfif UCase(url.password) EQ Hash("0000", "SHA-256")>
            firstAccess
        <cfelse>
            <cfoutput><p>Bem-vindo, #session.user_name#!</p></cfoutput>
        </cfif>
    <cfelse>
        <cf_headerCustomMessage statuscode="598" statustext="Usuário ou senha inválidos.">
        <cfexit>
    </cfif>

    <cfcatch>
        <cf_headerCustomMessage statuscode="599" statustext="#cfcatch.message#<br>#cfcatch.detail#">
        <cfexit>
    </cfcatch>
</cftry>
