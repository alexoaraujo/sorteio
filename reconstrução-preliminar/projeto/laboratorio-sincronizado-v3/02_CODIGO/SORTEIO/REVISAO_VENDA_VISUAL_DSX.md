# Venda, UI e DataEnvironment — evidências estáticas

Base 5a44a4ee43edef88c3ca86e01df8a0a828c395c6. PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; listing principal 325dc3fa76db877deacc3b7f3f4dc51d362e2840; DSX cb29b8f2043ce0500117d80394c4c1df02243f5a, 15356 bytes. Nenhuma execução do PE/ADO/SQL.

## MethodLinks
7/10 bases com evidência corroborativa (5 anteriores por descritores, 2 novas por callsite/assinatura). frmConfigGeralRodada +708/0047D82E -> 0047FC00 HabilitaControles (RET8; arg_C ByRef; nome em 004803F8); +714/0048107F -> 00480CE0 txtVl_Cartela_KeyPress (RET8, nome 00480D89). frmProgramacao +72C/0049B84F -> 0049B170 txtVl_Cartela_KeyPress; +738/00491080 -> 0049BB10 Abre_rsGrid (RET0C); +73C/00496C22 -> 0049E0A0 Habilitar (RET8). Não confundir correlação estática com inspeção da vtable viva. frmFundo/frmImgBola não apresentam âncora equivalente neste recorte; envJogoBingo é designer, não impor base de Form. 122 MethodLinks classificados, três bases continuam candidatas. [V4](../../03_CONTRATOS/FORM_METHODLINKS_V4.csv), [âncoras](../../03_CONTRATOS/FORM_METHODLINKS_CALLSITE_ANCHORS.csv).

## UI
TypeLib pública: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a . _Label IID 33AD4ED9-6699-11CF-B70C-00AA0060D393, literal 00419F6C. Índices de vtable contam 7 membros IDispatch e placeholders restritos. +1C8 (índice 114) Refresh sem argumento explícito, 17 calls em 12 procedimentos; [CSV](../../03_CONTRATOS/LABEL_REFRESH_CALLS.csv). +6C ForeColor.put, +7C Top.put, +8C Height.put, +EC Alignment.put. LimpaTela 004BD4EB lblRodada.ForeColor=0, 004BD570 Top=120 (42F00000 Single), 004BD5F5 Height=255 (437F0000 Single), 004BD702 lblAviso.ForeColor=0, 004BD784 Alignment=2. Não inferir unidade gráfica sem ScaleMode. 004BCF18 _Image.Picture.putref +5C, cast de Nothing para IPictureDisp (IID 7BF80981-BF32-101A-8BBB-00AA00300CAB); literal _Image 00421038. Array lblBolasRecentes +330, +40 com índices Word 1,2,3,4 (004BCFA8/004BD096/004BD184/004BD272), Caption vazio (004BD006/004BD0F4/004BD1E2/004BD2D0). IID literal da coleção 00418AE4 é zero, não atribuir identidade nominal. [Dez operações complementares](../../03_CONTRATOS/LIMPA_TELA_EXTRA.csv). Com os 19 Caption anteriores e cinco efeitos Bilhete/Painel, manter recortes e ordem normal, sem simular exceções ou callbacks.

## DataEnvironment
ObjectInfo 0040EDDC, OptionalObjectInfo +20h count=21, +24h table=0040EE60; stride 28h. Nome em +20h e DISPID +24h, offset +4h e descriptor pointer +18h. [21 registros](../../03_CONTRATOS/DE_CONTROLINFO.csv). Contém 19 recordsets, conBingo e registro DataEnvironment (eventos). Não divulgar valores de conexão. DSX UTF-16LE: comprimento do nome em bytes WORD a -16, comprimento SQL DWORD -14, command DISPID DWORD -8, recordset DISPID DWORD -4; filtro de nomes qry*, tamanhos válidos e correspondência exata nome/id com tabela PE. 18 comandos de consulta correlacionados, não afirma parse completo dos 34 comandos. [CSV](../../03_CONTRATOS/DSX_RECORDSET_COMMANDS.csv). 
- qryBuscaValoresRodada: nome offset 303Eh, IDs 052F/0534, recordset PE 0040F108 (nome pointer 00418D74). SQL 250 bytes, 1 placeholder Id_Rodada. Count DWORD 1 em 3162h; nome pId_Rodada offset 3192h (20 bytes), primeiros DWORDs após nome 03/01/01/03/64 (31A6h..31B6h). Tipo/direção/size do designer ainda requerem validação independente; argumento nativo confirmado VT_BYREF|VT_I4. 
- qryCartelasRodada: nome offset 0820h, IDs 0434/04FF, recordset PE 0040F158 (nome pointer 00418DA8). SQL 368 bytes, 0 placeholders; agrega CartelaInicial, CartelaFinal, QtCartelas, QtJogadores; filtro Cd_Jogador is not null, nenhum filtro ID_Rodada. Não acrescentar filtro inexistente.
- SP e parâmetros complexos pendentes: 18/34 comandos com pares de IDs correlacionados, não equivalência de todo DSX.

## VerValoresVenda
004BF644 CalcValores; 004BF699 LateIdCallLd 0534 -> rsqryBuscaValoresRodada; cast Recordset via literal 00419CBC, chamadas tipadas IID 0000050E-0000-0010-8000-00AA006D2EA4 em 00419CCC. 004BF6DD State +DC; se State<>0 fecha 004BF743 Close +80. 004BF809 LateIdCall 052F com 1 argumento VT_BYREF|VT_I4 (Me+70, ID_Rodada). 004BF82F BOF +34, 004BF886 EOF +50, 004BF8E3 desvia se ambos verdadeiros; lê campos em 004BF903..004C052E se NOT BOF OR NOT EOF. Não substituir por AND dos dois falsos. 004C05FD LateIdCallLd 04FF -> rsqryCartelasRodada; State 004C0641, Close 004C06A7 condicional, 004C0734 LateIdCall 0434 sem argumentos, BOF 004C075A / EOF 004C07B1, 004C080E mesmo gate; 004C082E..004C0F0C quatro campos de contagem. Slot layout corroborado em https://sources.debian.org/src/wine/10.0~repack-6/include/msado15_backcompat.idl . O recordset mantido em referência antes do comando é o receptor usado depois; não provar identidade em execução sem fixture. Null, erro, reentrância e provider pendentes. Não instanciar ADO nem executar SQL.
 
## Consolidação e bancada
[Declarações públicas](../FORMULARIOS_AUX/DECLARACOES_PUBLICAS_CONSOLIDACAO.md) para quatro formulários, não fontes compiláveis; preservados exports e FRX/DSX originais. [Código de referência](basVendaVisualContratos.bas), [61 verificações](../../06_EQUIVALENCIA/basEquivVendaVisual.bas). 142 procedimentos e classificações preservados, 25 registros de evidência atualizados; 59 BAS, 8 classes, 29 suítes, 890 sites, 944 avaliações previstas, zero executadas. ABI e aliases 58 pendentes. Cobertura por arquivo mantém denominadores. 
## Evidências anteriores
```csv
"SORTEIO","004B0730","CancelarRodada","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md","02_CODIGO/SORTEIO/basCicloRodadaRecuperado.bas"
"SORTEIO","004B1690","cmdDt_Click","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md","02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas"
"SORTEIO","004B2140","cmdPause_Click","parcial","02_CODIGO/SORTEIO/REVISAO_PROPRIEDADES_AGENDA.md","02_CODIGO/SORTEIO/basCicloRodadaRecuperado.bas"
"SORTEIO","004B3B00","cmdProgramacao_Click","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md","02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas"
"SORTEIO","004B7C50","tmrHora_Timer","parcial","02_CODIGO/SORTEIO/REVISAO_PROPRIEDADES_AGENDA.md","02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas"
"SORTEIO","004B9E10","tmrSorteio_Timer","parcial","02_CODIGO/SORTEIO/REVISAO_METHODLINKS_RUNTIME.md","02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas"
"SORTEIO","004BA3C0","IniciaRodada","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md","02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas"
"SORTEIO","004BCDF0","LimpaTela","parcial","02_CODIGO/SORTEIO/REVISAO_PROPRIEDADES_AGENDA.md","02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas"
"SORTEIO","004BF5E0","VerValoresVenda","parcial","02_CODIGO/SORTEIO/REVISAO_PROPRIEDADES_AGENDA.md","02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas"
"SORTEIO","004CDC20","IniciarJogo","parcial","02_CODIGO/SORTEIO/REVISAO_CICLO_METADADOS.md","02_CODIGO/SORTEIO/basCicloRodadaRecuperado.bas"
"SORTEIO","004D0750","SortearBola","parcial","02_CODIGO/SORTEIO/REVISAO_METHODLINKS_RUNTIME.md","02_CODIGO/SORTEIO/basSequenciaSorteioRecuperada.bas"
"SORTEIO","004D1D50","FinalizarRodada","parcial","02_CODIGO/SORTEIO/REVISAO_PROPRIEDADES_AGENDA.md","02_CODIGO/SORTEIO/basFinalizaRodadaClienteRecuperado.bas"
"SORTEIO","004D4230","AchaQtJogadoresBaterLinhaBingo","parcial","02_CODIGO/SORTEIO/REVISAO_EVENTOS_VISUAIS_BINDERS.md","02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas"
"SORTEIO","004D64C0","VerHorarioSorteio","parcial","02_CODIGO/SORTEIO/REVISAO_PROPRIEDADES_AGENDA.md","02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas"
"PROGRAMACAO","00490F00","cmdApagar_Click","parcial","02_CODIGO/PROGRAMACAO/REVISAO_PROGRAMACAO_AUXILIARES.md","02_CODIGO/PROGRAMACAO/basProgramacaoEstadoRecuperado.bas"
"PROGRAMACAO","00496850","cmdVisualizar_Click","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_TDB_INPUTS_EXTENDER.md","02_CODIGO/PROGRAMACAO/basProgramacaoEstadoRecuperado.bas"
"PROGRAMACAO","0049B170","txtVl_Cartela_KeyPress","adaptador_caminho_normal","02_CODIGO/PROGRAMACAO/PROCEDIMENTOS_RECONSTRUCAO.md","02_CODIGO/PROGRAMACAO/basEventosProgramacaoRecuperados.bas"
"PROGRAMACAO","0049B7D0","txtVl_Serie_KeyPress","contrato_slot","02_CODIGO/PROGRAMACAO/PROCEDIMENTOS_RECONSTRUCAO.md","02_CODIGO/PROGRAMACAO/basEventosProgramacaoRecuperados.bas"
"PROGRAMACAO","0049BB10","Abre_rsGrid","parcial","02_CODIGO/PROGRAMACAO/REVISAO_PROGRAMACAO_AUXILIARES.md","02_CODIGO/PROGRAMACAO/basProgramacaoEstadoRecuperado.bas"
"PROGRAMACAO","0049E0A0","Habilitar","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_TDB_INPUTS_EXTENDER.md","02_CODIGO/PROGRAMACAO/basProgramacaoEstadoRecuperado.bas"
"DATAENVIRONMENT","0047ACD0","DataEnvironment_Initialize","parcial","02_CODIGO/DATAENVIRONMENT/PROCEDIMENTOS_RECONSTRUCAO.md","02_CODIGO/DATAENVIRONMENT/basEnvJogoBingoRecuperado.bas"
"frmConfigGeralRodada.frm","0047D770","Form_Activate","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_FORMULARIOS_AUX.md","02_CODIGO/FORMULARIOS_AUX/basConfigGeralRecuperado.bas"
"frmConfigGeralRodada.frm","0047FC00","Proc_2_10_47FC00","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_FORMULARIOS_AUX.md","02_CODIGO/FORMULARIOS_AUX/basConfigGeralRecuperado.bas"
"frmConfigGeralRodada.frm","00480CE0","txtVl_Cartela_UnknownEvent_11","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_FORMULARIOS_AUX.md","02_CODIGO/FORMULARIOS_AUX/basConfigGeralRecuperado.bas"
"frmConfigGeralRodada.frm","00481000","txtVl_Linha_UnknownEvent_11","contrato_slot","02_CODIGO/FORMULARIOS_AUX/REVISAO_FORMULARIOS_AUX.md","02_CODIGO/FORMULARIOS_AUX/basConfigGeralRecuperado.bas"
```
