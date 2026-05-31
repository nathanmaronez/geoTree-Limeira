<cf_grid name="speciesGrid"
    title="" selectMode="#selectMode#" style="width:90%"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getSpeciesList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updateSpecies"
    pagesize="10" sortColumn="species_name" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="species_id" header="##" display="true" edit="false">
    <cf_gridcolumn width="300" header="Espécie" name="species_name">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>
    <cf_gridcolumn width="300" header="Descrição" name="species_description">
        <editor>
            <cf_input type="text" required>
        </editor>
    </cf_gridcolumn>

</cf_grid>
