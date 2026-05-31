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
        'Manejo Recomendado';

    // Cria a planilha com as tabs 'geoTree' e 'Instrucoes'
    workbook = spreadsheet.newXlsx("geoTree");

    spreadsheet.setActiveSheet( workbook=workbook, sheetNumber=1 );

    // Header principal
    spreadsheet.addRow(workbook=workbook, data=columnNames);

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
        filename="geoTreeTemplate",
        contentType="application/msexcel"
    );
</cfscript>
