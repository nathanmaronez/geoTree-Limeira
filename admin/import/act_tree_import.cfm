<cfscript>
    spreadsheet = CreateObject( "component", "components.developer.spreadsheet.Spreadsheet" ).init();

    sps = spreadsheet.createJavaObject("org.apache.poi.openxml4j.util.ZipSecureFile");
    sps.setMinInflateRatio(0);

    uploadResult = fileUpload(destination="#server.tempFolder#/tcc", nameconflict="makeunique", accept="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");

    q = spreadsheet.read(
        src="#server.tempFolder#/tcc/#uploadResult.serverFile#",
        format="query",
        includeBlankRows=false,
        queryColumnTypes='VARCHAR'
    );

    if(q.recordCount LT 2){
        errorMessage = "Arquivo vazio ou com formato inválido. Verifique o modelo de importação e tente novamente.";
        return;
    }

    workbook = spreadsheet.read(
        src="#server.tempFolder#/tcc/#uploadResult.serverFile#",
        fillMergedCellsWithVisibleValue=true,
        includeBlankRows=false,
        includeRichTextFormatting=true
    );

    errorMessage = "";
    dataInitialRow = 2;
    dataFinalRow = spreadsheet.getRowCount(workbook);

    // column   1   Results
    // column   2   Latitude
    // column   3   Longitude
    // column   4   Especie
    // column   5   DAP (cm)
    // column   6   Altura (m)
    // column   7   Status de Conservacao
    // column   8   Pragas
    // column   9   Conflito
    // column  10   Lesão
    // column  11   Exposição das Raízes
    // column  12   Área Livre para Pedestres
    // column  13   Estrutura Urbana
    // column  14   Manejo Recomendado

    column_list = [];
    column_list.append(['Results',
        'tree_latitude',
        'tree_longitude',
        'tree_species_id',
        'tree_dap_cm',
        'tree_height_id',
        'tree_conservation_status_id',
        'tree_pests_id',
        'tree_conflict_id',
        'tree_injury_id',
        'tree_root_exposure',
        'tree_pedestrian_free_area',
        'tree_urban_structure_id',
        'recomended_management_list'
    ],"true");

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

    lCol = q.rowData( rowNumber=1, format="array" ).toList();

    // Compara os headers da planilha com os headers esperados
    if (columnNames != lCol) {
        errorMessage = 'Colunas da planilha não correspondem às colunas esperadas. Verifique o modelo de importação e tente novamente.';
        return;
    }

    attributes.affectedData = []; // Armazena os dados como se viessem da grid
    validationErrors = []; // Armazena os resultados da validacao celula a celula
    results = []; // Armazena os resultados da validacao linha a linha

    q_tree_list = q

    // Valida as expressoes e popula affectedData
    q.each(function(row, i, recordset) {
        rowResults = "";
        if (i >= dataInitialRow) {
            rowData = {};
            row.each(function(key, value) {
                // Garante que o valor seja uma string para evitar erro de regex
                value = trim(value & "");
                // Pega a posicao da coluna
                j = key.mid(7, -1) * 1;

                if (j == 2) { // Latitude
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Latitude não pode estar em branco.'
                        });
                        tree_latitude = 0; // Atribui um valor padrão para evitar erros nas validações seguintes
                    } else {
                        rowData.tree_latitude = value;
                        tree_latitude = value;
                    }
                } else if (j == 3) { // Longitude
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: Longitude não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Longitude não pode estar em branco.'
                        });
                        tree_longitude = 0; // Atribui um valor padrão para evitar erros nas validações seguintes
                    } else {
                        rowData.tree_longitude = value;
                        tree_longitude = value;
                    }
                } else if (j == 4) { // Especie
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Especie não pode estar em branco.'
                        });
                    } else {
                        queryService = new query();
                        queryService.setDatasource("geotree");
                        queryService.setName("species_list");
                        q_species_list = queryService.execute(sql="SELECT species_id FROM tree_species WHERE species_name = '#value#'");

                        if(q_species_list.getPrefix().recordCount == 0) {
                            rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: '#value#' não encontrada na base de dados.", "|");
                            validationErrors.append({
                                row: i,
                                column: j,
                                message: "Especie '" & value & "' não encontrada na base de dados."
                            });
                            tree_species_id = 0; // Atribui um valor padrão para evitar erros nas validações seguintes
                        } else {
                            rowData.tree_species_id = q_species_list.getResult().species_id;
                            tree_species_id = q_species_list.getResult().species_id;
                        }
                    }
                } else if (j == 5) { // DAP (cm)
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'DAP (cm) não pode estar em branco.'
                        });
                    } else {
                        rowData.tree_dap_cm = value;
                    }
                } else if (j == 6) { // Altura
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Altura não pode estar em branco.'
                        });
                    } else {
                        queryService = new query();
                        queryService.setDatasource("geotree");
                        queryService.setName("height_list");
                        q_height_list = queryService.execute(sql="SELECT height_id FROM height WHERE height_desc = '#value#'");

                        if(q_height_list.getPrefix().recordCount == 0) {
                            rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: '#value#' não encontrada na base de dados.", "|");
                            validationErrors.append({
                                row: i,
                                column: j,
                                message: "Altura '" & value & "' não encontrada na base de dados."
                            });
                        } else {
                            rowData.tree_height_id = q_height_list.getResult().height_id;
                        }
                    }
                } else if (j == 7) {  // Estado de Conservacao
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Estado de Conservacao não pode estar em branco.'
                        });
                    } else {
                        queryService = new query();
                        queryService.setDatasource("geotree");
                        queryService.setName("conservation_list");
                        q_conservation_list = queryService.execute(sql="SELECT conservation_status_id FROM conservation_status WHERE conservation_status_desc = '#value#'");

                        if (q_conservation_list.getPrefix().recordCount == 0) {
                            rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: '#value#' não encontrado na base de dados.", "|");
                            validationErrors.append({
                                row: i,
                                column: j,
                                message: "Estado de Conservacao '" & value & "' não encontrado na base de dados."
                            });
                        } else {
                            rowData.tree_conservation_status_id = q_conservation_list.getResult().conservation_status_id;
                        }
                    }
                } else if (j == 8) { // Pestes
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Pestes não pode estar em branco.'
                        });
                    } else {
                        queryService = new query();
                        queryService.setDatasource("geotree");
                        queryService.setName("pests_list");
                        q_pests_list = queryService.execute(sql="SELECT pests_id FROM pests WHERE pests_desc = '#value#'");

                        if(q_pests_list.getPrefix().recordCount == 0) {
                            rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: '#value#' não encontrada na base de dados.", "|");
                            validationErrors.append({
                                row: i,
                                column: j,
                                message: "Peste '" & value & "' não encontrada na base de dados."
                            });
                        } else {
                            rowData.tree_pests_id = q_pests_list.getResult().pests_id;
                        }
                    }
                } else if (j == 9) { // Conflito
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Conflito não pode estar em branco.'
                        });
                    } else {
                        queryService = new query();
                        queryService.setDatasource("geotree");
                        queryService.setName("conflict_list");
                        q_conflict_list = queryService.execute(sql="SELECT conflict_id FROM conflict WHERE conflict_desc = '#value#'");

                        if(q_conflict_list.getPrefix().recordCount == 0) {
                            rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: '#value#' não encontrado na base de dados.", "|");
                            validationErrors.append({
                                row: i,
                                column: j,
                                message: "Conflito '" & value & "' não encontrado na base de dados."
                            });
                        } else {
                            rowData.tree_conflict_id = q_conflict_list.getResult().conflict_id;
                        }
                    }
                } else if (j == 10) { // Lesao
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Lesao não pode estar em branco.'
                        });
                    } else {
                        queryService = new query();
                        queryService.setDatasource("geotree");
                        queryService.setName("injury_list");
                        q_injury_list = queryService.execute(sql="SELECT injury_id FROM injury WHERE injury_desc = '#value#'");

                        if(q_injury_list.getPrefix().recordCount == 0) {
                            rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: '#value#' não encontrada na base de dados.", "|");
                            validationErrors.append({
                                row: i,
                                column: j,
                                message: "Lesao '" & value & "' não encontrada na base de dados."
                            });
                        } else {
                            rowData.tree_injury_id = q_injury_list.getResult().injury_id;
                        }
                    }
                } else if (j == 11) { // Exposisao das Raizes
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Exposisao das Raizes não pode estar em branco.'
                        });
                    } else {
                        if (lCase(value) == 'sim' OR lCase(value) == 's') {
                            rowData.tree_root_exposure = TRUE;
                        } else {
                            rowData.tree_root_exposure = FALSE;
                        }
                    }
                } else if (j == 12) { // Area Livre para Pedestres
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Area Livre para Pedestres não pode estar em branco.'
                        });
                    } else {
                        rowData.tree_pedestrian_free_area = value;
                    }
                } else if (j == 13) { // Estrutura Urbana
                    if (value == "") {
                        rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: não pode estar em branco.", "|");
                        validationErrors.append({
                            row: i,
                            column: j,
                            message: 'Estrutura Urbana não pode estar em branco.'
                        });
                    } else {
                        queryService = new query();
                        queryService.setDatasource("geotree");
                        queryService.setName("urban_structure_list");
                        q_urban_structure_list = queryService.execute(sql="SELECT urban_structure_id FROM urban_structure WHERE urban_structure_desc = '#value#'");

                        if(q_urban_structure_list.getPrefix().recordCount == 0) {
                            rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: '#value#' não encontrada na base de dados.", "|");
                            validationErrors.append({
                                row: i,
                                column: j,
                                message: "Estrutura Urbana '" & value & "' não encontrada na base de dados."
                            });
                        } else {
                            rowData.tree_urban_structure_id = q_urban_structure_list.getResult().urban_structure_id;
                        }
                    }
                } else if (j == 14) { // Manejo Recomendado
                    if (value != "") {
                        valueList = value.split("/");
                        recomendedManagementIds = [];
                        cfloop(array=valueList, index="item"){
                            queryService = new query();
                            queryService.setDatasource("geotree");
                            queryService.setName("recomended_management_list");
                            q_recomended_management_list = queryService.execute(sql="SELECT recomended_management_id FROM recomended_management WHERE recomended_management_desc = '#trim(item)#'");

                            if(q_recomended_management_list.getPrefix().recordCount == 0) {
                                rowResults = rowResults.listAppend("#lCol.listGetAt(j)#: '#trim(item)#' não encontrado na base de dados.", "|");
                                validationErrors.append({
                                    row: i,
                                    column: j,
                                    message: "'" & trim(item) & "' não encontrado na base de dados."
                                });
                            } else {
                                recomendedManagementIds.append(q_recomended_management_list.getResult().recomended_management_id);
                            }
                        }
                        rowData.tree_recomended_management_id = recomendedManagementIds;
                    }
                }
            });

            // Verifica se a combinacao de latitude, longitude e espécie já existe no banco de dados
            queryService = new query();
            queryService.setDatasource("geotree");
            queryService.setName("tree_list_check");
            q_tree_list_check = queryService.execute(sql="SELECT tree_id FROM trees WHERE tree_latitude = #tree_latitude# AND tree_longitude = #tree_longitude# AND tree_species_id = #tree_species_id#");

            if(q_tree_list_check.getPrefix().recordCount > 0) {
                rowData.tree_id = q_tree_list_check.getResult().tree_id;
                rowData.action = "U";
            } else {
                rowData.action = "I";
            }

            attributes.affectedData.append(rowData);
        }
        results.append(rowResults);
    });

    q_tree_list = QuerySlice(q_tree_list, dataInitialRow);

</cfscript>
