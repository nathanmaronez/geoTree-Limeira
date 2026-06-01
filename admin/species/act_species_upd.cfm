<cfset arrGridData = deserializeJSON(attributes.affectedData) />

<cftransaction isolation="read_uncommitted">
    <cfloop array="#arrGridData#" index="iRow">
        <cftry>
            <cfset LOCAL = {} />
            <cfset LOCAL.tabela = "Especies de Arvores" />
            <cfif iRow.action EQ "I">
                <cfquery name="" datasource="#request.dsn#">
                    INSERT INTO tree_species
                        (	species_name, species_description	)
                    VALUES
                        (	<cfqueryparam value="#iRow.species_name#" cfsqltype="CF_SQL_VARCHAR">,
                            <cfqueryparam value="#iRow.species_description#" cfsqltype="CF_SQL_VARCHAR">	)
                </cfquery>

                <!--- Recupera o ID gerado na inserção --->
                <cfquery name="getNewId" datasource="#request.dsn#">
                    SELECT species_id
                        FROM tree_species
                        ORDER BY species_id DESC
                        LIMIT 1;
                </cfquery>

                <cfset LOCAL.acao = "Insert" />
                <cfset LOCAL.dados = {
                    Nome = iRow.species_name,
                    Descricao = iRow.species_description,
                    ID = getNewId.species_id
                } />

            <cfelseif iRow.action EQ "U">
                <cfquery name="" datasource="#request.dsn#">
                    UPDATE	tree_species
                    SET	species_name = <cfqueryparam value="#iRow.species_name#" cfsqltype="CF_SQL_VARCHAR">,
                        species_description = <cfqueryparam value="#iRow.species_description#" cfsqltype="CF_SQL_VARCHAR">
                    WHERE	species_id = <cfqueryparam value="#iRow.species_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>
                <cfset LOCAL.acao = "Update" />
                <cfset LOCAL.dados = {
                    ID = iRow.species_id,
                    Nome = iRow.species_name,
                    Descricao = iRow.species_description
                } />

            <cfelseif iRow.action EQ "D">
                <cfquery name="" datasource="#request.dsn#">
                    DELETE
                    FROM	tree_species
                    WHERE	species_id = <cfqueryparam value="#iRow.species_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>
                <cfset LOCAL.acao = "Delete" />
                <cfset LOCAL.dados = {
                    ID = iRow.species_id
                } />
            </cfif>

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

            <cfcatch type="Database">
                <cftransaction action="rollback" />
                <cf_headerCustomMessage statuscode="599" statustext="#cfcatch.message#<br>#cfcatch.detail#">
                <cfexit>
            </cfcatch>
        </cftry>
    </cfloop>
</cftransaction>
