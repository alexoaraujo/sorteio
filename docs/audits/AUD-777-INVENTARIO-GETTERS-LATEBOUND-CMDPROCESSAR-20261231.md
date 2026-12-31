# AUD-777 — Inventário de getters late-bound dos controles em cmdProcessar — 2026-12-31

## Objetivo

Inventariar os callsites `__vbaLateIdCallLd` em `cmdProcessar_UnknownEvent_9` e correlacionar os objetos receptores com ControlInfo, sem atribuir um nome de propriedade não comprovado.

## Fontes

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `OBJECTINFO_CONTROLES_COMPLETO.csv`, blob `2cf9ff72a62d239b2d05789f531102617f755f49`.
- `TDB_INPUT_TYPEINFOS.csv`, blob `d11fd2789dc2212b27d84383773d00eae6158567`.
- `COM_DISPIDS_CONTROLES.csv`, blob `3790a7e1455dae22d7dd775decb6432e07f33423`.

## Callsite → controle

| VA do late call | Slot de obtenção do controle | Controle | Classe ControlInfo | Uso no fluxo |
|---|---:|---|---|---|
| 00494E79 | +39Ch | txtDt_Inicio | TDBDate6Ctl.TDBDate | início — data |
| 00494EB8 | +384h | txtHr_Inicio | TDBTime6Ctl.TDBTime | início — hora |
| 00494F48 | +3A0h | txtDt_Fim | TDBDate6Ctl.TDBDate | fim — data |
| 00494F87 | +388h | txtHr_Fim | TDBTime6Ctl.TDBTime | fim — hora |
| 004950B0 | +36Ch | cboTipoRodada | SSOleDBCombo | leitura usada na lógica prévia |
| 004950EF | +35Ch | txtVl_Cartela | TDBNumber6Ctl.TDBNumber | validação do valor zero |
| 00495852 | +35Ch | txtVl_Cartela | TDBNumber6Ctl.TDBNumber | campo Collect |
| 00495954 | +364h | txtVl_Serie | TDBNumber6Ctl.TDBNumber | campo Collect |
| 00495A56 | +368h | txtVl_Linha | TDBNumber6Ctl.TDBNumber | campo Collect |
| 00495B58 | +374h | txtVl_Bingo | TDBNumber6Ctl.TDBNumber | campo Collect |
| 00495C5A | +360h | txtQt_BolaMaxima | TDBNumber6Ctl.TDBNumber | campo Collect |
| 00495D5C | +370h | cboTipoSerie | SSOleDBCombo | campo Collect |
| 00495E5E | +378h | txtQt_CartJogador | TDBNumber6Ctl.TDBNumber | campo Collect |
| 00495F60 | +36Ch | cboTipoRodada | SSOleDBCombo | campo Collect |
| 00496304 | +380h | txtIntervalo | TDBNumber6Ctl.TDBNumber | DateAdd em minutos |

Total: 15 callsites (incluindo leituras repetidas de Vl_Cartela e TipoRodada).

## O que está confirmado

- Os VAs dos helpers estão no corpo do procedimento.
- Os slots de obtenção dos objetos são mapeados a nomes/ControlInfo de `frmProgramacao`.
- As classes designer estão presentes no ControlInfo.
- Os valores retornados passam por operações Variant, conversão de data/hora, comparação numérica ou atribuição ao Recordset.
- O inventário de TypeInfo identifica as interfaces ITDBDate, ITDBTime e ITDBNumber nos respectivos componentes, mas o arquivo de TypeInfo consultado só fornece contagens/identificadores, não a lista completa de membros.

## O que permanece sem prova

- O nome exato da propriedade/membro invocado por cada `__vbaLateIdCallLd` (por exemplo, `Value`, `Text` ou outra propriedade).
- DISPID e invkind de cada chamada.
- Tipo Variant retornado por cada controle em execução.
- Regras de coerção e valores nulos/vazios.
- Para os combos, se o valor gravado corresponde ao índice, chave, bound value ou texto exibido.

A ausência de linha correspondente para esses callsites em `COM_DISPIDS_CONTROLES.csv` significa apenas que o manifesto atual não os resolve; não prova ausência de membros na TypeLib.

## Próxima etapa

1. Obter inventário completo dos membros das interfaces ITDBDate, ITDBTime e ITDBNumber a partir dos artefatos estáticos já extraídos, sem carregar OCX/TypeLib.
2. Correlacionar os nomes de membros possíveis com os argumentos Variant montados imediatamente antes de cada late call.
3. Repetir o procedimento para `SSOleDBCombo`, usando `SHERIDAN_TYPELIB_MEMBROS.csv` e o typelib de DataWidgets.
4. Somente promover propriedade a confirmada quando nome, DISPID/invkind e receptor estiverem correlacionados.

## Salvaguardas

Nenhum OCX/COM/TypeLib foi carregado, nenhum controle foi instanciado e nenhuma chamada late-bound foi executada.
