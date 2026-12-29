# AUD-387 — Corpos SQL e efeitos de ciclo de vida das rodadas

**Data:** 2026-12-29  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Fonte:** `original/SQL/schema/schema_Procedures_dbBingo.sql` (export estático de procedures; seções de `sp_FinalizaRodada`, `sp_RestartaVendaRodada`, `sp_InterrompeRodada`)  
**Correlação ADO:** `python_qt/ado_inventory.py`; binders `0x004A3EE0`, `0x004AAF50`, `0x004AA570`  
**Método:** leitura estática de definições SQL e inventário ADO; nenhum banco conectado e nenhuma instrução executada.

## 1. `dbo.sp_FinalizaRodada`

Assinatura exportada:
```sql
CREATE PROCEDURE [dbo].[sp_FinalizaRodada] @ID_Rodada int
AS
```

Corpo recuperado:
```sql
Declare @ID_Programacao int
Select @ID_Programacao = ID_Programacao
From Rodadas
Where ID_Rodada = @ID_Rodada

UPDATE Rodada_Jogadas
Set Fl_Jogou = -1
Where ID_Rodada = @ID_Rodada and Cd_Jogada <> 255

UPDATE Rodadas
Set Dt_FimRodada = getDate()
Where ID_Rodada = @ID_Rodada

UPDATE Programacao
SET Situacao = 4
WHERE ID_Programacao = @ID_Programacao
```

Efeitos documentados pelo texto:
1. Obtém `ID_Programacao` da rodada indicada.
2. Marca como jogadas as linhas de `Rodada_Jogadas` da rodada, exceto `Cd_Jogada = 255`.
3. Grava `Dt_FimRodada = GETDATE()` em `Rodadas`.
4. Marca a programação associada com `Situacao = 4` (comentário do próprio SQL: programação efetuada).

O script não contém `BEGIN TRANSACTION`/tratamento de erro explícito dentro desse corpo exportado. Não inferir atomicidade transacional além das configurações reais de conexão/servidor.

## 2. `dbo.sp_RestartaVendaRodada`

Assinatura exportada:
```sql
CREATE PROCEDURE [dbo].[sp_RestartaVendaRodada] @ID_Rodada int
AS
```

Corpo recuperado:
```sql
Update Rodadas
Set StatusRodada = 1, Fl_Interrompida = 0
Where ID_Rodada = @ID_Rodada

UPDATE Rodada_Jogadas
Set Fl_Jogou = 0
Where ID_Rodada = @ID_Rodada and Cd_Jogada in (10, 12)
```

Efeitos:
1. Recoloca `StatusRodada` em `1` e desmarca `Fl_Interrompida` para a rodada indicada.
2. Reabre (`Fl_Jogou = 0`) as jogadas com códigos `10` e `12` dessa rodada.

Não renomear os códigos 10/12 para “linha”, “bingo” ou outras fases sem reconciliar o catálogo de `Cd_Jogada`. O comentário no SQL não os identifica; apenas os valores numéricos são comprovados.

## 3. `dbo.sp_InterrompeRodada`

Assinatura exportada:
```sql
CREATE PROCEDURE [dbo].[sp_InterrompeRodada] @ID_Rodada int
AS
```

Corpo recuperado:
```sql
UPDATE Rodadas
SET StatusRodada = 255,
    Fl_Interrompida = -1,
    Dt_FimRodada = getDate()
Where ID_Rodada = @ID_Rodada

Update Rodada_Config
Set Fl_HabilitarPreVenda = 0

UPDATE Rodada_Jogadas
Set Fl_Jogou = -1
Where ID_Rodada = @ID_Rodada and Cd_Jogada <> 255
```

Efeitos:
1. Marca a rodada indicada com `StatusRodada = 255`, `Fl_Interrompida = -1` e `Dt_FimRodada = GETDATE()`.
2. Desabilita a pré-venda em `Rodada_Config` sem cláusula `WHERE` no texto exportado; portanto, o UPDATE alcança todas as linhas da tabela segundo a semântica SQL efetiva.
3. Marca as jogadas da rodada como realizadas, exceto `Cd_Jogada = 255`.

A ausência de filtro em `Rodada_Config` é uma característica material do corpo recuperado. Não “corrigir” para filtrar por rodada ou configuração sem evidência/decisão funcional explícita.

## 4. Reconciliação dos três comandos

| Procedure | Efeito em `Rodadas` | Efeito em `Rodada_Jogadas` | Efeito em `Programacao`/`Rodada_Config` |
|---|---|---|---|
| `sp_FinalizaRodada` | Define `Dt_FimRodada` | `Fl_Jogou=-1`, exceto código 255 | `Programacao.Situacao=4` para a programação associada |
| `sp_RestartaVendaRodada` | `StatusRodada=1`, `Fl_Interrompida=0` | `Fl_Jogou=0` para códigos 10 e 12 | Nenhum update nesses objetos |
| `sp_InterrompeRodada` | `StatusRodada=255`, `Fl_Interrompida=-1`, `Dt_FimRodada` | `Fl_Jogou=-1`, exceto código 255 | `Rodada_Config.Fl_HabilitarPreVenda=0` sem filtro |

As três procedures possuem assinatura de um único parâmetro `@ID_Rodada int`, consistente com os contratos ADO já inventariados:
- `sp_FinalizaRodada`: binder `0x004A3EE0`;
- `sp_RestartaVendaRodada`: binder `0x004AAF50`;
- `sp_InterrompeRodada`: binder `0x004AA570`.

Esta reconciliação confirma os corpos e as assinaturas no export SQL. Não confirma, isoladamente, todos os callsites/eventos VB6, a ordem entre chamadas, nem que uma execução real tenha sido bem-sucedida.

## 5. Consequências para os projetos C# e Python

1. Manter cada procedure como comando de domínio separado, com o único parâmetro `ID_Rodada: int`.
2. Não reimplementar seus efeitos por DML direto nos repositórios C#/Python; preservar a stored procedure como autoridade de persistência.
3. Modelar as transições como estados distintos: finalizar, reiniciar venda e interromper não são operações intercambiáveis.
4. Adicionar testes unitários de contrato para nome, tipo e direção do parâmetro; testes não devem conectar banco nem simular sucesso transacional inexistente.
5. Antes de expor essas operações na UI/CLI, concluir a rastreabilidade dos eventos VB6 que as disparam e definir explicitamente as salvaguardas operacionais.
6. Não normalizar o UPDATE sem WHERE em `Rodada_Config`; documentar e exigir decisão de compatibilidade caso haja intenção de mudar esse comportamento legado.

## 6. Segurança e validação

Somente leitura de export SQL e metadados do repositório. Nenhuma conexão com dbBingo/Neon, execução de SQL, DDL ou DML, nem acesso a dados de produção. O executável original e a DLL VB6 não foram executados/carregados. Nenhuma alteração foi feita em `main`.
