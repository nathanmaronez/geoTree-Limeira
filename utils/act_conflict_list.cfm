<cftry>
    <cfif isDefined("attributes.pagesize") AND len(attributes.pagesize)>
        <cfset attributes.page = (isDefined("attributes.page") AND len(attributes.page)) ? attributes.page : 1>
        <cfset attributes.offset = (attributes.page - 1) * attributes.pageSize>
    </cfif>

    <cfquery name="q_conflict_list" datasource="#request.dsn#">
        SELECT DISTINCT
            conflict_id,
            conflict_desc
          FROM	conflict
        <cfif isDefined("attributes.s") AND len(attributes.s)>
            WHERE lower(conflict_desc) LIKE '%#attributes.s#%'
        </cfif>
      ORDER BY	conflict_desc ASC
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
