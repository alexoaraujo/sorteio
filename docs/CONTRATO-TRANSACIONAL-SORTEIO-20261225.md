# Contrato transacional do sorteio — reconciliação 2026-12-25

## Escopo e segurança
- Inspeção estritamente read-only de `dbBingo` e `dbBingo_Origem_2004`.
- Nenhuma procedure, tabela, índice ou trigger foi alterado.
- O motor novo continua restrito a `Sorteio_Validation_20261224`.
- `C:\loto\Sorteio.exe` e os bancos originais permanecem intocados.

## Estrutura reconciliada
As duas bases possuem as mesmas colunas examinadas nas tabelas:
`Cartelas`, `IndiceBolas`, `BolasRodada`, `GanhadoresRodada`, `Rodadas`, `Rodada_Jogadas`, `Rodada_Config`.

### Colunas funcionais observadas
- `Cartelas`: `Cd_Cartela`, `Bola01..Bola16`, `Sorteado`, `Qt_BolasLinha1..3`, `Qt_BolasLinhaProvavel`, `Qt_LinhasFechadas`, `Qt_BolasTotal`, `Cd_Jogador`.
- `IndiceBolas`: `Cd_Cartela`, `Num`, `Pos` (Pos nullable).
- `BolasRodada`: `Chave`, `ID_Rodada`, `BolaNum`, `BolaSorteada`, `Fl_Cancelada`.
- `GanhadoresRodada`: `ID_Rodada`, `Cd_Jogada`, `Cd_Jogador`, `Cd_Cartela`, `Fl_Cancelada`, `Vl_Premio`.
- `Rodadas`: estado `StatusRodada`, contadores Linha/Bingo, limite de bolas, valores de prêmio, estorno/interrupção e referência de programação.
- `Rodada_Jogadas`: `ID_Rodada`, `Cd_Jogada`, `Ordem`, `Fl_Jogou`.
- `Rodada_Config`: valores e limites globais de prêmios, tipo de rodada e parâmetros de venda.

## Divergências de integridade e performance
### dbBingo
- `BolasRodada`: somente PK em `Chave`; sem índice composto único para rodada/bola.
- `Cartelas`: PK em `Cd_Cartela`; nenhum índice adicional listado no conjunto inspecionado.
- `IndiceBolas`: PK em `(Cd_Cartela, Num)`.
- `GanhadoresRodada` e `Rodada_Config`: nenhum índice listado na inspeção.
- Sem triggers nas sete tabelas centrais examinadas.

### dbBingo_Origem_2004
- `BolasRodada`: PK em `Chave`, índices não únicos `(ID_Rodada, Fl_Cancelada)` e `(ID_Rodada)`.
- `Cartelas`: índices auxiliares em jogador/cartela e contadores de linhas/total.
- `IndiceBolas`: índice adicional em `Num`.
- `GanhadoresRodada`: índices auxiliares em jogada/rodada/jogador/cartela.
- `Rodada_Jogadas`: índices auxiliares em rodada e estado de jogada.
- Triggers adicionais descritas abaixo.

## Triggers de dbBingo_Origem_2004 — comportamento observado
- `tr_Qt_BolasTotal` (UPDATE Cartelas): quando contadores de linha são atualizados, recalcula `Qt_BolasTotal` para todas as cartelas com jogador não nulo. É efeito colateral global, não limitado ao conjunto `inserted`.
- `tr_CartelasAUX` (UPDATE Rodadas): na transição para `StatusRodada=255`, limpa `CartelasAux` e copia nela as cartelas atribuídas.
- `tr_CompraMeta` (UPDATE Rodadas): ao sair do estado 11 sob a condição de limite, replica ganhadores da jogada 11 como jogada 12 e zera `Rodada_Config.Vl_Acumulado`; também gera compras aleatórias via `sp_CompraMeta` quando o estado muda para 1.
- `tr_NovaRodada` (INSERT Rodadas): zera atribuição e acumuladores de todas as cartelas, lê valores de configuração e associa a programação pela data/hora da rodada.

### Riscos das triggers
- `tr_CartelasAUX`, `tr_CompraMeta` e `tr_NovaRodada` usam variáveis escalares preenchidas de `Inserted`/`Deleted`; não demonstram tratamento set-based para operações multirow. Não importar sem correção e testes dedicados.
- `tr_NovaRodada` tem efeitos globais sobre Cartelas e depende de igualdade exata de data/hora com Programacao.
- `tr_CompraMeta` inclui side effect de compra automática; não transportar esse comportamento sem especificação de negócio explícita.
- A existência dessas triggers apenas na base histórica não prova que sejam parte da versão operacional atual.

## Semântica transacional legada já comprovada
- `sp_SORTEIO` atualiza Cartelas, insere/atualiza `BolasRodada` e chama `sp_SORTEIO_Ganhadores`.
- As procedures examinadas não têm transação explícita própria; testes descartáveis demonstraram possibilidade de commit parcial.
- Cancelamento legado usa XOR em `Sorteado` e decrementa contadores, não é idempotente sob repetição.
- A apuração pode inserir ganhadores, atualizar valores acumulados, atualizar `Rodadas.StatusRodada` e marcar `Rodada_Jogadas.Fl_Jogou`.
- O fluxo novo não deve chamar essas procedures legadas nem compartilhar suas tabelas durante validação.

## Contrato recomendado para o mecanismo novo
1. **Round aggregate**: estado, versão otimista, sequência persistida, cursor, hash e parâmetros imutáveis da rodada.
2. **Draw event**: UUID idempotente, número sequencial, bola, estado e trilha temporal; uma chave não pode ser reutilizada entre rodadas.
3. **Ticket projection**: para cada cartela participante, mapear bola para posição por dados equivalentes a `IndiceBolas`; manter bitmap e contadores derivados de forma determinística.
4. **Prize evaluation**: avaliar Linha/Bingo a partir dos cartões e das regras versionadas da rodada, sem side effects escondidos em triggers.
5. **Award ledger**: registrar prêmio por rodada/jogada/jogador/cartela com chave idempotente e precisão decimal de quatro casas compatível com SQL `money`; não zerar acumulado sem evento de ledger correspondente. A conversão/liquidação em centavos fica separada e explícita.
6. **Game-phase transition**: avançar `Cd_Jogada` conforme `Rodada_Jogadas.Ordem`, com transição atômica e idempotente.
7. **Cancellation**: cancelar um evento específico uma única vez e reconstruir projeções derivadas; não aplicar XOR repetido nem simplesmente decrementar contadores cegamente.
8. **Audit/outbox**: registrar cada transição e publicar efeitos externos somente após commit.

## Pendências antes de implementar Cartelas/Ganhadores
- Confirmar o significado funcional de `Bola16` e a correspondência de `IndiceBolas.Pos` 1..15/16.
- Recuperar integralmente os corpos de `sp_SORTEIO_Ganhadores` e `sp_BolaSorteada` e validar regras por tipo de rodada.
- Documentar estados válidos de `StatusRodada`, jogadas especiais (incluindo 90, 12, 255 e 254) e condições de encerramento/estorno.
- Reconciliar triggers históricas com versão operacional e com os fluxos de compra/premiação.
- Criar fixtures sintéticas de cartelas e prêmios no banco descartável e comparar resultados por evento.
- Não integrar UI VB6 até o cliente HTTP compilar e passar os testes de contrato.

## Status
- Reconciliação de colunas: concluída para as sete tabelas.
- Comparação de índices/triggers: concluída para o conjunto inspecionado.
- Definições das quatro triggers históricas: lidas; três possuem seleção escalar de inserted/deleted.
- Implementação de Cartelas/Ganhadores: pendente.
- Produção/integração VB6: pendente.
- PIX: reservado para a fase final.

## Regras de apuração recuperadas integralmente — sp_SORTEIO_Ganhadores
A leitura read-only do corpo integral em `dbBingo` confirmou:

### Jogada Linha (StatusRodada = 10)
- Ordena a cartela exibida por `Qt_BolasLinhaProvavel DESC, Qt_BolasTotal DESC`.
- Se nenhuma cartela tiver `Qt_BolasLinhaProvavel = 5`, retorna a contagem de cartelas com 4 como `Qt_JogadoresParaBater`.
- Quando há cartelas com 5, divide `Rodadas.Vl_Linha` pela quantidade de cartelas com 5 e jogador não vazio; insere um registro por cartela elegível em `GanhadoresRodada`, com `Cd_Jogada=10).
- Atualiza `Rodadas.Qt_BolasLinha` com o número da bola corrente.

### Jogada Bingo (StatusRodada = 11)
- Ordena a cartela exibida por `Qt_BolasTotal DESC, Cd_Cartela`.
- Se nenhuma cartela tiver `Qt_BolasTotal = 15`, retorna a contagem de cartelas com 14 como `Qt_JogadoresParaBater`.
- Quando há 15, divide `Vl_Bingo` pelo número de cartelas com 3 linhas fechadas e jogador não vazio; insere ganhadores com `Cd_Jogada=11`.
- Se `BolaNum <= Qt_BolaMaxima`, insere também prêmio acumulado com `Cd_Jogada=90` para cartelas com 15 bolas e zera `Rodada_Config.Vl_Acumulado`.
- Atualiza `Rodadas.Qt_BolasBingo`.

### Transição de fase
- Após encontrar ganhador, procura a próxima jogada não executada em `Rodada_Jogadas`, excluindo `Cd_Jogada=255`, e escolhe pela menor `Ordem`.
- Atualiza `Rodadas.StatusRodada` para a próxima jogada e marca `Fl_Jogou=-1`.
- Sem próxima jogada, define `StatusRodada=255`, `Cd_Jogada=255` e `FimRodada=-1`.
- Sem ganhador, `FimRodada=0`; saídas nulas são normalizadas para valores padrão.

### Riscos e regras que não podem ser copiadas literalmente
- A procedure não apresenta chave idempotente ou proteção contra repetição dos INSERTs em `GanhadoresRodada`; repetição do mesmo evento pode duplicar prêmios.
- Divisões por contagens de ganhadores dependem de haver elegíveis; não há guarda explícita contra divisor zero.
- O teste de existência de cartela para Linha/Bingo não aplica sempre o mesmo filtro de jogador usado nos INSERTs.
- O código atual usa `Qt_BolasTotal` e `Qt_BolasLinhaProvavel` como projeções persistidas; no sistema novo devem ser recalculadas/validadas a partir das bolas e da configuração da cartela.
- Os estados 10, 11 e 255 estão confirmados neste corpo. 90 é código de jogada para acumulado, 12 é código produzido pela trigger histórica `tr_CompraMeta`; 254 é explicitamente excluído da condição da trigger, mas seu significado de negócio ainda precisa ser confirmado.
- A sequência de fase depende de `Rodada_Jogadas.Ordem`, não de ordenação numérica do código da jogada.

## Verificação complementar de Bola16 e Pos
- Busca de módulos SQL nas duas bases por referência textual a `Bola16`: nenhum procedimento, função, view ou trigger retornou correspondência.
- Busca por `IndiceBolas.Pos` localizou somente `sp_SORTEIO` e `sp_BolaSorteada` em cada base.
- Nos corpos dessas procedures, a posição é usada para calcular o bit de `Sorteado` e os contadores das três linhas. A apuração de Linha/Bingo lê as projeções agregadas; não referencia diretamente `Bola16`.
- Isso não prova que `Bola16` seja inútil: pode ser usado pelo cliente VB6, por outras consultas dinâmicas ou por dados externos não representados em módulos SQL. Seu significado permanece aberto até completar a busca no código cliente e nos metadados de dados.

## Auditoria de integridade dos dados históricos de cartelas
Consulta agregada read-only em `dbBingo_Origem_2004`:
- 24.000 cartelas e 360.000 linhas de `IndiceBolas`.
- Todas as cartelas têm exatamente 15 linhas de índice, 15 números distintos e 15 posições distintas.
- Posições de 1 a 15, sem nulos; zero cartelas com índice inválido.
- `Bola16` estava NULL em todas as 24.000 cartelas.
- 587 cartelas com `Cd_Jogador` não nulo.
- As tabelas consultadas de `dbBingo` estavam vazias.

## Primeiro protótipo da projeção
- Criados `ticket_projection.py` e `test_ticket_projection.py` como módulo puro, sem acesso SQL.
- Projeção deriva bitmap e contadores das três linhas a partir dos eventos ativos; cancelamento é reconstrução, não XOR inverso.
- Incluída separação entre condição geométrica e elegibilidade de prêmio; apenas cartelas atribuídas entram em `eligible_winner_indices`.
- 14/14 testes unitários passaram; log em `src/draw_engine/test-results-ticket-projection-20261225.log`.
- Ainda não existe carregador SQL, ledger monetário, divisão de prêmios, acumulado, transição de fase ou integração VB6.

## Transição de fase (helper puro)
- `phase_transition.py` escolhe a próxima ação pendente por `Rodada_Jogadas.Ordem`, nunca pelo valor numérico de `Cd_Jogada`.
- Ignora ações já marcadas como executadas e o sentinela `Cd_Jogada=255`.
- Sem vencedor, preserva a fase atual; com vencedor e sem ação pendente, encerra em 255.
- Rejeita empates em `Ordem` para não simular determinismo onde o SQL legado usa `TOP 1 ORDER BY Ordem` sem desempate.
- `test_phase_transition.py`: 6/6 testes aprovados.
- A função é apenas uma decisão pura; persistência transacional, idempotência por evento e ledger ainda não foram implementados.

## Regressão ampliada após helper de fases
- `py_compile` aprovado em nove módulos.
- `test_draw_engine`, `test_draw_service`, `test_draw_http`, `test_ticket_projection` e `test_phase_transition`: 44/44 aprovados em 20.740s, exit code 0.
- Uma tentativa anterior sofreu timeout transitório de login SQL; serviço `MSSQLSERVER` estava Running, o teste afetado passou isoladamente e a execução integral subsequente passou.
- Log: `src/draw_engine/test-results-full-20261225.log`.

## Precisão monetária e códigos adicionais de jogada
- Os valores de prêmio usam SQL `money` (quatro casas); 103.476 de 358.721 linhas históricas têm frações de centavo.
- SQL Server truncou divisão `money`: 1/3=0.3333, 2/3=0.6666, 1/6=0.1666 e 1/7=0.1428; o resíduo não é redistribuído.
- `tr_CompraMeta` produz `Cd_Jogada=12` ao sair do estado 11 para qualquer estado diferente de 254 quando o limite de bolas permite; replica ganhadores de 11 com o acumulado. `sp_RestartaVendaRodada` reabre ações 10 e 12.
- `Cd_Jogada=91` aparece em 820 registros/817 rodadas, mas não foi localizado em módulo SQL que insira em `GanhadoresRodada`; origem pendente.
- `Rodada_Jogadas` contém códigos 10,11,255; não houve empate de `Ordem` por rodada. Status 254 ocorre com `Fl_Interrompida` em -1 e 0, portanto não é sinônimo universal da flag.
- Helper puro `prize_allocation.py` reproduz divisão a quatro casas sem redistribuir resíduo; 7/7 testes passaram. Integração financeira continua pendente.

## Regressão completa com projeção, fases e precisão monetária
- `py_compile` aprovado em 11 módulos.
- Suíte combinada: 51/51 testes aprovados em 43.293s, exit code 0 (13 SQL, 9 API, 2 HTTP, 14 projeção, 6 fase, 7 rateio monetário).
- Log: `src/draw_engine/test-results-full-20261225.log`.

## Confirmação adicional de truncamento e busca no cliente
- SQL Server também confirmou divisão negativa em direção a zero: -1.0000/3 = -0.3333 e -2.0000/3 = -0.6666.
- Busca no `frmSorteioRandomico.frm` encontrou consulta de leitura que seleciona `Gan.Cd_Jogada` e `Gan.Vl_Premio` por rodada; não encontrou atribuição explícita do código 91 no trecho pesquisado. A origem do código 91 continua aberta.

- SQL Server confirmou truncamento de divisão `money` também para negativos: -1.0000/3=-0.3333 e -2.0000/3=-0.6666; a regra de helper é truncamento em direção a zero.
- Após correção de validação de entrada no helper, suíte completa passou novamente: 51/51 em 34.053s, exit 0; `py_compile` em 11 módulos.


## Extensão de trilha de auditoria atômica — 2026-12-25
- Criada `dbo.RebuildDrawAudit` exclusivamente em `Sorteio_Validation_20261224`, com FK para o evento e unicidade `(IdempotencyKey, ActionType)`.
- O commit de sorteio grava `DRAW` na mesma transação que o evento, a projeção e o cursor.
- O cancelamento grava `CANCEL` na mesma transação que altera o evento para `CANCELLED` e desativa a projeção.
- Replay de sorteio e repetição de cancelamento não geram linhas adicionais.
- Teste de falha injetada após INSERT do evento confirmou rollback integral: zero evento, zero auditoria, cursor inalterado; a mesma chave pôde ser usada na tentativa válida subsequente.
- Testes de cancelamento confirmaram sequência auditável `DRAW`, `CANCEL` e idempotência do segundo cancelamento.
- `py_compile` aprovado; suíte combinada 51/51 em 2.479s, exit code 0.
- Limite: a trilha ainda não possui política de permissão SQL que impeça alterações administrativas diretas; imutabilidade forte e retenção serão requisitos de produção, não alegações deste protótipo.
- Esta extensão não resolve elegibilidade final de ganhadores, `Cd_Jogada=91`, estado 254, nem a integração transacional de Cartelas/ledger/fase. Esses pontos permanecem bloqueados por lacunas semânticas documentadas.


## Cliente VB6 — compilação limpa e smoke real de HTTP — 2026-12-25
- O host foi inspecionado e não havia processos `VB6.EXE` concorrentes de `/make` no momento da compilação.
- `modDrawServiceClient.bas` compilou com VB6 6.00.8176 para `DrawServiceClientCompile3.exe` (20.480 bytes), log `src/draw_engine/vb6-client-compile3.log`.
- Harness independente compilou para `DrawServiceClientSmoke.exe`; executou as rotas reais de loopback: criar rodada, interpretar UUID, sortear, interpretar bola/índice/replayed, cancelar uma vez, repetir cancelamento e ler snapshot.
- Resultado `PASS`; nesta execução a bola retornada foi 75, índice 0, primeiro cancelamento `changed=true`, repetição `changed=false`, snapshot com `active_events=0`, `events=1`, `next_index=1`.
- Token Bearer efêmero foi mantido somente no ambiente dos processos de teste. Serviço foi encerrado após o smoke; porta 127.0.0.1:8765 fechada.
- Limpeza da rodada UUID `0ec4dd40-03ff-4aeb-a713-5bdb9705731a` confirmou zero linhas em Audit, Projection, Event, Sequence e Round.
- O harness é artefato de teste; o módulo ainda não foi integrado ao formulário VB6 legado. Não há deploy de serviço, TLS ou autorização de produção.


## Busca ampliada da origem de Cd_Jogada=91 — 2026-12-25
- Busca textual adicional por `Cd_Jogada` em duas árvores de decompilação (`workbench\vb6\Loto\Decompiler` e `D:\Ghidra_Loto\Nova pasta`) retornou 23 ocorrências na primeira e 12 na segunda.
- Os hits observados concentram-se em `qryBINGO.bas`, `basSORTEIO.bas` e `frmSorteioRandomico.frm`, com referências a campos/ADO e construção de consultas; a busca por associação textual direta entre `Cd_Jogada` e literal 91 não encontrou correspondência.
- Isso amplia a busca estática, mas não prova ausência no binário inteiro: valores podem ser carregados por parâmetros, aliases, SQL dinâmico ou outro componente. A origem de 91 permanece pendente e não será simulada no novo motor.


## Projeção SQL de cartelas dentro da transação do sorteio — 2026-12-25
- Criado schema isolado `002_ticket_projection_schema.sql`: `RebuildTicket`, `RebuildTicketPosition`, `RebuildTicketProjection`, todos com chaves/constraints e FKs limitadas ao novo schema de validação.
- Criado `ticket_repository.py`: valida mapeamento de 15 bolas distintas para posições 1..15; recalcula máscara e contadores das três linhas, total, linha mais completa e linhas fechadas a partir do conjunto de eventos ACTIVE.
- `draw_engine.draw()` e `draw_engine.cancel()` agora chamam a reconstrução de todas as projeções com o mesmo cursor/transação SQL do evento, auditoria, projeção da bola e cursor da rodada.
- Teste sintético com cinco hits nas posições 1..5 confirmou máscara 31, linha 1=5, total=5, linha provável=5, linhas fechadas=1. Cancelamento de um hit recalculou máscara 27, linha 1=4, total=4, linhas fechadas=0.
- Falha injetada depois do INSERT do evento deixou a projeção da cartela inalterada e cursor em zero; cancelamento remove bola do conjunto ativo e recalcula, sem XOR/deltas.
- `py_compile` passou; suíte combinada 54/54 em 4.346s, exit code 0.
- Após a suíte, consulta independente confirmou zero linhas em TicketProjection, TicketPosition, Ticket, Audit, DrawProjection, DrawEvent, DrawSequence e DrawRound.
- Escopo ainda não inclui interpretação de elegibilidade final, regra de premiação, persistência de transição de fase ou semântica de `Cd_Jogada=91`/status 254. Nenhuma dessas regras foi presumida.


## Reconciliação read-only da geometria das cartelas — 2026-12-25
- Em `dbBingo_Origem_2004`, foram confirmadas 24.000 cartelas e 360.000 índices; todas as cartelas têm 15 bolas/posições distintas, posições 1..15 completas, nenhum índice órfão e zero divergência entre `IndiceBolas.Num` e `Cartelas.Bola01..Bola15` pela posição.
- Cada posição 1..15 ocorre em 24.000 linhas. `Bola16` é NULL nas 24.000 cartelas e permanece fora do modelo jogável.
- Verificação read-only da máscara `Sorteado` e contadores geométricos: máscaras fora de 0..32767 = 0; divergências entre máscara e Qt_BolasLinha1/2/3, Qt_BolasTotal, Qt_BolasLinhaProvavel e Qt_LinhasFechadas = 0/24.000.
- O teste usou SQL Server 2008 R2 compatível (`POWER(2,Pos-1)`); não se usou operador bitshift, indisponível nessa versão.
- Detalhamento: `docs/MAPEAMENTO-CARTELAS-LEGADO-20261225.md`. Consultas somente de leitura; nenhuma cartela ou dado de jogador foi copiado para o novo banco.


## Ledger isolado de rateio em precisão SQL money — 2026-12-25
- Criadas `RebuildAwardBatch` e `RebuildAwardEntry` em `Sorteio_Validation_20261224`, com `DECIMAL(19,4)`.
- `award_ledger.py` persiste lote e entradas em uma transação, usando UUID de idempotência; repetição com payload idêntico retorna replay; payload diferente com a mesma chave gera conflito; `UPDLOCK,HOLDLOCK` serializa concorrência.
- O chamador deve fornecer fase e vencedores já validados. O módulo não seleciona ganhadores, não interpreta `Cd_Jogada=91` ou status 254, não faz pagamento e não se conecta a PSP.
- Rateio testado: 1.0000/3 => 0.3333 por vencedor e 0.0001 não alocado; 2.0000/3 => 0.6666 e 0.0002 não alocado. Nenhum resíduo é redistribuído.
- Rejeita valor negativo, precisão superior a quatro casas, overflow, ausência/duplicidade de vencedores e reutilização de chave com payload alterado.
- Uma comparação inicial de UUID foi corrigida para ordenar os identificadores em Python, evitando depender da ordenação binária SQL Server `uniqueidentifier`; teste de replay cobre o caso.
- Suíte integrada 59/59 passou; `py_compile` 15 módulos passou; consulta pós-teste verificou zero linhas nas dez tabelas descartáveis.
- Este ledger é infraestrutura contábil de protótipo, sem pagamento/settlement; PIX permanece reservado para a fase final.
