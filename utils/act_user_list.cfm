<cftry>
    <cfif isDefined("attributes.pagesize") AND len(attributes.pagesize)>
        <cfset attributes.page = (isDefined("attributes.page") AND len(attributes.page)) ? attributes.page : 1>
        <cfset attributes.offset = (attributes.page - 1) * attributes.pageSize>
    </cfif>

    <cfquery name="q_user_list" datasource="#request.dsn#">
        SELECT
            u.user_id,
            u.user_name,
            u.user_email,
            u.user_status,
            CASE u.user_status
                WHEN TRUE THEN 'Ativo'
                ELSE 'Desativado'
            END AS user_status_formatted,
            u.user_created,
            u.user_last_updated,
            u.user_profile_id,
            p.profile_id,
            p.profile_name,
            TO_CHAR(u.user_created, 'DD/MM/YYYY HH24:MI:SS') AS user_created_formatted,
            TO_CHAR(u.user_last_updated, 'DD/MM/YYYY HH24:MI:SS') AS user_last_updated_formatted
        FROM users u
        JOIN profiles p
            ON u.user_profile_id = p.profile_id
        <cfif isDefined("attributes.s") AND len(attributes.s)>
            WHERE (lower(u.user_name) LIKE '%#attributes.s#%'
                OR lower(u.user_email) LIKE '%#attributes.s#%'
                OR lower(p.profile_name) LIKE '%#attributes.s#%'
            )
        </cfif>
        ORDER BY u.user_name ASC
        <cfif isDefined("attributes.pagesize") AND isDefined("attributes.page") AND attributes.pageSize>
            LIMIT #attributes.pageSize#
            OFFSET #attributes.offset#
        </cfif>;
    </cfquery>

    <cfcatch>
        <cf_headerCustomMessage statuscode="599" statustext="#cfcatch.message#<br>#cfcatch.detail#">
        <cfabort>
    </cfcatch>
</cftry>
