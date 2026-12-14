# Revisão prioritária — programação e rotinas auxiliares

## Proveniência e consolidação

Branches verificadas: decompiler e112a7344e9156a3b00d731cdc898424e7d5fad8, main 6d71e2628338a35b9429853f365157162c76d6c9 e audit/sorteio-readonly-20261212 5bcedded099743c0058f64516cff5f50ff9e525f, antes desta revisão. Não há uma quarta branch de programação na listagem. O trabalho paralelo já está em [basFluxoProgramacaoRecuperado.bas](basFluxoProgramacaoRecuperado.bas), [PROGRAMACAO_PARAMETROS.csv](../../03_CONTRATOS/PROGRAMACAO_PARAMETROS.csv), [GRID_DISPIDS.csv](../../03_CONTRATOS/GRID_DISPIDS.csv) e no final de [PROCEDIMENTOS_RECONSTRUCAO.md](PROCEDIMENTOS_RECONSTRUCAO.md). Reaproveitado sem merge indiscriminado. O relatório P0-DATAENVIRONMENT.md da branch de auditoria continua sendo referência histórica; não substitui os exports recuperados da branch decompiler (envJogoBingo.dsr, .dsx, comandos.csv e reconstrucao.md). Não foram recuperados corpos T-SQL novos nesta etapa.

PE blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. A [matriz de campos](../../03_CONTRATOS/PROGRAMACAO_VARIAVEIS_NATIVAS.csv) foi validada por mapeamento VA/RVA/offset das seções, leitura dos BSTRs, displacements e VARTYPE imediatos; constantes Double 15 e 90 em 00404E08 e 00404E00 conferidas. Os demais recortes são análise do listing, não decodificação binária independente. Nenhuma conexão, SQL, OCX ou executável iniciado.

## 00490BB0 — cboTipoRodada_KeyPress
00490C22/00490C29 produzem VT_BOOL True. DISPID 15 em 00490C53, receptor Me+36C em 00490C5E, setter tardio 00490C70. Não há mutação de KeyAscii no recorte normal. Nome do membro COM não certificado. Catálogo estático do contrato.

## 00490F00 — cmdApagar_Click
Beep e confirmação. 00490FF5 compara resposta 6 (vbYes); se não, salta ao epílogo. 00491046/0049105D convertem Empty em Date e 00491080 chama +738 com as duas datas ByRef; 004910AD passa BSTR vazio ao receptor +2FC. Não concluir que o evento apaga diretamente registros persistidos. Helper apenas confirmação e argumentos.

## 004913F0 — cmdAtualizar_Click
A revisão paralela já recuperou Clone (004918E8), iteração, onze atribuições de parâmetros, Execute 00493892, DoEvents e MoveNext 00493912. Antes disso, 004914EE compara vbYes; 00491521 encerra se não confirmou; 0049173D..00491765 montam DELETE de intervalo inclusivo executado em 004917FB. O helper existente não reproduz esse DELETE e a transação não está comprovada. Mantido como parcial, com referência ao fonte existente; não executado.

## 00493D60 — cmdChecaInconsistencia_Click
00493DD2 fixa I2 7, 00493DF0 inicializa Date com Empty, 00493E00 inicializa contador I2 zero. 00493F64/00493F72 pulam comparação quando anterior é Date correspondente a 00:00:00. Caso contrário, lê Data do registro, DateDiff("s", anterior, atual) em 0049406E, multiplica 7 por 60 com overflow check I2 (004940C4), compara em 004940D1. Diferença menor que 420 atribui Fl_Inconsistente = -1 (VT_I2) e incrementa contador (004941C8); >=420 atribui 0 (004941E2). 0049435A atualiza o registro; 004943A8 e posteriores copiam Data como anterior. O helper retorna se a comparação foi feita; não força alteração quando o primeiro teste é pulado. Navegação da grade e apresentação de erros incompletas.

## 00494A40 — cmdFechar_Click
00494AB2 testa global 004DCB20; se Nothing, __vbaNew2 em 00494AC5. Me é AddRef em 00494AF7 e passado ao slot +10 em 00494B0D. Compatível com VBGlobal.Unload, identificação nominal ainda candidata. Fonte contém somente o contrato; classificado contrato_slot.

## 00494DD0 — cmdProcessar_Click
Recorte paralelo existente: 00495276..00495281 limite inclusivo; Filter 00495356, EOF 004953CC, AddNew 004954B8, atribuições, Update 00496286; DateAdd("n", intervalo, atual) 00496340 e backedge 0049636F. 004951B4 pergunta sobre valor de cartela zero; detalhes do ramo ainda não incorporados. GerarRegistro e ProximoHorario permanecem helpers com entradas fornecidas pelo teste, não corpo completo.

## 00496850 — cmdVisualizar_Click
004968C5 testa Fl_Definir (+38). Se True, formata quatro valores dos controles (+34C,+354,+398,+358) em DD/MM/YYYY e HH:MM:SS, concatena e converte datas (00496ADE, 00496B35), passa duas referências a +738 (00496B64), chama +73C com True (00496C22), coloca "&Nova Seleção" no DISPID -518 de +350 (00496C92), zera Fl_Definir (00496CAB). Se False, caminho 00497105 passa objeto Nothing ao DISPID 9 da grade, chama +73C com False em 00497197 e usa "Definir &Programação" (00497207). Também há quatro SaveSetting no primeiro caminho. Helpers isolam formatação e textos; não alteram grade, registro nem flag automaticamente.

## 004975C0 — Form_Load
A revisão paralela recuperou onze CreateParameter entre 004985ED e 00499501. ConfigurarInsercao no fonte existente contém nomes, ordem, tipo ADO, tamanho e CommandText; não reproduz valores iniciais Variant ou todos os setters. Não é inicialização integral.

## 00499870 — Form_Unload
Oito rtcSaveSetting de 00499929 até 00499C32; aplicativo BINGO, seção ProgDiaria, chaves Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo, BolaMaxima, TipoRodada, TipoSerie, Qt_CartJogador. Valores convertidos a BSTR a partir dos controles. O catálogo não grava no registro do Windows.

## 00499ED0 — grd_AfterDelete
00499F45/00499F49/00499F56 decrementam Qt_Rodada (+3A) como I2, com overflow check. 00499FFB compara >1 para sufixo "s"; 0049A05A compara =0 para legenda vazia; demais usam número + " Rodada". Preserva comportamento de negativo se contador já zero. Helper reproduz contador/texto, não setter COM.

## 0049A3F0 — grd_HeadClick
Recorte paralelo existente: Columns(ColIndex).DataField em 0049A4CF..0049A50F e Sort em 0049A53A. OrdenarPelaColuna usa mocks. O nome do método é corroborado por GRID_DISPIDS.csv.

## 0049A830 — txtQt_BolaMaxima_LostFocus
0049A8EE e 0049AA4F usam Val(BSTR), não CInt. Comparações x87 em 0049A8FA e 0049AA5B usam constantes Double 15 e 90, confirmadas no PE. Valores <15 e >90 geram mensagens, local Word -1; 0049AB77 testa o local e 0049ABA2 chama DISPID 80011000 no accessor +360. Limites inclusivos. O helper classifica os valores; não muda texto nem executa foco.

## 0049BB10 — Abre_rsGrid
0049BBC1 acessa conexão global; cria/configura Recordset temporário; 0049BC9F/0049BCFE/0049BD57 recebem 3/1/4 nos slots F0/4C/5C (compatíveis com CursorLocation/CursorType/LockType). 0049BD9F..0049BDD5 comparam Date inicial com Empty. Se igual, usa Source "Select Top 0 * From Programacao" (0049BDE9); senão, monta consulta com limites inclusivos formatados via fSQL e Order By Data (0049BEA8..0049BFF7). Open em 0049C109. Adiciona coluna Fl_Inconsistente (0049CA90..0049CAA4). Demais operações de cópia/grade não traduzidas; helper apenas decide esquema vazio versus intervalo.

## 0049E0A0 — Habilitar
22 setters __vbaLateIdSt, todos DISPID 8001000D. Os quatro primeiros recebem NOT do Boolean ByRef (0049E101), os 18 seguintes recebem Variant 400B referenciando arg_C. Ordem de accessors: 34C,354,398,358,35C,364,368,374,360,370,378,36C,39C,384,3A0,388,380,3A8,37C,38C,3A4,394. O catálogo retorna offsets e valores efetivos, sem executar propriedades; não nomear todos os controles por suposição.

## 0049EC60 — registro de variáveis
Não é tabela bruta. __vbaRedim 0049ECCC, quatro pares de nome/referência (oito Variants), rtcArray 0049EE64, cast/writeback dos dois objetos em 0049EE73..0049EE96, escrita no global 004DC038 em 0049EEAA. Nomes e VARTYPEs verificados no PE: rsGrid +34 4009, Fl_Definir +38 400B, Qt_Rodada +3A 4002, qryInsereProgramacao +3C 4009. Catálogo não cria referências nativas ByRef.

## 00481A90 — ConfiguraFormSQL
ForEach em 00481B94; Tag e UCase em 00481BAE..00481BC9, teste InStr("ISGDATA") em 00481C0A. Referências a ConnectionOptions, DataSpecificationChanged, Refresh; não reproduzir valores de conexão. Testes TRUEDBGRID/TDBGRID por OR em 00481D48..00481E30, estilos AlternatingRowStyle, EvenRowStyle, BackColor. Testes F=0 e F=1 em 00482127 e 00482559 e usos adicionais. Helper retorna quatro predicados de substring com comparação textual, não configura controles.

## 00483880 — VersaoModulo
Leitura de configuração e SELECT de Versao; campos VersaoMaior, VersaoMenor, Revisao (00483CF1, 00483E59, 00483FC1), texto de versão local em 0048447D..00484508. Comparação textual em 00484557; igualdade salta para 004856F0. Diferença aciona aviso e etapa posterior de formatação de versões (Mid, Right, StrZero), nova comparação em 00485629. Helpers somente texto major.minor.revision e igualdade; decisão final, versão mínima e tratamento de erros permanecem pendentes. Não alterar controle de versão ou autorização.

## 004AE070 — CRIPTO
Faixa 004AE0E3..004AE29F: opção de conversão de pares hexadecimais em caracteres ANSI; faixa central 004AE2CE..004AE4C0: transformação XOR com origem de parâmetro opcional e índice cíclico; faixa 004AE4E1..004AE694: opção de converter caracteres em Hex e preencher largura 2 via padZero (004AE620). O novo helper implementa apenas o último recorte para ASCII sintético. Não foram reproduzidos chaves/defaults, decodificação de dados existentes, valores de configuração, handlers ou assinatura completa. Permanece parcial.

## Fontes e limites
[basProgramacaoEstadoRecuperado.bas](basProgramacaoEstadoRecuperado.bas), [basConfiguracaoVersaoRecuperado.bas](../ROTINAS_SQL/basConfiguracaoVersaoRecuperado.bas), [basHexLegadoRecuperado.bas](../ROTINAS/basHexLegadoRecuperado.bas). 15 entradas do formulário revisadas (4 consolidações de fonte anterior, 11 novos recortes/contratos); 3 rotinas auxiliares parciais. Nenhuma certificação de equivalência integral. Não houve compilação VB6, execução de SQL, escrita no registro, alteração de binários ou integração ao VBP.

## Complemento de 0049BB10
Ver [REVISAO_ADO25_RECEPTORES.md](../DATAENVIRONMENT/REVISAO_ADO25_RECEPTORES.md). A primeira Fields.Append (0049C95E) recebe Name, Type, DefinedSize e Attributes dos getters Field20 (0049C456/5AB/700/855); FieldValue omitido. Receptor obtido de Recordset15.Fields de Me+34h. Segunda Append usa Type=11, Size=0, Attributes=-1. Não substituir valores do primeiro por defaults constantes.

## Complemento V2
Ver [revisão](../DATAENVIRONMENT/REVISAO_ADO25_RECEPTORES_V2.md) para os dois Open, conexão desconectada, limites do loop e nomes nativos.

## Cópia de linhas
Ver [revisão de linhas](../DATAENVIRONMENT/REVISAO_ADO25_RSGRID_LINHAS.md) para AddNew/Value/Collect/Update/MoveNext, DateDiff em segundos de data e DoEvents. Limite 420s, não valor absoluto.

## Finalização
Ver [REVISAO_ABRE_RSGRID_FINAL.md](REVISAO_ABRE_RSGRID_FINAL.md) para BOF/EOF, RecordCount, lblQt_Rodada, grd.DataSource, Close e VBGuard.
