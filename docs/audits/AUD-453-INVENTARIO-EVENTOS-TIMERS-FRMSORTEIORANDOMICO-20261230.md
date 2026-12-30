# AUD-453 — Inventário de eventos e timers de frmSorteioRandomico

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Fonte

`Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`. O índice lista os nomes exportados pelo decompilador e endereços nativos. É evidência de inventário, não de layout/designer nem de mapeamento completo de eventos COM.

## Eventos/timers explicitamente nomeados

| Membro listado | Endereço |
|---|---:|
| `tmrHora_Timer` | `004B7C50` |
| `tmrRelogio_Timer` | `004B7730` |
| `tmrSorteio_Timer` | `004B9E10` |
| `tmrIniSorteio_Timer` | `004B8C80` |
| `Form_Load` | `004B4F50` |
| `Form_Unload(Cancel As Integer)` | `004B6F90` |

## Handlers de controles com evento não resolvido

| Nome decompilado | Endereço | Limite |
|---|---:|---|
| `cmdProgramacao_UnknownEvent_9` | `004B3B00` | Evento não classificado |
| `cmdProgramaDia_UnknownEvent_9` | `004B46B0` | Evento não classificado |
| `cboProgramacao_UnknownEvent_C` | `004AFC20` | Evento não classificado |
| `cboProgramacao_UnknownEvent_10` | `004B00D0` | Evento não classificado |
| `cmdCancelar_UnknownEvent_9` | `004B0420` | Evento não classificado |
| `cmdVerVenda_UnknownEvent_9` | `004B4AA0` | Evento não classificado |
| `cmdPause_UnknownEvent_9` | `004B2140` | Evento não classificado |
| `cmdDt_UnknownEvent_9` | `004B1690` | Evento não classificado |
| `cmdPlay_UnknownEvent_9` | `004B2610` | Evento não classificado |
| `cmdConfRodada_UnknownEvent_9` | `004B12A0` | Evento não classificado |

O sufixo `UnknownEvent` é mantido literalmente. Não foi convertido em `Click`, `Change`, `DblClick` ou outro evento, pois o índice não contém IID/DISPID/descriptor de evento suficiente para essa equivalência.

## Correlação limitada com auditorias anteriores

- AUD-318 demonstra CALL estático de `tmrIniSorteio_Timer` para wrapper `sp_AtuTempoRodada` com parâmetro `ID_Rodada` de entrada.
- AUD-382/AUD-383 descrevem leituras/escritas de campos temporais e contadores nos timers; alguns offsets continuam sem nome.
- AUD-322 descreve os fluxos internos de interrupção e reinício, mas não comprova por si só qual evento COM chama cada rotina.
- AUD-257 confirma a associação estrutural do módulo `frmSorteioRandomico`, mas não o dispatch de cada evento.

## Decisão para a reconstrução VB6

Nenhum timer ou handler foi adicionado ao formulário-base nesta etapa. Criar controles com nomes presumidos, escolher intervalos de timer ou associar procedimentos `UnknownEvent` a eventos padrão seria inventar designer e comportamento. A próxima evidência necessária é a metadata de controles/eventos (IID/DISPID e propriedades) e a ligação de dispatch entre cada controle e seu handler.

O DTO parcial `cSorteioRandomicoState` permanece separado do formulário e não implementa os timers.

## Segurança e validação

Análise estática de índice e relatórios já versionados. Nenhuma execução do binário, carregamento de ActiveX/OCX/runtime, compilação VB6, chamada SQL ou acesso a banco. Nenhuma alteração em `main` ou merge.
