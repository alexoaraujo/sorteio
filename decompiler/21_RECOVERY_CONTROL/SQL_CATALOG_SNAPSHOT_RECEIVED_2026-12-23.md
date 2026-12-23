# Evidência recebida — snapshot de catálogo SQL (2026-12-23)

## Proveniência e escopo

Material fornecido pelo usuário nesta conversa em 2026-12-23. O conteúdo consiste em saídas textuais de consultas de catálogo SQL Server: inventário de tabelas com estimativa de linhas e colunas, agregação de índices, definições de regras e associações de regras a colunas, além de trechos de definições de stored procedures.

Este registro não afirma que o snapshot corresponde ao MDF histórico já documentado nem que representa o estado atual de produção. A conexão, banco, servidor, data/hora de extração, versão do SQL Server e consulta exata não foram informados. Não há linhas de negócio, credenciais ou valores de colunas de negócio no material recebido.

## Inventário de tabelas

A listagem contém tabelas do schema `dbo`, incluindo tabelas auxiliares/temporárias, tabelas operacionais e tabelas de estatística/log. Para cada item foram fornecidos `ApproxRows` e `TotalColumns`. A listagem foi apresentada duas vezes, aparentemente como repetição integral; deve ser deduplicada por `(SchemaName, TableName)` na consolidação, sem somar contagens duplicadas.

Alguns exemplos de maior volume estimado, conforme o snapshot:
- `Estatisticas_Login`: 3.725.264 linhas estimadas, 4 colunas.
- `LogContaPremiacaoAlterada`: 2.457.840, 19 colunas.
- `GanhadoresRodada`: 2.151.768, 6 colunas.
- `Ocorrencias`: 1.453.332, 6 colunas.
- `jogadoraux`: 568.581, 39 colunas.
- `auxqt`: 357.304, 4 colunas.
- `chat_msg_res`: 295.296, 8 colunas.
- `Saldo`: 160.032, 3 colunas.
- `SaldoLiquido`: 159.990, 3 colunas.
- `AuxBX`: 154.144, 4 colunas.
- `Linhas`: 144.000, 2 colunas.

Os números são estimativas de catálogo, não contagens transacionais verificadas. Tabelas com zero estimado também permanecem no inventário; zero estimado não prova ausência física de linhas.

## Agregação de índices

Foi fornecida a seguinte agregação por `type_desc`, `is_unique`, `is_primary_key` e `is_disabled`:

| Tipo | Unique | Primary key | Disabled | Total |
|---|---:|---:|---:|---:|
| CLUSTERED | 1 | 1 | 0 | 44 |
| NONCLUSTERED | 0 | 0 | 0 | 50 |
| NONCLUSTERED | 1 | 0 | 0 | 3 |
| NONCLUSTERED | 1 | 1 | 0 | 39 |

Total observado na agregação: 136 índices. A saída não identifica as tabelas/colunas de cada índice, nem permite confirmar se índices hipotéticos, heaps ou índices filtrados foram incluídos pela consulta. O agrupamento é preservado literalmente; a validação por objeto requer exportação detalhada de `sys.indexes`, `sys.index_columns` e `sys.columns`.

## Rules

Duas rules foram reportadas:
- `dbo.RUL_ESTADO`: restringe `@STATE` à lista de siglas de estados/DF apresentada no material original.
- `dbo.RUL_FLAG`: restringe `@FLAG` aos valores `0,-1,-2`.

A listagem de associações mostra `RUL_FLAG` aplicada a diversas colunas de flags em tabelas como `_CadVBN`, `Associado`, `Associado_CadAcesso`, `CadFranquia`, `JOGADOR`, `Programacao`, `Rodadas`, `TransFinan` e `USUARIOS`; `RUL_ESTADO` aparece associada a `PARAMEMPRESA.ESTADO`. A lista completa recebida deve ser mantida como evidência de associação, sem inferir que as rules substituem CHECK constraints ou validação da aplicação.

## Stored procedures

Foram apresentados trechos de definições para procedures de operações de rodada/sorteio, compra/pré-reserva, saldo/premiação/saque, associados/comissões, chat, transferências e relatórios. Entre os nomes visíveis estão `sp_SORTEIO`, `sp_SORTEIO_Ganhadores`, `sp_FinalizaRodada`, `sp_NovaRodada`, `sp_CancelaRodada`, `sp_PausaRodada`, `sp_InterrompeRodada`, `sp_CompraCartelas`, `sp_EfetivaCompraCartelas`, `sp_PreReserva`, `sp_SacarPremio` e `sp_SaldoPremiacao`.

**Limitação crítica:** os corpos exibidos estão truncados e/ou substituídos por `DEFINICAO_RECUPERADA`; portanto, não são definições SQL completas nem executáveis. Não reconstruir efeitos colaterais, transações, locks, regras de saldo, parâmetros de saída ou equivalência funcional a partir desses fragmentos. As opções `uses_ansi_nulls` e `uses_quoted_identifier` foram fornecidas por procedure e devem ser preservadas na futura exportação integral.

## Impacto na reconciliação

1. Tratar esta entrega como um novo snapshot de catálogo, separado dos DDLs históricos `dbBingo.sql` (177 CREATE TABLE) e `schema_Tables_dbBingo.sql` (161 CREATE TABLE) já documentados.
2. Não equiparar o número de tabelas visíveis neste recorte ao total do banco: o recorte pode conter apenas parte do catálogo.
3. Não mesclar nem substituir DDLs existentes com base apenas em nomes/contagens aproximadas.
4. Usar os números de volume apenas para priorizar investigação e planejamento de extração; não exportar dados de negócio.
5. Solicitar, na próxima extração metadata-only, o identificador do banco, data/hora, versão do SQL Server e consulta utilizada, mais:
   - `sys.tables`, `sys.schemas`, `sys.columns`, `sys.types`;
   - `sys.indexes` e `sys.index_columns`;
   - `sys.key_constraints`, `sys.foreign_keys`, `sys.check_constraints`, `sys.default_constraints`;
   - `sys.objects`, `sys.sql_modules`, `sys.parameters`, `sys.sql_expression_dependencies`;
   - `sys.objects`/`sys.columns` para rules e bindings legados, quando disponíveis.
6. Para procedures, fornecer definições integrais via export de módulo, mantendo ANSI_NULLS/QUOTED_IDENTIFIER e sem substituir conteúdo por marcadores. Remover segredos embutidos antes do compartilhamento.

## Status

Evidência recebida e registrada; ainda não reconciliada objeto a objeto com os DDLs versionados. Nenhum banco foi conectado, alterado ou consultado por esta execução. Nenhum executável legado foi iniciado.
