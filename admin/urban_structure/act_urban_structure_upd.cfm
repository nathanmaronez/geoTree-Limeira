<cfset arrGridData = deserializeJSON(attributes.affectedData) />

<cftransaction isolation="read_uncommitted">
    <cfloop array="#arrGridData#" index="iRow">
        <cftry>
            <cfset LOCAL = {} />
            <cfset LOCAL.tabela = "Estrutura Urbana" />
            <cfif iRow.action EQ "I">
                <cfquery name="" datasource="#request.dsn#">
                    INSERT INTO urban_structure
                        (	urban_structure_desc	)
                    VALUES
                        (	<cfqueryparam value="#iRow.urban_structure_desc#" cfsqltype="CF_SQL_VARCHAR">	)
                </cfquery>
                <cfset LOCAL.acao = "Insert" />
                <cfset LOCAL.dados = {
                    "Estrutura Urbana" = iRow.urban_structure_desc
                } />

            <cfelseif iRow.action EQ "U">
                <cfquery name="" datasource="#request.dsn#">
                    UPDATE	urban_structure
                    SET	urban_structure_desc = <cfqueryparam value="#iRow.urban_structure_desc#" cfsqltype="CF_SQL_VARCHAR">
                    WHERE	urban_structure_id = <cfqueryparam value="#iRow.urban_structure_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>
                <cfset LOCAL.acao = "Update" />
                <cfset LOCAL.dados = {
                    ID = iRow.urban_structure_id,
                    "Estrutura Urbana" = iRow.urban_structure_desc
                } />

            <cfelseif iRow.action EQ "D">
                <cfquery name="" datasource="#request.dsn#">
                    DELETE
                    FROM	urban_structure
                    WHERE	urban_structure_id = <cfqueryparam value="#iRow.urban_structure_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>
                <cfset LOCAL.acao = "Delete" />
                <cfset LOCAL.dados = {
                    ID = iRow.urban_structure_id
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
