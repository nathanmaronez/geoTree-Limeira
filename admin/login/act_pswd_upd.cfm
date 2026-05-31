<cftry>
    <cfif isDefined("url.user_email") AND len(url.user_email)>
        <cfquery name="getUser" datasource="geotree">
            SELECT user_id
              FROM users
             WHERE encode(sha256("user_email"::bytea), 'hex') = <cfqueryparam value="#lCase(url.user_email)#" cfsqltype="CF_SQL_VARCHAR">
               AND user_pswd = <cfqueryparam value="#uCase(hash("0000", "SHA-256"))#" cfsqltype="CF_SQL_VARCHAR">
        </cfquery>
        <cfif getUser.recordCount EQ 1>
            <cfquery name="" datasource="geotree">
                UPDATE	users
                SET	user_pswd = <cfqueryparam value="#uCase(url.user_pswd)#" cfsqltype="CF_SQL_VARCHAR">,
                        user_last_updated = CURRENT_TIMESTAMP
                WHERE	encode(sha256("user_email"::bytea), 'hex') = <cfqueryparam value="#lCase(url.user_email)#" cfsqltype="CF_SQL_VARCHAR">;
            </cfquery>
        <cfelse>
            <cf_headerCustomMessage statuscode="597" statustext="A senha já foi redefinida.">
            <cfexit>
        </cfif>
    <cfelse>
        <cf_headerCustomMessage statuscode="598" statustext="Parâmetros insuficientes.">
        <cfexit>
    </cfif>

    <cfcatch>
        <cf_headerCustomMessage statuscode="599" statustext="#cfcatch.message#<br>#cfcatch.detail#">
        <cfexit>
    </cfcatch>
</cftry>
