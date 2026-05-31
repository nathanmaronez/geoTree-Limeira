<cftry>
    <cfif isDefined("attributes.pagesize") AND len(attributes.pagesize)>
        <cfset attributes.page = (isDefined("attributes.page") AND len(attributes.page)) ? attributes.page : 1>
        <cfset attributes.offset = (attributes.page - 1) * attributes.pageSize>
    </cfif>

    <cfquery name="q_recomended_management_list" datasource="#request.dsn#">
        SELECT
            recomended_management_id,
            recomended_management_desc
          FROM	recomended_management
        <cfif isDefined("attributes.s") AND len(attributes.s)>
            WHERE lower(recomended_management_desc) LIKE '%#attributes.s#%'
        </cfif>
      ORDER BY	recomended_management_desc ASC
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
