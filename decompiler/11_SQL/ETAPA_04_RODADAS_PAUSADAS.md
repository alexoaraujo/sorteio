# Etapa 4 — investigação de `Rodadas_Pausadas`

**Data da revisão:** 2026-12-13  
**Branch:** `decompiler`  
**Status:** leitura do histórico de pausas confirmada no cliente; escritores e ciclo de vida não localizados.

## 1. Evidência primária no VB6

Arquivo: `Sorteio/decompile/Sorteio.bas`  
Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`

Rotina: `Proc_14_0_4A25E0`, endereço nativo `0x004A25E0`.

SQL literal recuperado no endereço `0x004A27E5`:

```sql
SELECT Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa
FROM Rodadas_Pausadas
LEFT JOIN Usuarios
  ON Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa
WHERE ID_Rodada = ?
```

A consulta é configurada em um objeto ADO/Recordset e recebe o identificador da rodada como critério. O código lê os registros para apresentar/consumir os dados da pausa; o nome de alias `UsuPausa` associa o apelido do usuário que registrou a pausa.

A mesma consulta está inventariada em `docs/audit/SQL-STATEMENTS.csv` (branch `audit/sorteio-readonly-20261212`), como SELECT fragmentado recuperado de `Proc_14_0_4A25E0`.

## 2. Busca por escritores

Foram examinados:
- `Sorteio/decompile/Sorteio.bas` em `alexoaraujo/sorteio@decompiler`;
- `Gerencial/Gerencial.bas` em `alexoaraujo/loto@loto` (bytes lidos via resposta Base64 por causa de codificação não UTF-8);
- inventário de SQL statements e parâmetros da branch de auditoria.

Resultados:
- No `Sorteio.bas`, as ocorrências da tabela pertencem à consulta SELECT acima; não foi localizado INSERT, UPDATE ou DELETE textual para `Rodadas_Pausadas`.
- No `Gerencial.bas`, não foi encontrada ocorrência textual de `Rodadas_Pausadas`.
- Não foi recuperado corpo de procedure que escreva na tabela.

O resultado é limitado aos artefatos consultados. A ausência de DML literal nesses clientes não exclui escrita por stored procedure, trigger, outro executável ou módulo não incluído.

## 3. Operações identificadas

| Operação | Resultado | Evidência |
|---|---|---|
| SELECT | Confirmado | `Proc_14_0_4A25E0`, JOIN com `Usuarios`, filtro por `ID_Rodada` |
| INSERT | Não localizado | Sem DML literal nos clientes examinados |
| UPDATE | Não localizado | Sem DML literal nos clientes examinados |
| DELETE | Não localizado | Sem DML literal nos clientes examinados |
| Escrita por stored procedure/trigger | Desconhecida | Corpos SQL e catálogo executável indisponíveis |

## 4. Campos e semântica

A consulta seleciona `Rodadas_Pausadas.*` e faz JOIN usando `Cd_UsuPausa`. Portanto, o código pressupõe ao menos os campos `ID_Rodada` e `Cd_UsuPausa` com esses nomes.

Os demais campos da tabela não podem ser inferidos do SELECT. A estrutura anteriormente descrita em relatório de metadados — `ID_Pausa`, `ID_Rodada`, `Dt_Pausa`, `Cd_UsuPausa`, `Motivo`, `Fl_Pausa` — requer revalidação no DDL original antes de ser tratada como evidência primária desta branch.

## 5. Conclusão da etapa 4

**Resultado: PARCIAL.**

A existência da consulta histórica por rodada e do vínculo com o usuário está confirmada. Não foi possível localizar o ponto de criação, alteração ou remoção dos registros de pausa, nem determinar se a retomada marca a pausa como encerrada, insere nova linha ou exclui histórico.

A etapa 5 correlacionará as rotinas de interrupção/retomada com o leitor de `BolasRodada`; nenhuma conclusão de persistência será feita sem corpo de `sp_SORTEIO` ou captura de DML.
