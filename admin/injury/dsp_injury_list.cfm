<cf_grid name="injuryGrid"
    title="" selectMode="#selectMode#" style="width:60%"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getInjuryList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updateInjury"
    pagesize="10" sortColumn="injury_desc" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="injury_id" header="##" display="true" edit="false">
    <cf_gridcolumn width="300" header="Tipo de Lesão" name="injury_desc">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>

</cf_grid>
