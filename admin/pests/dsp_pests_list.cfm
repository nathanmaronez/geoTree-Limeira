<cf_grid name="pestsGrid"
    title="" selectMode="#selectMode#" style="width:60%"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getPestsList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updatePests"
    pagesize="10" sortColumn="pests_desc" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="pests_id" header="##" display="true" edit="false">
    <cf_gridcolumn width="300" header="Local do Ataque" name="pests_desc">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>

</cf_grid>
