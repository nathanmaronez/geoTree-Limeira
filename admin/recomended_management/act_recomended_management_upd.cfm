<cfset arrGridData = deserializeJSON(attributes.affectedData) />

<cftransaction isolation="read_uncommitted">
    <cfloop array="#arrGridData#" index="iRow">
        <cftry>
            <cfset LOCAL = {} />
            <cfset LOCAL.tabela = "Manejo Recomendado" />
            <cfif iRow.action EQ "I">
                <cfquery name="" datasource="#request.dsn#">
                    INSERT INTO recomended_management
                        (	recomended_management_desc	)
                    VALUES
                        (	<cfqueryparam value="#iRow.recomended_management_desc#" cfsqltype="CF_SQL_VARCHAR">	)
                </cfquery>
                <cfset LOCAL.acao = "Insert" />
                <cfset LOCAL.dados = {
                    manejo = iRow.recomended_management_desc
                } />

            <cfelseif iRow.action EQ "U">
                <cfquery name="" datasource="#request.dsn#">
                    UPDATE	recomended_management
                    SET	recomended_management_desc = <cfqueryparam value="#iRow.recomended_management_desc#" cfsqltype="CF_SQL_VARCHAR">
                    WHERE	recomended_management_id = <cfqueryparam value="#iRow.recomended_management_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>
                <cfset LOCAL.acao = "Update" />
                <cfset LOCAL.dados = {
                    ID = iRow.recomended_management_id,
                    manejo = iRow.recomended_management_desc
                } />

            <cfelseif iRow.action EQ "D">
                <cfquery name="" datasource="#request.dsn#">
                    DELETE
                    FROM	recomended_management
                    WHERE	recomended_management_id = <cfqueryparam value="#iRow.recomended_management_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>
                <cfset LOCAL.acao = "Delete" />
                <cfset LOCAL.dados = {
                    ID = iRow.recomended_management_id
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
