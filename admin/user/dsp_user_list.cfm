<cf_grid name="userGrid"
    title="" selectMode="#selectMode#" style="width:80%"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getUserList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updateUser"
    pagesize="10" sortColumn="user_name" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="user_id" header="##" display="true" edit="false">
    <cf_gridcolumn width="300" header="Nome" name="user_name">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>
    <cf_gridcolumn width="300" header="Email" name="user_email">
        <editor>
            <cf_input type="email" required>
        </editor>
    </cf_gridcolumn>
    <cf_gridcolumn width="300" header="Status" name="user_status">
        <value>
            {user_status_formatted}
        </value>
        <editor>
            <cf_select required selected="{user_status}">
                <option value="1">Ativo</option>
                <option value="0">Desativado</option>
            </cf_select>
        </editor>
    </cf_gridcolumn>
    <cf_gridcolumn width="300" header="Perfil de Acesso" name="user_profile_id">
        <value>
            {profile_name}
        </value>
        <editor>
            <cf_select selected="{user_profile_id}" query="q_profile_list" required />
        </editor>
    </cf_gridcolumn>
    <cf_gridcolumn width="300" header="Data de cadastro" name="user_created" value="{user_created_formatted}" edit="false">
    <cf_gridcolumn width="300" header="Ultima modificação" name="user_last_updated" value="{user_last_updated_formatted}" edit="false">
</cf_grid>
