<cf_grid name="conservationGrid"
    title="" selectMode="#selectMode#" style="width:60%"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getConservationList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updateConservation"
    pagesize="10" sortColumn="conservation_status_desc" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="conservation_status_id" header="##" display="true" edit="false">
    <cf_gridcolumn width="300" header="Status de Conservação" name="conservation_status_desc">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>
    <row-class>{classStyle}</row-class>
</cf_grid>
