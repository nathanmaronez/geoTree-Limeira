<div id="geoFilterDiv" class="pull-left" style="width: 360px;">
    <cf_form id="geoFilterForm" title="Filtro" ajax silent style="width:300px" action="index.cfm?fuseAction=#fusebox.thisCircuit#.getTrees&#variables.query_string#">

        <cf_select name="filter_specie_name" label="Espécie" multiple queryposition="below" query="q_species_list" class="input-large" newline />

        <cf_select name="filter_height" label="Altura" multiple queryposition="below" query="q_height_list" class="input-large" newline />

        <cf_select name="filter_conservation_status" label="Status de Conservação" multiple queryposition="below" query="q_conservation_list" class="input-large" newline />

        <cf_select name="filter_pests" label="Pragas" multiple queryposition="below" query="q_pests_list" class="input-large" newline />

        <cf_select name="filter_conflict" label="Conflito" multiple queryposition="below" query="q_conflict_list" class="input-large" newline />

        <cf_select name="filter_urban_structure" label="Estrutura Urbana" multiple queryposition="below" query="q_urban_structure_list" class="input-large" newline />

        <cf_select name="filter_injury" label="Danos" multiple queryposition="below" query="q_injury_list" class="input-large" newline />

        <!-- Switches para controlar mapa -->
        <cf_input type="checkbox" class="switch" switchLabels="On-Off" name="heatmapSwitch" label="Mapa de Calor" value="1" newline onchange="toggleHeatmap(this)">
        <cf_input type="checkbox" class="switch" switchLabels="On-Off" name="iconSwitch" label="Ícones" value="1" newline onchange="toggleIcons(this)">

        <cf_input name="filter_search" label="Pesquisar" class="input-large" placeholder="Digite para buscar...">
    </cf_form>
</div>
<div class="pull-left">
    <cfoutput>
        <button class="btn cf_tooltip" title="Exibir/Ocultar Filtros" data-placement="right" id="filterBtn"><i class="fa fa-filter"></i>&nbsp;&nbsp;&nbsp;Filtro</button>
    </cfoutput>
</div>

<!--- Mapa --->
<div id="geoMapDiv" data-lastUpdateUrl="index.cfm?fuseaction=home.setLastUpdate&geo_seq=">
    <script async
    src="https://maps.googleapis.com/maps/api/js?libraries=visualization,marker&key=AIzaSyCtEhoAhzbhh-4IBJny2dxyi3CK5WODBdI"></script>
    <script src="https://unpkg.com/deck.gl@latest/dist.min.js"></script>
    <div id="map-canvas" style="height: calc(100vh - 40px); width: 100%;"></div>
</div>

<div id="sidebar">
    <span id="closeBtn"><i class="fa-solid fa-xmark"></i> Fechar</span>
    <h2>Detalhes da Árvore</h2>
    <div id="info">Clique em um pin para ver detalhes.</div>
</div>

<script src="https://unpkg.com/@googlemaps/markerclusterer/dist/index.min.js"></script>

<cfif isDefined("attributes.geo_seq") AND isDefined("attributes.prog_seq")>
    <cfparam  name="attributes.cmpg_desc" default="">
    <cfparam  name="attributes.item" default="">
    <script type="text/javascript" charset="ISO-8859-1">
        $(".bc-panel").hide();
        $(function() {
            $("#geoBC").cf_breadcrumb("addLevel",
                "<cfoutput>[#q.item#]&nbsp;&nbsp;#q.cmpg_desc#</cfoutput>",
                "index.cfm?fuseaction=home.tabs&geoDetailsTab=geoDetails_action&geo_seq=<cfoutput>#attributes.geo_seq#&prog_seq=#attributes.prog_seq#</cfoutput>");
        });
    </script>
</cfif>

<!--- JS --->
<script src="./geoMap.js?<cfoutput>#variables.preventCache#</cfoutput>"></script>
