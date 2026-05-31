<cf_grid name="heightGrid"
    title="" selectMode="#selectMode#" style="width:60%"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getHeightList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updateHeight"
    pagesize="10" sortColumn="height_desc" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="height_id" header="##" display="true" edit="false">
    <cf_gridcolumn width="300" header="Altura" name="height_desc">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>
</cf_grid>
