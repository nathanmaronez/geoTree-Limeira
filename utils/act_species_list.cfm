<cftry>
    <cfif isDefined("attributes.pagesize") AND len(attributes.pagesize)>
        <cfset attributes.page = (isDefined("attributes.page") AND len(attributes.page)) ? attributes.page : 1>
        <cfset attributes.offset = (attributes.page - 1) * attributes.pageSize>
    </cfif>

    <cfquery name="q_species_list" datasource="#request.dsn#">
        SELECT
            species_id,
            species_name,
            species_description
          FROM	tree_species
        <cfif isDefined("attributes.s") AND len(attributes.s)>
            WHERE (lower(species_name) LIKE '%#attributes.s#%' OR lower(species_description) LIKE '%#attributes.s#%')
        </cfif>
      ORDER BY	species_name ASC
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
