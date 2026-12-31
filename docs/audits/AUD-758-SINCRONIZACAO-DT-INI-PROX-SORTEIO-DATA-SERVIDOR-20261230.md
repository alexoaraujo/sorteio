# AUD-758 — Sincronização de Dt_IniProxSorteio com data do servidor — 2026-12-30

## Objetivo

Correlacionar o campo `Dt_IniProxSorteio` (+44h), o helper `004A1DE0` e a chamada ao procedimento `004D64C0`, descrevendo o fluxo estático de atualização potencial de `Rodada_Config.Dt_ProxTurno`.

## Fontes

- `frmSorteioRandomico.frm`, blob `325dc3fa76db877deacc3b7f3f4dc51d362e2840`.
- `qryBINGO.bas`, blob `9611d8c76bc6657c6c6f2aab93a6e7615ff6b147`.
- `basMetadadosFormularioRecuperado.bas`, blob `7178529177ab098f57756755e7c1086d8c6d51d7`.
- `DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.

## Helper de data do servidor: 004A1DE0

A rotina `Proc_11_2_4A1DE0` em `qryBINGO.bas`:
- monta o literal `Select getDate() as Dt_Atual` em `004A209C`;
- acessa o campo `Dt_Atual` no objeto/recordset em `004A224B`;
- converte o Variant resultante para Date em `004A233A`;
- carrega `var_28` no registrador FPU em `004A25BE` antes do epílogo.

A rotina, portanto, devolve estaticamente um valor Date derivado da consulta textual `getDate()`. O retorno e o acesso ao objeto são confirmados na listagem; execução bem-sucedida da consulta não foi testada.

## Comparação e atualização em Proc_15_40_4D1D50

No procedimento `Proc_15_40_4D1D50`:
1. `004D33E4–004D33ED` testa o campo `Me+6Ch` antes de seguir pelo ramo de sincronização.
2. `004D33FA` chama `004A1DE0` e grava o Date retornado em `var_148`.
3. `004D3408` carrega `Me+44h` (`Dt_IniProxSorteio`) e `004D340B` compara com `var_148`.
4. Se o campo for anterior ao Date retornado, o ramo em `004D343D` chama novamente `004A1DE0`.
5. `004D344C` grava o retorno Date em `Me+44h`.
6. `004D345F` chama o slot +7C4h; o callgraph correlaciona esse callsite ao destino `004D64C0`.

A leitura do bit C0 do status FPU após `fcomp` é compatível com a condição `Me.Dt_IniProxSorteio < Dt_AtualServidor`. A interpretação da condição depende da semântica x87 documentada; não é uma observação dinâmica.

## Encadeamento com o UPDATE potencial

O callgraph confirma `004D1D50 → 004D64C0` pelo slot +7C4h, callsite `004D345F`, bytes `FF90C4070000`, base `anchored_base`.

O procedimento `004D64C0`:
- chama `004A1DE0` em `004D651B` e `004D666F`;
- chama `004AE990` em `004D67D1`;
- usa `arg_8+44h`, catalogado como `Dt_IniProxSorteio`, como argumento Date;
- concatena `UPDATE Rodada_Config SET Dt_ProxTurno = ` com o texto retornado por fSQL;
- passa a string para uma chamada indireta em slot +40h.

A sequência é compatível com a sincronização do campo em memória e preparação de um UPDATE para a coluna `Dt_ProxTurno`. O receptor/membro do slot +40h não está resolvido e não se afirma que a escrita tenha sido executada.

## Cadeia estática

`Proc_15_40_4D1D50`
→ obtém Date do servidor por `Proc_11_2_4A1DE0`
→ compara com `Me.Dt_IniProxSorteio`
→ atualiza o campo se estiver anterior
→ chama `004D64C0` pelo slot +7C4h
→ `004D64C0` serializa o Date com `fSQL`
→ monta `UPDATE Rodada_Config SET Dt_ProxTurno = ...`
→ chamada indireta +40h (receptor ainda não resolvido).

## Confiança e limites

| Afirmação | Status |
|---|---|
| +44h é `Dt_IniProxSorteio` | Confirmado por catálogo estático |
| 004A1DE0 consulta texto `getDate()` e devolve Date | Confirmado pela listagem |
| Proc_15_40 compara campo +44h com retorno de 004A1DE0 | Confirmado pela sequência de instruções |
| Ramo atualiza +44h quando o campo é anterior | Fortemente sustentado pela comparação x87 e store |
| Slot +7C4h chega a 004D64C0 | Confirmado no callgraph/bytes |
| 004D64C0 monta UPDATE para Dt_ProxTurno | Confirmado como construção textual |
| Slot +40h executa o UPDATE | Não confirmado |
| Persistência no banco ocorreu | Não confirmado |

## Próximas ações

1. Resolver o receptor e membro do slot +40h em `004D64C0` por evidência de typelib/descriptor.
2. Correlacionar o campo `Me+6Ch` com o catálogo de metadados para nomear o guard de sincronização.
3. Comparar os dois caminhos de atualização de `Dt_IniProxSorteio` sem inferir que produzem o mesmo efeito.
4. Manter a classificação `POTENTIAL_SQL_WRITE` até prova estática do método e do caminho de execução; nunca executar em banco real.

## Salvaguardas

Análise estática somente. Nenhum SQL foi executado, nenhum banco foi acessado e nenhum binário, typelib, COM ou aplicação foi carregado. Nenhum original foi alterado.
