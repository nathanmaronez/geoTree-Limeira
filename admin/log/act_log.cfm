<cfparam name="attributes.columnList" default="*" />

<cftry>
    <cfif isDefined("attributes.pagesize") AND len(attributes.pagesize)>
        <cfset attributes.page = (isDefined("attributes.page") AND len(attributes.page)) ? attributes.page : 1>
        <cfset attributes.offset = (attributes.page - 1) * attributes.pageSize>
    </cfif>

    <cfquery name="q_log_list" datasource="#request.dsn#">
        SELECT
            <cfif attributes.columnList EQ "Count">
                count(*) AS cont
            <cfelse>
                l.log_id,
                l.log_content,
                u.user_id,
                u.user_name,
                u.user_status,
                CASE u.user_status
                    WHEN TRUE THEN 'Ativo'
                    ELSE 'Desativado'
                END AS user_status_formatted,
                p.profile_id,
                profile_name,
                TO_CHAR(l.log_date, 'DD/MM/YYYY HH24:MI:SS') AS log_date_formatted
            </cfif>
        FROM log l
        JOIN users u
            ON l.log_user_id = u.user_id
        JOIN profiles p
            ON u.user_profile_id = p.profile_id
        <cfif isDefined("attributes.s") AND len(attributes.s)>
            WHERE	(	lower(l.log_content) LIKE '%#attributes.s#%'
                    OR	lower(p.profile_name) LIKE '%#attributes.s#%'
                    OR	lower(u.user_name) LIKE '%#attributes.s#%'
                    )
        </cfif>
        <cfif attributes.columnList NEQ "Count">
            ORDER BY l.log_id DESC
            <cfif isDefined("attributes.pagesize") AND isDefined("attributes.page") AND attributes.pageSize>
                LIMIT #attributes.pageSize#
                OFFSET #attributes.offset#
            </cfif>
        </cfif>;
    </cfquery>

    <cfcatch>
        <cf_headerCustomMessage statuscode="599" statustext="#cfcatch.message#<br>#cfcatch.detail#">
        <cfabort>
    </cfcatch>
</cftry>
