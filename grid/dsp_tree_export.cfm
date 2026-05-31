<cfset q_list = [] />

<cfloop query="q">
    <cfset arrayAppend(q_list, [
        '',
        q.lat,
        q.lng,
        q.species_name,
        q.tree_dap_cm,
        q.height_desc,
        q.conservation_status_desc,
        q.pests_desc,
        q.conflict_desc,
        q.injury_desc,
        q.tree_root_exposureFormatted,
        q.tree_pedestrian_free_area,
        q.urban_structure_desc,
        q.recomended_management_list,
        q.tree_address,
        q.species_description
    ]) />
</cfloop>

<cfscript>
    spreadsheet = CreateObject( "component", "components.developer.spreadsheet.Spreadsheet" ).init();

    columnNames = 'Resultado,' &
        'Latitude,' &
        'Longitude,' &
        'Especie,' &
        'DAP (cm),' &
        'Altura (m),' &
        'Status de Conservacao,' &
        'Pragas,' &
        'Conflito,' &
        'Lesão,' &
        'Exposição das Raízes,' &
        'Área Livre para Pedestres,' &
        'Estrutura Urbana,' &
        'Manejo Recomendado,' &
        'Endereco,' &
        'Descricao da Especie';

    // Cria a planilha com as tabs 'geoTree' e 'Instrucoes'
    workbook = spreadsheet.newXlsx("geoTree");

    spreadsheet.setActiveSheet( workbook=workbook, sheetNumber=1 );

    // Header principal
    spreadsheet.addRow(workbook=workbook, data=columnNames);

    //  Usa os dados da query "q" para adicionar linhas aa tab
    spreadsheet.addRows(workbook=workbook, data=q_list, includeQueryColumnNames=false, ignoreQueryColumnDataTypes=false);

    //  Congela a primeira linha da tab - nomes das colunas
    spreadsheet.addFreezePane(workbook, 0, 1);

    //  Nomes das colunas em bold
    spreadsheet.formatRow(workbook, {bold: true }, 1);

    //  redimensiona as colunas em funcao dos conteudos
    for ( i=1 ; i<=spreadsheet.getColumnCount(workbook) ; i++ ) {
        spreadsheet.autoSizeColumn( workbook,i );
    }

    // Download da planilha
    spreadsheet.download(
        workbook=workbook,
        filename="geoTree",
        contentType="application/msexcel"
    );
</cfscript>
