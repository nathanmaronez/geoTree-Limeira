<cfoutput>
    <div class="arvore-card well">
        <div class="arvore-header">
            <h2>Árvore: #qArvores.id#</h2>
        </div>

        <div class="arvore-info">
            <div>Nome Popular: <strong>#qArvores.species_name#</strong></div>
            <!--- <div>Nome Científico: <strong>#qArvores.species_description#</strong></div> --->
            <div>Descrição da Espécie: <strong>#qArvores.species_description#</strong></div>
            <div>DAP: <strong>#qArvores.tree_dap_cm#</strong></div>
            <div>Altura: <strong>#qArvores.height_desc#</strong></div>
            <div>Estado de Conservação: <strong>#qArvores.conservation_status_desc#</strong></div>
            <div>Pragas: <strong>#qArvores.pests_desc#</strong></div>
            <div>Conflitos: <strong>#qArvores.conflict_desc#</strong></div>
            <div>Estrutura Urbana: <strong>#qArvores.urban_structure_desc#</strong></div>
            <div>Lesões: <strong>#qArvores.injury_desc#</strong></div>
            <div>Gestão Recomendada: <strong>#qArvores.recomended_management_list#</strong></div>
            <div>Latitude: <strong>#qArvores.lat#</strong></div>
            <div>Longitude: <strong>#qArvores.lng#</strong></div>
            <div>Data da ultima atualização: <strong>#qArvores.last_update#</strong></div>
        </div>

        <div class="arvore-fotos">
            <div class="foto">
                <img src="#server.sharedfoldermap#/geoTrees/arvore/#qArvores.lat#_#qArvores.lng#_Arvore.jpg" alt="Árvore" class="img-fluid" width="200" onerror="this.style.display='none';">
                <img src="#server.sharedfoldermap#/geoTrees/folha/#qArvores.lat#_#qArvores.lng#_Folha.jpg" alt="Folha" class="img-fluid" width="200" onerror="this.style.display='none';">
            </div>
        </div>

        <!-- The Modal -->
        <div id="myModal" class="modalPhoto">
            <span class="close">&times;</span>
            <img class="modalPhoto-content" id="img01">
            <div id="caption"></div>
        </div>

        <button id="streetBtn" class="btn btn-info btnOpenMaps" rel="https://www.google.com/maps/?q=#qArvores.lat#,#qArvores.lng#"><i class="fa-regular fa-map"></i> Google Maps</button>
        <button id="wazeBtn" class="btn btn-info btnOpenMaps" rel="https://www.waze.com/ul?ll=#qArvores.lat#%2C#qArvores.lng#&navigate=yes"><i class="fa-brands fa-waze"></i> Waze</button>
    </div>

    <div id="qrcode" class="pull-right" data-url="http://localhost/tcc/?arvore=#qArvores.id#"></div>

    <script src="./javascript/details.js?<cfoutput>#variables.preventCache#</cfoutput>"></script>
</cfoutput>
