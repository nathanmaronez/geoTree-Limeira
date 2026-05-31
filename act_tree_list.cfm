<cfsetting enablecfoutputonly="Yes" showdebugoutput="No">

<cfif isDefined("attributes.arvore") AND len(attributes.arvore)>
    <cfset attributes.treeId = url.arvore>
</cfif>

<cfquery name="qArvores" datasource="#request.dsn#">
    SELECT
        tree_id as id,
        tree_latitude AS lat,
        tree_longitude AS lng
        <cfif isDefined("attributes.treeId") AND len(attributes.treeId)>
            ,
            tree_dap_cm || ' cm DAP' AS tree_dap_cm,
            tree_root_exposure,
            tree_pedestrian_free_area,

            tree_species_id,
            species_name,
            species_description,

            tree_height_id,
            height_desc,

            tree_conservation_status_id,
            conservation_status_desc,

            tree_pests_id,
            pests_desc,

            tree_conflict_id,
            conflict_desc,

            tree_urban_structure_id,
            urban_structure_desc,

            tree_injury_id,
            injury_desc,

            (SELECT
                string_agg(recomended_management_desc, ' / ')
                FROM tree_recomended_management
                JOIN recomended_management ON recomended_management_id = tree_recomended_management_id
                WHERE tree_recomended_management_tree_id = tree_id
            ) AS recomended_management_list,

            TO_CHAR(now(), 'DD/MM/YYYY HH24:MI:SS') AS last_update
        </cfif>

    FROM trees
    JOIN tree_species ON species_id = tree_species_id
    JOIN height ON height_id = tree_height_id
    JOIN conservation_status ON conservation_status_id = tree_conservation_status_id
    JOIN pests ON pests_id = tree_pests_id
    JOIN conflict ON conflict_id = tree_conflict_id
    JOIN urban_structure ON urban_structure_id = tree_urban_structure_id
    JOIN injury ON injury_id = tree_injury_id

    WHERE 1=1

    <cfif isDefined("attributes.treeId") AND len(attributes.treeId)>
        AND tree_id IN (#attributes.treeId#)
    </cfif>

    <cfif isDefined("attributes.filter_specie_name") AND len(attributes.filter_specie_name)>
        AND tree_species_id IN (#attributes.filter_specie_name#)
    </cfif>

    <cfif isDefined("attributes.filter_height") AND len(attributes.filter_height)>
        AND tree_height_id IN (#attributes.filter_height#)
    </cfif>

    <cfif isDefined("attributes.filter_conservation_status") AND len(attributes.filter_conservation_status)>
        AND tree_conservation_status_id IN (#attributes.filter_conservation_status#)
    </cfif>

    <cfif isDefined("attributes.filter_pests") AND len(attributes.filter_pests)>
        AND tree_pests_id IN (#attributes.filter_pests#)
    </cfif>

    <cfif isDefined("attributes.filter_conflict") AND len(attributes.filter_conflict)>
        AND tree_conflict_id IN (#attributes.filter_conflict#)
    </cfif>

    <cfif isDefined("attributes.filter_urban_structure") AND len(attributes.filter_urban_structure)>
        AND tree_urban_structure_id IN (#attributes.filter_urban_structure#)
    </cfif>

    <cfif isDefined("attributes.filter_injury") AND len(attributes.filter_injury)>
        AND tree_injury_id IN (#attributes.filter_injury#)
    </cfif>
</cfquery>

<cfif isDefined("attributes.arvore") AND len(attributes.arvore)>
<cfelse>
    <cfset result = []>
    <cfloop query="qArvores">
        <cfif isDefined("attributes.treeId") AND len(attributes.treeId)>
            <cfset arrayAppend(result, {
                "id" = qArvores.id,
                "lat" = qArvores.lat,
                "lng" = qArvores.lng,
                "tree_dap_cm" = qArvores.tree_dap_cm,
                "tree_root_exposure" = qArvores.tree_root_exposure,
                "tree_pedestrian_free_area" = qArvores.tree_pedestrian_free_area,
                "species_name" = qArvores.species_name,
                "species_description" = qArvores.species_description,
                "tree_height" = qArvores.height_desc,
                "conservation_status_desc" = qArvores.conservation_status_desc,
                "tree_pests" = qArvores.pests_desc,
                "tree_conflict" = qArvores.conflict_desc,
                "tree_urban_structure" = qArvores.urban_structure_desc,
                "injury_desc" = qArvores.injury_desc,
                "tree_recommended_management" = qArvores.recomended_management_list,
                "last_update" = qArvores.last_update
            })>
        <cfelse>
            <cfset arrayAppend(result, {
                "id" = qArvores.id,
                "lat" = qArvores.lat,
                "lng" = qArvores.lng
            })>
        </cfif>
    </cfloop>

    <cfcontent type="application/json">
    <cfoutput>#serializeJSON(result)#</cfoutput>
</cfif>
