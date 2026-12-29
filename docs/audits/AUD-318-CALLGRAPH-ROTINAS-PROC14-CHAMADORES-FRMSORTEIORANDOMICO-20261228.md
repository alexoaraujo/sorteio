# AUD-318 — Chamadores diretos dos wrappers de stored procedures em Rotinas

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Base:** AUD-315/AUD-316 (CommandText, CommandType e parâmetros).

## 1. Chamadas diretas encontradas

A varredura de CALL rel32 (`E8`) encontrou os seguintes vínculos entre rotinas da tela `frmSorteioRandomico` e wrappers `Rotinas.Proc_14_x`:

| Wrapper chamado | Operação configurada | CALL site | Chamador |
|---|---|---:|---|
| `Rotinas.Proc_14_2` (`004A3EE0`) | `sp_FinalizaRodada` | 004D1F3F | `frmSorteioRandomico.Proc_15_40_4D1D50` |
| `Rotinas.Proc_14_3` (`004A4860`) | `sp_AtuInfoRodada_Config` | 004D5F47 | `frmSorteioRandomico.Proc_15_44_4D5EC0` |
| `Rotinas.Proc_14_3` (`004A4860`) | `sp_AtuInfoRodada_Config` | 004D6E29 | `frmSorteioRandomico.Proc_15_46_4D6DA0` |
| `Rotinas.Proc_14_4` (`004A5D70`) | CommandText `sp_EfetivaCompraCartelas` | 004BE95A | `frmSorteioRandomico.Proc_15_22_4BE0F0` |
| `Rotinas.Proc_14_4` (`004A5D70`) | CommandText `sp_EfetivaCompraCartelas` | 004BF158 | `frmSorteioRandomico.Proc_15_22_4BE0F0` |
| `Rotinas.Proc_14_9` (`004AA570`) | `sp_InterrompeRodada` | 004B0D9A | `frmSorteioRandomico.Proc_15_18_4B0730` |
| `Rotinas.Proc_14_10` (`004AAF50`) | `sp_RestartaVendaRodada` | 004BBF3B | `frmSorteioRandomico.Proc_15_19_4BA3C0` |
| `Rotinas.Proc_14_11` (`004AB930`) | `sp_AtuTempoRodada` | 004B9AE4 | `frmSorteioRandomico.tmrIniSorteio_Timer` |

## 2. Interpretação limitada

- O wrapper de finalização da rodada é chamado por `Proc_15_40`.
- O wrapper de informação/configuração da rodada é chamado por dois procedimentos distintos (`Proc_15_44` e `Proc_15_46`).
- O wrapper de efetivação de cartelas é chamado duas vezes por `Proc_15_22`.
- Os wrappers de interrupção e reinício de venda são chamados por `Proc_15_18` e `Proc_15_19`.
- O wrapper de atualização de tempo é chamado diretamente pelo evento `tmrIniSorteio_Timer`.

Os nomes `Proc_15_xx` ainda são identificadores técnicos do decompilador; não foi atribuída semântica de botão/evento sem uma cadeia de referência adicional.

## 3. Limites

1. CALL rel32 demonstra vínculo estático entre caller e wrapper; não demonstra que o caminho foi executado em runtime.
2. Os corpos SQL das stored procedures continuam externos ao executável.
3. Não foi encontrado referência DWORD absoluta direta aos entrypoints desses wrappers no scan realizado; os vínculos acima são CALLs relativos.
4. A análise não demonstra sucesso, commit ou persistência de nenhuma operação.

## 4. Próxima sequência prioritária

- Rastrear os argumentos passados por `Proc_15_44` e `Proc_15_46` ao wrapper `Proc_14_3`, especialmente os parâmetros `Data`, `Id_Programacao` e `Cd_Rodada` que são `adParamInputOutput`.
- Rastrear os valores passados a `Proc_14_4` nos dois CALLs de `Proc_15_22`.
- Mapear os estados e argumentos usados pelos wrappers de interrupção, reinício e tempo.

## 5. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
