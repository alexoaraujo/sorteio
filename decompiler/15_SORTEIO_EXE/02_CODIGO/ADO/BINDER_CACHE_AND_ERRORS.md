# Binders ADO — cache, execução e erros (revisão 2)

Fonte: qryBINGO.bas, e PE Sorteio/Sorteio.exe na branch main. O índice [ADO_CACHE_LAYOUT.csv](../../03_CONTRATOS/ADO_CACHE_LAYOUT.csv) contém os 16 testes Nothing com bytes de MOV e JZ relidos do PE; o destino de cada JZ foi recalculado pelo deslocamento relativo. Os demais call sites provêm do export e do cruzamento IID/slot. As entradas repetidas do export foram deduplicadas por VA, não agrupadas pela ordem dos blocos no arquivo.

## Estrutura referenciada por 004DC138

| Entrada | Binder | Command | Recordset | Reuso JZ | Execute | Open / Requery |
|---|---|---|---|---|---|---|
| 0049EF10 | sp_SORTEIO | +0 | — | 0049FD0D | 0049FC95;004A08EB | — / — |
| 004A11E0 | sp_NovaRodada | +8 | — | 004A1739 | 004A1AE8 | — / — |
| 004A1DE0 | Dt_Servidor | — | +24 | 004A2179 | — | 004A211A / 004A2196 |
| 004A25E0 | rsPausa | +2C | +30 | 004A2CFF | — | 004A2C9D / 004A2EB4 |
| 004A3230 | sp_AtualizaSituacaoProgramacao | +34 | — | 004A383B | 004A37C3;004A3BEA | — / — |
| 004A3EE0 | sp_FinalizaRodada | +38 | — | 004A4363 | 004A42EB;004A4569 | — / — |
| 004A4860 | sp_AtuInfoRodada_Config | +3C | — | 004A501E | 004A4FA6;004A5591 | — / — |
| 004A5D70 | sp_EfetivaCompraCartelas | +40 | — | 004A66CD | 004A6655;004A6E5E | — / — |
| 004A7190 | rsAcompProgramacao | +50 | +54 | 004A7860 | — | 004A7801 / 004A787E |
| 004A7BA0 | VerStatusRodada | +58 | +5C | 004A8318 | — | 004A82B6 / 004A84E6 |
| 004A8C20 | rsQtJogadorRodada | +60 | +64 | 004A9211 | — | 004A91B2 / 004A922E |
| 004A9530 | sp_AtuStatusRodada | +68 | — | 004A9D1C | 004A9CA4;004AA270 | — / — |
| 004AA570 | sp_InterrompeRodada | +6C | — | 004AAA4C | 004AA9D4;004AAC51 | — / — |
| 004AAF50 | sp_RestartaVendaRodada | +70 | — | 004AB42C | 004AB3B4;004AB631 | — / — |
| 004AB930 | sp_AtuTempoRodada | +74 | — | 004ABE0C | 004ABD94;004AC011 | — / — |
| 004AC310 | rsInfoRodadaAtual | +78 | +7C | 004AC922 | — | 004AC8C3 / 004AC940 |

Foram recuperados 15 campos Command e 6 Recordset, total de 21 referências distintas recuperadas. Offsets são hexadecimais; lacunas não significam campos vazios. O teste é Recordset Is Nothing nos seis caminhos de consulta; nos demais é Command Is Nothing. O objeto global é um ponteiro para armazenamento dos caches, não uma instância única de ADODB.Command.

## Caminhos normais

- 004A11E0: a primeira criação usa parâmetros inicialmente VT_ERROR/Missing (ver matriz original); em 004A1739 converge com o ramo de reuso, atribui Cd_Rodada (Integer, arg_8) em 004A18A3 e Dt_IniSorteio (Date, arg_C) em 004A1A4B. Único Execute 004A1AE8.
- 004A3230: assinatura nativa arg_8 Date, arg_C Integer. A ordem SQL é Situacao, Data; o caminho de reuso atribui Data antes de Situacao (004A39AC, 004A3B4D).
- 004A9530: arg_8 Integer, arg_C Boolean, arg_10 Long. As atribuições no caminho de reuso preservam estes subtipos Variant.
- 004A5D70: arg_C Long, arg_10 Integer, arg_14 e arg_18 Boolean. No reuso, as duas flags são convertidas com IIf(flag,-1,0) em 004A6B89 e 004A6D72, produzindo VT_I2. O primeiro argumento arg_8 é armazenamento do retorno Variant (004A715F–004A7179), não um parâmetro SQL. A origem do retorno deve ser examinada antes de implementar a função inteira.
- 004A7BA0: o campo Dt é convertido por __vbaDateVar em 004A8692 e escrito no endereço recebido em arg_C em 004A869B (Date ByRef). Em seguida StatusRodada é convertido para Long, com -1 se Null (004A893F/004A8949).
- 004A1DE0, 004A25E0, 004A7190, 004A7BA0, 004A8C20, 004AC310: Open apenas na criação; Requery(-1) no reuso. Em rsPausa e VerStatusRodada o parâmetro é atualizado antes de Requery. rsPausa também chama +13C da interface Recordset20 em 004A2F20; conferir assinatura do retorno antes de traduzir.
- Prepared=True aparece somente onde há chamada observada ao slot +40 de Command15 com -1. Ver CSV, não impor Prepared aos demais.

## Tratamento de erros

O IID A4C466B8-499F-101B-BB78-00AA00383CBB identifica _ErrObject; +1C lê Number, +44 é Raise. O decisor comum 004D89D0 foi localizado em modVBGuard.bas. frmVBGuard.cmdAcao_Click grava 004DC024: sair=3 (004DA6AA), tentar=4 (004DA688), ignorar=5 (004DA699). Ver [VBGUARD_RECONSTRUCAO.md](VBGUARD_RECONSTRUCAO.md). Retorno 3 reemite erro; 4 chama __vbaResume(-2); 5 chama __vbaResume(-1). Não atribuir efeito de transação ou idempotência às rotinas de cache. Nenhuma conexão real aberta.

## Fontes

[COMANDOS_ADO.csv](../../03_CONTRATOS/COMANDOS_ADO.csv), [PARAMETROS_ADO.csv](../../03_CONTRATOS/PARAMETROS_ADO.csv), [COM_VTABLE_CALLS_TIMERS_ADO.csv](../../03_CONTRATOS/COM_VTABLE_CALLS_TIMERS_ADO.csv), [ADO_BYREF_COPYBACK.csv](../../03_CONTRATOS/ADO_BYREF_COPYBACK.csv). Esta revisão substitui as classificações anteriores de cache provável/ausente. O corpo T-SQL do servidor não foi recuperado.


## Caminhos de retorno dos seis binders de consulta

[Revisão agenda e consultas](../SORTEIO/REVISAO_AGENDA_CONSULTAS.md) e [adaptadores de consulta](basBindersConsultaRecuperados.bas). rsPausa chama Clone(-1) de Recordset20 (+13C) em 004A2F20 e cast em 004A2F73; não retorna diretamente o cache original. rsAcompProgramacao, rsQtJogadorRodada e rsInfoRodadaAtual devolvem a referência em cache (AddRef 004A78DD, 004A928B, 004AC99F). Dt_Servidor retorna Date; VerStatusRodada escreve Dt ByRef antes de retornar Long. Os adaptadores exigem mocks, não reproduzem handlers nem acessam banco.


## Três adaptadores restantes

[Revisão dos eventos visuais e binders](../SORTEIO/REVISAO_EVENTOS_VISUAIS_BINDERS.md): 004A3230 e 004A9530 têm adaptadores de caminho normal; 004A5D70 permanece parcial, pois o conteúdo do Variant de retorno não foi recuperado. Na criação de 004A5D70 os flags são VT_BOOL; no reuso são VT_I2 via IIf(-1,0) em 004A6B89/004A6D72. 004A3230 cria Situacao antes de Data, mas no reuso escreve Data antes de Situacao. Ver [basBindersAuxiliaresRecuperados.bas](basBindersAuxiliaresRecuperados.bas). Nenhum handler integral recuperado; usar somente mocks.


## Revisão do retorno de 004A5D70

[REVISAO_CICLO_METADADOS.md](../SORTEIO/REVISAO_CICLO_METADADOS.md) registra as referências locais do Variant de retorno, a ausência de atribuição explícita no listing e o descarte do retorno pelos dois call sites de ProcessaPreReserva. Empty é hipótese, não conclusão; falta provar inicialização do frame e excluir aliases. Handler usa 004D89D0, Raise e os sentinelas -2/-1 de __vbaResume. Mantida classificação parcial.


## Nova evidência de inicialização do Variant

[RUNTIME_VARIANT_RESUME.md](RUNTIME_VARIANT_RESUME.md): __vbaChkstk zera via REP STOSD os 368 bytes alocados pelo prólogo 004A5D70; inclui var_30/2C/28/24. Inicialização VT_EMPTY demonstrada estaticamente no DLL distribuído, retorno normal Empty fortemente sustentado mas aliases e exceções não eliminados. [Suíte de Recordset](../../06_EQUIVALENCIA/basEquivRecordset.bas) cobre os seis adaptadores de consulta, sem provider; não executada.
