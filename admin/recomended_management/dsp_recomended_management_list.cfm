<cf_grid name="recomendedManagementGrid"
    title="" selectMode="#selectMode#" style="width:60%"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getRecomendedManagementList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updateRecomendedManagement"
    pagesize="10" sortColumn="recomended_management_desc" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="recomended_management_id" header="##" display="true" edit="false">
    <cf_gridcolumn width="300" header="Manejo Recomendado" name="recomended_management_desc">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>

</cf_grid>
