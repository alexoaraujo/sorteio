# Matriz de cobertura comportamental das triggers — 24/12/2026

Fonte: 31 definições preservadas em `decompiler/SQL/scripts/triggers_original`, extraídas somente por leitura de `dbBingo_Origem_2004`. A matriz não autoriza instalar todas as triggers em conjunto.

## Resumo atualizado

| Métrica | Quantidade |
|---|---:|
| Definições preservadas | 31 |
| Triggers com algum teste comportamental | 24 |
| Triggers sem teste / bloqueadas | 7 |
| Triggers com referência a `dbVideoBingo` | 6 |
| Novos testes comportamentais aprovados nesta sequência | 17 |
| Bloqueio por incompatibilidade de schema | 1 |
| Triggers multirow com defeito reproduzido | 6 |

Os 24 casos com cobertura representam pelo menos um caminho sintético, não cobertura integral de todos os eventos, DML multirow, concorrência, repetição ou falha.

## Cobertura histórica mantida

| Trigger | Eventos | Cobertura confirmada |
|---|---|---|
| `tr_NovaRodada` | INSERT | Inicialização da rodada e cópia de configuração |
| `tr_CompraMeta` | UPDATE | Saída do status 11 e geração da jogada acumulada |
| `tr_Qt_BolasTotal` | UPDATE | Recálculo do total de bolas |
| `tr_CartelasAUX` | UPDATE | Snapshot de cartões na transição para status 255 |
| `tr_AtualizaVendidas` | INSERT | Atribuição de cartões, contadores e débito |
| `tr_Premiacao` | INSERT | Arredondamento e atualização de prêmios |
| `tr_SacaPremiacao` | INSERT | TipoOperacao=4 histórico; TipoOperacao=1 sem bônus e com bônus ativo |

## Novos caminhos comportamentais aprovados

| Trigger | Evento | Resultado sintético confirmado |
|---|---|---|
| `tr_Chat_Usuarios_Entrada` | INSERT | Incrementa contador da sala e cria mensagem de entrada |
| `tr_Chat_Usuarios_Saida` | DELETE | Decrementa contador da sala e cria mensagem de saída |
| `tr_EmailAlterado` | UPDATE | Persiste e-mail anterior e novo |
| `tr_Jogador` | UPDATE | Atualiza crédito; lançamento de ledger continua comentado |
| `tr_JogadorPremioLiquido` | UPDATE | Caminho desabilitado por constante `@Fl_AcrescentaSaldoLiquido=0` |
| `tr_Pagto` | UPDATE | Confirmação paga cria uma linha em `Pagto`; update posterior não duplica |
| `tr_PesqFormaPagto` | INSERT | Define `Jogador.Fl_Pesq=-1` |
| `tr_SaldoPremiacao` | INSERT | Crédito de 20 e débito de 5 produzem saldo 20 → 15 |
| `tr_TransfBradesco` | INSERT | Pedido 10,00 gera identificação 0,01 e 21 cartelas no caso sintético |
| `tr_TransfHSBC` | INSERT | Pedido 10,00 gera identificação 0,01 e 21 cartelas no caso sintético |
| `tr_Transferencia` | INSERT | Pedido 10,00 a 0,50/cartela gera identificação 0,00 e 20 cartelas |
| `tr_BonificaAmigo` | INSERT, UPDATE | Compra confirmada de 50 cartelas gera item de indicação de 10 |
| `tr_CortesiaIndicacao` | INSERT, UPDATE | Credita indicador, grava ledger e ocorrência 9009 |
| `tr_ComissaoAssociado` | INSERT, UPDATE | Transação de 100,00 gera comissão de 10% |
| `tr_BonificaCompra` | UPDATE | Sem regra ativa, transição de situação não gera crédito |
| `tr_PromocaoCredito` | UPDATE | Chama `sp_Creditos`, credita 5 cartelas e marca `Fl_Creditou=-1` |
| `tr_JogIndicacao` | INSERT | Caminho de indicação permanece desabilitado por `@PromocaoValida=0` |

Todos esses testes ocorreram em `Sorteio_Validation_20261224`, com fixture sintética, transação revertida e trigger temporária removida. Os detalhes e hashes das fontes estão em `SQL_TRIGGER_VALIDATION_BATCHES_20261224.json`.

## Nova bateria: DML multirow

Foi executado um comando que afeta duas linhas por trigger, mantendo cada trigger isolada, com transação revertida e remoção confirmada. Os seis testes reproduziram perda de processamento:

| Trigger | DML | Linhas de entrada | Linhas processadas | Resultado |
|---|---|---:|---:|---|
| `tr_TransfBradesco` | INSERT | 2 | 1 | DEFECT REPRODUCED |
| `tr_TransfHSBC` | INSERT | 2 | 1 | DEFECT REPRODUCED |
| `tr_Transferencia` | INSERT | 2 | 1 | DEFECT REPRODUCED |
| `tr_Pagto` | UPDATE | 2 | 1 | DEFECT REPRODUCED |
| `tr_EmailAlterado` | UPDATE | 2 | 1 | DEFECT REPRODUCED |
| `tr_ComissaoAssociado` | INSERT | 2 | 1 | DEFECT REPRODUCED |

### Evidências observadas

- Nas três triggers de transferência, a primeira linha recebeu identificação `0,01` e 21 cartelas; a segunda manteve identificação `0,00` e `Qt_Cartela=NULL`.
- `tr_Pagto`: duas transações elegíveis após UPDATE produziram somente uma linha em `Pagto`.
- `tr_EmailAlterado`: dois jogadores tiveram o e-mail atualizado, mas só uma linha de histórico foi gravada.
- `tr_ComissaoAssociado`: duas transações de jogadores associados produziram somente uma linha em `Associado_Comissao`.

A causa estática é consistente com o código: atribuição de variáveis escalares por `SELECT ... FROM inserted/deleted`, seguida de operações que usam apenas os valores de uma linha. O comportamento foi confirmado em execução, não é apenas inferência estática.

**Impacto:** comandos administrativos, importações ou integrações que atualizem/inserirem múltiplos registros em uma única instrução podem deixar registros sem identificação, pagamento, histórico ou comissão. A correção precisa ser set-based e deve preservar as regras de sequência/identificação; não foi aplicado patch.

Script local de reprodução: `D:\\Ghidra_Loto\\_build_validation_20261224\\test_trigger_multirow.py`.

## Sem teste ou bloqueadas

| Trigger | Evento | Motivo |
|---|---|---|
| `tr_AtualizaAssociado` | UPDATE | Dependência `dbVideoBingo` |
| `tr_NovoAssociado` | INSERT | Dependência `dbVideoBingo` |
| `tr_NovoAssociadoCadAcesso` | INSERT | Dependência `dbVideoBingo` |
| `tr_VideoBingo` | UPDATE | Dependência `dbVideoBingo` |
| `tr_VideoBingo_NovoJogador` | INSERT | Dependência `dbVideoBingo` |
| `tr_VideoBingoTransf` | INSERT, UPDATE | Dependência `dbVideoBingo` |
| `tr_RetornoTecBan` | INSERT | Incompatibilidade: fonte referencia `TransFinan.Dt_Retorno`, ausente em `dbBingo`, `dbBingo_Origem_2004` e na base descartável |

### Bloqueio específico: tr_RetornoTecBan

A tentativa de compilar a definição recuperada retornou erro SQL Server 207 (`Invalid column name 'Dt_Retorno'`). A trigger não foi instalada. Nenhuma coluna de compatibilidade foi adicionada; o contrato correto precisa ser reconciliado com a proveniência do schema antes de qualquer alteração.

### Dependências dbVideoBingo

A base `dbVideoBingo` está online em `D:\projeto_new\Nova pasta\dvVideoBingo_Data.MDF`, mas o histórico de backup do SQL Server não retornou backups. Não foi validada uma cópia offline. A base ativa não foi copiada nem usada em testes. As seis triggers dependentes permanecem bloqueadas até existir backup verificável ou cópia isolada preparada a partir de fonte autorizada.

## Integridade

- Cada teste instalou somente a trigger sob teste, executou DML sintético em transação e reverteu a transação.
- As triggers temporárias foram removidas; verificação final encontrou zero triggers na base descartável.
- Zero requests ativos na base de teste e zero linhas residuais nas tabelas de fixture verificadas.
- Nenhuma escrita em `dbBingo`, `dbBingo_Origem_2004` ou `dbVideoBingo`.
- Nenhuma correção foi aplicada ao legado ou à produção.

## Correções set-based candidatas — transferências

Foram elaboradas versões candidatas de `tr_TransfBradesco`, `tr_TransfHSBC` e `tr_Transferencia`, preservando a regra de identificação incremental por grupo e substituindo a leitura escalar de `inserted` por CTEs com `ROW_NUMBER()`.

| Trigger candidata | Lote | Linhas processadas | Identificadores distintos | Resultado |
|---|---:|---:|---:|---|
| `tr_TransfBradesco` | 1 | 1 | 1 | PASS |
| `tr_TransfBradesco` | 2 | 2 | 2 | PASS |
| `tr_TransfBradesco` | 100 | 100 | 100 | PASS |
| `tr_TransfHSBC` | 1 | 1 | 1 | PASS |
| `tr_TransfHSBC` | 2 | 2 | 2 | PASS |
| `tr_TransfHSBC` | 100 | 100 | 100 | PASS |
| `tr_Transferencia` | 1 | 1 | 1 | PASS |
| `tr_Transferencia` | 2 | 2 | 2 | PASS |
| `tr_Transferencia` | 100 | 100 | 100 | PASS |

Todas as nove baterias passaram em `Sorteio_Validation_20261224`. As triggers candidatas foram removidas depois de cada bateria; transações revertidas; zero trigger remanescente. O script local é `test_setbased_transfer_candidates.py`.

**Limite importante:** ainda não foram testadas concorrência entre lotes, transações com falha, rollback parcial nem a paridade completa em todos os limiares de identificação. Essas versões são protótipos de validação, não patches prontos para produção.

## Próximos gates

1. Testar concorrência e limiares de identificação das três candidatas set-based; depois comparar serialização de 1, 2 e 100 registros com o comportamento legado.
2. Elaborar candidatas set-based para `tr_Pagto`, `tr_EmailAlterado` e `tr_ComissaoAssociado`; validar 1, 2 e 100 registros.
3. Expandir cobertura multirow, concorrência, falhas, duplicidade e replay das demais 18 triggers com cobertura parcial.
4. Reconciliar a definição de `tr_RetornoTecBan` com o schema histórico correto, sem inventar a coluna ausente.
5. Obter backup verificável de `dbVideoBingo` e montar clone descartável para as seis triggers externas.
6. Somente após esses gates, elaborar patches candidatos e regressão completa.


## Correções set-based candidatas — auditoria e comissão

Também foram testadas versões set-based de `tr_Pagto`, `tr_EmailAlterado` e `tr_ComissaoAssociado`.

| Trigger candidata | Lote | Linhas esperadas/obtidas | Resultado |
|---|---:|---:|---|
| `tr_Pagto` | 1 | 1/1 | PASS |
| `tr_Pagto` | 2 | 2/2 | PASS |
| `tr_Pagto` | 100 | 100/100 | PASS |
| `tr_EmailAlterado` | 1 | 1/1 | PASS |
| `tr_EmailAlterado` | 2 | 2/2 | PASS |
| `tr_EmailAlterado` | 100 | 100/100 | PASS |
| `tr_ComissaoAssociado` | 1 | 1/1 | PASS |
| `tr_ComissaoAssociado` | 2 | 2/2 | PASS |
| `tr_ComissaoAssociado` | 100 | 100/100 | PASS |

A candidata de comissão consulta `Cd_AssociadoIndicacao` na tabela `Associado`, que é a origem correta no schema recuperado. Os três candidatos passaram em lotes de 1, 2 e 100 registros. As triggers foram removidas ao final e nenhuma alteração foi mantida.

**Escopo ainda não fechado:** a candidata `tr_Pagto` preserva a condição de inserção do legado e ainda precisa de análise de idempotência em atualizações repetidas; concorrência, falhas e rollback precisam de testes próprios. Todas as seis candidatas set-based permanecem protótipos de laboratório, não patches de produção.

### Concorrência da candidata de identificação Bradesco

Teste controlado com duas sessões na candidata set-based de `tr_TransfBradesco`: a sessão A inseriu uma ordem e manteve a transação sem commit; a sessão B tentou inserir outra ordem do mesmo valor e ficou bloqueada até o commit de A. Depois do commit, B recebeu identificação `0,02`, enquanto A manteve `0,01`; não houve colisão. A trigger candidata foi removida e as duas linhas de fixture foram excluídas.

**Limite:** esta evidência de concorrência cobre somente `tr_TransfBradesco`; as candidatas HSBC e Transferencia ainda precisam do mesmo teste. O bloqueio observado decorre do acesso à tabela durante o cálculo do máximo e não substitui stress concorrente sob diferentes planos/índices.
