<cf_grid name="conflictGrid"
    title="" selectMode="#selectMode#" style="width:60%"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getConflictList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updateConflict"
    pagesize="10" sortColumn="conflict_name" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="conflict_id" header="##" display="true" edit="false">
    <cf_gridcolumn width="300" header="Local do Conflito" name="conflict_desc">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>

</cf_grid>
