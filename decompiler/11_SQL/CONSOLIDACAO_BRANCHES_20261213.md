# Consolidação das três branches — 2026-12-13

## Baseline imutável da comparação

| Ref | Commit inicial | Commits à frente da main |
|---|---|---:|
| main | 6d71e2628338a35b9429853f365157162c76d6c9 | 0 |
| audit/sorteio-readonly-20261212 | 5bcedded099743c0058f64516cff5f50ff9e525f | 117 |
| decompiler | 79fe59b71a2c932afaae773ff339b9bba3cb909f | 245 |

Inventário de branches paginado até cursor nulo. Comparações Git com main: nenhuma remoção ou modificação dos arquivos originais nas listas retornadas; ambas as branches estavam zero commits atrás. Não foi feito merge; main e audit preservadas. Inventário de caminhos não equivale a leitura semântica de todos os arquivos.

## Fontes confrontadas

- [Audit: SQL-BINDERS.csv](https://github.com/alexoaraujo/sorteio/blob/5bcedded099743c0058f64516cff5f50ff9e525f/docs/audit/SQL-BINDERS.csv): referência histórica, rótulos de erro confundidos com CommandText.
- [Audit: P0-BALL-CONSUMER-AND-SP-SORTEIO.md](https://github.com/alexoaraujo/sorteio/blob/5bcedded099743c0058f64516cff5f50ff9e525f/docs/audit/P0-BALL-CONSUMER-AND-SP-SORTEIO.md) e [DB-001](https://github.com/alexoaraujo/sorteio/blob/5bcedded099743c0058f64516cff5f50ff9e525f/docs/audit/DBBINGO-SNAPSHOT-20261213.md).
- [Sorteio.exe](https://github.com/alexoaraujo/sorteio/blob/6d71e2628338a35b9429853f365157162c76d6c9/Sorteio/Sorteio.exe): blob Git 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, 909312 bytes. PE32; .text RVA/raw 0x1000, ImageBase 0x400000. Strings UTF-16LE e amostras de instruções lidas diretamente do blob.
- [qryBINGO.bas antes da revisão](https://github.com/alexoaraujo/sorteio/blob/79fe59b71a2c932afaae773ff339b9bba3cb909f/decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas): listings nativos e comentários. Os nomes de procedure dos exports variam; identificar por VA.

## Correções prioritárias

| Binder VA | CommandText / tipo | Contrato observado |
|---|---|---|
| 004A11E0 | sp_NovaRodada / adCmdStoredProc 4 | Cd_Rodada adInteger (3), Dt_IniSorteio adDBTimeStamp (135), ambos Input. Valor inicial de ambos VT_ERROR/DISP_E_PARAMNOTFOUND; não confundir com valor final. |
| 004A3230 | UPDATE Programacao SET Situacao = ? WHERE Data = ? / adCmdText 1 | Situacao adTinyInt (16), Data adDate (7), ambos Input e nesta ordem. |
| 004A4860 | sp_AtuInfoRodada_Config / adCmdStoredProc 4 | Data adDate (7), Id_Programacao e Cd_Rodada adInteger (3), todos InputOutput (3). |
| 004A5D70 | sp_EfetivaCompraCartelas / adCmdStoredProc 4 | Cd_Jogador, Qt, Fl_VendaAntecipada, Fl_ProcessandoPreReserva: quatro adInteger Input, size 4. |
| 004A9530 | Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ? / adCmdText 1 | StatusRodada adTinyInt (16), Fl_Interrompida e ID_Rodada adInteger (3), todos Input. |

ADO enum e VARTYPE são domínios distintos. Em 004A97D6–004A97DC, StatusRodada é lido de arg_8 e armazenado no payload do Variant. O 2 de 004A97E0 é o discriminante VT_I2, não um valor de status fixo. Portanto, não se pode inferir estado 2 a partir dessa instrução. Fl_Interrompida inicia como VT_BOOL e não adBoolean.

### Evidências PE lidas na main

| VA de string | UTF-16LE |
|---|---|
| 0041DF0C | UPDATE Programacao SET Situacao = ? WHERE Data = ? |
| 0041E91C | Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ? |
| 0041E020 | sp_EfetivaCompraCartelas |
| 0041DFF8 | sp_CompraCartelas |
| 0041DFA0 | sp_AtuInfoRodada_Config |

Em 004A5F69 os bytes 68 20 E0 41 00 apontam a sp_EfetivaCompraCartelas, com put_CommandText em 004A5F7D. O rótulo sp_CompraCartelas aparece em 004A6EDD no tratamento de erro; não é o CommandText desse binder. Isso não exclui outro binder em outro fluxo.

Em 004A9818: 6A 10 (adTinyInt); 004A999A: 6A 03 (adInteger); 004A14C5: 6A 03; 004A1644: 68 87 00 00 00 (135); 004A33C4: 6A 01 (adCmdText); 004A4B65: 6A 03 (InputOutput). Os slots +50/+30 do Command são CommandType/CommandText.

### Copyback em sp_AtuInfoRodada_Config

- Data: __vbaDateVar 004A5769, fstp real8 em arg_C 004A5772.
- Id_Programacao: __vbaI4Var 004A58F3, grava DWORD em arg_10 004A58FC.
- Cd_Rodada: __vbaI2Var 004A5A7F, grava WORD em arg_14 004A5A88.
- Execute observado nos slots +44 em 004A4FA6 e 004A5591; outro call +44 em 004A5C1E requer análise de ramo/receptor.

## Convergência e limites

- Fisher–Yates descendente, consumidor sequencial e sete parâmetros de sp_SORTEIO convergem entre os relatórios. A matriz mais recente em 09_SORTEIO registra quatro copybacks, superando a pendência antiga da auditoria.
- DB-001 confirma metadados de BolasRodada; não contém corpos SQL nem linhas de negócio. Não comprova writer, Chave, BolaNum, cancelamento ou transação.
- A classificação antiga de CorNaoSorteada com dois argumentos no audit COM é superada pela TypeLib extraída na decompiler (um Variant ByRef). Os controles reconstruídos já contêm as revisões de cores/Resize/PropertyBag; não houve compilação nesta revisão.
- Os UPDATEs de Rodadas e Programacao são código cliente identificado, não revelam corpo de sp_SORTEIO nem sp_FinalizaRodada.
- As consultas de BolasRodada do Gerencial não devem ser atribuídas ao Sorteio.exe.
- A matriz auxiliar e o módulo VB6 são metadados estáticos, não executam SQL, não integram Project.vbp e não foram compilados. Nenhum banco ou binário executado. Revisão semântica de todos os arquivos e validação runtime ainda pendentes.

## Arquivos consolidados

- [ADO_AUXILIARES_PARAMETROS.csv](ADO_AUXILIARES_PARAMETROS.csv): 14 registros, cinco binders.
- [basContratosADO.reconstrucao.bas](../02_CODIGO_RECUPERADO/basContratosADO.reconstrucao.bas): consulta offline por VA.
- [ETAPA_08](ETAPA_08_EXECUTAVEL_PROCEDURES_AUXILIARES.md) e [ETAPA_03](ETAPA_03_SP_ATUSTATUSRODADA.md): correções de classificação.
- basSORTEIO.bas, basSORTEIO.stubs.bas e qryBINGO.bas: correção dos comentários de contrato, sem reescrever instruções do dump.
