# Persistência de BolasRodada

## SQL embutido recuperado

```sql
SELECT TOP 1 *
FROM BolasRodada
WHERE ID_Rodada = ? AND Fl_Cancelada = 0 AND BolaNum > ?
ORDER BY BolaNum DESC;

SELECT BolaSorteada
FROM BolasRodada
WHERE ID_Rodada = ?
  AND BolaSorteada = ?
  AND Fl_Cancelada = 0;
```

Há também referência ODBC/RPC a `dbo.sp_BolaSorteada` com três parâmetros posicionais. Rótulos próximos às strings incluem `Id_Rodada`, `@BolaSorteada` e `Cancelar`.

## O que se pode concluir

- O cliente contém consultas à tabela `BolasRodada`.
- A consulta de verificação filtra por `ID_Rodada`, `BolaSorteada` e `Fl_Cancelada = 0`.
- Outra consulta seleciona o registro não cancelado com maior `BolaNum` acima do valor parametrizado.
- O cliente referencia uma stored procedure chamada `dbo.sp_BolaSorteada`.

## O que permanece pendente

- DDL da tabela e tipos de dados.
- Chaves primárias, índices e constraints.
- Corpo da procedure e semântica dos parâmetros.
- Transação, isolamento e tratamento de falhas.
- Se a consulta de existência é usada para prevenir duplicidade durante a geração.
- Relação entre `BolaNum` e ordem cronológica do sorteio.

Nenhum banco de dados, backup MDF/LDF, schema ou script SQL foi incluído em `Loto.7z`. Não inferir uma estrutura completa do banco apenas a partir das consultas do cliente.
