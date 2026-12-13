# BolasRodada e procedures — estado após reconstrução do binder

## Caminho SQL comprovado

A procedure efetivamente configurada e executada no caminho de consumo da bola é `sp_SORTEIO`:

- Binder: `Proc_11_0_49EF10`, VA `0x0049EF10`.
- CommandText: `sp_SORTEIO`.
- CommandType: `4` = `adCmdStoredProc`.
- Execute: VAs `0x0049FC95` e `0x004A08EB`.
- Parâmetros: 3 Input e 4 Output; ver `09_SORTEIO/SP_SORTEIO_ADO_PARAMETERS.csv`.
- A chamada do consumidor ocorre em `0x004D13CF`.

A enumeração ADO confirma que `adCmdStoredProc=4`, `adParamInput=1` e `adParamOutput=2`. Os códigos de tipo ADO usados no binder são `3=adInteger`, `17=adUnsignedTinyInt` e `200=adVarChar`.

## `BolasRodada` — schema recuperado

O relatório de schema da auditoria registra a definição da tabela:

| Coluna | Tipo SQL | Nullability |
|---|---|---|
| `Chave` | `int` | NOT NULL |
| `ID_Rodada` | `int` | NOT NULL |
| `BolaNum` | `tinyint` | NOT NULL |
| `BolaSorteada` | `tinyint` | NOT NULL |
| `Fl_Cancelada` | `int` | NOT NULL |

No DDL analisado não foram encontrados `IDENTITY`, default, primary key, foreign key ou índice para essas colunas. Isso descreve apenas o DDL exportado; não exclui constraints adicionadas por scripts/instalações que não estejam no material auditado.

## Consultas do cliente

```sql
SELECT TOP 1 *
FROM BolasRodada
WHERE ID_Rodada = ?
  AND Fl_Cancelada = 0
  AND BolaNum > ?
ORDER BY BolaNum DESC;

SELECT BolaSorteada
FROM BolasRodada
WHERE ID_Rodada = ?
  AND BolaSorteada = ?
  AND Fl_Cancelada = 0;
```

As duas consultas são leituras. O material de código de cliente analisado não revelou INSERT/UPDATE/DELETE direto em `BolasRodada`. O ponto provável de escrita é a procedure `sp_SORTEIO`, mas o corpo T-SQL dela não está no DDL fornecido.

## O que os parâmetros não provam

- `BolaSorteada` é enviado como `adUnsignedTinyInt`, mas isso não prova a coluna/linha efetivamente alterada.
- `Fl_Cancelar` é enviado como `adInteger` com valor inicial VARIANT Boolean false no fluxo normal; não prova como a procedure mapeia isso a `Fl_Cancelada`.
- `FimRodada` é parâmetro Output `adInteger`, convertido pelo cliente para Boolean; não prova qual regra de negócio faz a rodada terminar.
- `Cartela`, `Cd_Jogada` e `Qt_JogadoresParaBater` são outputs do comando; o significado completo depende da procedure.

## `sp_BolaSorteada` — referência separada

A string `sp_BolaSorteada` aparece em `Sorteio.exe` como referência binária/command object, mas a auditoria não encontrou binder-fonte correspondente em `Sorteio.bas`. A matriz classifica-a como `BINARY_REFERENCE_ONLY`, sem parâmetros ou corpo recuperados.

Portanto:
- Não foi demonstrada chamada a `sp_BolaSorteada` pelo fluxo `SortearTodasBolas -> Proc_15_38 -> ADO`.
- O caminho de chamada confirmado é `Proc_11_0_49EF10 -> sp_SORTEIO`.
- Referências a `sp_BolaSorteada` em outro sistema .NET/VideoBingo não devem ser usadas como prova do comportamento do executável VB6.

## Procedures ainda sem corpo

A auditoria não encontrou `CREATE PROCEDURE` ou `ALTER PROCEDURE` nos exports SQL examinados. Permanecem pendentes, entre outras:
- `sp_SORTEIO`
- `sp_BolaSorteada`
- `sp_NovaRodada`
- `sp_AtualizaSituacaoProgramacao`
- `sp_FinalizaRodada`
- `sp_AtuInfoRodada_Config`
- `sp_CompraCartelas`
- `sp_AtuStatusRodada`
- `sp_InterrompeRodada`
- `sp_RestartaVendaRodada`
- `sp_AtuTempoRodada`

## Evidência que falta

1. Backup SQL Server autorizado (`.bak`) ou scripts históricos com corpos das procedures.
2. DDL completo de tabelas, índices, constraints, defaults e triggers da mesma versão do executável.
3. Definições de permissões e schemas usados pelo login do aplicativo.
4. Teste em banco descartável que capture INSERT/UPDATE/DELETE e transação de `sp_SORTEIO`.
