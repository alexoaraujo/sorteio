# Descoberta e reconciliação dos corpos SQL do Sorteio — 24/12/2026

## Resultado da varredura

Foi localizada uma fonte SQL já presente no repositório de análise:

- `decompiler/SQL/scripts/schema_dbBingo_2004.sql` — 5.668 linhas, 431.178 bytes.
- Scripts individuais: `dbo.sp_SORTEIO.StoredProcedure.sql`, `dbo.sp_SORTEIO_Ganhadores.StoredProcedure.sql`, `dbo.sp_NovaRodada.StoredProcedure.sql`, `dbo.sp_FinalizaRodada.StoredProcedure.sql`, `dbo.sp_InterrompeRodada.StoredProcedure.sql` e `dbo.sp_RestartaVendaRodada.StoredProcedure.sql`.
- Os scripts individuais identificam `USE [dbBingo]` e carimbo de extração em 16/12/2026 às 15:51:05. O schema agregado contém carimbos próximos de 15:31:23/24.
- A correspondência de nomes, parâmetros e lógica entre o schema agregado e os scripts individuais é evidência forte de que há corpos server-side disponíveis para análise. Ainda não prova que o dump corresponde exatamente ao banco/build em produção nem que foi restaurado/testado.

Esta descoberta corrige a conclusão anterior de que não havia corpo SQL no workspace. A documentação da Etapa 7/8 estava desatualizada/incompleta quanto à existência desses artefatos. Não apagar nem substituir os relatórios históricos; atualizar a matriz de proveniência e registrar a divergência.

## Contrato recuperado de sp_SORTEIO

Assinatura SQL:
`@Id_Rodada int, @BolaSorteada tinyint, @Cancelar int, @Cd_Jogada int OUTPUT, @Qt_JogadoresParaBater int OUTPUT, @Cartela varchar(255) OUTPUT, @FimRodada smallint OUTPUT`.

Fluxo estático:
1. Calcula `@BolaNum = COUNT(*)` em `BolasRodada` para a rodada com `Fl_Cancelada = 0`, depois soma 1.
2. Lê `StatusRodada` da tabela `Rodadas`.
3. Quando `@Cancelar = 0`, atualiza o bitmap `Cartelas.Sorteado` com OR e os contadores de linhas usando `IndiceBolas.Pos` para a bola recebida; insere a bola em `BolasRodada` com `Fl_Cancelada = 0`.
4. No ramo de cancelamento, atualiza o bitmap usando XOR, decrementa os contadores da linha correspondente e marca como canceladas as linhas de `BolasRodada` da rodada com o mesmo `BolaSorteada`.
5. Chama `sp_SORTEIO_Ganhadores` com `@ID_Rodada`, `@BolaNum` e quatro outputs.

## Contrato recuperado de sp_SORTEIO_Ganhadores

- Lê `StatusRodada` e `Qt_BolaMaxima` da rodada.
- Em status 11 (Bingo), seleciona a cartela líder; se existir cartela com 15 bolas, calcula e grava ganhadores de Bingo e, quando `@BolaNum <= @Qt_BolaMaxima`, também o acumulado; atualiza `Qt_BolasBingo`.
- Em status 10 (Linha), seleciona a cartela líder; se houver linha completa, grava ganhadores de Linha e atualiza `Qt_BolasLinha`.
- Quando há vitória, avança para a próxima jogada pendente em `Rodada_Jogadas`, atualiza `Rodadas.StatusRodada` e marca `Fl_Jogou`; se não houver próxima jogada, define status 255 e `@FimRodada = -1`.
- Normaliza outputs nulos: `@Qt_JogadoresParaBater = -1`, `@Cartela = ''` e `@Cd_Jogada = @StatusRodada`.

## Outros corpos disponíveis e confirmados por leitura

- `sp_NovaRodada`: lê configuração da rodada, calcula código quando `@Cd_Rodada = 0`, aplica regras para rodada teste/especial, insere em `Rodadas` e marca programações anteriores como não ocorridas.
- `sp_FinalizaRodada`: marca jogadas não finais como efetuadas, grava `Dt_FimRodada` e define `Programacao.Situacao = 4`.
- `sp_InterrompeRodada`: status 255, `Fl_Interrompida = -1`, data fim, desabilita pré-venda e marca jogadas não finais como efetuadas.
- `sp_RestartaVendaRodada`: status 1, limpa `Fl_Interrompida` e reabre jogadas 10 e 12.

## DDL das tabelas relacionadas

A leitura dos scripts individuais com carimbo de 16/12/2026 15:51:04 confirmou:

- `BolasRodada`: PK não clusterizada apenas em `Chave` (IDENTITY); `ID_Rodada`, `BolaNum`, `BolaSorteada`, `Fl_Cancelada` são NOT NULL; default de `Fl_Cancelada` é 0. Não há unique constraint composta visível para `(ID_Rodada, BolaNum)` nem para `(ID_Rodada, BolaSorteada)` nesse script.
- `Cartelas`: PK não clusterizada em `Cd_Cartela`; bitmap `Sorteado` e contadores de linha têm default 0.
- `IndiceBolas`: PK não clusterizada composta `(Cd_Cartela, Num)`; `Pos` permite NULL no DDL.
- `Rodadas`: PK clustered em `ID_Rodada`.
- `Rodada_Jogadas`: PK não clusterizada composta `(ID_Rodada, Cd_Jogada)`.

O relatório histórico `RECUPERACAO_SP_SORTEIO_STATUS.md` descreve um DDL anterior de `BolasRodada` sem PK/identity/default. O script agora localizado apresenta `Chave IDENTITY`, PK e default para `Fl_Cancelada`. Há divergência concreta entre snapshots; não assumir que qualquer um é canônico sem verificar origem e versão.

## Procedures auxiliares e ciclo operacional

Também foram lidos:
- `sp_AtuInfoRodada_Config`: seleciona a próxima programação a partir de `@Dt`, devolve data/ID/código por parâmetros OUTPUT e atualiza `Rodada_Config`.
- `sp_AtuTempoRodada`: atualiza tempos da rodada usando `dbo.f_DifMinSeg`.
- `sp_EfetivaCompraCartelas` e `sp_CompraCartelas`: lógica de compra/pré-venda, limites por jogador, créditos e disponibilidade.
- `sp_IniciaVenda`: limpa atribuição anterior de cartelas, processa reservas e pré-vendas, apaga fila de pré-venda e atualiza status da rodada.
- `sp_AtuConfigRodadaEmVenda`: copia configuração vigente para a rodada atual, aplicando regras para rodada teste/especial.
- `sp_InfoRodada`: retorna estado/data da rodada mais recente.
- `sp_CancelaRodada`: define status 254 e registra data, usuário e motivo.
- `sp_PausaRodada`: insere evento em `Rodadas_Pausadas`; a proteção contra duplicidade está comentada.
- `sp_BolasFaltantes` e `sp_BolasFaltantesAUX`: consultas agregadas para acompanhamento de Linha/Bingo.

**Hipótese de defeito em Qt_Faltante:** em dois ramos de `sp_EfetivaCompraCartelas`, quando a disponibilidade é insuficiente, o código atribui primeiro `@Qt = @Qt_Disponivel` e depois calcula `@Qt_Faltante = @Qt - @Qt_Disponivel`. Após a atribuição, a subtração resulta em zero. Não corrigir sem confirmar regra de negócio e consumidores.

**Risco de espera:** o ramo de status 0 usa loop `WHILE @StatusRodada = 0` com consultas repetidas e sem `WAITFOR`/backoff visível. Pode consumir CPU enquanto aguarda; validar somente em ambiente controlado.

`sp_Creditos` registra movimentos em `ContaCorrente`, opcionalmente registra ocorrência e incrementa `Jogador.Creditos`. Não há transação explícita visível envolvendo razão e saldo; atomicidade/idempotência precisam ser validadas antes de reimplementar.

## Triggers e efeitos downstream

Foram lidos os subconjuntos de triggers e o inventário das 31 definições originais:
- `tr_NovaRodada`: zera estado/contadores/bitmap de cartelas e preenche dados da programação.
- `tr_CartelasAUX`: ao transitar para status 255, recria snapshot em `CartelasAux`.
- `tr_CompraMeta`: pode criar ganhadores de acumulado, zerar acumulado e disparar compras-meta.
- `tr_Qt_BolasTotal`: recalcula total de bolas ao atualizar contadores.
- `tr_AtualizaVendidas`: atribui cartelas, atualiza rodadas/jogadores, reduz créditos e registra ContaCorrente.
- `tr_Premiacao`: incrementa `Jogador.Premios`.
- `tr_SacaPremiacao`: processa limite/IR, conversão em cartelas e baixa saldos.

Riscos:
1. Corpos de triggers usam variáveis escalares de `Inserted/Deleted`; DML multi-linha pode não ser tratado set-based.
2. Uma venda dispara efeitos em várias tabelas por trigger.
3. Replay de INSERT de premiação pode duplicar saldo se não houver idempotência em outra camada.
4. `tr_Qt_BolasTotal` atualiza a própria tabela; validar recursão/encadeamento.
5. Os snapshots das procedures e triggers têm proveniências/carimbos diferentes; não os fundir como uma versão única sem confirmação.

## Evidências históricas de testes SQL

A inspeção de relatórios e artefatos corrige o status anterior de “nenhum teste SQL executado”.

### R66 — schema completo / SQL Server 2022

Documento: `decompiler/11_SQL/RECOVERY_R66_FULL_SCHEMA_WRITER_TESTS.md`.

- Schema `schema_dbBingo_2004.sql` restaurado em SQL Server 2022 descartável.
- 984/988 batches executados; 161 tabelas, 41 procedures, 2 rules, 4 tipos definidos pelo usuário e 4 views instaladas.
- Testes sintéticos: sorteio normal, cancelamento uma vez, cancelamento repetido, Linha, Bingo/acumulado e finalização.
- Cancelamento repetido produziu SQLSTATE 22003 / erro nativo 220 (overflow ao converter -1 para tinyint), preservando o estado após a primeira chamada.
- Runs citados: 51253183932 e 51253723834; artefato 17628114394. Não foram reexecutados nesta continuação.

### Triggers — SQL Server 2008 R2 SP3

Documento: `decompiler/SQL/scripts/triggers_original/README.md`, inventário `decompiler/11_SQL/trigger_test_coverage.json`.

- 31 definições ativas extraídas em modo somente leitura de `dbBingo_Origem_2004`.
- Sete triggers de sorteio/cartelas/rodada/premiação têm testes comportamentais documentados.
- Quatro triggers centrais foram exercitadas com `dbo.sp_SORTEIO` por wrapper com application lock transacional; três downstream foram testadas em transações rollback-only.
- `tr_SacaPremiacao` cobriu somente `TipoOperacao=4`; conversão `TipoOperacao=1` permanece sem teste.
- 24 triggers restantes têm fonte preservada e inventário de dependências, sem teste comportamental.
- Inventário registra limpeza das fixtures, zero triggers de usuário após limpeza e DBCC CHECKDB sem erros.

### Suíte Python SQL Server

`python_qt/tests/sqlserver/test_legacy_procedures.py` cria `SorteioContractTests` e instala procedures sobre tabelas simplificadas. Testa sorteio, cancelamento, cancelamento repetido, reutilização de ordinal, rollback ambiente e erro após autocommit. Também define `usp_TestOnlyExecuteDraw`, que é modelo de teste para idempotência/versão/lock, não procedure legada nem implementação implantada.

A fixture simplificada usa contadores `int` e tabela `BolasRodada` sem a estrutura completa do DDL de 16/12/2026. Por isso espera, na segunda chamada de cancelamento, bitmap 1 e contador -1; isso difere do schema completo R66, que falha com overflow tinyint e preserva o estado. Manter resultados separados por versão de fixture.

## Corrida concorrente e serialização

### Writer legado sem proteção

R99/R100 documentam duas sessões independentes executando o `sp_SORTEIO` inalterado para bolas distintas na mesma rodada. DMV mostrou espera em cadeia; após liberar o bloqueador, ambas persistiram `BolaNum=1`. R100 automatizou a reprodução em SQL Server 2022 descartável: `BolaNum=1, COUNT(*)=2, COUNT(DISTINCT BolaSorteada)=2`; cartela `Sorteado=3, Qt_BolasLinha1=2`. Workflow 51334619423 concluiu com sucesso segundo o relatório preservado.

### Candidato de serialização

R101 mantém duas alternativas: `sp_getapplock` exclusivo por rodada com proprietário Transaction, ou `UPDLOCK, HOLDLOCK` na linha estável de `Rodadas`. Índice único filtrado não substitui transação, pois o writer legado atualiza cartelas antes do INSERT em `BolasRodada`; sem transação pode deixar estado parcial. Nenhum índice foi criado e nenhum writer legado foi alterado.

### Wrapper transacional documentado

- SQL Server 2022: run 51362532788 chamou o `sp_SORTEIO` inalterado em duas sessões com transação externa + application lock por rodada; bolas 7 e 8 receberam sequência 1 e 2 e cartela [3,2].
- SQL Server 2008 R2 SP3, base de teste `dbBingo`: JSON `sql2008r2-legacy-sp-sorteio-applock-smoke.json` registra PASS; workers obtiveram lock 0/1, sequência 1/2, cartela `CARD|3|2`.
- SQL Server 2008 R2 SP3 com quatro triggers draw subset: R101 registra sequências 1/2, `Sorteado=3`, `Qt_BolasLinha1=2`, `Qt_BolasTotal=2`, limpeza e DBCC CHECKDB sem erros. Os ramos guardados de `tr_CompraMeta` e `tr_CartelasAUX` foram testados separadamente.
- O candidate lock sintético em `tempdb` também passou em SQL Server 2008 R2, mas não chama o writer legado.

A evidência demonstra que um wrapper transacional por rodada pode serializar o writer legado nas fixtures documentadas. Não significa que o sistema de produção já esteja corrigido ou que o wrapper tenha sido integrado ao executável.

## Estado de segurança e ações desta continuação

- Foram lidos scripts, relatórios, fixtures, inventários e resultados locais.
- Nenhum comando SQL foi executado nesta continuação.
- Nenhuma procedure, trigger, índice, banco, MDF/LDF, executável original, Registro, COM ou fonte VB6 foi alterado.
- Nenhum teste foi reexecutado; os resultados citados são evidências históricas preservadas.
- Não houve instalação SP6 nem alteração de privilégios.
- O build VB6 continua bloqueado pelo Data Environment designer COM ausente; o backup pré-SP6 continua inexistente.
- A evidência SQL não certifica equivalência com o binário implantado nem libera produção.

## Próximas etapas

1. Fazer diff/hash dos scripts individuais contra os corpos extraídos dos dois schemas agregados; manter snapshots separados.
2. Cruzar parâmetros SQL com `SP_SORTEIO_ADO_PARAMETERS.csv`, binders e call sites x86.
3. Rastrear origem/versão dos scripts SQL e das triggers.
4. Transformar os riscos em testes de regressão em banco descartável: compra parcial, fila de pré-venda, créditos/estorno, pausa duplicada, cancelamento, replay, timeout ambíguo e concorrência.
5. Avaliar o wrapper de serialização como candidato arquitetural, sem alterar o writer legado até decisão de compatibilidade.
6. Retomar Data Environment somente após backup verificável e privilégio administrativo legítimo.
