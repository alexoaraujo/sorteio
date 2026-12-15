# Sincronização VB Decompiler — 2026-12-14

Base imutável: `93dbb73468d62a746e00bf6341e78a4bca151588` (branch decompiler). Escopo: recuperação documental, integração física dos exports e sincronização das árvores; não compilação nem tradução integral.

## Resultado
- 32/32 blobs históricos preservados sob `vb decompiler/HISTORICO/2026-12-14_BASE`, incluindo VBP concatenado e Rotinas.bas vazio.
- VBP de trabalho único, com 9 Form, 8 Module, 1 Designer, 8 Object, GUIDs da referência e caminhos relativos para STDOLE2/MSDERUN. Mesmo blob nos dois diretórios. Registro COM/licenças e sintaxe do projeto em VB6 não validados.
- `vb decompiler/Rotinas.bas` recebe exatamente o blob de `Rotinas` (135058 bytes, 18 declarações). É pseudocódigo; o arquivo sem extensão permanece. Em `02_CODIGO_RECUPERADO`, o export fica em `Rotinas.export-vb8.txt`, e `Rotinas.bas` é índice documental para evitar duplicar corpos já classificados no manifesto.
- 142/142 endereços do catálogo associados ao manifesto por VA; 124/142 -> 142/142 declarações em arquivos vinculados ao VBP (vinculação física, não compilação). As 18 não são novas traduções.
- Os pares FRM/FRX de cada export permanecem juntos e sem alterações. Não substituir a versão alternativa por uma listagem assembly maior apenas por tamanho.
- `REFERENCIAS/02_CODIGO_RECUPERADO` e `REFERENCIAS/15_SORTEIO_EXE` são espelhos integrais por árvore Git desta publicação, incluindo fontes, contratos, evidências, ferramentas, inventários, testes e marcador. Os diretórios canônicos são os irmãos externos de vb decompiler; futuras revisões exigem nova sincronização explícita. Não compilar todos os espelhos em um só projeto.
- Comparação inicial: 7 idênticos, 21 diferentes, 4 exclusivos. A matriz CSV contém os 32 arquivos e hashes anteriores, ação e observação.
- 93 parciais, 20 adaptadores, 14 contratos, 5 sem corpo, 10 sem tradução. 132/142 abordados, 113/142 com código parcial/adaptador, 0 certificados. Não alterar denominadores.
- 31 suítes, 1416 sites, 1470 avaliações previstas, 0 executadas VB6; 23 DSX e bases MethodLinks +6F8/+6FC permanecem pendentes.

## Rotinas reintegradas
| VA | Nome lógico | Status | Fonte canônica em 15_SORTEIO_EXE |
|---|---|---|---|
| 004A25E0 | rsPausa | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersConsultaRecuperados.bas |
| 004A3230 | sp_AtualizaSituacaoProgramacao | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersAuxiliaresRecuperados.bas |
| 004A3EE0 | sp_FinalizaRodada | adaptador_caminho_normal | 02_CODIGO/ADO/basFinalizaRodadaRecuperado.bas |
| 004A4860 | sp_AtuInfoRodada_Config | parcial | 02_CODIGO/ADO/basAdoCopybacksRecuperados.bas |
| 004A5D70 | sp_CompraCartelas | parcial | 02_CODIGO/ADO/basBindersAuxiliaresRecuperados.bas |
| 004A7190 | rsAcompProgramacao | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersConsultaRecuperados.bas |
| 004A7BA0 | VerStatusRodada | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersConsultaRecuperados.bas |
| 004A8C20 | rsQtJogadorRodada | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersConsultaRecuperados.bas |
| 004A9530 | sp_AtuStatusRodada | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersAuxiliaresRecuperados.bas |
| 004AA570 | sp_InterrompeRodada | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersComandoRecuperados.bas |
| 004AAF50 | sp_RestartaVendaRodada | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersComandoRecuperados.bas |
| 004AB930 | sp_AtuTempoRodada | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersComandoRecuperados.bas |
| 004AC310 | rsInfoRodadaAtual | adaptador_caminho_normal | 02_CODIGO/ADO/basBindersConsultaRecuperados.bas |
| 004ACC40 | Main | parcial | 02_CODIGO/INICIALIZACAO/basInicializacaoRecuperada.bas |
| 004ADD10 | StrZero | adaptador_caminho_normal | 02_CODIGO/ROTINAS/basRotinasFormatacaoRecuperada.bas |
| 004AE070 | CRIPTO | parcial | 02_CODIGO/ROTINAS/basHexLegadoRecuperado.bas |
| 004AE990 | fSQL | adaptador_caminho_normal | 02_CODIGO/ROTINAS/basFSQLRecuperado.bas |
| 004AF690 | padZero | adaptador_caminho_normal | 02_CODIGO/ROTINAS/basRotinasFormatacaoRecuperada.bas |

## Arquivos: comparação inicial
| Arquivo | Bytes VB | Bytes 02 | Comparação | Ação |
|---|---:|---:|---|---|
| Project.vbp | 4005 | 1973 | diferente | normalizar_vbp |
| Rotinas | 135058 | — | exclusivo | preservar_artefato_exclusivo |
| Rotinas.bas | 0 | 0 | identico | reintegrar_export_exato_18 |
| RotinasSQL | 44898 | — | exclusivo | preservar_artefato_exclusivo |
| RotinasSQL.bas | 141525 | 141525 | identico | preservar_identico |
| Sorteio.txt | 7410 | — | exclusivo | preservar_artefato_exclusivo |
| basCONST.bas | 7129 | 0 | diferente | preservar_variante_e_espelhar_referencia |
| basRotinasBingo.bas | 22111 | 67679 | diferente | preservar_variante_e_espelhar_referencia |
| basSORTEIO.bas | 5146 | 3112 | diferente | preservar_variante_e_espelhar_referencia |
| basSenhaMes.bas | 62185 | 215693 | diferente | preservar_variante_e_espelhar_referencia |
| envJogoBingo | 18493 | — | exclusivo | preservar_artefato_exclusivo |
| envJogoBingo.dsr | 29170 | 29170 | identico | preservar_identico |
| envJogoBingo.dsx | 15356 | 15356 | identico | preservar_identico |
| frmConfigGeralRodada.frm | 65274 | 239192 | diferente | preservar_variante_e_espelhar_referencia |
| frmConfigGeralRodada.frx | 4978 | 8663 | diferente | preservar_variante_e_espelhar_referencia |
| frmDtIniSorteio.frm | 11021 | 33233 | diferente | preservar_variante_e_espelhar_referencia |
| frmDtIniSorteio.frx | 1578 | 1578 | identico | preservar_identico |
| frmFundo.frm | 1369 | 3104 | diferente | preservar_variante_e_espelhar_referencia |
| frmFundo.frx | 19428 | 19426 | diferente | preservar_variante_e_espelhar_referencia |
| frmImgBola.frm | 20677 | 25867 | diferente | preservar_variante_e_espelhar_referencia |
| frmImgBola.frx | 211080 | 211078 | diferente | preservar_variante_e_espelhar_referencia |
| frmProgramacao.frm | 135481 | 530046 | diferente | preservar_variante_e_espelhar_referencia |
| frmProgramacao.frx | 3734 | 38395 | diferente | preservar_variante_e_espelhar_referencia |
| frmSelecConfig.frm | 19452 | 65282 | diferente | preservar_variante_e_espelhar_referencia |
| frmSelecConfig.frx | 22216 | 22216 | identico | preservar_identico |
| frmSenhaMes.frm | 6975 | 21975 | diferente | preservar_variante_e_espelhar_referencia |
| frmSorteioRandomico.frm | 461944 | 1440238 | diferente | preservar_variante_e_espelhar_referencia |
| frmSorteioRandomico.frx | 14949 | 14949 | identico | preservar_identico |
| frmVBGuard.frm | 10377 | 46474 | diferente | preservar_variante_e_espelhar_referencia |
| frmVBGuard.frx | 5329 | 5327 | diferente | preservar_variante_e_espelhar_referencia |
| modVBGuard.bas | 9570 | 42048 | diferente | preservar_variante_e_espelhar_referencia |
| qryBINGO.bas | 18969 | 745101 | diferente | preservar_variante_e_espelhar_referencia |

## Evidências e validação
- `15_SORTEIO_EXE/00_INVENTARIO/DIFERENCAS_VB_DECOMPILER.csv`: comparação dos 32 blobs na base.
- `15_SORTEIO_EXE/00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv`: correspondência VA, nome exportado/lógico, status, fonte, evidência.
- `15_SORTEIO_EXE/06_EQUIVALENCIA/VALIDACAO_SINCRONIZACAO_VB_DECOMPILER.json`: checks estáticos pré-publicação.
- `HISTORICO` e `REFERENCIAS` são árvores preservadas/reutilizadas sem recodificar binários.

## Limites e continuidade
O VBP normalizado ainda referencia exports não compiláveis (assembly, Unknown_VTable_Call, temporários e eventos provisórios); Sub Main permanece modelo parcial na referência, e não entrada executável certificada nesta pasta. Recursos, registro COM, provider e SQL não foram executados. Não há promoção de equivalência. Manter a próxima revisão técnica do ULTIMO_PONTO.md; consolidar fontes em projeto VB6 separado, sem incluir duas definições para a mesma VA.


## Revisão 2 — auditoria estática pós-correção

[Workflow 53 / 49625545708](https://github.com/alexoaraujo/sorteio/actions/runs/49625545708), job 152832198484 PASS. 795/795 arquivos lidos/hash Git, 18 fontes/31.244 linhas/142 declarações correspondentes, 1.165 linhas Unknown_VTable_Call, 37 eventos provisórios, 110 referências FRX/DSX dentro dos arquivos, 32 históricos intactos, espelhos 63/63 e 664/664. Inventário COM 31/31 entradas em tamanho e hash; corrigidos CSV e hash ctrlPainel no canônico e espelho. Restantes: dois vazios (HISTORICO Rotinas.bas, referência basCONST.bas), três alertas do mesmo tipo em frmVBGuard.frm: Property Let ErrDetails termina com End Sub (ativo linhas 257/265, referência 1087/1151 e histórico 257/265). Não reescrever exports/assinatura nem lógica de autorização; reconstrução em fonte separada exige ABI comprovada. Startup Sub Main ausente sob nome convencional; VA 004ACC40 mapeada a Proc_14_13_4ACC40. 37 eventos, 1.165 linhas de placeholders e ausência de Option Explicit tornam a tradução semântica prioridade. O artefato 16919144872 foi conferido por logs/metadados, ZIP não reextraído. Não houve execução, compilação, alteração de licença ou certificação. Branch antiga auditada separadamente do PR #5; continuidade técnica no checkpoint mais recente do PR #5.
