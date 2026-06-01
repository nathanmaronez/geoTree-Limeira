<cftransaction isolation="read_uncommitted">
    <cfloop array="#attributes.affectedData#" index="iRow">
        <cftry>
            <cfif iRow.action EQ "I">
                <cfquery name="insert_tree" datasource="#request.dsn#">
                    INSERT INTO trees(
                        tree_latitude,
                        tree_longitude,
                        tree_species_id,
                        tree_dap_cm,
                        tree_height_id,
                        tree_conservation_status_id,
                        tree_pests_id,
                        tree_root_exposure,
                        tree_conflict_id,
                        tree_pedestrian_free_area,
                        tree_urban_structure_id,
                        tree_injury_id
                    ) VALUES (
                        <cfqueryparam value="#iRow.tree_latitude#" cfsqltype="CF_SQL_DOUBLE">,
                        <cfqueryparam value="#iRow.tree_longitude#" cfsqltype="CF_SQL_DOUBLE">,
                        <cfqueryparam value="#iRow.tree_species_id#" cfsqltype="CF_SQL_INTEGER">,
                        <cfqueryparam value="#iRow.tree_dap_cm#" cfsqltype="CF_SQL_DOUBLE">,
                        <cfqueryparam value="#iRow.tree_height_id#" cfsqltype="CF_SQL_INTEGER">,
                        <cfqueryparam value="#iRow.tree_conservation_status_id#" cfsqltype="CF_SQL_INTEGER">,
                        <cfqueryparam value="#iRow.tree_pests_id#" cfsqltype="CF_SQL_INTEGER">,
                        <cfqueryparam value="#iRow.tree_root_exposure#" cfsqltype="CF_SQL_BOOLEAN">,
                        <cfqueryparam value="#iRow.tree_conflict_id#" cfsqltype="CF_SQL_INTEGER">,
                        <cfqueryparam value="#iRow.tree_pedestrian_free_area#" cfsqltype="CF_SQL_VARCHAR">,
                        <cfqueryparam value="#iRow.tree_urban_structure_id#" cfsqltype="CF_SQL_INTEGER">,
                        <cfqueryparam value="#iRow.tree_injury_id#" cfsqltype="CF_SQL_INTEGER">
                    );
                </cfquery>

                <!--- get tree ID inserted --->
                <cfquery name="get_inserted_tree_id" datasource="#request.dsn#">
                    SELECT *
                    FROM trees
                    JOIN tree_species ON species_id = tree_species_id
                    JOIN height ON height_id = tree_height_id
                    JOIN conservation_status ON conservation_status_id = tree_conservation_status_id
                    JOIN pests ON pests_id = tree_pests_id
                    JOIN conflict ON conflict_id = tree_conflict_id
                    JOIN urban_structure ON urban_structure_id = tree_urban_structure_id
                    JOIN injury ON injury_id = tree_injury_id
                    WHERE tree_latitude = #iRow.tree_latitude#
                    AND tree_longitude = #iRow.tree_longitude#
                    AND tree_species_id = #iRow.tree_species_id#
                    ORDER BY tree_id DESC
                    LIMIT 1;
                </cfquery>

                <cfset LOCAL = {
                    tabela = "Árvore",
                    acao = "Insert",
                    dados = {
                        ID = get_inserted_tree_id.tree_id,
                        Latitude = get_inserted_tree_id.tree_latitude,
                        Longitude = get_inserted_tree_id.tree_longitude,
                        Especie = get_inserted_tree_id.species_name,
                        DAP_cm = get_inserted_tree_id.tree_dap_cm,
                        Altura = get_inserted_tree_id.height_desc,
                        StatusConservacao = get_inserted_tree_id.conservation_status_desc,
                        Pragas = get_inserted_tree_id.pests_desc,
                        ExposicaoRaizes = get_inserted_tree_id.tree_root_exposure,
                        Conflito = get_inserted_tree_id.conflict_desc,
                        AreaLivrePedestre = get_inserted_tree_id.tree_pedestrian_free_area,
                        EstruturaUrbana = get_inserted_tree_id.urban_structure_desc,
                        Lesao = get_inserted_tree_id.injury_desc
                    }
                } />

                <!--- record log --->
                <cfset log_content = serializeJSON(LOCAL) />
                <cfquery name="" datasource="#request.dsn#">
                    INSERT INTO log (
                        log_user_id,
                        log_content
                    ) VALUES (
                        <cfqueryparam value="#session.user_id#" cfsqltype="CF_SQL_INTEGER">,
                        <cfqueryparam value="#log_content#" cfsqltype="CF_SQL_VARCHAR">
                    );
                </cfquery>

                <cfif isDefined("iRow.tree_recomended_management_id") and arrayLen(iRow.tree_recomended_management_id) GT 0>
                    <!--- insert tree recomended manegement --->
                    <cfloop array="#iRow.tree_recomended_management_id#" index="recomended_management_id">
                        <cfquery name="insert_tree_recomended_management" datasource="#request.dsn#">
                            INSERT INTO tree_recomended_management(
                                tree_recomended_management_tree_id,
                                tree_recomended_management_id
                            ) VALUES (
                                <cfqueryparam value="#get_inserted_tree_id.tree_id#" cfsqltype="CF_SQL_INTEGER">,
                                <cfqueryparam value="#recomended_management_id#" cfsqltype="CF_SQL_INTEGER">
                            );
                        </cfquery>
                    </cfloop>

                    <cfset LOCAL = {
                        tabela = "Árvore",
                        acao = "Insert",
                        dados = {
                            ID = get_inserted_tree_id.tree_id,
                            Latitude = get_inserted_tree_id.tree_latitude,
                            Longitude = get_inserted_tree_id.tree_longitude,
                            Especie = get_inserted_tree_id.species_name,
                            DAP_cm = get_inserted_tree_id.tree_dap_cm,
                            Altura = get_inserted_tree_id.height_desc,
                            StatusConservacao = get_inserted_tree_id.conservation_status_desc,
                            Pragas = get_inserted_tree_id.pests_desc,
                            ExposicaoRaizes = get_inserted_tree_id.tree_root_exposure,
                            Conflito = get_inserted_tree_id.conflict_desc,
                            AreaLivrePedestre = get_inserted_tree_id.tree_pedestrian_free_area,
                            EstruturaUrbana = get_inserted_tree_id.urban_structure_desc,
                            Lesao = get_inserted_tree_id.injury_desc
                        }
                    } />

                    <!--- record log --->
                    <cfset log_content = serializeJSON(LOCAL) />
                    <cfquery name="" datasource="#request.dsn#">
                        INSERT INTO log (
                            log_user_id,
                            log_content
                        ) VALUES (
                            <cfqueryparam value="#session.user_id#" cfsqltype="CF_SQL_INTEGER">,
                            <cfqueryparam value="#log_content#" cfsqltype="CF_SQL_VARCHAR">
                        );
                    </cfquery>
                </cfif>

            <cfelseif iRow.action EQ "U">
                <cfquery name="update_tree" datasource="#request.dsn#">
                    UPDATE	trees
                    SET	tree_latitude = <cfqueryparam value="#iRow.tree_latitude#" cfsqltype="CF_SQL_DOUBLE">,
                            tree_longitude = <cfqueryparam value="#iRow.tree_longitude#" cfsqltype="CF_SQL_DOUBLE">,
                            tree_species_id = <cfqueryparam value="#iRow.tree_species_id#" cfsqltype="CF_SQL_INTEGER">,
                            tree_dap_cm = <cfqueryparam value="#iRow.tree_dap_cm#" cfsqltype="CF_SQL_DOUBLE">,
                            tree_height_id = <cfqueryparam value="#iRow.tree_height_id#" cfsqltype="CF_SQL_INTEGER">,
                            tree_conservation_status_id = <cfqueryparam value="#iRow.tree_conservation_status_id#" cfsqltype="CF_SQL_INTEGER">,
                            tree_pests_id = <cfqueryparam value="#iRow.tree_pests_id#" cfsqltype="CF_SQL_INTEGER">,
                            tree_root_exposure = <cfqueryparam value="#iRow.tree_root_exposure#" cfsqltype="CF_SQL_BIT">,
                            tree_conflict_id = <cfqueryparam value="#iRow.tree_conflict_id#" cfsqltype="CF_SQL_INTEGER">,
                            tree_pedestrian_free_area = <cfqueryparam value="#iRow.tree_pedestrian_free_area#" cfsqltype="CF_SQL_VARCHAR">,
                            tree_urban_structure_id = <cfqueryparam value="#iRow.tree_urban_structure_id#" cfsqltype="CF_SQL_INTEGER">,
                            tree_injury_id = <cfqueryparam value="#iRow.tree_injury_id#" cfsqltype="CF_SQL_INTEGER">
                    WHERE	tree_id = <cfqueryparam value="#iRow.tree_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>

                <cfif isDefined("iRow.tree_recomended_management_id") and arrayLen(iRow.tree_recomended_management_id) GT 0>
                    <cfif arrayLen(iRow.tree_recomended_management_id) GT 0>
                        <cfquery name="insert_tree_recomended_management" datasource="#request.dsn#">
                            DELETE FROM tree_recomended_management
                                WHERE tree_recomended_management_tree_id = <cfqueryparam value="#iRow.tree_id#" cfsqltype="CF_SQL_INTEGER">;
                        </cfquery>

                        <!--- insert tree recomended manegement --->
                        <cfloop array="#iRow.tree_recomended_management_id#" index="recomended_management_id">
                            <cfquery name="insert_tree_recomended_management" datasource="#request.dsn#">
                                INSERT INTO tree_recomended_management(
                                    tree_recomended_management_tree_id,
                                    tree_recomended_management_id
                                ) VALUES (
                                    <cfqueryparam value="#iRow.tree_id#" cfsqltype="CF_SQL_INTEGER">,
                                    <cfqueryparam value="#recomended_management_id#" cfsqltype="CF_SQL_INTEGER">
                                );
                            </cfquery>
                        </cfloop>
                    </cfif>
                </cfif>

            <cfelseif iRow.action EQ "D">
                <cfquery name="delete_tree" datasource="#request.dsn#">
                    DELETE
                    FROM	trees
                    WHERE	tree_seq = <cfqueryparam value="#iRow.tree_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>
            </cfif>

            <cfcatch type="Database">
                <cftransaction action="rollback" />
                <cf_headerCustomMessage statuscode="599" statustext="#cfcatch.message#<br>#cfcatch.detail#">
                <cfexit>
            </cfcatch>
        </cftry>
    </cfloop>
</cftransaction>
