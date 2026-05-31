<cftry>
    <cfif isDefined("attributes.pagesize") AND len(attributes.pagesize)>
        <cfset attributes.page = (isDefined("attributes.page") AND len(attributes.page)) ? attributes.page : 1>
        <cfset attributes.offset = (attributes.page - 1) * attributes.pageSize>
    </cfif>

    <cfquery name="q_urban_structure_list" datasource="#request.dsn#">
        SELECT
            urban_structure_id,
            urban_structure_desc
          FROM	urban_structure
        <cfif isDefined("attributes.s") AND len(attributes.s)>
            WHERE lower(urban_structure_desc) LIKE '%#attributes.s#%'
        </cfif>
      ORDER BY	urban_structure_desc ASC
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
