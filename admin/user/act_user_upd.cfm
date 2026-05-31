<cfset arrGridData = deserializeJSON(attributes.affectedData) />

<cftransaction isolation="read_uncommitted">
    <cfloop array="#arrGridData#" index="iRow">
        <cftry>
            <cfset LOCAL = {} />
            <cfset LOCAL.tabela = "Usuario" />
            <cfif iRow.action EQ "I">
                <cfquery name="" datasource="#request.dsn#">
                    INSERT INTO users (
                        user_name,
                        user_email,
                        user_profile_id,
                        user_pswd
                    ) VALUES (
                        <cfqueryparam value="#iRow.user_name#" cfsqltype="CF_SQL_VARCHAR">,
                        <cfqueryparam value="#iRow.user_email#" cfsqltype="CF_SQL_VARCHAR">,
                        <cfqueryparam value="#iRow.user_profile_id#" cfsqltype="CF_SQL_INTEGER">,
                        <cfqueryparam value="#Hash("0000", "SHA-256")#" cfsqltype="CF_SQL_VARCHAR">
                    );
                </cfquery>
                <cfset LOCAL.acao = "Insert" />
                <cfset LOCAL.dados = {
                    Nome = iRow.user_name,
                    Email = iRow.user_email,
                    Perfil_ID = iRow.user_profile_id
                } />

                <!--- send mail --->
                <!--- <cf_mail
                    to="#iRow.user_email#"
                    cc="nathan.maronez@embraer.com.br"
                    from="no-reply@geotree.com.br>"
                    subject="Bem vindo ao GeoTree Limeira - Criação de Usuario"
                    developerEmail="nathan.maronez@embraer.com.br"
                    type="html"
                    >
                    <html>
                        <cfoutput>
                            Bem vindo ao GeoTree Limeira, #iRow.user_name#!<br><br>
                            Seu acesso foi criado com o email: #iRow.user_email# e senha padrão: 0000.<br>
                            Por favor, acesse o sistema e altere sua senha.<br><br>
                            <a href="http://localhost/tcc/admin/index.cfm?fuseAction=home.login">Acessar o sistema</a>
                        </cfoutput>
                    </html>
                </cf_mail> --->

            <cfelseif iRow.action EQ "U">
                <cfquery name="" datasource="#request.dsn#">
                    UPDATE users
                    SET user_name = <cfqueryparam value="#iRow.user_name#" cfsqltype="CF_SQL_VARCHAR">,
                        user_email = <cfqueryparam value="#iRow.user_email#" cfsqltype="CF_SQL_VARCHAR">,
                        user_last_updated = CURRENT_TIMESTAMP,
                        user_status = <cfqueryparam value="#iRow.user_status#" cfsqltype="CF_SQL_BIT">,
                        user_profile_id = <cfqueryparam value="#iRow.user_profile_id#" cfsqltype="CF_SQL_INTEGER">
                    WHERE user_id = <cfqueryparam value="#iRow.user_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>
                <cfset LOCAL.acao = "Update" />
                <cfset LOCAL.dados = {
                    ID = iRow.user_id,
                    Nome = iRow.user_name,
                    Email = iRow.user_email,
                    Status = iRow.user_status,
                    Perfil_ID = iRow.user_profile_id
                } />

            <cfelseif iRow.action EQ "D">
                <cfquery name="" datasource="#request.dsn#">
                    DELETE
                    FROM users
                    WHERE user_id = <cfqueryparam value="#iRow.user_id#" cfsqltype="CF_SQL_INTEGER">
                </cfquery>
                <cfset LOCAL.acao = "Delete" />
                <cfset LOCAL.dados = {
                    ID = iRow.user_id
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
