# Interfaces COM resolvidas — timers e ADO

## Método de resolução

O executável contém ponteiros para IID usados pelo `__vbaHresultCheckObj`. Os GUIDs foram lidos no PE, usando o mapeamento das seções do cabeçalho PE; os slots foram confrontados com as definições de interface da TypeLib VB6 e do ADO. O inventário de chamadas é [COM_VTABLE_CALLS_TIMERS_ADO.csv](../../03_CONTRATOS/COM_VTABLE_CALLS_TIMERS_ADO.csv), com 373 call sites e 29 pares únicos IID/slot. [Resumo por método](../../03_CONTRATOS/COM_VTABLE_SLOT_MAP.csv).

Referências de layout:
- [ADO interfaces (adoint_backcompat.h)](https://sources.debian.org/src/mingw-w64/12.0.0-5/mingw-w64-headers/include/adoint_backcompat.h/).
- [VB6 TypeLib resource](https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a).
- [VBGlobal interface/dispatch](https://docs.broadcom.com/doc/w32-changeup-12-en#page=26).

## Timers e controles visuais

| Procedimento | Membro do formulário | IID / interface | Slot | Método | Evidência |
|---|---:|---|---:|---|---|
| tmrRelogio_Timer | +314 | 33AD4F29… / VB6._Timer | +5C | put_Enabled | 004B77D3, 004B7984 |
| tmrRelogio_Timer | +318 (txtDt_Atual) | 33AD4EE1… / VB6._TextBox | +A4 | put_Text | 004B78EA |
| tmrHora_Timer | +2FC (tmrHora) | 33AD4F29… / VB6._Timer | +5C | put_Enabled | 004B7CF3, 004B898B |
| tmrHora_Timer | +390 (lblProxSorteio) | 33AD4ED9… / VB6._Label | +54 | put_Caption | 004B7FF0 |
| tmrIniSorteio_Timer | +308 (tmrIniSorteio) | 33AD4F29… / VB6._Timer | +5C | put_Enabled | 004B8D23, 004B93E0, 004B9B21 |
| tmrIniSorteio_Timer | +30C (tmrSorteio) | 33AD4F29… / VB6._Timer | +5C | put_Enabled | 004B97F0 |
| tmrIniSorteio_Timer | +310 (Label; nome ainda não resolvido) | 33AD4ED9… / VB6._Label | +54 | put_Caption | 004B9337 |
| tmrIniSorteio_Timer | +390 (lblProxSorteio) | 33AD4ED9… / VB6._Label | +54 | put_Caption | 004B98DB, 004B9A5E |
| tmrSorteio_Timer | +30C (tmrSorteio) | 33AD4F29… / VB6._Timer | +5C | put_Enabled | 004B9EE3 |
| tmrSorteio_Timer | +308 (tmrIniSorteio) | 33AD4F29… / VB6._Timer | +5C | put_Enabled | 004B9FB9 |
| tmrSorteio_Timer | +304 (lblAviso; correlação por controle/caption) | 33AD4ED9… / VB6._Label | +54 | put_Caption | 004BA043 |

Os GUIDs completos:
- `VB6._Timer`: `33AD4F29-6699-11CF-B70C-00AA0060D393`.
- `VB6._Label`: `33AD4ED9-6699-11CF-B70C-00AA0060D393`.
- `VB6._TextBox`: `33AD4EE1-6699-11CF-B70C-00AA0060D393`.

A identificação de `txtDt_Atual` é corroborada pelo controle declarado no .frm e pelo texto horário atribuído. `lblProxSorteio` é correlacionado ao conteúdo "Rodada Nº …" e aos membros +390; `lblAviso` é a correlação mais forte para +304, que recebe "Aguarde...Sorteando Bola". O Label em +310 permanece sem nome certo.

## ADO observado nos timers e binders

| Interface / IID final | Slot | Método | Interpretação |
|---|---:|---|---|
| ADODB.Command15 / 00000508 | +28 | put_ActiveConnection | Define a conexão ativa |
| ADODB.Command15 / 00000508 | +30 | put_CommandText | Define o texto do comando |
| ADODB.Command15 / 00000508 | +40 | put_Prepared | Configura Prepared |
| ADODB.Command15 / 00000508 | +44 | Execute | Executa o comando |
| ADODB.Command15 / 00000508 | +48 | CreateParameter | Cria parâmetro |
| ADODB.Command15 / 00000508 | +4C | get_Parameters | Obtém coleção |
| ADODB.Command15 / 00000508 | +50 | put_CommandType | Define CommandType |
| ADODB.ADODynaCollection / 00000513 | +28 | Append | Anexa parâmetro à coleção |
| ADODB.Parameters / 0000050D | +30 | get_Item | Obtém parâmetro por índice/nome |
| ADODB.Parameter / 0000050C | +28 | get_Value | Lê valor do parâmetro |
| ADODB.Parameter / 0000050C | +2C | put_Value | Atualiza valor do parâmetro |
| ADODB.Connection15 / 00000515 | +24 | put_ConnectionString | Define connection string |
| ADODB.Connection15 / 00000515 | +40 | Execute | Executa SQL na conexão |
| ADODB.Connection15 / 00000515 | +50 | Open | Abre conexão |
| ADODB.Connection15 / 00000515 | +84 | put_Provider | Define provider |
| ADODB.Connection15 / 00000515 | +88 | get_State | Lê estado da conexão |
| ADODB.Recordset15 / 0000050E | +2C | put_ActiveConnection | Define conexão do recordset |
| ADODB.Recordset15 / 0000050E | +34 | get_BOF | Verifica BOF |
| ADODB.Recordset15 / 0000050E | +4C | put_CursorType | Define cursor |
| ADODB.Recordset15 / 0000050E | +50 | get_EOF | Verifica EOF |
| ADODB.Recordset15 / 0000050E | +54 | get_Fields | Obtém coleção Fields |
| ADODB.Recordset15 / 0000050E | +5C | put_LockType | Define lock type |
| ADODB.Recordset15 / 0000050E | +68 | get_RecordCount | Lê RecordCount |
| ADODB.Recordset15 / 0000050E | +70 | put_Source | Define Source |
| ADODB.Recordset15 / 0000050E | +80 | Close | Fecha recordset |
| ADODB.Recordset15 / 0000050E | +98 | MoveFirst | Move para primeiro registro |
| ADODB.Recordset15 / 0000050E | +A0 | Open | Abre recordset |
| ADODB.Recordset15 / 0000050E | +A4 | Requery | Reexecuta consulta |
| ADODB.Recordset15 / 0000050E | +F0 | put_CursorLocation | Define cursor location |
| ADODB.Recordset15 / 0000050E | +10C | Find | Procura registro |
| ADODB.Recordset20 / 0000054F | +13C | Clone | Clona recordset |
| ADODB.Fields15 / 00000506 | +28 | get_Item | Obtém Field |
| ADODB.Field20 / 0000054C | +34 | get_Value | Lê valor de Field |

## Erros e VBGlobal

| Interface / IID | Slot | Método | Evidência |
|---|---:|---|---|
| VBA._ErrObject / A4C466B8-499F-101B-BB78-00AA00383CBB | +1C | get_Number | 25 call sites |
| VBA._ErrObject / A4C466B8-499F-101B-BB78-00AA00383CBB | +44 | Raise | 25 call sites; cinco argumentos |
| VB6.VBGlobal / FCFB3D22-A0FA-1068-A738-08002B3371B5 | +0C | Load | 004AD922 |

O +44 de `_ErrObject` é `Raise`, não `Clear`: o caller prepara o número do erro e quatro Variants Missing (Source, Description, HelpFile e HelpContext). O handler comum 004D89D0 foi localizado em modVBGuard.bas; ver [VBGUARD_RECONSTRUCAO.md](../ADO/VBGUARD_RECONSTRUCAO.md). O caller compara o retorno a 3, 4 e 5; 4 segue `__vbaResume(-2)` e 5 segue `__vbaResume(-1)`. Os botões foram correlacionados em frmVBGuard.cmdAcao_Click: 3 sair, 4 tentar novamente, 5 ignorar. A implementação completa continua parcial.

## Limites

Os nomes dos métodos foram obtidos por IID + posição do slot e confrontados com a TypeLib. Os endereços de membro do formulário são offsets de acesso aos controles, não offsets de memória do objeto Timer. O CSV mantém cada chamada individual. O mapeamento de +310 para um controle Label é certo pelo IID, mas o nome do controle não foi recuperado. A chamada VBGlobal.Load é distinta de ADO.


## Form_Load, IniciaRodada e FinalizarRodada

O inventário separado contém [129 chamadas COM](../../03_CONTRATOS/COM_VTABLE_CALLS_FORM_FLOW.csv), resumidas em [38 pares IID/slot](../../03_CONTRATOS/COM_VTABLE_SLOT_MAP_FORM_FLOW.csv). Foram resolvidas 36 famílias de métodos; duas chamadas da interface `0104BAD2-9AB4-4207-9093-899F473E8B02` permanecem sem TypeLib identificado (slots +50 e +54 em Form_Load).

| Interface | Slot | Método | Evidência |
|---|---:|---|---|
| VB6.VBGlobal / FCFB3D22… | +0C | Load | 004AD922 |
| VB6.VBGlobal / FCFB3D22… | +14 | get_App | 004B5090, 004B5187, 004B527E |
| VB6._App / 33AD4F79… | +B8 | get_Major | 004B50F0 |
| VB6._App / 33AD4F79… | +C0 | get_Minor | 004B51E7 |
| VB6._App / 33AD4F79… | +C8 | get_Revision | 004B52DE |
| VB6._Label / 33AD4ED9… | +50 | get_Caption | 004BBC7D, 004D2D4D, 004D2E76, 004D2FED |
| VB6._Label / 33AD4ED9… | +6C | put_Left | 004B6ADC, 004B6BE6 |
| VB6._Label / 33AD4ED9… | +7C | put_Width | 004BBD32, 004BBE47 |
| VB6._Label / 33AD4ED9… | +8C | put_Enabled | 004BBDB7, 004BBECC |
| VB6._Label / 33AD4ED9… | +EC | put_DragMode | 004B6C68 |
| ADODB.Recordset15 / 0000050E… | +90 | MoveNext | 004D28C5 |
| ADODB.Recordset15 / 0000050E… | +A0 | Open | 004D22E4 |
| ADODB.Recordset15 / 0000050E… | +80 | Close | 004D2927 |
| ADODB.Connection15 / 00000515… | +40 | Execute | 004D284F |
| ADODB.Command15 / 00000508… | +4C | get_Parameters | 004D2A21 |
| ADODB.Parameters / 0000050D… | +30 | get_Item | 004D2AC4 |
| ADODB.Parameter / 0000050C… | +2C | put_Value | 004D2B62 |
| ADODB.Command15 / 00000508… | +44 | Execute | 004D2C0B |

O GUID de VBGlobal e o método `get_App` (+14) são documentados na referência de análise VB6 [w32 Changeup](https://www.scribd.com/document/560723821/w32-changeup-12-en), que também lista `_App.get_Major` (+B8), `get_Minor` (+C0) e `get_Revision` (+C8). O código de Form_Load lê esses três valores; não se trata de uma chamada ADO.


Na retomada, Recordset15 +3C (004AFDE3, cboProgramacao_CloseUp) foi correlacionado a put_Bookmark; o valor vem do DISPID 9 do membro +3A0, ainda sem nome confirmado. O inventário anterior de 373 chamadas permanece no seu escopo original.
