# AUD-709 — Cobertura e proveniência dos testes de triggers SQL

Data: 2026-12-30  
Branch de registro: docs/aud-242-form-descriptor-20261228  
Branch-fonte dos scripts: `work/full-schema-legacy-regressions-20261223`, commit `ca5f212fb0d9b95e4294bb74d9959f9de70c1786`

## 1. Separação de artefatos e ambientes

O arquivo `decompiler/SQL/scripts/schema_dbBingo_2004.sql` contém o schema e procedures, mas não contém qualquer `CREATE TRIGGER`. As 31 definições de triggers estão preservadas separadamente em `triggers_original/`; quatro triggers de rodada/cartelas têm subset instalável separado e três triggers downstream têm outro subset. Portanto, o sucesso do workflow R100 (SQL Server 2022 full schema/procedures) não deve ser descrito como execução de triggers.

Os testes comportamentais das triggers usam scripts PowerShell separados, explicitamente direcionados a SQL Server 2008 R2 SP3 (10.50.6220.0), database `dbBingo` descartável/teste, com preflight exigindo zero triggers/fixtures, instalação temporária, rollback ou limpeza e remoção das triggers. Não acessam `dbBingo_Origem_2004` para execução.

## 2. Testes comportamentais documentados

### Quatro triggers core

`run_sql2008r2_draw_trigger_branch_smoke.ps1` instala e testa em transação revertida:
- `tr_NovaRodada`: associação de `ID_Programacao` e cópia de `Vl_SuperBingo`;
- `tr_CompraMeta`: dois registros `Cd_Jogada=12`, prêmios 100 e 0, reset de `Rodada_Config.Vl_Acumulado`;
- `tr_Qt_BolasTotal`: recálculo de `Qt_BolasTotal`;
- `tr_CartelasAUX`: snapshot de cartelas na transição para status 255.

`run_sql2008r2_legacy_sp_sorteio_draw_triggers_smoke.ps1` instala as mesmas quatro triggers e chama a procedure original `sp_SORTEIO` dentro de wrappers de teste com application lock por rodada. O relatório versionado registra PASS, sequência serializada 1/2, estado de cartela e cleanup. O application lock pertence ao wrapper de teste; não foi adicionado à procedure legado. Não confundir esse teste com a reprodução da corrida de `sp_SORTEIO` sem wrapper, documentada em R99/R100.

### Três triggers downstream

`run_sql2008r2_downstream_sales_prize_triggers_smoke.ps1` testa em transação revertida:
- `tr_AtualizaVendidas`: atribuição de cartela, contadores da rodada/jogador, débito de crédito e lançamentos em `ContaCorrente`/`Rodada_Jogadores`;
- `tr_Premiacao`: arredondamento de 12,345 para 12,35 e crédito em `Jogador.Premios`;
- `tr_SacaPremiacao`: somente `TipoOperacao=4`, status 2 e redução do saldo de prêmios.

Os relatórios JSON versionados registram PASS para os três scripts e `trigger_test_coverage.json` consolida as sete triggers com teste comportamental.

## 3. Limites da cobertura

- `tr_SacaPremiacao` com `TipoOperacao=1` (conversão em cartelas, `sp_Creditos` e `sp_BonusCompraConversao`) não foi testada.
- Outros ramos condicionais/limites de `tr_AtualizaVendidas`, `tr_CompraMeta`, `tr_CartelasAUX` e `tr_NovaRodada` continuam pendentes.
- As outras 24 triggers têm fonte e inventário de dependências, mas não testes comportamentais.
- Seis triggers referenciam objetos externos `dbVideoBingo`; a integração depende de cópia descartável correspondente.
- O workflow `91-sorteio-trigger-source-validation.yml` valida fontes, hashes e subset; não é workflow de execução SQL Server.
- Os arquivos JSON de resultado são evidência versionada de execução anterior nos ambientes declarados; esta auditoria apenas os leu, não repetiu os testes.

## 4. Fontes e hashes

- Subset core: `triggers_draw_subset_dbBingo.sql`, blob `f7fe275ad59c77fb663e6b39d80d9517f2da15b3`.
- Subset downstream: `triggers_downstream_subset_dbBingo.sql`, blob `90bee514507b3cc0a97cab71d7432fc9fc53463c`.
- Teste core branches: `run_sql2008r2_draw_trigger_branch_smoke.ps1`, blob `dcdf7e18f6f6e3e0e0cf72a26952947501fe19b5`; resultado `sql2008r2-draw-trigger-branches-smoke.json`, blob `60bdaeafb78ca0f9da55eae4d95a55ab7d0a99f7`.
- Teste sp_SORTEIO + core triggers: `run_sql2008r2_legacy_sp_sorteio_draw_triggers_smoke.ps1`, blob `159ac9d523d28df8f19e92c8737d1a626d747370`; resultado `sql2008r2-legacy-sp-sorteio-draw-triggers-smoke.json`, blob `8640bd2806e02869157ddcc14bcc3318a74e15f3`.
- Teste downstream: `run_sql2008r2_downstream_sales_prize_triggers_smoke.ps1`, blob `cbd3c6771299a182ae7a493167af8bef5c4c1f19`; resultado `sql2008r2-downstream-sales-prize-triggers-smoke.json`, blob `87d8bf60a88bcb1f6da05e1acab95768764bc864`.
- Matriz: `trigger_test_coverage.json`, blob `ad78ef0a4c079f832f2d1bef8fc168da0b4396fa`.

## Conclusão

Há evidência executada de sete triggers no SQL Server 2008 R2 SP3, com escopo de fixtures específico e cleanup documentado. O R100 SQL Server 2022 cobre schema/procedures, não triggers. Os testes são úteis, mas não substituem cobertura dos ramos pendentes nem provam equivalência de toda a aplicação. Não executar esses scripts durante esta auditoria.

Somente leitura de arquivos e relatórios versionados. Nenhum banco acessado/modificado; nenhum binário/OCX/ActiveX executado; nenhum teste repetido.
