# AUD-328 — Campo do objeto +0x70 como origem comum de ID_Rodada

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`.

## 1. CALLs e origem do argumento

Quatro chamadores de `frmSorteioRandomico` calculam `[EBP+8] + 0x70` e passam esse endereço ao wrapper:

| Chamador | CALL site | Wrapper | CommandText |
|---|---:|---|---|
| `Proc_15_18_4B0730` | 004B0D9A | `Rotinas.Proc_14_9` | `sp_InterrompeRodada` |
| `Proc_15_19_4BA3C0` | 004BBF3B | `Rotinas.Proc_14_10` | `sp_RestartaVendaRodada` |
| `Proc_15_40_4D1D50` | 004D1F3F | `Rotinas.Proc_14_2` | `sp_FinalizaRodada` |
| `tmrIniSorteio_Timer` | 004B9AE4 | `Rotinas.Proc_14_11` | `sp_AtuTempoRodada` |

Nos quatro wrappers, o parâmetro criado chama-se `ID_Rodada`, com `adInteger`, `adParamInput`, size 4 (AUD-316).

## 2. Conclusão estrutural

A convergência de quatro chamadas independentes para o mesmo campo `[objeto da tela]+0x70`, sempre associado ao parâmetro nominal `ID_Rodada`, sustenta que esse membro da instância de `frmSorteioRandomico` armazena o identificador da rodada corrente.

O campo é usado nas operações de interrupção, reinício de venda, finalização e atualização de tempo da rodada.

## 3. Limites

- A associação `+0x70 → ID_Rodada` é sustentada por quatro usos com parâmetros nomeados; o nome simbólico original do membro no objeto ainda não foi recuperado do descriptor/metadata.
- O relatório não afirma valores concretos de ID nem execução das stored procedures.
- Os efeitos no servidor dependem das definições SQL externas.

## 4. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
