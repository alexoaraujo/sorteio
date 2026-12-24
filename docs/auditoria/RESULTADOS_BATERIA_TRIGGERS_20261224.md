# Resultados da bateria de triggers — 24/12/2026

## Escopo e ambiente

- Banco exclusivamente descartável: `Sorteio_Validation_20261224`.
- SQL Server 2008 R2 SP3, build `10.50.6220.0`.
- Definições de triggers provenientes de `triggers_original`; SHA-256 de cada fonte mantido na matriz JSON.
- Cada caso instalou somente a trigger sob teste, executou fixture sintética em transação e fez `ROLLBACK`; a trigger foi removida em bloco de limpeza independente.
- Nenhuma escrita em `dbBingo`, `dbBingo_Origem_2004` ou `dbVideoBingo`.

## Resultado agregado

- 17 novos testes comportamentais aprovados em 17 triggers internas.
- 24 de 31 triggers agora possuem ao menos algum caminho comportamental testado (inclui os sete casos históricos já documentados).
- 6 triggers permanecem sem teste porque dependem de `dbVideoBingo`.
- 1 trigger (`tr_RetornoTecBan`) bloqueada por incompatibilidade de schema.
- Os testes são de caminho único/sintético, não equivalem à cobertura integral, multirow, concorrência ou validação de produção.

## Bateria 1 — 11 PASS

| Trigger | Verificação |
|---|---|
| `tr_Chat_Usuarios_Entrada` | INSERT incrementou `Chat_Salas.Qt_Usu` para 1 e criou uma mensagem de entrada. |
| `tr_Chat_Usuarios_Saida` | DELETE decrementou `Qt_Usu` de 1 para 0 e criou uma mensagem de saída. |
| `tr_EmailAlterado` | Registrou exatamente e-mail anterior e novo em `Jogador_EmailAlterado`. |
| `tr_Jogador` | Crédito aumentou; não houve lançamento em `ContaCorrente`, pois o INSERT da trigger está comentado. |
| `tr_JogadorPremioLiquido` | `Premios` aumentou, mas `PremioLiquido` permaneceu 0; a feature está desabilitada por `@Fl_AcrescentaSaldoLiquido=0`. |
| `tr_Pagto` | Confirmação com situação 2 gerou uma linha em `Pagto`; atualização posterior para situação 3 não duplicou. |
| `tr_PesqFormaPagto` | INSERT em `Pesq_FormaPagto` definiu `Jogador.Fl_Pesq=-1`. |
| `tr_SaldoPremiacao` | Crédito de 20 e débito solicitado de 5 produziram saldo 20 → 15. |
| `tr_TransfBradesco` | Pedido sintético de 10,00 produziu identificação 0,01 e 21 cartelas. |
| `tr_TransfHSBC` | Pedido sintético de 10,00 produziu identificação 0,01 e 21 cartelas. |
| `tr_Transferencia` | Pedido sintético de 10,00 a 0,50/cartela produziu identificação 0,00 e 20 cartelas. |

## Bateria 2 — 5 PASS, 1 BLOCKED

| Trigger | Verificação |
|---|---|
| `tr_BonificaAmigo` | Compra confirmada de 50 cartelas dentro da validade gerou item de indicação de 10 cartelas. |
| `tr_CortesiaIndicacao` | Item de indicação creditou 4 cartelas ao indicador, criou um lançamento em `ContaCorrente` e uma ocorrência 9009. |
| `tr_ComissaoAssociado` | Transação de 100,00 gerou comissão de 10% (10,00). |
| `tr_BonificaCompra` | Transição de situação 1 para 2, sem regra de bônus ativa, não gerou crédito nem ledger. O ramo com bônus foi coberto em teste separado da procedure de bônus. |
| `tr_PromocaoCredito` | Atualização de promoção chamou `sp_Creditos`, creditou 5 cartelas e definiu `Fl_Creditou=-1`. |
| `tr_RetornoTecBan` | BLOCKED: a criação da trigger falha porque referencia `TransFinan.Dt_Retorno`, coluna ausente no schema. |

## Bateria 3 — 1 PASS

- `tr_JogIndicacao`: a inclusão de novo jogador com `QuemIndicou` não criou linha em `Indicacao`, pois a própria trigger fixa `@PromocaoValida=0`. Caminho de promoção de indicação desabilitado no legado.

## Bloqueio de schema — tr_RetornoTecBan

A definição recuperada de `tr_RetornoTecBan` atualiza `TransFinan.Dt_Retorno`. A coluna não existe em nenhuma das três estruturas consultadas:

- `dbBingo`
- `dbBingo_Origem_2004`
- `Sorteio_Validation_20261224`

A tentativa de `CREATE TRIGGER` retornou erro SQL Server 207 (`Invalid column name 'Dt_Retorno'`). A trigger não foi instalada. Nenhuma coluna de compatibilidade foi adicionada: isso exigiria comprovação de proveniência do schema e uma decisão explícita sobre o contrato correto.

## Dependências dbVideoBingo

As seis triggers ainda bloqueadas por referência cruzada são:

- `tr_AtualizaAssociado`
- `tr_NovoAssociado`
- `tr_NovoAssociadoCadAcesso`
- `tr_VideoBingo`
- `tr_VideoBingo_NovoJogador`
- `tr_VideoBingoTransf`

A base `dbVideoBingo` está online, mas a consulta ao histórico de backup do SQL Server não retornou backups. Não foi identificada cópia offline validada. A base ativa não foi copiada nem usada para testes; é necessário obter backup verificável ou preparar uma cópia isolada a partir de fonte autorizada.

## Limpeza e integridade

Verificação final:

- `Sorteio_Validation_20261224`: 161 tabelas, 41 procedures, 8 views, 4 tipos e 2 rules.
- Triggers temporárias remanescentes: 0.
- Requests ativos na base de teste: 0.
- Linhas residuais nas tabelas de fixture verificadas: 0 (`Jogador`, `Rodadas`, `Cartelas`, `CartelasVendidas`, `Rodada_Config`, `PreVenda`, `LogContaPremiacao`, `ContaCorrente`).
- Bancos preexistentes permanecem online e não foram alterados.

## Artefatos locais

- `trigger_test_matrix_20261224.json`: matriz atualizada, 31 triggers, 24 com algum teste comportamental, 1 bloqueio de schema e 6 dependências externas.
- `SQL_TRIGGER_VALIDATION_BATCHES_20261224.json`: resultados estruturados e conclusões desta sequência.
- Scripts de reprodução: `test_internal_triggers_batch1.py`, `test_internal_triggers_batch2.py`, `test_comissao_associado.py`, `test_jogindicacao.py`.

## Próxima sequência

1. Reconciliar a definição de `tr_RetornoTecBan` com o schema histórico correto; não corrigir por suposição.
2. Obter backup verificável de `dbVideoBingo` e montar clone descartável para as seis triggers externas.
3. Expandir cobertura multirow e caminhos alternativos das 24 triggers já testadas.
4. Preparar testes de concorrência, rollback, duplicidade e replay financeiro.
5. Somente após esses gates, elaborar patches candidatos e regressão completa. Nenhuma correção foi aplicada ao legado ou a produção.
