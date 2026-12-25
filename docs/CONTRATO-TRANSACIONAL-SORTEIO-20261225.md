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
5. **Award ledger**: registrar prêmio por rodada/jogada/jogador/cartela com chave idempotente e valores em centavos; não zerar acumulado sem evento de ledger correspondente.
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
