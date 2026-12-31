# AUD-782 — Matriz dos 15 late-bound getters contra TypeLibs dos controles — 2026-12-31

## Objetivo

Cruzar os 15 callsites `__vbaLateIdCallLd` já inventariados em AUD-777 com as interfaces TypeLib agora extraídas em AUD-781, sem inferir que a presença de uma propriedade na interface prova que foi a propriedade chamada.

## Fontes

- `frmProgramacao.frm`, blob SHA `42e535ab11414f132102f91edf6b1a81dade9f61`.
- AUD-777 — inventário de 15 getters e slots de controles.
- AUD-781 — TypeLibs True DBInput e DataWidgets, com SHA dos quatro OCX e extração de Value/Text.
- Executável `Sorteio/Sorteio.exe`, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.

## Matriz de correlação

| Callsite VA | Controle/receptor identificado | Interface | Value disponível | Text disponível | Resultado do callsite |
|---|---|---|---|---|---|
| `00494E79` | txtDt_Inicio | ITDBDate | DISPID `0x0` | DISPID `0x4E` | late-bound; membro não confirmado |
| `00494EB8` | txtHr_Inicio | ITDBTime | DISPID `0x0` | DISPID `0x48` | late-bound; membro não confirmado |
| `00494F48` | txtDt_Fim | ITDBDate | DISPID `0x0` | DISPID `0x4E` | late-bound; membro não confirmado |
| `00494F87` | txtHr_Fim | ITDBTime | DISPID `0x0` | DISPID `0x48` | late-bound; membro não confirmado |
| `004950B0` | cboTipoRodada | _DSSDBCombo | DISPID `0x2E` | DISPID `0xFFFFFDFB` | late-bound; membro não confirmado |
| `004950EF` | txtVl_Cartela | ITDBNumber | DISPID `0x0` | DISPID `0x44` | late-bound; membro não confirmado |
| `00495852` | txtVl_Cartela | ITDBNumber | DISPID `0x0` | DISPID `0x44` | late-bound; membro não confirmado |
| `00495954` | txtVl_Serie | ITDBNumber | DISPID `0x0` | DISPID `0x44` | late-bound; membro não confirmado |
| `00495A56` | txtVl_Linha | ITDBNumber | DISPID `0x0` | DISPID `0x44` | late-bound; membro não confirmado |
| `00495B58` | txtVl_Bingo | ITDBNumber | DISPID `0x0` | DISPID `0x44` | late-bound; membro não confirmado |
| `00495C5A` | txtQt_BolaMaxima | ITDBNumber | DISPID `0x0` | DISPID `0x44` | late-bound; membro não confirmado |
| `00495D5C` | cboTipoSerie | _DSSDBCombo | DISPID `0x2E` | DISPID `0xFFFFFDFB` | late-bound; membro não confirmado |
| `00495E5E` | txtQt_CartJogador | ITDBNumber | DISPID `0x0` | DISPID `0x44` | late-bound; membro não confirmado |
| `00495F60` | cboTipoRodada | _DSSDBCombo | DISPID `0x2E` | DISPID `0xFFFFFDFB` | late-bound; membro não confirmado |
| `00496304` | txtIntervalo | ITDBNumber | DISPID `0x0` | DISPID `0x44` | late-bound; membro não confirmado |

## Resultado estático

- 15/15 callsites continuam correlacionados a slots e controles do form.
- 15/15 receptores pertencem às quatro interfaces agora inventariadas.
- As três interfaces True DBInput declaram `Value` e `Text` como PROPERTYGET/PROPERTYPUT, com DISPIDs específicos por interface.
- `_DSSDBCombo` declara `Value` (DISPID `0x2E`) e `Text` (DISPID `0xFFFFFDFB`) em registros `VAR_DISPATCH`.
- A constante no endereço virtual `0041961C` é o BSTR `dd/mm/yyyy`, não o nome de um membro COM.

## Limite probatório

O helper `__vbaLateIdCallLd` é late-bound. A TypeLib fornece o universo de membros disponíveis, mas não revela qual membro foi passado em cada chamada. Os nomes de controles e a classe TypeLib não bastam para escolher entre `Value`, `Text` ou outro membro. Não foi atribuído DISPID a nenhum dos 15 callsites.

A resolução exige reconstruir os argumentos efetivos do helper e o BSTR de nome de membro (ou demonstrar o uso do membro padrão) a partir do fluxo de dados nativo, incluindo a forma como o resultado é convertido/concatenado. O endereço `0041961C` não pode ser usado como esse nome, pois é a máscara de data.

## Próxima etapa

1. Analisar o contrato e o fluxo de argumentos de `__vbaLateIdCallLd` no listing e no PE, sem carregar MSVBVM60.
2. Rastrear a origem de cada VARIANT/ID de membro antes dos 15 callsites.
3. Correlacionar o resultado com os DISPIDs de AUD-781.
4. Atualizar AUD-777 somente quando houver prova individual por callsite.

Nenhum OCX/EXE/DLL foi carregado ou executado; nenhuma conexão de banco foi aberta; nenhum merge foi realizado.
