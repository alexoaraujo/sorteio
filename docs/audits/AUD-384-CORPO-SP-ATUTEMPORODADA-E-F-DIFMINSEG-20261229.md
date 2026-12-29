# AUD-384 — Corpo de sp_AtuTempoRodada e função f_DifMinSeg

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Fontes estáticas locais:**
- `AUDITORIA/scripts/dbo.sp_AtuTempoRodada.StoredProcedure.sql`
- `AUDITORIA/scripts/dbo.f_DifMinSeg.UserDefinedFunction.sql`
- `original/SQL/schema/schema_Procedures_dbBingo.sql`, linhas 638–646
- `original/SQL/schema/schema_Tables_dbBingo.sql`, definição de `dbo.Rodadas`

## 1. Definição SQL recuperada

A procedure encontrada no export dbBingo é:

```sql
CREATE PROCEDURE [dbo].[sp_AtuTempoRodada] @ID_Rodada int
AS
UPDATE Rodadas
SET Tempo_Ini_Rodada = dbo.f_DifMinSeg(Dt_IniRodada, getDate()),
    Tempo_Fim_Venda = dbo.f_DifMinSeg(getDate(), Dt_IniSorteio)
WHERE Id_Rodada = @ID_Rodada
```

A assinatura confirma um único parâmetro `@ID_Rodada int`, consistente com o binder ADO de AUD-383. A procedure atualiza uma linha lógica de `dbo.Rodadas`, selecionada por `Id_Rodada`, e calcula duas strings de tempo:
- `Tempo_Ini_Rodada`: diferença de `Dt_IniRodada` até `GETDATE()`;
- `Tempo_Fim_Venda`: diferença de `GETDATE()` até `Dt_IniSorteio`.

## 2. Função de cálculo recuperada

A função `dbo.f_DifMinSeg(@Data1 datetime, @Data2 datetime)` retorna `char(5)`. O corpo usa:

1. `DATEDIFF(second, @Data1, @Data2)` para obter `@Seg`;
2. `ABS(FLOOR(@Seg / 60))` para os minutos;
3. `ABS(@Seg - (60 * @Min))` para os segundos;
4. concatenação com zero à esquerda quando minutos ou segundos são menores que 10;
5. atribuição do resultado a `char(5)`.

A implementação precisa preservar a semântica SQL de `DATEDIFF(second)` (contagem de limites de segundo atravessados), e não substituir silenciosamente por arredondamento de duração em milissegundos. Também deve respeitar a largura fixa `char(5)` e validar casos de fronteira.

**Limite importante:** a fórmula de origem apresenta comportamento não intuitivo para intervalos negativos, pois o valor absoluto dos minutos é usado no cálculo subsequente dos segundos. Não normalizar esse caso sem vetor de referência SQL isolado ou decisão explícita de compatibilidade.

## 3. Colunas e tipos confirmados no DDL

Na tabela `dbo.Rodadas`:
- `ID_Rodada`: `int IDENTITY(1,1) NOT NULL`;
- `Dt_IniRodada`: `datetime NOT NULL`;
- `Dt_IniSorteio`: `datetime NULL`;
- `Tempo_Ini_Rodada`: `varchar(10) NULL`;
- `Tempo_Fim_Venda`: `varchar(10) NULL`.

Os dois campos de destino comportam a saída `char(5)` da função. A segunda data é anulável; a auditoria não presume como a função se comporta com `NULL` além das regras nativas do SQL Server.

## 4. Consequência para a reconstrução

O contrato funcional da atualização de tempo está agora recuperado. A camada de domínio C#/Python pode implementar uma função pura compatível para cálculo/visualização, com testes determinísticos e casos-limite, mas a persistência deve continuar delegada à procedure observada quando houver um ambiente SQL Server isolado e explicitamente autorizado. Não duplicar o UPDATE como DML direto no cliente.

Antes de adicionar adaptador de escrita, reconciliar a definição com o manifesto/export de dbBingo da mesma versão e criar vetores de comparação para:
- diferenças positivas em limites de segundo/minuto;
- diferenças exatamente em 0, 59, 60 e 61 segundos;
- virada de hora/dia;
- intervalo negativo;
- entrada `NULL` para `Dt_IniSorteio`;
- duração acima de 99 minutos e truncamento de `char(5)`.

## 5. Segurança e integridade

Recuperação somente leitura de arquivos SQL exportados localmente. Nenhuma conexão ao SQL Server foi aberta, nenhuma procedure foi executada e nenhum DML foi realizado. Nenhum binário legado foi executado/carregado. `main` permanece intocada nesta etapa.
