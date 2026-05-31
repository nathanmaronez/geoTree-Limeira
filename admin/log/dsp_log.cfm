<div style="margin: 25px;">
    <cf_grid name="logGrid"
        title="Log" selectMode="browser" seacrh="false"
        bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getLogList&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
        recordCountBind="url:index.cfm?fuseaction=#fusebox.thisCircuit#.getLogList&columnList=count&#variables.query_string#&s={cfgridsearchstring}"
        recordCountMsg="{cont} records"
        pagesize="10" sortColumn="log_id" sortDirection="DESC" preservePageOnSort="true">

        <cf_gridcolumn width="50" name="log_id" header="ID">
        <cf_gridcolumn width="200" header="Usuário" name="log_user_id" value="{user_name}">
        <cf_gridcolumn width="200" header="Data" name="log_date_formatted">
        <cf_gridcolumn width="" header="Conteudo" name="log_content" class="json">
    </cf_grid>
</div>
