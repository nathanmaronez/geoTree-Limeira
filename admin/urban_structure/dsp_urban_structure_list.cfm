<cf_grid name="urbanStructureGrid"
    title="" selectMode="#selectMode#" style="width:60%"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getUrbanStructureList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updateUrbanStructure"
    pagesize="10" sortColumn="urban_structure_desc" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="urban_structure_id" header="##" display="true" edit="false">
    <cf_gridcolumn width="300" header="Estrutura Urbana" name="urban_structure_desc">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>

</cf_grid>
