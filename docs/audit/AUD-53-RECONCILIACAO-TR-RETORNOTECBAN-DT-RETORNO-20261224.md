# AUD-53 — Reconciliação ampliada de tr_RetornoTecBan e Dt_Retorno (2026-12-24)

## Escopo

Inspeção somente leitura do corpo extraído de `tr_RetornoTecBan`, dos DDLs individuais e do schema agregado `schema_dbBingo_2004.sql`. Nenhuma tentativa de criar a trigger, adicionar coluna ou alterar banco foi realizada nesta etapa.

## Corpo da trigger recuperada

A trigger é definida sobre `dbo.AuxTecBan` em INSERT. O corpo:
1. Lê `CdPedido` e `CdRetorno` de `inserted` para variáveis escalares.
2. Busca `Cd_Jogador` e `Qt_Cartelas` em `TransFinan` usando `Cd_Transacao = @CdPedido`.
3. Para retorno `00`, chama `sp_Creditos` e atualiza `TransFinan` com pagador, retorno, data, situação 2 e confirmação.
4. Para os demais retornos, atualiza situação 3 e confirmação.
5. Marca `AuxTecBan.Fl_Processado=-1` para o pedido.

A leitura escalar de `inserted` representa um risco multirow aparente, mas a trigger não foi compilada nem testada porque a referência de coluna falha. Não contabilizar esse risco como defeito comportamental reproduzido.

## Resultado da busca por Dt_Retorno

A busca nos arquivos SQL locais encontrou ocorrências em:
- `tr_RetornoTecBan.sql`: atribuições a `TransFinan.Dt_Retorno`.
- `dbo.AuxBX.Table.sql`: coluna `AuxBX.Dt_Retorno datetime NULL`.
- `dbo.LogPremiacao.Table.sql` e `dbo.LogPremiacaoAlterada.Table.sql`: coluna `Dt_Retorno smalldatetime NULL`.
- Schema agregado `schema_dbBingo_2004.sql`: as ocorrências pertencem às definições dessas tabelas auxiliares/de log.

A busca não encontrou uma declaração de `TransFinan.Dt_Retorno` nos DDLs SQL presentes no workspace. A coluna existir em `AuxBX` ou em tabelas de log não autoriza inferir que ela exista em `TransFinan`, nem que a trigger deveria escrever em uma dessas outras tabelas.

## Bloqueio mantido

Os três schemas já consultados — `dbBingo`, `dbBingo_Origem_2004` e `Sorteio_Validation_20261224` — não possuem `TransFinan.Dt_Retorno`. O erro de compilação SQL 207 permanece explicado por incompatibilidade entre o corpo recuperado e o schema disponível.

Não há evidência suficiente para:
- adicionar `Dt_Retorno` a `TransFinan`;
- substituir a coluna por `Dt_Liberacao`, `Dt_Confirmacao` ou `Dt_Credito`;
- redirecionar a atualização para `AuxBX`, `LogPremiacao` ou `LogPremiacaoAlterada`;
- concluir que o corpo da trigger e o DDL pertencem à mesma versão do produto.

## Disposição e próximos passos

- `tr_RetornoTecBan`: **BLOCKED_SCHEMA_MISMATCH**.
- Risco multirow: **estático/aparente, não reproduzido**.
- Inventário de 20 triggers com defeito multirow reproduzido: inalterado.
- Próxima evidência necessária: snapshot/versionamento de banco compatível com a definição da trigger, ou histórico de migração que demonstre a coluna e seu significado.
- Nenhuma alteração foi aplicada aos bancos originais ou à produção.
