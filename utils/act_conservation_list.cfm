<cftry>
    <cfif isDefined("attributes.pagesize") AND len(attributes.pagesize)>
        <cfset attributes.page = (isDefined("attributes.page") AND len(attributes.page)) ? attributes.page : 1>
        <cfset attributes.offset = (attributes.page - 1) * attributes.pageSize>
    </cfif>

    <cfquery name="q_conservation_list" datasource="#request.dsn#">
        SELECT
            conservation_status_id,
            conservation_status_desc,
            CASE conservation_status_id
                WHEN 1 THEN 'success muted' -- Bom
                WHEN 2 THEN 'success'       -- Ótimo
                WHEN 3 THEN 'error'         -- Morto
                WHEN 4 THEN 'error muted'   -- Péssimo
                WHEN 5 THEN 'warning'       -- Regular
                ELSE ''
            END AS classStyle
          FROM	conservation_status
        <cfif isDefined("attributes.s") AND len(attributes.s)>
            WHERE lower(conservation_status_desc) LIKE '%#attributes.s#%'
        </cfif>
      ORDER BY	conservation_status_desc ASC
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
