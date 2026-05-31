<cftry>
    <cfif isDefined("attributes.user_id") AND len(attributes.user_id)>
        <cfquery name="" datasource="geotree">
            UPDATE	users
               SET	user_name = <cfqueryparam value="#attributes.user_name#" cfsqltype="CF_SQL_VARCHAR">,
                    user_email = <cfqueryparam value="#attributes.user_email#" cfsqltype="CF_SQL_VARCHAR">,
                    user_last_updated = CURRENT_TIMESTAMP,
                    user_status = <cfqueryparam value="#attributes.user_status#" cfsqltype="CF_SQL_BIT">,
                    user_profile_id = <cfqueryparam value="#attributes.user_profile_id#" cfsqltype="CF_SQL_INTEGER">
             WHERE	user_id = <cfqueryparam value="#attributes.user_id#" cfsqltype="CF_SQL_INTEGER">
        </cfquery>
    <cfelse>
        <cftransaction>

            <cfquery name="" datasource="geotree">
                INSERT INTO users (
                    user_name,
                    user_email,
                    user_pswd,
                    user_status,
                    user_profile_id
                ) VALUES (
                    <cfqueryparam value="#attributes.user_name#" cfsqltype="CF_SQL_VARCHAR">,
                    <cfqueryparam value="#attributes.user_email#" cfsqltype="CF_SQL_VARCHAR">,
                    <cfqueryparam value="#attributes.user_pswd#" cfsqltype="CF_SQL_VARCHAR">,
                    <cfqueryparam value="#attributes.user_status#" cfsqltype="CF_SQL_BIT">,
                    <cfqueryparam value="#attributes.user_profile_id#" cfsqltype="CF_SQL_INTEGER">
                );
            </cfquery>

            <cf_identity datasource="geotree" ReturnVariable="attributes.user_id">

        </cftransaction>

        <cf_set_query_string
            Query_String="#variables.query_string#"
            AttrList="user_id"
            ValList="#attributes.user_id#">

    </cfif>

    <cfcatch>
        <cf_headerCustomMessage statuscode="599" statustext="#cfcatch.message#<br>#cfcatch.detail#">
        <cfexit>
    </cfcatch>
</cftry>
