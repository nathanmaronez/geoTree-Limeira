<cfparam name="attributes.columnList" default="*" />

<cfif isDefined("attributes.arvore") AND len(attributes.arvore)>
    <cfset attributes.treeId = url.arvore>
</cfif>

<cfif isDefined("attributes.pagesize") AND len(attributes.pagesize)>
    <cfset attributes.page = (isDefined("attributes.page") AND len(attributes.page)) ? attributes.page : 1>
    <cfset attributes.offset = (attributes.page - 1) * attributes.pageSize>
</cfif>

<cfquery name="q" datasource="#request.dsn#">
    SELECT
        <cfif attributes.columnList EQ "Count">
            count(*) AS cont
        <cfelse>
            tree_id AS id,
            tree_latitude AS lat,
            tree_longitude AS lng,

            tree_dap_cm || ' cm DAP' AS tree_dap_cm,
            tree_pedestrian_free_area,

            tree_root_exposure,
            CASE
                WHEN tree_root_exposure = FALSE THEN 'Não'
                ELSE 'Sim'
            END AS tree_root_exposureFormatted,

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

            '' AS tree_address,

            CASE conservation_status_id
                WHEN 1 THEN 'success muted' -- Bom
                WHEN 2 THEN 'success'       -- Ótimo
                WHEN 3 THEN 'error'         -- Morto
                WHEN 4 THEN 'error muted'   -- Péssimo
                WHEN 5 THEN 'warning'       -- Regular
                ELSE ''
            END AS tree_class,

            (SELECT
                string_agg(recomended_management_desc, ' / ')
                FROM tree_recomended_management
                JOIN recomended_management ON recomended_management_id = tree_recomended_management_id
                WHERE tree_recomended_management_tree_id = tree_id
            ) AS recomended_management_list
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

    <cfif isDefined("attributes.filter_latitude") AND len(attributes.filter_latitude)>
        AND tree_latitude = #attributes.filter_latitude#
    </cfif>

    <cfif isDefined("attributes.filter_longitude") AND len(attributes.filter_longitude)>
        AND tree_longitude = #attributes.filter_longitude#
    </cfif>

    <cfif isDefined("attributes.filter_search") AND len(attributes.filter_search)>
         AND	(	species_name LIKE '%#attributes.filter_search#%'
                 OR species_description LIKE '%#attributes.filter_search#%'
                 OR height_desc LIKE '%#attributes.filter_search#%'
                 OR conservation_status_desc LIKE '%#attributes.filter_search#%'
                 OR pests_desc LIKE '%#attributes.filter_search#%'
                 OR conflict_desc LIKE '%#attributes.filter_search#%'
                 OR urban_structure_desc LIKE '%#attributes.filter_search#%'
                 OR injury_desc LIKE '%#attributes.filter_search#%'
                )
    </cfif>

    <cfif isDefined("attributes.s") AND len(attributes.s)>
         AND	(	species_name LIKE '%#attributes.s#%'
                 OR species_description LIKE '%#attributes.s#%'
                 OR height_desc LIKE '%#attributes.s#%'
                 OR conservation_status_desc LIKE '%#attributes.s#%'
                 OR pests_desc LIKE '%#attributes.s#%'
                 OR conflict_desc LIKE '%#attributes.s#%'
                 OR urban_structure_desc LIKE '%#attributes.s#%'
                 OR injury_desc LIKE '%#attributes.s#%'
                )
    </cfif>

    <cfif isDefined("attributes.sortCol") AND len(attributes.sortCol) AND attributes.columnList NEQ "Count">
      ORDER BY	#attributes.sortCol# #attributes.sortDir#
    </cfif>

    <cfif isDefined("attributes.pagesize") AND isDefined("attributes.page") AND attributes.pageSize>
        LIMIT #attributes.pageSize#
        OFFSET #attributes.offset#
    </cfif>
</cfquery>

<cfif isDefined("attributes.export") AND attributes.export EQ "true">
    <cfloop query="q">
        <!--- Consulta API de Reverse Geocoding para obter o endereço a partir das coordenadas (https://www.latlng.work/docs) --->
        <cfhttp
            url="https://api.latlng.work/reverse?lat=#q.lat#&lon=#q.lng#&api_key=latlng_9kolqg9m0obwcs2idxgkw9snx8egnwej"
            method="get"
            result="apiResponse">
        </cfhttp>

        <cfif isJSON(apiResponse.fileContent)>

            <!--- Converte o JSON em struct/array --->
            <cfset dados = DeserializeJSON(apiResponse.fileContent)>

            <cfset address = dados.features[1].properties.name
                & ", " & dados.features[1].properties.city
                & ", " & dados.features[1].properties.state
                & ", " & dados.features[1].properties.country
                & ", " & dados.features[1].properties.postcode>

            <cfset querySetCell(q, "tree_address", address, q.currentRow)>
        </cfif>
    </cfloop>
</cfif>
