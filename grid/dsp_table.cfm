<cf_breadcrumb id="treeBC" title="<i class='fa fa-angle-double-left' aria-hidden='true'></i> Lista de Árvores" hideSingle="true">
    <div class="row-fluid">
        <div id="treeFilterDiv" class="span3" style="padding-left: 25px; padding-right: -25px;">
            <cf_form ajax id="treeFilterForm" title="Filtro" silent>

                <cf_select name="filter_specie_name" label="Espécie" multiple queryposition="below" query="q_species_list" class="input-large" newline />

                <cf_select name="filter_height" label="Altura" multiple queryposition="below" query="q_height_list" class="input-large" newline />

                <cf_select name="filter_conservation_status" label="Status de Conservação" multiple queryposition="below" query="q_conservation_list" class="input-large" newline />

                <cf_select name="filter_pests" label="Pragas" multiple queryposition="below" query="q_pests_list" class="input-large" newline />

                <cf_select name="filter_conflict" label="Conflito" multiple queryposition="below" query="q_conflict_list" class="input-large" newline />

                <cf_select name="filter_urban_structure" label="Estrutura Urbana" multiple queryposition="below" query="q_urban_structure_list" class="input-large" newline />

                <cf_select name="filter_injury" label="Danos" multiple queryposition="below" query="q_injury_list" class="input-large" newline />

                <cf_input name="filter_latitude" label="Latitude" class="input-large" placeholder="-22.1234" type="number" newline>

                <cf_input name="filter_longitude" label="Longitude" class="input-large" placeholder="-43.1234" type="number" newline>

                <cf_input name="filter_search" label="Pesquisar" class="input-large" placeholder="Digite para buscar...">

                <button id="btnSubmit_Gridform" class="btn btn-primary" name="btnSubmit" type="submit"><i class="fa-solid fa-magnifying-glass"></i> Filtrar</button>

            </cf_form>

            <table class="table table-condensed">
                <thead>
                    <th>Status de Conservação:</th>
                </thead>
                <tbody>
                    <tr class="success"><td>Ótimo</td></tr>
                    <tr class="success muted"><td>Bom</td></tr>
                    <tr class="warning"><td>Regular</td></tr>
                    <tr class="error muted"><td>Péssimo</td></tr>
                    <tr class="error"><td>Morto</td></tr>
                </tbody>
            </table>
        </div>

        <div id="treeGridDiv" class="span9" style="padding-left: 25px; padding-right: 25px;">
            <cfsavecontent variable="tableTitle">
                <cfoutput>
                    <button class="btn cf_tooltip active" title="Exibir/Ocultar Filtros" data-placement="right" id="filterBtnGrid"><i class="fa fa-filter"></i></button>&nbsp;Lista de Árvores
                </cfoutput>
            </cfsavecontent>

            <cf_grid name="treeGrid"
                title="#tableTitle#" selectMode="edit" style="" search="true" edit="no" delete="no" insert="no"
                bind="url:index.cfm?fuseAction=#fusebox.thisCircuit#.getlist&#variables.query_string#&s={cfgridsearchstring}&sortcol={cfgridsortcolumn}&sortdir={cfgridsortdirection}&page={cfgridpage}&pagesize={cfgridpagesize}"
                recordCountBind="url:index.cfm?fuseaction=#fusebox.thisCircuit#.getList&columnList=count&#variables.query_string#&s={cfgridsearchstring}"
                recordCountMsg="{cont} records"
                pagesize="12" sortColumn="id" sortDirection="DESC" preservePageOnSort="true">

                <cf_gridcolumn width="30" name="id" header="##" display="true" edit="false">
                <cf_gridcolumn width="150" header="Espécie" name="species_name">
                    <value>
                        <acronym class="cf_tooltip" title="{species_description}">{species_name}</acronym>
                    </value>
                </cf_gridcolumn>
                <cf_gridcolumn width="100" header="DAP (cm)" name="tree_dap_cm">
                <cf_gridcolumn width="100" header="Altura (m)" name="height_desc">
                <cf_gridcolumn width="150" header="Status de Conservação" name="conservation_status_desc">
                <cf_gridcolumn width="150" header="Pragas" name="pests_desc">
                <cf_gridcolumn width="150" header="Conflito" name="conflict_desc">
                <cf_gridcolumn width="150" header="Lesão" name="injury_desc">
                <cf_gridcolumn width="150" header="Exposição das Raízes" name="tree_root_exposure" value="{tree_root_exposureFormatted}">
                <cf_gridcolumn width="150" header="Área Livre para Pedestres" name="tree_pedestrian_free_area">
                <cf_gridcolumn width="150" header="Estrutura Urbana" name="urban_structure_desc">
                <cf_gridcolumn width="150" header="Manejo Recomendado" name="recomended_management_list">
                <cf_gridcolumn width="300" header="Endereço" name="tree_address">
                    <value>
                        <a href="https://www.google.com/maps/?q={lat},{lng}" target="blank" style="color:#888">Google Maps <small><i class="fa-solid fa-up-right-from-square"></i></small></a><br>
                        <a href="https://www.waze.com/ul?ll={lat},{lng}&navigate=yes" target="blank" style="color:#888">Waze <small><i class="fa-solid fa-up-right-from-square"></i></small></a>
                    </value>
                </cf_gridcolumn>

                <cfoutput>
                    <row-actions>
                        <li class="nav-header">Árvore {id} <small class="muted">{species_name}</small></li>
                        <li class="divider"></li>
                        <li class="li-breadcrumb default-action" data-title="<span class='muted'>Árvore {id} <small class='muted'>{species_name}</small></span>"
                            data-seq="{id}" data-bc="treeBC" rel="./?arvore={id}">
                            <a href="##"><i class="fa-solid fa-magnifying-glass"></i>&nbsp;Detalhes</a>
                        </li>
                    </row-actions>
                </cfoutput>

                <row-class>{tree_class}</row-class>

                <cf_gridbutton name="btnExportTree" type="extra" id="btnExportTreeGrid" class="btnExport btn-success" rel="index.cfm?fuseaction=#fusebox.thisCircuit#.export&#variables.query_string#" value="<i class=""fa fa-download""></i> Exportar">
                <cfif isAdmin>
                    <cf_gridbutton name="btnImportTree" type="extra" class="import form-dialog-link" id="importBtn" value="<i class='fa-solid fa-upload'></i> Importar" rel="./admin/index.cfm?fuseAction=home.import&#variables.query_string#">
                    <cf_gridbutton name="btnTemplate" type="extra" id="btnTemplate" class="btnExport btn-success" rel="index.cfm?fuseaction=#fusebox.thisCircuit#.template&#variables.query_string#" value="<i class=""fa fa-download""></i> Template">
                </cfif>
            </cf_grid>
        </div>
    </div>
</cf_breadcrumb>
