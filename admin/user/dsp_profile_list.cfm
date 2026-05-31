<cf_grid name="profileGrid"
    title="" selectMode="#selectMode#" style="width:60%" insert="yes" delete="yes" edit="yes"
    bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getProfileList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
    onSave="url:index.cfm?fuseAction=#fusebox.thisCircuit#.updateProfile"
    pagesize="10" sortColumn="profile_name" sortDirection="ASC" preservePageOnSort="true">

    <cf_gridcolumn width="30" name="profile_id" header="##" display="false" edit="false">
    <cf_gridcolumn width="300" header="Perfil de Acesso" name="profile_name">
</cf_grid>
