# Etapa 2 — recuperação de `sp_RestartaVendaRodada`

**Data da revisão:** 2026-12-13  
**Branch:** `decompiler`  
**Status:** contrato de chamada confirmado; corpo T-SQL e escopo de alterações não recuperados.

## 1. Evidência primária

Arquivo: `Sorteio/decompile/Sorteio.bas`  
Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`

Rotina VB6: `Proc_14_10_4AAF50`, endereço nativo `0x004AAF50`.

No bloco em torno de `0x004AB6B8`, o cliente define o CommandText como `sp_RestartaVendaRodada`, associa o comando ao objeto `qryBINGO` e configura o parâmetro `ID_Rodada`. O binder recuperado indica ADO `adInteger`, direção `adParamInput`. O comando é executado por chamadas COM/ADO.

A rotina contém caminhos de tratamento de erro e limpeza de objetos ADO. O export não fornece uma declaração SQL do corpo da procedure nem permite interpretar o significado de cada chamada COM desconhecida como DML.

## 2. Comparação com a rotina de interrupção

| Aspecto | `sp_InterrompeRodada` | `sp_RestartaVendaRodada` |
|---|---|---|
| Rotina cliente | `Proc_14_9_4AA570` | `Proc_14_10_4AAF50` |
| CommandText | confirmado | confirmado |
| Parâmetro | `ID_Rodada` | `ID_Rodada` |
| Tipo/direção | `adInteger` / Input | `adInteger` / Input |
| Corpo T-SQL | não localizado | não localizado |

O nome `RestartaVendaRodada` sugere retomada/reabertura de venda, mas o nome não prova que a procedure altere exclusivamente vendas. Também não prova que altere status geral, flag de interrupção, temporizadores, pausas ou bolas.

## 3. Resposta à pergunta da etapa

**É possível concluir que reabre somente as vendas? Não.**

A única conclusão demonstrável é que o cliente solicita a execução de uma stored procedure com o ID da rodada. Sem T-SQL, catálogo SQL ou captura controlada de DML numa cópia isolada, não se pode distinguir entre:
- reabrir somente a venda;
- reabrir venda e alterar estado da rodada;
- remover/encerrar registro de pausa;
- atualizar temporizadores ou outros dados;
- executar operações adicionais.

Não foi identificada nesta rotina uma chamada cliente separada a `sp_AtuStatusRodada`; isso não exclui efeitos internos do lado SQL.

## 4. Evidência necessária

É necessário obter o corpo de `sp_RestartaVendaRodada` em backup, script histórico ou catálogo SQL de cópia restaurada. Se o corpo não estiver disponível, uma alternativa posterior é comparar snapshots/deltas de tabelas antes/depois da chamada em ambiente descartável, com dados sintéticos e rastreamento SQL Server; isso identifica efeitos observáveis, mas não substitui a definição original.

## 5. Conclusão da etapa 2

**Resultado: PARCIAL / BLOQUEADA POR AUSÊNCIA DO CORPO SQL.**

O contrato de chamada foi recuperado. O escopo interno da procedure permanece indeterminado; não classificar como “somente vendas” até evidência server-side. A etapa 3 deve reconstruir o contrato e contexto de `sp_AtuStatusRodada`.
