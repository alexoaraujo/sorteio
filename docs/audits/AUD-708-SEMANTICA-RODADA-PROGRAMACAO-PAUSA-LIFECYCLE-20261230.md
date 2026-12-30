# AUD-708 — Semântica de criação de rodada, programação, pausa e lifecycle

Data: 2026-12-30  
Branch de registro: docs/aud-242-form-descriptor-20261228  
Fonte SQL: `work/full-schema-legacy-regressions-20261223` (commit `ca5f212fb0d9b95e4294bb74d9959f9de70c1786`)  
Fonte VB6: `Sorteio/decompile/Sorteio.bas` (blob `633dd994a7db6d281533b3d517be53262a5ba8e3`)

## 1. Criação de rodada — `sp_NovaRodada`

Assinatura: `@Cd_Rodada integer`, `@Dt_IniSorteio datetime`.

- Captura `GETDATE()` como `@Dt_IniRodada`.
- Se `@Cd_Rodada=0`, lê a última rodada por `ID_Rodada DESC`; compara dia com `DATEDIFF(dy,...)`; escolhe novo código, iniciando em 1 quando não há rodada anterior válida.
- Copia configuração de `Rodada_Config` para variáveis de prêmio, série, quantidade e tipo.
- Para `TipoRodada=0`, zera valores de cartela/linha/bingo/acumulado e `Qt_BolaMaxima`; para `TipoRodada=1`, zera cartela/acumulado e `Qt_BolaMaxima`.
- Insere em `Rodadas` os dados da rodada, incluindo `Dt_IniSorteio` e `TipoRodada`.
- Marca programações anteriores à data de início como `Situacao=2`, exceto as que já têm `Situacao=4`.

### Trigger `tr_NovaRodada` — extraída da origem

A trigger `tr_NovaRodada` foi preservada com SHA-256 de origem `408BB03EF28B00E876B5FAA7DB45CB499EAAB384D0D2C1E192A0356D85488CDA`. Em INSERT de `Rodadas`, ela:
- zera contadores e bitmap de `Cartelas` e limpa `Cd_Jogador` para cartelas atribuídas;
- lê `Vl_SuperBingo` de `Rodada_Config`;
- lê um único `ID_Rodada` e `Dt_IniSorteio` de `Inserted`;
- procura `ID_Programacao` em `Programacao` por igualdade de `Data = Dt_IniSorteio`;
- atualiza `Rodadas.Vl_SuperBingo` e `Rodadas.ID_Programacao`.

Importante: a trigger usa variáveis escalares para `Inserted` e para a consulta de `Programacao`. O corpo não trata explicitamente múltiplas linhas inseridas nem múltiplas programações com a mesma data. Não converter essa trigger para lógica multi-row nem inferir unicidade sem constraints/evidência adicional.

## 2. Finalização — `sp_FinalizaRodada`

Assinatura `@ID_Rodada int`. Obtém `ID_Programacao` a partir de `Rodadas`, marca como jogadas todas as ações da rodada exceto `Cd_Jogada=255`, define `Dt_FimRodada=GETDATE()` e marca a programação associada como `Situacao=4`. A ligação da programação depende de `Rodadas.ID_Programacao`; a trigger `tr_NovaRodada` acima é a evidência de preenchimento no fluxo de INSERT observado.

## 3. Interrupção — `sp_InterrompeRodada`

Assinatura `@ID_Rodada int`. Define `StatusRodada=255`, `Fl_Interrompida=-1`, `Dt_FimRodada=GETDATE()`; desabilita `Rodada_Config.Fl_HabilitarPreVenda`; marca como jogadas todas as ações da rodada exceto `Cd_Jogada=255`. A procedure não altera `Programacao.Situacao` no corpo examinado.

## 4. Reinício de venda — `sp_RestartaVendaRodada`

Assinatura `@ID_Rodada int`. Define `StatusRodada=1`, `Fl_Interrompida=0` e reseta `Fl_Jogou=0` somente para `Cd_Jogada IN (10,12)`. Não reabre explicitamente programação nem reativa `Fl_HabilitarPreVenda` no corpo da procedure.

## 5. Pausa — `sp_PausaRodada`

Assinatura `@ID_Rodada int`, `@Cd_UsuPausa char(4)`, `@Motivo varchar(1024)`, `@Fl_Pausa int`. O corpo apenas insere uma linha em `Rodadas_Pausadas` com `GETDATE()` e os quatro valores. Um bloco `IF NOT EXISTS` está comentado; portanto, não há deduplicação/garantia de uma única pausa ativa no corpo disponível. Não há evidência VB6 suficiente encontrada nesta revisão para correlacionar um callsite a essa procedure.

## 6. Callsite VB6 e decisão sobre adapters

A busca no BAS recuperado encontrou `sp_NovaRodada` no bloco em torno de VA `004A1B6F`, `sp_FinalizaRodada` em `004A45F0`, `sp_InterrompeRodada` em `004AACD8` e `sp_RestartaVendaRodada` em `004AB6B8`. Em todos esses blocos, o nome da conexão/objeto `qryBINGO` e chamadas `Unknown_VTable_Call` aparecem; isso reforça a existência dos binders nominais, mas não resolve parâmetros efetivos/copyback nem o objeto COM. `sp_PausaRodada` não apareceu como string no BAS examinado.

ADO inventory e auditorias anteriores correlacionam três wrappers lifecycle com `ID_Rodada/adInteger/Input/4`:
- `Rotinas.Proc_14_2_4A3EE0` → `sp_FinalizaRodada`;
- `Rotinas.Proc_14_9_4AA570` → `sp_InterrompeRodada`;
- `Rotinas.Proc_14_10_4AAF50` → `sp_RestartaVendaRodada`.

Não implementar ainda adapter para `sp_NovaRodada` ou `sp_PausaRodada`: embora os corpos SQL estejam disponíveis, falta contrato VB6/ADO independente de parâmetros e fluxo. Não mudar os adapters existentes para inferir transações, número de linhas, retry, idempotência ou status de programação.

## 7. Riscos e pendências

1. Proveniência dos corpos de procedures: ainda não demonstrada byte a byte contra `dbBingo_Origem_2004`; são scripts da cópia de teste. A trigger `tr_NovaRodada`, por sua vez, tem declaração explícita de extração read-only da origem e hash SHA-256.
2. `Situacao=2` e `Situacao=4` têm comentários no SQL como programação não ocorrida/efetuada; demais valores e máquina de estados completa não foram estabelecidos.
3. A trigger `tr_NovaRodada` usa comparação `Data = Dt_IniSorteio`; o tipo `Programacao.Data` no schema é `smalldatetime`, enquanto `Dt_IniSorteio` e `Rodadas.Dt_IniSorteio` são `datetime`. Não presumir igualdade por dia ou ignorar componente de hora.
4. O comportamento multi-row da trigger e duplicidade de `Programacao.Data` não foram validados.
5. Os testes de integração R100 cobrem `sp_FinalizaRodada`, mas não estabelecem equivalência de aplicação nem validam todos os caminhos VB6.

## Fontes e hashes

- `sp_NovaRodada`: `94ff1f71e923c0c228625235be6024d680927270`.
- `sp_FinalizaRodada`: `1530ac03c614f0c69a0d90f904af35d07233edce`.
- `sp_InterrompeRodada`: `59a13c04019f6b64aae30b073be731d9b5217324`.
- `sp_RestartaVendaRodada`: `59c5fb2f56b22e29193696878ac8c81b7c440c37`.
- `sp_PausaRodada`: `8c871ee1a7f4ce52fd353d9bf33a6609b678dbdc`.
- `tr_NovaRodada`: `9e4da8e7f17bde8285cfd2fb570706a74a632564`.
- Schema `Programacao`, `Rodadas`, `Rodada_Jogadas`, `Rodadas_Pausadas`: `schema_dbBingo_2004.sql`, blob `bd9ee06d43ce9c04a6534a5e85ca7847bfb5edb2`.

Análise estática de arquivos versionados e de documentação de workflow já existente. Nenhum banco acessado ou modificado nesta etapa; nenhum binário/OCX/ActiveX executado; nenhum teste ou build executado.
