# AUD-326 — Inventário de chamadas a Programacao.Situacao (valores 1, 2, 3, 5 e 6)

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Wrapper comum:** `Rotinas.Proc_14_1_4A3230`.

## 1. Wrapper e domínio observado

Todas as chamadas abaixo usam o wrapper de SQL textual:

```sql
UPDATE Programacao
SET Situacao = ?
WHERE Data = ?
```

Parâmetros: `Situacao` (`adTinyInt`, entrada) e `Data` (`adDate`, entrada).

A varredura integral de CALL rel32 para o entrypoint `004A3230` encontrou sete sites diretos, distribuídos por cinco procedimentos chamadores.

## 2. Matriz de valores e chamadores

| Situacao | CALL site | Chamador | Contexto observado |
|---:|---:|---|---|
| 6 | 004B0D68 | `Proc_15_18_4B0730` | Confirmação de interrupção; depois chama `sp_InterrompeRodada` |
| 2 | 004B85DE | `tmrHora_Timer` | Data do objeto em `+0x44`; timer também trata horário/pausa |
| 5 | 004B894E | `tmrHora_Timer` | Data do objeto em `+0x44`; mesmo timer |
| 2 | 004B9558 | `tmrIniSorteio_Timer` | Data em variável local |
| 3 | 004B9771 | `tmrIniSorteio_Timer` | Data do objeto em `+0x4C` |
| 1 | 004BC36C | `Proc_15_19_4BA3C0` | Depois de `sp_RestartaVendaRodada`; data do objeto em `+0x44` |
| 5 | 004D6B09 | `Proc_15_45_4D64C0` | Rotina referencia `VerHorarioSorteio` e atualiza `Rodada_Config.Dt_ProxTurno` |

Os immediates foram rastreados até a variável passada como `Situacao`:
- valor 6: `004B0D38`;
- valor 2: `004B85C4` e `004B9530`;
- valor 5: `004B8934` e `004D6AEF`;
- valor 3: `004B9749`;
- valor 1: `004BC34C`.

## 3. Contextos auxiliares dos timers

### `tmrHora_Timer`

Strings e SQL referenciados:
- ` - PAUSADA por `;
- `UPDATE Rodada_Config SET Dt_ProxTurno = `;
- `Dt`.

O timer chama `Proc_14_1` com os valores 2 e 5 em sites distintos. A relação exata de cada valor com os ramos condicionais deve ser analisada antes de atribuir um rótulo de enum.

### `tmrIniSorteio_Timer`

Strings e SQL referenciados:
- `O sorteio previsto para `;
- ` não foi realizado.`;
- `UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada = `;
- ` - `;
- ` p/o início do sorteio`.

O timer chama `Proc_14_1` com os valores 2 e 3 em sites distintos. O texto SQL de atualização de `Fl_Interrompida` foi identificado por referência; sua execução/efeito deve ser tratado separadamente.

### `Proc_15_45`

Strings e SQL referenciados:
- `UPDATE Rodada_Config SET Dt_ProxTurno = `;
- `VerHorarioSorteio`;
- `Próx `;
- `dd/mm`.

A rotina chama `Proc_14_1` com valor 5.



## 3.1. Connection.Execute confirmados nos timers

A revisão dos vtables confirmou que as strings SQL acima não são apenas referências de erro: há chamadas `Connection15.Execute`:

| Procedimento | CALL virtual Connection.Execute | HRESULT check | SQL |
|---|---:|---:|---|
| `tmrHora_Timer` | 004B889D | 004B88C6 | `UPDATE Rodada_Config SET Dt_ProxTurno = ...` |
| `tmrIniSorteio_Timer` | 004B94CE | 004B94F7 | `UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada = ...` |
| `Proc_15_45` | 004D6824 | 004D684D | `UPDATE Rodada_Config SET Dt_ProxTurno = ...` |

Assim, o timer de início executa efetivamente o UPDATE textual que define `Rodadas.Fl_Interrompida=-1`; os outros dois fluxos executam o UPDATE textual de `Rodada_Config.Dt_ProxTurno`. Isso comprova os comandos emitidos pelo cliente, não o resultado/commit no servidor.

## 4. Estado parcial, não enum completo

Os valores 1, 2, 3, 5 e 6 estão comprovados como argumentos de `Programacao.Situacao` em chamadas estáticas. Não foi identificado neste scan um valor 4, mas isso não prova que o estado não exista: pode ser atribuído por outra rotina, indireção, SQL externo ou versão diferente do binário.

A consulta de programação futura em `Proc_14_5` contém `Situacao <> 2`; isso apenas demonstra a exclusão do valor 2 nessa consulta. Não fornece a descrição formal dos estados.

## 5. Próxima sequência prioritária

- Resolver as condições de cada ramo dos timers para associar os valores 2/3/5 aos eventos concretos.
- Rastrear a execução do UPDATE textual de `Rodadas.Fl_Interrompida` no timer de início.
- Obter o domínio de `Situacao` no esquema SQL correspondente e comparar com os valores observados.

## 6. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhum UPDATE foi executado, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
