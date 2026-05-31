<cfset q_list = [] />

<cfloop query="q_tree_list">
    <cfset arrayAppend(q_list, [
        '#q_tree_list.column1#',
        '#q_tree_list.column2#',
        '#q_tree_list.column3#',
        '#q_tree_list.column4#',
        '#q_tree_list.column5#',
        '#q_tree_list.column6#',
        '#q_tree_list.column7#',
        '#q_tree_list.column8#',
        '#q_tree_list.column9#',
        '#q_tree_list.column10#',
        '#q_tree_list.column11#',
        '#q_tree_list.column12#',
        '#q_tree_list.column13#',
        '#q_tree_list.column14#'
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
        'Manejo Recomendado';

    // Cria a planilha com as tabs 'geoTree' e 'Instrucoes'
    workbook = spreadsheet.newXlsx("geoTree");

    spreadsheet.setActiveSheet( workbook=workbook, sheetNumber=1 );

    // Header principal
    spreadsheet.addRow(workbook=workbook, data=columnNames);

    //  Usa os dados da query "q_list" para adicionar linhas as tab
    spreadsheet.addRows(workbook=workbook, data=q_list, includeQueryColumnNames=false, ignoreQueryColumnDataTypes=false);

    //  Congela a primeira linha da tab - nomes das colunas
    spreadsheet.addFreezePane(workbook, 0, 1);

    //  Nomes das colunas em bold
    spreadsheet.formatRow(workbook, {bold: true }, 1);

    //  redimensiona as colunas em funcao dos conteudos
    for ( i=1 ; i<=spreadsheet.getColumnCount(workbook) ; i++ ) {
        spreadsheet.autoSizeColumn( workbook,i );
    }

    if (isDefined("validationErrors")) {
        if (validationErrors.len()) {
            // Formata as celulas com erro e adiciona os comentarios
            for (error in validationErrors) {
                spreadsheet.formatCell(workbook, { color: '##CC0000'}, error.row, error.column, false);
                spreadsheet.setCellComment(workbook, { comment: error.message }, error.row, error.column);
            }
            results.each(function(message, i) {
                if (i >= 2) spreadsheet.setCellValue(workbook, message, i, 1);
            });
            spreadsheet.write(
                workbook=workbook,
                filepath="#server.tempFolder#/tcc/geoTree.errors.xlsx",
                overwrite=true
            );

            // Cria o link para download da planilha com os erros
            writeOutput('
                <p class=""alert alert-block alert-error"">Erros foram encontrados durante a importa&ccedil;&atilde;o</p>
                O link abaixo aponta para uma planilha com as mensagens de erro para cada dado incorreto.<br/>
                Fa&ccedil;a o donwload, corrija os erros, e importe novamente.
            ');
            writeOutput('
                <h4>
                    <a href="' & server.tempFolderMap & '/tcc/geoTree.errors.xlsx?_=' & now() & '">
                        geoTree.errors.xlsx
                    </a>
                </h4>
            ');
        }
    } else {
        // Download da planilha
        spreadsheet.download(
            workbook=workbook,
            filename="geoTree",
            contentType="application/msexcel"
        );
    }
</cfscript>
