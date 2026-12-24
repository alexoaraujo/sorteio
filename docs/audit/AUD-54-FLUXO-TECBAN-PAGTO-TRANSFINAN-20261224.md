# AUD-54 — Reconstrução do fluxo TecBan → TransFinan → Pagto

Data: 2026-12-24
Escopo: análise estática somente leitura dos artefatos SQL recuperados.
Ambiente: workspace D:\\Ghidra_Loto\\_analysis_sql_serialization_20261223.
Segurança: nenhum banco original foi alterado; nenhum DDL foi aplicado.

## Evidências inspecionadas

- `dbo.TransFinan.Table.sql`
- `dbo.Pagto.Table.sql`
- `dbo.AuxTecBan.Table.sql`
- `dbo_tr_RetornoTecBan.sql`
- `dbo_tr_Pagto.sql`
- `dbo.sp_Creditos.StoredProcedure.sql`
- `dbo.sp_TransfHSBC.StoredProcedure.sql`
- `dbo.sp_TransfBradesco.StoredProcedure.sql`
- `dbo.sp_Transferencia.StoredProcedure.sql`

## Fluxo TecBan

1. `AuxTecBan` recebe `CdPedido` e `CdRetorno` como varchar(255), além de `Fl_Processado`.
2. `tr_RetornoTecBan` lê valores escalares de `INSERTED`; portanto não processa corretamente lotes multirow.
3. A trigger localiza `TransFinan` usando `Cd_Transacao = @CdPedido`.
4. Para retorno `'00'`, chama `sp_Creditos` com `@ID=0`, registra compra no ledger e incrementa `Jogador.Creditos`.
5. Em seguida atualiza `TransFinan` com `Situacao=2` e `Fl_Confirmado=-1`.
6. Essa atualização satisfaz a condição da `tr_Pagto`, que insere linha em `Pagto`.
7. O registro em `AuxTecBan` é marcado `Fl_Processado=-1`.

## Achados críticos

### A. Repetição de retorno pode creditar novamente

O corpo da trigger não verifica `Fl_Processado` na seleção inicial nem valida se a transação já foi creditada. A chamada a `sp_Creditos` ocorre antes da atualização de `TransFinan`. Assim, reprocessamento do mesmo retorno pode repetir o lançamento financeiro. Esta é uma inferência estática de risco; requer reprodução isolada para confirmar a sequência sob o schema e dados completos.

### B. `tr_Pagto` tem condição de repetição

A trigger insere pagamento sempre que uma atualização apresenta `Fl_Confirmado=-1` e `Situacao=2`; não verifica transição de estado entre `deleted` e `inserted`. Atualizações repetidas que preservem esses valores podem inserir novas linhas.

### C. Schema de Pagto não impõe unicidade por transação

A tabela `Pagto` declara chave primária apenas em `Cd_Pagto` (identity). O DDL recuperado não declara UNIQUE para `Cd_Transacao`. Isso confirma que a estrutura não impede múltiplos pagamentos associados à mesma transação. Não se conclui que múltiplas linhas sejam sempre inválidas: o contrato funcional ainda precisa ser definido.

### D. Divergência em Dt_Retorno

O DDL recuperado de `TransFinan` contém `Dt_Liberacao`, `Dt_Confirmacao`, `Dt_Credito`, mas não `Dt_Retorno`. A trigger referencia `Dt_Retorno` em ambos os ramos. Não adicionar coluna nem substituir por outro campo sem reconciliar a versão de schema que originou o corpo.

### E. Fragilidade multirow

`tr_RetornoTecBan` e `tr_Pagto` usam atribuição de variáveis escalares diretamente de `INSERTED`. O resultado não representa o conjunto de linhas quando um comando afeta várias linhas.

### F. Procedures de transferência

`sp_TransfHSBC` e `sp_TransfBradesco` consultam `TransFinan`, inserem em suas tabelas auxiliares e atualizam valor/quantidade da transação. `sp_Transferencia` possui caminho de reuso de `AuxTransferencia` quando já existe registro. Esses procedimentos não criam `TransFinan` nos corpos inspecionados; a origem da inserção permanece por localizar no aplicativo ou em artefatos ainda não analisados.

## Próximos testes necessários em banco descartável

1. Inserir dois retornos TecBan distintos em um único statement e verificar processamento de ambos.
2. Repetir exatamente o mesmo retorno com `Fl_Processado=-1` e observar ledger, saldo, Pagto e estado da transação.
3. Executar duas sessões concorrentes processando o mesmo `CdPedido`; verificar duplicação e isolamento.
4. Atualizar `TransFinan` repetidamente mantendo `Fl_Confirmado=-1` e `Situacao=2`; medir novas linhas em `Pagto`.
5. Injetar falha entre crédito e atualização da transação e verificar atomicidade do contexto transacional.
6. Reconciliar o schema original da trigger antes de qualquer execução, pois `Dt_Retorno` não existe no DDL recuperado.
7. Localizar a rotina VB6/ADO que insere em `TransFinan`; as procedures de transferência analisadas apenas atualizam a transação.

## Decisão

Não aplicar patch. Não instalar a trigger incompatível. Não adicionar constraint única a `Pagto` antes de fechar o contrato de negócio. O fluxo exige correção set-based, idempotência de retorno e rastreabilidade de origem.
