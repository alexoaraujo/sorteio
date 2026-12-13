# SORTEIO — reconstrução incremental por VA

Export de referência: [frmSorteioRandomico.frm](https://github.com/alexoaraujo/sorteio/blob/decompiler/decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm) (blob 325dc3fa76db877deacc3b7f3f4dc51d362e2840). 49 entradas. O bloco abaixo é um índice analítico de chamadas e efeitos, não a tradução integral, não uma sequência executável e não prova de CFG. Chamadas em ramos distintos aparecem na ordem do endereço. Slots COM sem receptor resolvido são candidatos apenas. Os endereços estão nos mapas PE verificados da etapa anterior. Nenhum código de produção executado.

## 004AFC20 — cboProgramacao_CloseUp

Export: `cboProgramacao_UnknownEvent_C`, linha 4924; próxima entrada conhecida 4B00D0; 322 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004AFE58 / 004AFE66. Identificação pelo contexto, não pelo nome do export.

```text
004AFE7C  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004AFC85  call [004010F8h] ; __vbaOnError
004AFDA7  call [004011D4h] ; __vbaLateIdCallLd
004AFEDA  call [004012DCh] ; rtcErrObj
004AFF29  call [004012DCh] ; rtcErrObj
004B0037  call [0040107Ch] ; __vbaResume
004B0048  call [0040107Ch] ; __vbaResume
004B004E  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004AFC72  n=1
+00000050  004AFCC3  n=1
+00000034  004AFD1A  n=1
+000003A0  004AFD91  n=1
+0000003C  004AFDE3  n=1
+0000001C  004AFF56  n=1
+00000044  004AFFBD  n=1
+00000008  004B00B3  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004AFE58  mov edx, 00420418h
004AFE66  mov edx, 0041857Ch
```

## 004B00D0 — cboProgramacao_KeyPress

Export: `cboProgramacao_UnknownEvent_10`, linha 5249; próxima entrada conhecida 4B0420; 230 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B01AB / 004B01B9. Identificação pelo contexto, não pelo nome do export.

```text
004B01CF  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B0135  call [004010F8h] ; __vbaOnError
004B0190  call [0040137Ch] ; __vbaLateIdSt
004B022D  call [004012DCh] ; rtcErrObj
004B027C  call [004012DCh] ; rtcErrObj
004B038A  call [0040107Ch] ; __vbaResume
004B039B  call [0040107Ch] ; __vbaResume
004B03A1  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B0122  n=1
+000003A0  004B017E  n=1
+0000001C  004B02A9  n=1
+00000044  004B0310  n=1
+00000008  004B03FA  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B01AB  mov edx, 0042044Ch
004B01B9  mov edx, 0041857Ch
```

## 004B0420 — cmdCancelar_Click

Export: `cmdCancelar_UnknownEvent_9`, linha 7997; próxima entrada conhecida 4B0730; 214 labels no intervalo.

Chamar Me+724 com Variant Missing (VT_ERROR 80020004). Nome do slot ainda não comprovado por vtable.

Contexto de erro: 004B04C8 / 004B04D6. Identificação pelo contexto, não pelo nome do export.

```text
004B04EC  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B0485  call [004010F8h] ; __vbaOnError
004B054A  call [004012DCh] ; rtcErrObj
004B0599  call [004012DCh] ; rtcErrObj
004B06A7  call [0040107Ch] ; __vbaResume
004B06B8  call [0040107Ch] ; __vbaResume
004B06BE  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B0472  n=1
+00000724  004B04AD  n=1
+0000001C  004B05C6  n=1
+00000044  004B062D  n=1
+00000008  004B0717  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B04C8  mov edx, 00418840h
004B04D6  mov edx, 0041857Ch
```

## 004B0730 — CancelarRodada

Export: `Proc_15_18_4B0730`, linha 13892; próxima entrada conhecida 4B12A0; 714 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B1038 / 004B1046. Identificação pelo contexto, não pelo nome do export.

```text
004B099C  call 004ADD10h
004B0D68  call 004A3230h
004B0D9A  call 004AA570h
004B105C  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B077E  call [004010F8h] ; __vbaOnError
004B078F  call [004010D4h] ; rtcIsMissing
004B07D6  call [0040102Ch] ; __vbaVarVargNofree
004B07DD  call [0040113Ch] ; __vbaBoolVarNull
004B086C  call [004010F4h] ; rtcMsgBox
004B09EC  call [0040126Ch] ; __vbaVarCat
004B09FE  call [0040126Ch] ; __vbaVarCat
004B0A10  call [0040126Ch] ; __vbaVarCat
004B0A22  call [0040126Ch] ; __vbaVarCat
004B0A2D  call [00401268h] ; __vbaStrVarVal
004B0D32  call [004012C0h] ; rtcImmediateIf
004B0D3D  call [004011A8h] ; __vbaI2I4
004B0D4E  call [00401278h] ; __vbaDateVar
004B0E39  call [0040137Ch] ; __vbaLateIdSt
004B0EB2  call [0040137Ch] ; __vbaLateIdSt
004B0F2B  call [0040137Ch] ; __vbaLateIdSt
004B0FA4  call [0040137Ch] ; __vbaLateIdSt
004B101D  call [0040137Ch] ; __vbaLateIdSt
004B10BA  call [004012DCh] ; rtcErrObj
004B1109  call [004012DCh] ; rtcErrObj
004B1217  call [0040107Ch] ; __vbaResume
004B1228  call [0040107Ch] ; __vbaResume
004B122E  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004B0DB9  mov [edx+00000036h], 0000h
004B0DC9  mov [eax+00000038h], 0000h
; slots observados, primeira VA e contagem (não resolve receptor)
+0000030C  004B08BE  n=1
+0000005C  004B08E6  n=1
+00000390  004B0940  n=5
+00000054  004B0A43  n=1
+0000006C  004B0AF0  n=1
+0000008C  004B0B75  n=1
+0000007C  004B0C00  n=1
+000001C8  004B0C80  n=1
+000007C8  004B0D86  n=1
+000003C0  004B0E27  n=1
+000003B8  004B0EA0  n=1
+000003B4  004B0F19  n=1
+000003B0  004B0F92  n=1
+000003C8  004B100B  n=1
+0000001C  004B1136  n=1
+00000044  004B119D  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B0811  mov var_98, 0041F3D0h
004B0834  mov var_88, 004204C8h
004B0957  mov var_98, 00420520h
004B09A1  mov var_A8, 0042053Ch
004B09C9  mov var_C8, 00420568h
004B1038  mov edx, 00420480h
004B1046  mov edx, 0041857Ch
```

## 004B12A0 — cmdConfRodada_Click

Export: `cmdConfRodada_UnknownEvent_9`, linha 10892; próxima entrada conhecida 4B1690; 259 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B1425 / 004B1433. Identificação pelo contexto, não pelo nome do export.

```text
004B1449  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B1305  call [004010F8h] ; __vbaOnError
004B14A7  call [004012DCh] ; rtcErrObj
004B14F6  call [004012DCh] ; rtcErrObj
004B1604  call [0040107Ch] ; __vbaResume
004B1615  call [0040107Ch] ; __vbaResume
004B161B  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B12F2  n=1
+000002B0  004B13D2  n=1
+0000001C  004B1523  n=1
+00000044  004B158A  n=1
+00000008  004B1674  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B1425  mov edx, 004205A8h
004B1433  mov edx, 0041857Ch
```

## 004B1690 — cmdDt_Click

Export: `cmdDt_UnknownEvent_9`, linha 8850; próxima entrada conhecida 4B2140; 716 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B1ED4 / 004B1EE2. Identificação pelo contexto, não pelo nome do export.

```text
004B1EF8  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B16F5  call [004010F8h] ; __vbaOnError
004B1753  call [0040137Ch] ; __vbaLateIdSt
004B17B1  call [004011D4h] ; __vbaLateIdCallLd
004B17D3  call [00401238h] ; __vbaDateStr
004B185F  call [004011D4h] ; __vbaLateIdCallLd
004B187B  call [00401238h] ; __vbaDateStr
004B193D  call [00401094h] ; rtcVarFromFormatVar
004B1952  call [0040126Ch] ; __vbaVarCat
004B195D  call [00401268h] ; __vbaStrVarVal
004B1EB9  call [0040137Ch] ; __vbaLateIdSt
004B1F56  call [004012DCh] ; rtcErrObj
004B1FA5  call [004012DCh] ; rtcErrObj
004B20B3  call [0040107Ch] ; __vbaResume
004B20C4  call [0040107Ch] ; __vbaResume
004B20CA  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B16E2  n=1
+00000408  004B1741  n=2
+000003A0  004B179B  n=2
+000007C0  004B18B9  n=1
+0000031C  004B18CF  n=2
+00000054  004B1973  n=1
+000001C8  004B1A13  n=1
+0000004C  004B1A83  n=2
+00000030  004B1B14  n=2
+0000002C  004B1BB2  n=2
+00000044  004B1E01  n=2
+0000001C  004B1FD2  n=1
+00000008  004B2124  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B18E6  mov var_98, 004205F0h
004B18FA  mov var_88, 00420600h
004B1AD0  mov var_78, 0041D8B8h
004B1C73  mov var_78, 0041D9A8h
004B1ED4  mov edx, 004205D4h
004B1EE2  mov edx, 0041857Ch
```

## 004B2140 — cmdPause_Click

Export: `cmdPause_UnknownEvent_9`, linha 8521; próxima entrada conhecida 4B2610; 326 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B23A0 / 004B23AE. Identificação pelo contexto, não pelo nome do export.

```text
004B23C4  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B21A5  call [004010F8h] ; __vbaOnError
004B2213  call [0040137Ch] ; __vbaLateIdSt
004B227A  call [0040137Ch] ; __vbaLateIdSt
004B2422  call [004012DCh] ; rtcErrObj
004B2471  call [004012DCh] ; rtcErrObj
004B257F  call [0040107Ch] ; __vbaResume
004B2590  call [0040107Ch] ; __vbaResume
004B2596  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B2192  n=1
+000003B0  004B2201  n=1
+000003B4  004B2268  n=1
+0000031C  004B2299  n=2
+00000054  004B22C4  n=1
+000001C8  004B2344  n=1
+0000001C  004B249E  n=1
+00000044  004B2505  n=1
+00000008  004B25EF  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B22B0  push 0042064Ch
004B23A0  mov edx, 00420628h
004B23AE  mov edx, 0041857Ch
```

## 004B2610 — cmdPlay_Click

Export: `cmdPlay_UnknownEvent_9`, linha 9569; próxima entrada conhecida 4B3B00; 1320 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B3851 / 004B385F. Identificação pelo contexto, não pelo nome do export.

```text
004B3875  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B2675  call [004010F8h] ; __vbaOnError
004B270B  call [0040137Ch] ; __vbaLateIdSt
004B2784  call [0040137Ch] ; __vbaLateIdSt
004B27FD  call [0040137Ch] ; __vbaLateIdSt
004B2893  call [00401094h] ; rtcVarFromFormatVar
004B28A8  call [0040126Ch] ; __vbaVarCat
004B28B3  call [00401268h] ; __vbaStrVarVal
004B2A16  call [00401270h] ; rtcBeep
004B2A9D  call [004010F4h] ; rtcMsgBox
004B2F0E  call [004012F0h] ; __vbaVarCmpEq
004B2F27  call [004012F0h] ; __vbaVarCmpEq
004B2F35  call [004011B4h] ; __vbaVarOr
004B2F51  call [004012F0h] ; __vbaVarCmpEq
004B2F5F  call [004011B4h] ; __vbaVarOr
004B2F66  call [0040113Ch] ; __vbaBoolVarNull
004B316F  call [00401084h] ; __vbaStrCat
004B31F5  call [0040126Ch] ; __vbaVarCat
004B320A  call [0040126Ch] ; __vbaVarCat
004B321F  call [0040126Ch] ; __vbaVarCat
004B3234  call [0040126Ch] ; __vbaVarCat
004B3249  call [0040126Ch] ; __vbaVarCat
004B3250  call [004010F4h] ; rtcMsgBox
004B3496  call [00401084h] ; __vbaStrCat
004B34AD  call [00401084h] ; __vbaStrCat
004B34F7  call [0040126Ch] ; __vbaVarCat
004B350C  call [0040126Ch] ; __vbaVarCat
004B3513  call [004010F4h] ; rtcMsgBox
004B3652  call [0040137Ch] ; __vbaLateIdSt
004B36CB  call [0040137Ch] ; __vbaLateIdSt
004B3744  call [0040137Ch] ; __vbaLateIdSt
004B37BD  call [0040137Ch] ; __vbaLateIdSt
004B3836  call [0040137Ch] ; __vbaLateIdSt
004B38D3  call [004012DCh] ; rtcErrObj
004B3925  call [004012DCh] ; rtcErrObj
004B3A39  call [0040107Ch] ; __vbaResume
004B3A4A  call [0040107Ch] ; __vbaResume
; escritas candidatas de campos (receptor a confirmar, até 12)
004B269B  mov [ecx+0000006Ch], 0000h
004B35E2  mov [edx+0000006Ch], 0000h
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B2662  n=1
+000003B4  004B26F9  n=2
+000003B0  004B2772  n=2
+000003C0  004B27EB  n=2
+0000031C  004B281C  n=1
+00000054  004B28C9  n=6
+00000034  004B2955  n=6
+00000050  004B29AC  n=1
+00000028  004B2B80  n=5
+0000075C  004B35C3  n=1
+000003C8  004B37AB  n=1
+00000408  004B3824  n=1
+0000001C  004B3952  n=1
+00000044  004B39BC  n=1
+00000008  004B3AE6  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B2833  mov var_10C, 004205F0h
004B2847  mov var_FC, 00420600h
004B2A42  mov var_FC, 0041F3D0h
004B2A65  mov var_EC, 0042067Ch
004B2B2A  mov var_EC, 0041D0FCh
004B2C8F  mov var_10C, 0041D0FCh
004B2DF4  mov var_12C, 0041D0FCh
004B3023  mov var_EC, 0041CA04h
004B313F  mov var_13C, 0041F3D0h
004B3165  push 004206C0h
004B317F  mov var_FC, 0042070Ch
004B31BB  mov var_12C, 00420740h
004B334A  mov var_EC, 0041CA04h
004B3466  mov var_10C, 0041F3D0h
004B348C  push 0042078Ch
004B34BD  mov var_FC, 004207E4h
004B3851  mov edx, 0042065Ch
004B385F  mov edx, 0041857Ch
```

## 004B3B00 — cmdProgramacao_Click

Export: `cmdProgramacao_UnknownEvent_9`, linha 978; próxima entrada conhecida 4B46B0; 791 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B4446 / 004B4454. Identificação pelo contexto, não pelo nome do export.

```text
004B3B93  call 004A7190h
004B446A  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B3B65  call [004010F8h] ; __vbaOnError
004B3C16  call [0040124Ch] ; __vbaLateIdStAd
004B3C7F  call [0040137Ch] ; __vbaLateIdSt
004B3CBB  call [004011D4h] ; __vbaLateIdCallLd
004B3CDD  call [0040111Ch] ; rtcTrimVar
004B3CF9  call [004012E4h] ; __vbaVarTstNe
004B3D5E  call [004011D4h] ; __vbaLateIdCallLd
004B3D7A  call [00401238h] ; __vbaDateStr
004B3E5A  call [00401094h] ; rtcVarFromFormatVar
004B3E6F  call [0040126Ch] ; __vbaVarCat
004B3E7A  call [00401268h] ; __vbaStrVarVal
004B438A  call [00401270h] ; rtcBeep
004B43D7  call [00401084h] ; __vbaStrCat
004B43EE  call [00401084h] ; __vbaStrCat
004B4410  call [004010F4h] ; rtcMsgBox
004B44C8  call [004012DCh] ; rtcErrObj
004B4517  call [004012DCh] ; rtcErrObj
004B4625  call [0040107Ch] ; __vbaResume
004B4636  call [0040107Ch] ; __vbaResume
004B463C  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004B3DB3  mov [eax+00000044h], ecx
004B3DBC  mov [eax+00000048h], edx
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B3B52  n=1
+000003A0  004B3C04  n=4
+000007C0  004B3DD6  n=1
+0000031C  004B3DEC  n=2
+00000054  004B3E90  n=1
+000001C8  004B3F30  n=1
+0000004C  004B3FA0  n=2
+00000030  004B4031  n=2
+0000002C  004B40CF  n=2
+00000044  004B431E  n=2
+0000001C  004B4544  n=1
+00000008  004B4696  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B3E03  mov var_98, 004205F0h
004B3E17  mov var_88, 00420600h
004B3FED  mov var_78, 0041D8B8h
004B4190  mov var_78, 0041D9A8h
004B43B3  mov var_78, 0041F3D0h
004B43CD  push 00420848h
004B43E9  push 0042089Ch
004B4446  mov edx, 004207F0h
004B4454  mov edx, 0041857Ch
```

## 004B46B0 — cmdProgramaDia_Click

Export: `cmdProgramaDia_UnknownEvent_9`, linha 1772; próxima entrada conhecida 4B4AA0; 259 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B4835 / 004B4843. Identificação pelo contexto, não pelo nome do export.

```text
004B4859  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B4715  call [004010F8h] ; __vbaOnError
004B48B7  call [004012DCh] ; rtcErrObj
004B4906  call [004012DCh] ; rtcErrObj
004B4A14  call [0040107Ch] ; __vbaResume
004B4A25  call [0040107Ch] ; __vbaResume
004B4A2B  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B4702  n=1
+000002B0  004B47E2  n=1
+0000001C  004B4933  n=1
+00000044  004B499A  n=1
+00000008  004B4A84  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B4835  mov edx, 004208D4h
004B4843  mov edx, 0041857Ch
```

## 004B4AA0 — cmdVerVenda_Click

Export: `cmdVerVenda_UnknownEvent_9`, linha 8214; próxima entrada conhecida 4B4F50; 304 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B4CDC / 004B4CEA. Identificação pelo contexto, não pelo nome do export.

```text
004B4B1E  call 004A7BA0h
004B4D00  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B4B05  call [004010F8h] ; __vbaOnError
004B4B4F  call [00401270h] ; rtcBeep
004B4B5C  call [00401270h] ; rtcBeep
004B4BDA  call [004010F4h] ; rtcMsgBox
004B4C0C  call [00401270h] ; rtcBeep
004B4C19  call [00401270h] ; rtcBeep
004B4C97  call [004010F4h] ; rtcMsgBox
004B4D5E  call [004012DCh] ; rtcErrObj
004B4DAD  call [004012DCh] ; rtcErrObj
004B4EBB  call [0040107Ch] ; __vbaResume
004B4ECC  call [0040107Ch] ; __vbaResume
004B4ED2  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B4AF2  n=1
+0000076C  004B4CCA  n=1
+0000001C  004B4DDA  n=1
+00000044  004B4E41  n=1
+00000008  004B4F2B  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B4B85  mov var_8C, 0042095Ch
004B4BA8  mov var_7C, 0042092Ch
004B4C42  mov var_8C, 0042095Ch
004B4C65  mov var_7C, 00420984h
004B4CDC  mov edx, 00420904h
004B4CEA  mov edx, 0041857Ch
```

## 004B4F50 — Form_Load

Export: `Form_Load`, linha 5482; próxima entrada conhecida 4B6F90; 2022 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B6CC4 / 004B6CD2. Identificação pelo contexto, não pelo nome do export.

```text
004B4FE0  call 00481A90h
004B6CE8  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B4FB5  call [004010F8h] ; __vbaOnError
004B4FCB  call [0040135Ch] ; __vbaCastObj
004B532E  call [00401084h] ; __vbaStrCat
004B5348  call [0040100Ch] ; __vbaStrI2
004B535A  call [00401084h] ; __vbaStrCat
004B5371  call [00401084h] ; __vbaStrCat
004B538B  call [0040100Ch] ; __vbaStrI2
004B539D  call [00401084h] ; __vbaStrCat
004B53B4  call [00401084h] ; __vbaStrCat
004B53CE  call [0040100Ch] ; __vbaStrI2
004B53E0  call [00401084h] ; __vbaStrCat
004B53F7  call [00401084h] ; __vbaStrCat
004B5520  call [004011ECh] ; __vbaNew
004B58F1  call [004011ECh] ; __vbaNew
004B6482  call [004011ECh] ; __vbaNew
004B6D46  call [004012DCh] ; rtcErrObj
004B6D9E  call [004012DCh] ; rtcErrObj
004B6EB8  call [0040107Ch] ; __vbaResume
004B6EC9  call [0040107Ch] ; __vbaResume
004B6ECF  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004B54C8  mov [eax+00000036h], 0000h
004B54D8  mov [ecx+00000038h], 0000h
004B54E8  mov [edx+0000006Ch], 0000h
004B54F8  mov [eax+00000074h], 0000h
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B4FA2  n=1
+00000050  004B5002  n=4
+00000014  004B5090  n=3
+000000B8  004B50F0  n=1
+000000C0  004B51E7  n=1
+000000C8  004B52DE  n=1
+00000054  004B5412  n=3
+00000764  004B550E  n=1
+00000028  004B55F5  n=12
+00000030  004B56AA  n=3
+0000004C  004B5705  n=9
+00000048  004B57B0  n=9
+00000040  004B588E  n=2
+00000750  004B6988  n=1
+0000074C  004B69DA  n=1
+00000390  004B6A2C  n=2
+0000006C  004B6ADC  n=2
+00000304  004B6B36  n=3
+000000EC  004B6C68  n=1
+0000001C  004B6DCB  n=1
+00000044  004B6E38  n=1
+00000008  004B6F76  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B5329  push 0041A7E0h
004B536C  push 004193D0h
004B53AF  push 004193D0h
004B5696  push 00420A24h
004B579C  push 0041D8B8h
004B5A67  push 0041F25Ch
004B5B6D  push 0041C4F8h
004B5CF8  push 0041E058h
004B5E83  push 0041F278h
004B600E  push 0041F288h
004B619F  push 0041E220h
004B632D  push 0041E22Ch
004B65F7  push 00420A98h
004B66FD  push 0041D9A8h
004B6888  push 0041D8B8h
004B6A43  push 00420B10h
004B6B4D  push 00420B54h
004B6CC4  mov edx, 00418908h
004B6CD2  mov edx, 0041857Ch
```

## 004B6F90 — Form_Unload

Export: `Form_Unload`, linha 7507; próxima entrada conhecida 4B7730; 487 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B74B9 / 004B74C7. Identificação pelo contexto, não pelo nome do export.

```text
004B74DD  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B6FF5  call [004010F8h] ; __vbaOnError
004B7018  call [00401270h] ; rtcBeep
004B702B  call [00401254h] ; rtcVarBstrFromAnsi
004B70C1  call [0040126Ch] ; __vbaVarCat
004B70D3  call [0040126Ch] ; __vbaVarCat
004B70DA  call [004010F4h] ; rtcMsgBox
004B753B  call [004012DCh] ; rtcErrObj
004B758A  call [004012DCh] ; rtcErrObj
004B7698  call [0040107Ch] ; __vbaResume
004B76A9  call [0040107Ch] ; __vbaResume
004B76AF  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B6FE2  n=1
+00000724  004B7158  n=1
+00000010  004B71FD  n=2
+000002FC  004B7337  n=1
+0000005C  004B735F  n=3
+00000308  004B73B9  n=1
+0000030C  004B743B  n=1
+0000001C  004B75B7  n=1
+00000044  004B761E  n=1
+00000008  004B7713  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B7053  mov var_B8, 004209C8h
004B7076  mov var_98, 00420B90h
004B708A  mov var_A8, 00420BCCh
004B74B9  mov edx, 0041D648h
004B74C7  mov edx, 0041857Ch
```

## 004B7730 — tmrRelogio_Timer

Export: `tmrRelogio_Timer`, linha 3083; próxima entrada conhecida 4B7C50; 340 labels no intervalo.

Desabilitar timer +314/+5C; somar 1 segundo à data global 004DC284; formatar HH:MM:SS; escrever objeto +318/+A4; reabilitar timer. Ver basEventosSorteioRecuperados.bas.

Contexto de erro: 004B79DA / 004B79E8. Identificação pelo contexto, não pelo nome do export.

```text
004B79FE  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B7795  call [004010F8h] ; __vbaOnError
004B7846  call [004010A0h] ; rtcDateAdd
004B7850  call [00401278h] ; __vbaDateVar
004B78C9  call [00401374h] ; rtcBstrFromFormatVar
004B7A5C  call [004012DCh] ; rtcErrObj
004B7AAB  call [004012DCh] ; rtcErrObj
004B7BB9  call [0040107Ch] ; __vbaResume
004B7BCA  call [0040107Ch] ; __vbaResume
004B7BD0  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B7782  n=1
+00000314  004B77AB  n=2
+0000005C  004B77D3  n=2
+00000318  004B7875  n=1
+000000A4  004B78EA  n=1
+0000001C  004B7AD8  n=1
+00000044  004B7B3F  n=1
+00000008  004B7C2A  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B783D  push 0041893Ch
004B788C  mov var_88, 0041D358h
004B79DA  mov edx, 00420820h
004B79E8  mov edx, 0041857Ch
```

## 004B7C50 — tmrHora_Timer

Export: `tmrHora_Timer`, linha 2034; próxima entrada conhecida 4B8C80; 1046 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B89E1 / 004B89EF. Identificação pelo contexto, não pelo nome do export.

```text
004B7D61  call 004A1DE0h
004B7EF1  call 00487650h
004B7F6D  call 004ADD10h
004B85DE  call 004A3230h
004B86E8  call 004A1DE0h
004B884A  call 004AE990h
004B894E  call 004A3230h
004B8A05  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B7CB5  call [004010F8h] ; __vbaOnError
004B7E1C  call [00401390h] ; rtcGetSecondOfMinute
004B7E55  call [00401390h] ; rtcGetSecondOfMinute
004B7E7E  call [004012F0h] ; __vbaVarCmpEq
004B7E97  call [004012F0h] ; __vbaVarCmpEq
004B7EA5  call [004011B4h] ; __vbaVarOr
004B7EAC  call [0040113Ch] ; __vbaBoolVarNull
004B7FA8  call [0040126Ch] ; __vbaVarCat
004B7FBA  call [0040126Ch] ; __vbaVarCat
004B7FCF  call [0040126Ch] ; __vbaVarCat
004B7FDA  call [00401268h] ; __vbaStrVarVal
004B80F7  call [00401200h] ; __vbaObjIs
004B8174  call [0040135Ch] ; __vbaCastObj
004B850F  call [00401278h] ; __vbaDateVar
004B85C3  call [004011A8h] ; __vbaI2I4
004B8645  call [004010A4h] ; rtcDateDiff
004B866A  call [00401004h] ; __vbaVarTstGt
004B873A  call [004010A4h] ; rtcDateDiff
004B875F  call [00401004h] ; __vbaVarTstGt
004B87FF  call [004011E0h] ; __vbaRedim
004B883D  call [00401168h] ; __vbaVarZero
004B8863  call [00401154h] ; __vbaErase
004B887C  call [00401084h] ; __vbaStrCat
004B8933  call [004011A8h] ; __vbaI2I4
004B8A63  call [004012DCh] ; rtcErrObj
004B8AB5  call [004012DCh] ; rtcErrObj
004B8BC9  call [0040107Ch] ; __vbaResume
004B8BDA  call [0040107Ch] ; __vbaResume
004B8BE0  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B7CA2  n=1
+000002FC  004B7CCB  n=2
+0000005C  004B7CF3  n=2
+00000740  004B7D99  n=1
+00000390  004B7F11  n=2
+00000054  004B7FF0  n=2
+000001C8  004B8097  n=1
+0000013C  004B8124  n=1
+00000034  004B81A5  n=3
+00000050  004B81F3  n=2
+00000098  004B825F  n=2
+00000028  004B846D  n=1
+000007C8  004B85F3  n=1
+00000730  004B869F  n=1
+00000040  004B889D  n=1
+0000001C  004B8AE2  n=1
+00000044  004B8B4C  n=1
+00000008  004B8C65  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B7F28  mov var_B4, 00420520h
004B7F72  mov var_C4, 004204A4h
004B8417  mov var_A4, 0041CA04h
004B863C  push 0041D2BCh
004B8731  push 0041D2BCh
004B8873  push 00420BF8h
004B89E1  mov edx, 00420A00h
004B89EF  mov edx, 0041857Ch
```

## 004B8C80 — tmrIniSorteio_Timer

Export: `tmrIniSorteio_Timer`, linha 3805; próxima entrada conhecida 4B9E10; 1116 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004B9B77 / 004B9B85. Identificação pelo contexto, não pelo nome do export.

```text
004B8E5D  call 004ADD10h
004B8EA4  call 004ADD10h
004B9040  call 004A8C20h
004B9558  call 004A3230h
004B9771  call 004A3230h
004B98A6  call 004ADD10h
004B99B2  call 004ADD10h
004B9AE4  call 004AB930h
004B9B9B  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B8CE5  call [004010F8h] ; __vbaOnError
004B8DD0  call [004010A4h] ; rtcDateDiff
004B8DDA  call [004012E8h] ; __vbaI4Var
004B8E00  call [004011A8h] ; __vbaI2I4
004B8E1E  call [004011A8h] ; __vbaI2I4
004B8EB8  call [0040126Ch] ; __vbaVarCat
004B8ECA  call [0040126Ch] ; __vbaVarCat
004B8F64  call [004010A4h] ; rtcDateDiff
004B8F89  call [00401138h] ; __vbaVarTstLt
004B901A  call [004010A0h] ; rtcDateAdd
004B9024  call [00401278h] ; __vbaDateVar
004B91C6  call [00401138h] ; __vbaVarTstLt
004B92D8  call [00401094h] ; rtcVarFromFormatVar
004B9301  call [0040126Ch] ; __vbaVarCat
004B9316  call [0040126Ch] ; __vbaVarCat
004B9321  call [00401268h] ; __vbaStrVarVal
004B949B  call [00401024h] ; __vbaStrI4
004B94AD  call [00401084h] ; __vbaStrCat
004B9540  call [004011A8h] ; __vbaI2I4
004B96C2  call [0040137Ch] ; __vbaLateIdSt
004B973B  call [0040137Ch] ; __vbaLateIdSt
004B9756  call [004011A8h] ; __vbaI2I4
004B98BA  call [0040126Ch] ; __vbaVarCat
004B98C5  call [00401268h] ; __vbaStrVarVal
004B9A01  call [0040126Ch] ; __vbaVarCat
004B9A13  call [0040126Ch] ; __vbaVarCat
004B9A28  call [0040126Ch] ; __vbaVarCat
004B9A3D  call [0040126Ch] ; __vbaVarCat
004B9A48  call [00401268h] ; __vbaStrVarVal
004B9BF9  call [004012DCh] ; rtcErrObj
004B9C4E  call [004012DCh] ; rtcErrObj
004B9D62  call [0040107Ch] ; __vbaResume
004B9D73  call [0040107Ch] ; __vbaResume
004B9D79  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004B8FCA  mov [ecx+0000003Ah], 0000h
004B8FE0  mov [eax+0000004Ch], ecx
004B8FE6  mov [eax+00000050h], edx
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B8CD2  n=1
+00000308  004B8CFB  n=4
+0000005C  004B8D23  n=5
+00000054  004B9069  n=4
+00000028  004B9109  n=1
+00000034  004B9166  n=1
+00000714  004B9212  n=1
+00000310  004B9264  n=1
+00000040  004B94CE  n=1
+000007C8  004B956D  n=1
+0000075C  004B959A  n=1
+00000768  004B95BB  n=1
+00000408  004B96B0  n=1
+000003C8  004B9729  n=1
+0000079C  004B9786  n=1
+000007C4  004B979C  n=1
+000007A0  004B97B2  n=1
+0000030C  004B97C8  n=1
+00000390  004B984A  n=2
+0000001C  004B9C7B  n=1
+00000044  004B9CE5  n=1
+00000008  004B9DF3  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004B8DC7  push 0041893Ch
004B8E62  mov var_B8, 00420C7Ch
004B8F5B  push 0041893Ch
004B9011  push 0041893Ch
004B90B3  mov var_A8, 0041E058h
004B927B  mov var_C8, 00420C84h
004B928F  mov var_B8, 00419624h
004B92DE  mov var_D8, 00420CBCh
004B948F  push 00420CE8h
004B9861  mov var_B8, 00420520h
004B996D  mov var_B8, 00420520h
004B99B7  mov var_C8, 00420D64h
004B99DE  mov var_E8, 00420D70h
004B9B77  mov edx, 00420C50h
004B9B85  mov edx, 0041857Ch
```

## 004B9E10 — tmrSorteio_Timer

Export: `tmrSorteio_Timer`, linha 3426; próxima entrada conhecida 4BA3C0; 376 labels no intervalo.

Se contador +9C >= 90: desabilitar timer +30C, zerar +36, sair se +6C não zero; caso contrário chamar slot +75C e habilitar +308. Se contador <90: texto de espera, Refresh e slot +7A8; ambos os ramos que prosseguem copiam relógio a +54. Ver helper ClassificarTick.

Contexto de erro: 004BA150 / 004BA15E. Identificação pelo contexto, não pelo nome do export.

```text
004BA174  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004B9E75  call [004010F8h] ; __vbaOnError
004BA1D2  call [004012DCh] ; rtcErrObj
004BA221  call [004012DCh] ; rtcErrObj
004BA32F  call [0040107Ch] ; __vbaResume
004BA340  call [0040107Ch] ; __vbaResume
004BA346  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004B9F37  mov [edx+00000036h], 0000h
004BA139  mov [ecx+00000054h], edx
004BA141  mov [ecx+00000058h], eax
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004B9E62  n=1
+0000030C  004B9EBB  n=1
+0000005C  004B9EE3  n=2
+0000075C  004B9F7B  n=1
+00000308  004B9F91  n=1
+00000304  004BA018  n=2
+00000054  004BA043  n=1
+000001C8  004BA0C3  n=1
+000007A8  004BA123  n=1
+0000001C  004BA24E  n=1
+00000044  004BA2B5  n=1
+00000008  004BA3A0  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004BA02F  push 00420DCCh
004BA150  mov edx, 00420DA4h
004BA15E  mov edx, 0041857Ch
```

## 004BA3C0 — IniciaRodada

Export: `Proc_15_19_4BA3C0`, linha 14609; próxima entrada conhecida 4BC830; 2272 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004BC56D / 004BC57B. Identificação pelo contexto, não pelo nome do export.

```text
004BABF2  call 004A11E0h
004BAC0E  call 004AC310h
004BBB07  call 004ADD10h
004BBBD0  call 004872C0h
004BBF3B  call 004AAF50h
004BC36C  call 004A3230h
004BC591  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004BA40E  call [004010F8h] ; __vbaOnError
004BA6A1  call [004012E8h] ; __vbaI4Var
004BA825  call [0040127Ch] ; __vbaI2Var
004BA9AA  call [00401278h] ; __vbaDateVar
004BAA62  call [0040137Ch] ; __vbaLateIdSt
004BAB99  call [00401110h] ; rtcDoEvents
004BADBF  call [004012F0h] ; __vbaVarCmpEq
004BADCD  call [00401204h] ; __vbaVarAnd
004BADD4  call [0040113Ch] ; __vbaBoolVarNull
004BAF52  call [0040137Ch] ; __vbaLateIdSt
004BAFCB  call [0040137Ch] ; __vbaLateIdSt
004BB044  call [0040137Ch] ; __vbaLateIdSt
004BB0BD  call [0040137Ch] ; __vbaLateIdSt
004BB158  call [00401270h] ; rtcBeep
004BB1E8  call [004010F4h] ; rtcMsgBox
004BB370  call [004012E8h] ; __vbaI4Var
004BB4F4  call [00401278h] ; __vbaDateVar
004BB678  call [0040127Ch] ; __vbaI2Var
004BB7FD  call [004012E8h] ; __vbaI4Var
004BBB1B  call [0040126Ch] ; __vbaVarCat
004BBB26  call [00401268h] ; __vbaStrVarVal
004BBCC2  call [0040103Ch] ; __vbaLenBstr
004BBFC0  call [0040137Ch] ; __vbaLateIdSt
004BC056  call [00401094h] ; rtcVarFromFormatVar
004BC0C5  call [00401094h] ; rtcVarFromFormatVar
004BC0DD  call [0040126Ch] ; __vbaVarCat
004BC0F2  call [0040126Ch] ; __vbaVarCat
004BC107  call [0040126Ch] ; __vbaVarCat
004BC112  call [00401268h] ; __vbaStrVarVal
004BC21B  call [0040137Ch] ; __vbaLateIdSt
004BC2AA  call [00401044h] ; __vbaLateIdCall
004BC33F  call [00401110h] ; rtcDoEvents
004BC351  call [004011A8h] ; __vbaI2I4
004BC3DB  call [0040137Ch] ; __vbaLateIdSt
004BC434  call [0040100Ch] ; __vbaStrI2
004BC446  call [00401084h] ; __vbaStrCat
; escritas candidatas de campos (receptor a confirmar, até 12)
004BA53F  mov [edx+00000034h], 0000h
004BA6AA  mov [ecx+0000005Ch], eax
004BA82E  mov [edx+00000064h], ax
004BA9E2  mov [ecx+0000004Ch], edx
004BA9E8  mov [ecx+00000050h], eax
004BAEC2  mov [eax+00000036h], 0000h
004BAED2  mov [ecx+00000038h], 0000h
004BAEE2  mov [edx+0000006Ch], 0000h
004BB379  mov [ecx+00000070h], eax
004BB681  mov [ecx+00000074h], ax
004BB806  mov [ecx+00000078h], eax
004BC24A  mov [ecx+0000009Ch], 0000h
; slots observados, primeira VA e contagem (não resolve receptor)
+00000390  004BA424  n=4
+00000054  004BA44F  n=18
+000001C8  004BA4CF  n=2
+00000028  004BA5FF  n=10
+00000034  004BA65C  n=8
+00000408  004BAA50  n=2
+00000304  004BAA81  n=4
+00000764  004BAB8C  n=1
+000007C0  004BABC7  n=1
+0000030C  004BAE36  n=1
+0000005C  004BAE5E  n=2
+000003C0  004BAF40  n=1
+000003B8  004BAFB9  n=2
+000003B4  004BB032  n=1
+000003B0  004BB0AB  n=1
+00000394  004BBBB2  n=6
+00000050  004BBC7D  n=1
+0000007C  004BBD32  n=2
+0000008C  004BBDB7  n=2
+000007C8  004BBF50  n=1
+000003A0  004BBFAE  n=1
+0000031C  004BBFDF  n=1
+00000760  004BC23A  n=1
+0000076C  004BC3FA  n=1
+00000308  004BC4EF  n=1
+0000001C  004BC674  n=1
+00000044  004BC6E1  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004BA43B  push 00420E24h
004BA5A9  mov var_D0, 0041C874h
004BA72D  mov var_D0, 0041C678h
004BA8B2  mov var_D0, 0041CA04h
004BAA98  push 00420E68h
004BACB5  mov var_D0, 0041D8B8h
004BB0F3  push 00420E9Ch
004BB18A  mov var_E0, 0041F3D0h
004BB1AD  mov var_D0, 00420ED0h
004BB278  mov var_D0, 0041D8B8h
004BB3FC  mov var_D0, 00420F18h
004BB580  mov var_D0, 0041C678h
004BB705  mov var_D0, 00419DD8h
004BB889  mov var_D0, 00419DF4h
004BB9B9  mov var_D0, 00419E0Ch
004BBAC2  mov var_E0, 00420520h
004BBFF6  mov var_F0, 004205F0h
004BC00A  mov var_E0, 00420F38h
004BC05C  mov var_100, 00420D64h
004BC070  mov var_120, 00419624h
```

## 004BC830 — SortearTodasBolas

Export: `Proc_15_20_4BC830`, linha 16884; próxima entrada conhecida 4BCDF0; 337 labels no intervalo.

Inicialização e Fisher–Yates já isolados em basSequenciaSorteioRecuperada.bas.

Contexto de erro: 004BCB80 / 004BCB8E. Identificação pelo contexto, não pelo nome do export.

```text
004BCBA4  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004BC87E  call [004010F8h] ; __vbaOnError
004BC8FE  call [0040100Ch] ; __vbaStrI2
004BC957  call [004010E8h] ; rtcRandomize
004BC9C6  call [004010D8h] ; rtcRandomNext
004BC9FE  call [0040112Ch] ; __vbaFPFix
004BCA14  call [0040131Ch] ; __vbaFpI2
004BCA6C  call [00401244h] ; __vbaI2Str
004BCB34  call [0040100Ch] ; __vbaStrI2
004BCC02  call [004012DCh] ; rtcErrObj
004BCC51  call [004012DCh] ; rtcErrObj
004BCD5F  call [0040107Ch] ; __vbaResume
004BCD70  call [0040107Ch] ; __vbaResume
004BCD76  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004BCC7E  n=1
+00000044  004BCCE5  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004BCB80  mov edx, 00420FECh
004BCB8E  mov edx, 0041857Ch
```

## 004BCDF0 — LimpaTela

Export: `Proc_15_21_4BCDF0`, linha 17224; próxima entrada conhecida 4BE0F0; 1236 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004BDE83 / 004BDE91. Identificação pelo contexto, não pelo nome do export.

```text
004BDEA7  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004BCE3E  call [004010F8h] ; __vbaOnError
004BCEF7  call [0040135Ch] ; __vbaCastObj
004BDD2F  call [00401044h] ; __vbaLateIdCall
004BDDA9  call [0040137Ch] ; __vbaLateIdSt
004BDDF3  call [0040137Ch] ; __vbaLateIdSt
004BDE3D  call [0040137Ch] ; __vbaLateIdSt
004BDE58  call [00401044h] ; __vbaLateIdCall
004BDF05  call [004012DCh] ; rtcErrObj
004BDF54  call [004012DCh] ; rtcErrObj
004BE062  call [0040107Ch] ; __vbaResume
004BE073  call [0040107Ch] ; __vbaResume
004BE079  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000324  004BCE54  n=1
+00000054  004BCE7F  n=19
+00000328  004BCED9  n=1
+0000005C  004BCF18  n=1
+00000330  004BCF7C  n=4
+00000040  004BCFA8  n=4
+00000334  004BD334  n=1
+00000394  004BD3B9  n=1
+00000390  004BD43E  n=4
+0000006C  004BD4EB  n=2
+0000007C  004BD570  n=1
+0000008C  004BD5F5  n=1
+00000304  004BD655  n=3
+000000EC  004BD784  n=1
+00000340  004BD7E4  n=1
+00000348  004BD869  n=1
+00000350  004BD8EE  n=1
+00000368  004BD973  n=1
+00000360  004BD9F8  n=1
+00000358  004BDA7D  n=1
+00000384  004BDB02  n=1
+0000037C  004BDB87  n=1
+00000380  004BDC0C  n=1
+0000036C  004BDC91  n=1
+0000039C  004BDD1D  n=1
+000003D0  004BDD51  n=1
+0000001C  004BDF81  n=1
+00000044  004BDFE8  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004BDE83  mov edx, 00421014h
004BDE91  mov edx, 0041857Ch
```

## 004BE0F0 — ProcessaPreReserva

Export: `Proc_15_22_4BE0F0`, linha 18463; próxima entrada conhecida 4BF5E0; 1286 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004BF352 / 004BF360. Identificação pelo contexto, não pelo nome do export.

```text
004BE3BF  call 004AE990h
004BE95A  call 004A5D70h
004BF158  call 004A5D70h
004BF376  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004BE13E  call [004010F8h] ; __vbaOnError
004BE150  call [004011ECh] ; __vbaNew
004BE374  call [004011E0h] ; __vbaRedim
004BE3B2  call [00401168h] ; __vbaVarZero
004BE3D8  call [00401154h] ; __vbaErase
004BE3E7  call [00401084h] ; __vbaStrCat
004BE3FE  call [00401084h] ; __vbaStrCat
004BE91D  call [0040127Ch] ; __vbaI2Var
004BE92E  call [004012E8h] ; __vbaI4Var
004BEBF7  call [0040126Ch] ; __vbaVarCat
004BEC02  call [00401268h] ; __vbaStrVarVal
004BF11B  call [0040127Ch] ; __vbaI2Var
004BF12C  call [004012E8h] ; __vbaI4Var
004BF335  call [0040135Ch] ; __vbaCastObj
004BF3D4  call [004012DCh] ; rtcErrObj
004BF423  call [004012DCh] ; rtcErrObj
004BF531  call [0040107Ch] ; __vbaResume
004BF542  call [0040107Ch] ; __vbaResume
004BF548  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004BE205  n=4
+000000F0  004BE25E  n=1
+0000004C  004BE2BD  n=1
+0000005C  004BE316  n=1
+00000070  004BE41F  n=3
+000000A0  004BE519  n=2
+00000050  004BE60E  n=2
+00000054  004BE678  n=4
+00000028  004BE718  n=4
+00000034  004BE775  n=4
+00000090  004BE9A7  n=2
+00000080  004BEA09  n=2
+00000074  004BEB93  n=1
+00000040  004BF26A  n=1
+0000001C  004BF450  n=1
+00000044  004BF4B7  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004BE3DE  push 00421078h
004BE3F9  push 00421100h
004BE6C2  mov var_8C, 0041C4F8h
004BE813  mov var_9C, 00421124h
004BEB24  push 00421178h
004BEBD4  mov var_8C, 004211BCh
004BEEC0  mov var_8C, 0041C4F8h
004BF011  mov var_9C, 00421124h
004BF256  push 00421208h
004BF352  mov edx, 0042104Ch
004BF360  mov edx, 0041857Ch
```

## 004BF5E0 — VerValoresVenda

Export: `Proc_15_23_4BF5E0`, linha 19752; próxima entrada conhecida 4C1220; 1836 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004C0F9E / 004C0FAC. Identificação pelo contexto, não pelo nome do export.

```text
004C095B  call 004ADD10h
004C0B35  call 004ADD10h
004C0D0F  call 004ADD10h
004C0EE9  call 004ADD10h
004C0FC2  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004BF62E  call [004010F8h] ; __vbaOnError
004BF699  call [004011D4h] ; __vbaLateIdCallLd
004BF6A3  call [004011C4h] ; __vbaCastObjVar
004BF809  call [00401044h] ; __vbaLateIdCall
004BFA5F  call [00401094h] ; rtcVarFromFormatVar
004BFA74  call [0040126Ch] ; __vbaVarCat
004BFA7F  call [00401268h] ; __vbaStrVarVal
004BFC83  call [00401094h] ; rtcVarFromFormatVar
004BFC98  call [0040126Ch] ; __vbaVarCat
004BFCA3  call [00401268h] ; __vbaStrVarVal
004BFEA7  call [00401094h] ; rtcVarFromFormatVar
004BFEBC  call [0040126Ch] ; __vbaVarCat
004BFEC7  call [00401268h] ; __vbaStrVarVal
004C00CB  call [00401094h] ; rtcVarFromFormatVar
004C00E0  call [0040126Ch] ; __vbaVarCat
004C00EB  call [00401268h] ; __vbaStrVarVal
004C02EF  call [00401094h] ; rtcVarFromFormatVar
004C0304  call [0040126Ch] ; __vbaVarCat
004C030F  call [00401268h] ; __vbaStrVarVal
004C05FD  call [004011D4h] ; __vbaLateIdCallLd
004C0607  call [004011C4h] ; __vbaCastObjVar
004C0734  call [00401044h] ; __vbaLateIdCall
004C0968  call [00401268h] ; __vbaStrVarVal
004C0B42  call [00401268h] ; __vbaStrVarVal
004C0D1C  call [00401268h] ; __vbaStrVarVal
004C0EF6  call [00401268h] ; __vbaStrVarVal
004C1020  call [004012DCh] ; rtcErrObj
004C106F  call [004012DCh] ; rtcErrObj
004C117D  call [0040107Ch] ; __vbaResume
004C118E  call [0040107Ch] ; __vbaResume
004C1194  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000770  004BF644  n=1
+000000DC  004BF6DD  n=2
+00000080  004BF743  n=2
+00000034  004BF82F  n=3
+00000050  004BF886  n=2
+00000054  004BF903  n=20
+00000028  004BF997  n=10
+00000340  004BF9E1  n=1
+00000348  004BFC05  n=1
+00000350  004BFE29  n=1
+00000368  004C004D  n=1
+00000360  004C0271  n=1
+00000358  004C03AD  n=1
+0000037C  004C090C  n=1
+00000380  004C0AE6  n=1
+00000384  004C0CC0  n=1
+0000036C  004C0E9A  n=1
+0000001C  004C109C  n=1
+00000044  004C1103  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004BF94D  mov var_7C, 00419D84h
004BF9F8  mov var_9C, 00421288h
004BFA0C  mov var_8C, 00419DB0h
004BFB71  mov var_7C, 00419DF4h
004BFC1C  mov var_9C, 00421288h
004BFC30  mov var_8C, 00419DB0h
004BFD95  mov var_7C, 00419E0Ch
004BFE40  mov var_9C, 00421288h
004BFE54  mov var_8C, 00419DB0h
004BFFB9  mov var_7C, 00419E24h
004C0064  mov var_9C, 00421288h
004C0078  mov var_8C, 00419DB0h
004C01DD  mov var_7C, 00419E44h
004C0288  mov var_9C, 00421288h
004C029C  mov var_8C, 00419DB0h
004C0421  mov var_7C, 00419E64h
004C0878  mov var_7C, 00421294h
004C0A52  mov var_7C, 004212B8h
004C0C2C  mov var_7C, 004212D8h
004C0E06  mov var_7C, 004212F4h
```

## 004C1220 — CalcValores

Export: `Proc_15_24_4C1220`, linha 21591; próxima entrada conhecida 4C1600; 256 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004C1399 / 004C13A7. Identificação pelo contexto, não pelo nome do export.

```text
004C13BD  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004C126E  call [004010F8h] ; __vbaOnError
004C12ED  call [00401198h] ; __vbaVarTstEq
004C1352  call [00401198h] ; __vbaVarTstEq
004C141B  call [004012DCh] ; rtcErrObj
004C146A  call [004012DCh] ; rtcErrObj
004C1578  call [0040107Ch] ; __vbaResume
004C1589  call [0040107Ch] ; __vbaResume
004C158F  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000784  004C130A  n=2
+00000794  004C136F  n=2
+0000001C  004C1497  n=1
+00000044  004C14FE  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004C1399  mov edx, 00421310h
004C13A7  mov edx, 0041857Ch
```

## 004C1600 — CalcValoresTeste

Export: `Proc_15_25_4C1600`, linha 21850; próxima entrada conhecida 4C18C0; 187 labels no intervalo.

Salto incondicional 004C1654 -> 004C1856, sem corpo de negócio no caminho normal.

Contexto de erro: 004C1660 / 004C166E. Identificação pelo contexto, não pelo nome do export.

```text
004C1684  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004C164E  call [004010F8h] ; __vbaOnError
004C16E2  call [004012DCh] ; rtcErrObj
004C1731  call [004012DCh] ; rtcErrObj
004C183F  call [0040107Ch] ; __vbaResume
004C1850  call [0040107Ch] ; __vbaResume
004C1856  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004C175E  n=1
+00000044  004C17C5  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004C1660  mov edx, 00421140h
004C166E  mov edx, 0041857Ch
```

## 004C18C0 — CalcValoresEspecial

Export: `Proc_15_26_4C18C0`, linha 22040; próxima entrada conhecida 4C1B80; 187 labels no intervalo.

Salto 004C1914 -> 004C1B16, sem corpo de negócio no caminho normal.

Contexto de erro: 004C1920 / 004C192E. Identificação pelo contexto, não pelo nome do export.

```text
004C1944  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004C190E  call [004010F8h] ; __vbaOnError
004C19A2  call [004012DCh] ; rtcErrObj
004C19F1  call [004012DCh] ; rtcErrObj
004C1AFF  call [0040107Ch] ; __vbaResume
004C1B10  call [0040107Ch] ; __vbaResume
004C1B16  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004C1A1E  n=1
+00000044  004C1A85  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004C1920  mov edx, 00421344h
004C192E  mov edx, 0041857Ch
```

## 004C1B80 — CalcValoresPadraoOLD

Export: `Proc_15_27_4C1B80`, linha 22230; próxima entrada conhecida 4C31C0; 1332 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004C2EC8 / 004C2ED9. Identificação pelo contexto, não pelo nome do export.

```text
004C2EF8  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004C1BCE  call [004010F8h] ; __vbaOnError
004C1BE0  call [004011ECh] ; __vbaNew
004C1EE0  call [0040126Ch] ; __vbaVarCat
004C1EF5  call [0040126Ch] ; __vbaVarCat
004C1F03  call [00401268h] ; __vbaStrVarVal
004C2355  call [00401178h] ; __vbaCyVar
004C24EB  call [00401178h] ; __vbaCyVar
004C252D  call [00401190h] ; __vbaCyI2
004C2542  call [00401190h] ; __vbaCyI2
004C25B6  call [0040135Ch] ; __vbaCastObj
004C25EB  call [004011DCh] ; __vbaR8Cy
004C25FE  call [004012F4h] ; __vbaFpCy
004C2631  call [004011DCh] ; __vbaR8Cy
004C2644  call [004012F4h] ; __vbaFpCy
004C2680  call [004011DCh] ; __vbaR8Cy
004C2696  call [004012F4h] ; __vbaFpCy
004C26D2  call [004011DCh] ; __vbaR8Cy
004C26E8  call [004012F4h] ; __vbaFpCy
004C2718  call [004011DCh] ; __vbaR8Cy
004C272B  call [004012F4h] ; __vbaFpCy
004C2767  call [004011DCh] ; __vbaR8Cy
004C277A  call [004012F4h] ; __vbaFpCy
004C27B0  call [004011DCh] ; __vbaR8Cy
004C27C3  call [004012F4h] ; __vbaFpCy
004C27F9  call [004011DCh] ; __vbaR8Cy
004C280C  call [004012F4h] ; __vbaFpCy
004C2835  call [004010F0h] ; __vbaCyAdd
004C286B  call [004013A4h] ; __vbaStrCy
004C2880  call [00401230h] ; rtcReplace
004C2895  call [00401084h] ; __vbaStrCat
004C28AF  call [00401084h] ; __vbaStrCat
004C28F5  call [00401084h] ; __vbaStrCat
004C2922  call [004013A4h] ; __vbaStrCy
004C2937  call [00401230h] ; rtcReplace
004C294C  call [00401084h] ; __vbaStrCat
004C2966  call [00401084h] ; __vbaStrCat
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004C1C95  n=2
+000000F0  004C1CEE  n=1
+0000004C  004C1D4D  n=1
+0000005C  004C1DA6  n=1
+00000070  004C1E02  n=2
+00000074  004C1E60  n=1
+000000A0  004C2028  n=1
+00000034  004C2142  n=3
+00000050  004C2190  n=1
+00000054  004C2207  n=2
+00000028  004C22AA  n=2
+00000080  004C2564  n=1
+00000040  004C2E63  n=1
+0000001C  004C2FF6  n=1
+00000044  004C3069  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004C1DEE  push 004213A0h
004C1EA1  mov var_114, 00421480h
004C2251  mov var_114, 004214C4h
004C23E7  mov var_114, 00419E24h
004C284E  push 004214E8h
004C2859  push 004193D0h
004C28AA  push 004193D8h
004C28F0  push 0041941Ch
004C2910  push 004193D0h
004C2961  push 00421168h
004C29AE  push 00419438h
004C29CE  push 004193D0h
004C2A25  push 004193D8h
004C2A71  push 0042132Ch
004C2A91  push 004193D0h
004C2AE8  push 004193D8h
004C2B35  push 0042152Ch
004C2B55  push 004193D0h
004C2BA9  push 004193D8h
004C2BF6  push 00421548h
```

## 004C31C0 — CalcValoresPadraoComIR

Export: `Proc_15_28_4C31C0`, linha 23565; próxima entrada conhecida 4C4800; 1332 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004C450E / 004C451F. Identificação pelo contexto, não pelo nome do export.

```text
004C453E  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004C320E  call [004010F8h] ; __vbaOnError
004C3220  call [004011ECh] ; __vbaNew
004C3520  call [0040126Ch] ; __vbaVarCat
004C3535  call [0040126Ch] ; __vbaVarCat
004C3543  call [00401268h] ; __vbaStrVarVal
004C3995  call [00401178h] ; __vbaCyVar
004C3B2B  call [00401178h] ; __vbaCyVar
004C3B6D  call [00401190h] ; __vbaCyI2
004C3B82  call [00401190h] ; __vbaCyI2
004C3BF6  call [0040135Ch] ; __vbaCastObj
004C3C2B  call [004011DCh] ; __vbaR8Cy
004C3C3E  call [004012F4h] ; __vbaFpCy
004C3C7A  call [004011DCh] ; __vbaR8Cy
004C3C90  call [004012F4h] ; __vbaFpCy
004C3CCC  call [004011DCh] ; __vbaR8Cy
004C3CDF  call [004012F4h] ; __vbaFpCy
004C3D1E  call [004011DCh] ; __vbaR8Cy
004C3D34  call [004012F4h] ; __vbaFpCy
004C3D64  call [004011DCh] ; __vbaR8Cy
004C3D77  call [004012F4h] ; __vbaFpCy
004C3DB3  call [004011DCh] ; __vbaR8Cy
004C3DC6  call [004012F4h] ; __vbaFpCy
004C3DFC  call [004011DCh] ; __vbaR8Cy
004C3E0F  call [004012F4h] ; __vbaFpCy
004C3E45  call [004011DCh] ; __vbaR8Cy
004C3E58  call [004012F4h] ; __vbaFpCy
004C3E81  call [004010F0h] ; __vbaCyAdd
004C3EB7  call [004013A4h] ; __vbaStrCy
004C3ECC  call [00401230h] ; rtcReplace
004C3EE1  call [00401084h] ; __vbaStrCat
004C3EFB  call [00401084h] ; __vbaStrCat
004C3F41  call [00401084h] ; __vbaStrCat
004C3F6E  call [004013A4h] ; __vbaStrCy
004C3F83  call [00401230h] ; rtcReplace
004C3F98  call [00401084h] ; __vbaStrCat
004C3FB2  call [00401084h] ; __vbaStrCat
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004C32D5  n=2
+000000F0  004C332E  n=1
+0000004C  004C338D  n=1
+0000005C  004C33E6  n=1
+00000070  004C3442  n=2
+00000074  004C34A0  n=1
+000000A0  004C3668  n=1
+00000034  004C3782  n=3
+00000050  004C37D0  n=1
+00000054  004C3847  n=2
+00000028  004C38EA  n=2
+00000080  004C3BA4  n=1
+00000040  004C44A9  n=1
+0000001C  004C463C  n=1
+00000044  004C46AF  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004C342E  push 004213A0h
004C34E1  mov var_114, 00421480h
004C3891  mov var_114, 004214C4h
004C3A27  mov var_114, 00419E24h
004C3E9A  push 004214E8h
004C3EA5  push 004193D0h
004C3EF6  push 004193D8h
004C3F3C  push 0041941Ch
004C3F5C  push 004193D0h
004C3FAD  push 00421168h
004C3FFA  push 00419438h
004C401A  push 004193D0h
004C4071  push 004193D8h
004C40BD  push 0042132Ch
004C40DD  push 004193D0h
004C4134  push 004193D8h
004C4181  push 0042152Ch
004C41A1  push 004193D0h
004C41F5  push 004193D8h
004C4242  push 00421548h
```

## 004C4800 — CalcValoresPadraoSemIR

Export: `Proc_15_29_4C4800`, linha 24900; próxima entrada conhecida 4C5E40; 1332 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004C5B4E / 004C5B5F. Identificação pelo contexto, não pelo nome do export.

```text
004C5B7E  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004C484E  call [004010F8h] ; __vbaOnError
004C4860  call [004011ECh] ; __vbaNew
004C4B60  call [0040126Ch] ; __vbaVarCat
004C4B75  call [0040126Ch] ; __vbaVarCat
004C4B83  call [00401268h] ; __vbaStrVarVal
004C4FD5  call [00401178h] ; __vbaCyVar
004C516B  call [00401178h] ; __vbaCyVar
004C51AD  call [00401190h] ; __vbaCyI2
004C51C2  call [00401190h] ; __vbaCyI2
004C5236  call [0040135Ch] ; __vbaCastObj
004C526B  call [004011DCh] ; __vbaR8Cy
004C527E  call [004012F4h] ; __vbaFpCy
004C52BA  call [004011DCh] ; __vbaR8Cy
004C52D0  call [004012F4h] ; __vbaFpCy
004C530C  call [004011DCh] ; __vbaR8Cy
004C531F  call [004012F4h] ; __vbaFpCy
004C535E  call [004011DCh] ; __vbaR8Cy
004C5374  call [004012F4h] ; __vbaFpCy
004C53A4  call [004011DCh] ; __vbaR8Cy
004C53B7  call [004012F4h] ; __vbaFpCy
004C53F3  call [004011DCh] ; __vbaR8Cy
004C5406  call [004012F4h] ; __vbaFpCy
004C543C  call [004011DCh] ; __vbaR8Cy
004C544F  call [004012F4h] ; __vbaFpCy
004C5485  call [004011DCh] ; __vbaR8Cy
004C5498  call [004012F4h] ; __vbaFpCy
004C54C1  call [004010F0h] ; __vbaCyAdd
004C54F7  call [004013A4h] ; __vbaStrCy
004C550C  call [00401230h] ; rtcReplace
004C5521  call [00401084h] ; __vbaStrCat
004C553B  call [00401084h] ; __vbaStrCat
004C5581  call [00401084h] ; __vbaStrCat
004C55AE  call [004013A4h] ; __vbaStrCy
004C55C3  call [00401230h] ; rtcReplace
004C55D8  call [00401084h] ; __vbaStrCat
004C55F2  call [00401084h] ; __vbaStrCat
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004C4915  n=2
+000000F0  004C496E  n=1
+0000004C  004C49CD  n=1
+0000005C  004C4A26  n=1
+00000070  004C4A82  n=2
+00000074  004C4AE0  n=1
+000000A0  004C4CA8  n=1
+00000034  004C4DC2  n=3
+00000050  004C4E10  n=1
+00000054  004C4E87  n=2
+00000028  004C4F2A  n=2
+00000080  004C51E4  n=1
+00000040  004C5AE9  n=1
+0000001C  004C5C7C  n=1
+00000044  004C5CEF  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004C4A6E  push 004213A0h
004C4B21  mov var_114, 00421480h
004C4ED1  mov var_114, 004214C4h
004C5067  mov var_114, 00419E24h
004C54DA  push 004214E8h
004C54E5  push 004193D0h
004C5536  push 004193D8h
004C557C  push 0041941Ch
004C559C  push 004193D0h
004C55ED  push 00421168h
004C563A  push 00419438h
004C565A  push 004193D0h
004C56B1  push 004193D8h
004C56FD  push 0042132Ch
004C571D  push 004193D0h
004C5774  push 004193D8h
004C57C1  push 0042152Ch
004C57E1  push 004193D0h
004C5835  push 004193D8h
004C5882  push 00421548h
```

## 004C5E40 — CalcValoresPadraoSemIR_ate_26122001

Export: `Proc_15_30_4C5E40`, linha 26235; próxima entrada conhecida 4C7480; 1332 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004C7188 / 004C7199. Identificação pelo contexto, não pelo nome do export.

```text
004C71B8  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004C5E8E  call [004010F8h] ; __vbaOnError
004C5EA0  call [004011ECh] ; __vbaNew
004C61A0  call [0040126Ch] ; __vbaVarCat
004C61B5  call [0040126Ch] ; __vbaVarCat
004C61C3  call [00401268h] ; __vbaStrVarVal
004C6615  call [00401178h] ; __vbaCyVar
004C67AB  call [00401178h] ; __vbaCyVar
004C67ED  call [00401190h] ; __vbaCyI2
004C6802  call [00401190h] ; __vbaCyI2
004C6876  call [0040135Ch] ; __vbaCastObj
004C68AB  call [004011DCh] ; __vbaR8Cy
004C68BE  call [004012F4h] ; __vbaFpCy
004C68F1  call [004011DCh] ; __vbaR8Cy
004C6904  call [004012F4h] ; __vbaFpCy
004C6940  call [004011DCh] ; __vbaR8Cy
004C6956  call [004012F4h] ; __vbaFpCy
004C6992  call [004011DCh] ; __vbaR8Cy
004C69A8  call [004012F4h] ; __vbaFpCy
004C69D8  call [004011DCh] ; __vbaR8Cy
004C69EB  call [004012F4h] ; __vbaFpCy
004C6A27  call [004011DCh] ; __vbaR8Cy
004C6A3A  call [004012F4h] ; __vbaFpCy
004C6A70  call [004011DCh] ; __vbaR8Cy
004C6A83  call [004012F4h] ; __vbaFpCy
004C6AB9  call [004011DCh] ; __vbaR8Cy
004C6ACC  call [004012F4h] ; __vbaFpCy
004C6AF5  call [004010F0h] ; __vbaCyAdd
004C6B2B  call [004013A4h] ; __vbaStrCy
004C6B40  call [00401230h] ; rtcReplace
004C6B55  call [00401084h] ; __vbaStrCat
004C6B6F  call [00401084h] ; __vbaStrCat
004C6BB5  call [00401084h] ; __vbaStrCat
004C6BE2  call [004013A4h] ; __vbaStrCy
004C6BF7  call [00401230h] ; rtcReplace
004C6C0C  call [00401084h] ; __vbaStrCat
004C6C26  call [00401084h] ; __vbaStrCat
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004C5F55  n=2
+000000F0  004C5FAE  n=1
+0000004C  004C600D  n=1
+0000005C  004C6066  n=1
+00000070  004C60C2  n=2
+00000074  004C6120  n=1
+000000A0  004C62E8  n=1
+00000034  004C6402  n=3
+00000050  004C6450  n=1
+00000054  004C64C7  n=2
+00000028  004C656A  n=2
+00000080  004C6824  n=1
+00000040  004C7123  n=1
+0000001C  004C72B6  n=1
+00000044  004C7329  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004C60AE  push 004213A0h
004C6161  mov var_114, 00421480h
004C6511  mov var_114, 004214C4h
004C66A7  mov var_114, 00419E24h
004C6B0E  push 004214E8h
004C6B19  push 004193D0h
004C6B6A  push 004193D8h
004C6BB0  push 0041941Ch
004C6BD0  push 004193D0h
004C6C21  push 00421168h
004C6C6E  push 00419438h
004C6C8E  push 004193D0h
004C6CE5  push 004193D8h
004C6D31  push 0042132Ch
004C6D51  push 004193D0h
004C6DA8  push 004193D8h
004C6DF5  push 0042152Ch
004C6E15  push 004193D0h
004C6E69  push 004193D8h
004C6EB6  push 00421548h
```

## 004C7480 — CalcValoresPremioGarantido

Export: `Proc_15_31_4C7480`, linha 27570; próxima entrada conhecida 4C8C10; 1404 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004C891F / 004C8930. Identificação pelo contexto, não pelo nome do export.

```text
004C894F  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004C74CE  call [004010F8h] ; __vbaOnError
004C74E0  call [004011ECh] ; __vbaNew
004C77F4  call [0040126Ch] ; __vbaVarCat
004C7809  call [0040126Ch] ; __vbaVarCat
004C781E  call [0040126Ch] ; __vbaVarCat
004C782C  call [00401268h] ; __vbaStrVarVal
004C793D  call [0040126Ch] ; __vbaVarCat
004C794B  call [00401268h] ; __vbaStrVarVal
004C7D96  call [00401178h] ; __vbaCyVar
004C7F2C  call [00401178h] ; __vbaCyVar
004C80C2  call [00401178h] ; __vbaCyVar
004C825E  call [00401178h] ; __vbaCyVar
004C82A0  call [00401190h] ; __vbaCyI2
004C82B5  call [00401190h] ; __vbaCyI2
004C82CA  call [00401190h] ; __vbaCyI2
004C82E5  call [00401190h] ; __vbaCyI2
004C8359  call [0040135Ch] ; __vbaCastObj
004C8394  call [004011DCh] ; __vbaR8Cy
004C83AA  call [004012F4h] ; __vbaFpCy
004C83E0  call [004011DCh] ; __vbaR8Cy
004C83F3  call [004012F4h] ; __vbaFpCy
004C8423  call [004011DCh] ; __vbaR8Cy
004C8436  call [004012F4h] ; __vbaFpCy
004C846C  call [004011DCh] ; __vbaR8Cy
004C847F  call [004012F4h] ; __vbaFpCy
004C84EA  call [004011DCh] ; __vbaR8Cy
004C84FD  call [004012F4h] ; __vbaFpCy
004C8568  call [004011DCh] ; __vbaR8Cy
004C857B  call [004012F4h] ; __vbaFpCy
004C859E  call [004010F0h] ; __vbaCyAdd
004C85CE  call [004013A4h] ; __vbaStrCy
004C85E3  call [00401230h] ; rtcReplace
004C85F8  call [00401084h] ; __vbaStrCat
004C8612  call [00401084h] ; __vbaStrCat
004C8658  call [00401084h] ; __vbaStrCat
004C8685  call [004013A4h] ; __vbaStrCy
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004C7595  n=2
+000000F0  004C75EE  n=1
+0000004C  004C764D  n=1
+0000005C  004C76A6  n=1
+00000070  004C7702  n=3
+00000074  004C7760  n=2
+000000A0  004C7A69  n=1
+00000034  004C7B83  n=5
+00000050  004C7BD1  n=1
+00000054  004C7C48  n=4
+00000028  004C7CEB  n=4
+00000080  004C8307  n=1
+00000040  004C88BA  n=1
+0000001C  004C8A4D  n=1
+00000044  004C8AC0  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004C76EE  push 004216ACh
004C77A1  mov var_104, 00421708h
004C77CB  mov var_124, 00421790h
004C7914  mov var_104, 004217C0h
004C7C92  mov var_104, 004214C4h
004C7E28  mov var_104, 00419E24h
004C7FBE  mov var_104, 00419DF4h
004C815A  mov var_104, 00419E0Ch
004C85B1  push 004214E8h
004C85BC  push 004193D0h
004C860D  push 004193D8h
004C8653  push 0041941Ch
004C8673  push 004193D0h
004C86C4  push 00421168h
004C8710  push 00419438h
004C8730  push 004193D0h
004C87CE  push 00421590h
004C891F  mov edx, 00421670h
004C8930  mov edx, 0041857Ch
```

## 004C8C10 — CalcValoresPremioGarantidoComIR

Export: `Proc_15_32_4C8C10`, linha 28977; próxima entrada conhecida 4CA3A0; 1404 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004CA0AF / 004CA0C0. Identificação pelo contexto, não pelo nome do export.

```text
004CA0DF  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004C8C5E  call [004010F8h] ; __vbaOnError
004C8C70  call [004011ECh] ; __vbaNew
004C8F84  call [0040126Ch] ; __vbaVarCat
004C8F99  call [0040126Ch] ; __vbaVarCat
004C8FAE  call [0040126Ch] ; __vbaVarCat
004C8FBC  call [00401268h] ; __vbaStrVarVal
004C90CD  call [0040126Ch] ; __vbaVarCat
004C90DB  call [00401268h] ; __vbaStrVarVal
004C9526  call [00401178h] ; __vbaCyVar
004C96BC  call [00401178h] ; __vbaCyVar
004C9852  call [00401178h] ; __vbaCyVar
004C99EE  call [00401178h] ; __vbaCyVar
004C9A30  call [00401190h] ; __vbaCyI2
004C9A45  call [00401190h] ; __vbaCyI2
004C9A5A  call [00401190h] ; __vbaCyI2
004C9A75  call [00401190h] ; __vbaCyI2
004C9AE9  call [0040135Ch] ; __vbaCastObj
004C9B24  call [004011DCh] ; __vbaR8Cy
004C9B3A  call [004012F4h] ; __vbaFpCy
004C9B70  call [004011DCh] ; __vbaR8Cy
004C9B83  call [004012F4h] ; __vbaFpCy
004C9BB3  call [004011DCh] ; __vbaR8Cy
004C9BC6  call [004012F4h] ; __vbaFpCy
004C9BFC  call [004011DCh] ; __vbaR8Cy
004C9C0F  call [004012F4h] ; __vbaFpCy
004C9C7A  call [004011DCh] ; __vbaR8Cy
004C9C8D  call [004012F4h] ; __vbaFpCy
004C9CF8  call [004011DCh] ; __vbaR8Cy
004C9D0B  call [004012F4h] ; __vbaFpCy
004C9D2E  call [004010F0h] ; __vbaCyAdd
004C9D5E  call [004013A4h] ; __vbaStrCy
004C9D73  call [00401230h] ; rtcReplace
004C9D88  call [00401084h] ; __vbaStrCat
004C9DA2  call [00401084h] ; __vbaStrCat
004C9DE8  call [00401084h] ; __vbaStrCat
004C9E15  call [004013A4h] ; __vbaStrCy
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004C8D25  n=2
+000000F0  004C8D7E  n=1
+0000004C  004C8DDD  n=1
+0000005C  004C8E36  n=1
+00000070  004C8E92  n=3
+00000074  004C8EF0  n=2
+000000A0  004C91F9  n=1
+00000034  004C9313  n=5
+00000050  004C9361  n=1
+00000054  004C93D8  n=4
+00000028  004C947B  n=4
+00000080  004C9A97  n=1
+00000040  004CA04A  n=1
+0000001C  004CA1DD  n=1
+00000044  004CA250  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004C8E7E  push 004216ACh
004C8F31  mov var_104, 00421708h
004C8F5B  mov var_124, 00421790h
004C90A4  mov var_104, 004217C0h
004C9422  mov var_104, 004214C4h
004C95B8  mov var_104, 00419E24h
004C974E  mov var_104, 00419DF4h
004C98EA  mov var_104, 00419E0Ch
004C9D41  push 004214E8h
004C9D4C  push 004193D0h
004C9D9D  push 004193D8h
004C9DE3  push 0041941Ch
004C9E03  push 004193D0h
004C9E54  push 00421168h
004C9EA0  push 00419438h
004C9EC0  push 004193D0h
004C9F5E  push 00421590h
004CA0AF  mov edx, 004217ECh
004CA0C0  mov edx, 0041857Ch
```

## 004CA3A0 — CalcValoresPremioGarantidoSemIR

Export: `Proc_15_33_4CA3A0`, linha 30384; próxima entrada conhecida 4CBB30; 1404 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004CB83F / 004CB850. Identificação pelo contexto, não pelo nome do export.

```text
004CB86F  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004CA3EE  call [004010F8h] ; __vbaOnError
004CA400  call [004011ECh] ; __vbaNew
004CA714  call [0040126Ch] ; __vbaVarCat
004CA729  call [0040126Ch] ; __vbaVarCat
004CA73E  call [0040126Ch] ; __vbaVarCat
004CA74C  call [00401268h] ; __vbaStrVarVal
004CA85D  call [0040126Ch] ; __vbaVarCat
004CA86B  call [00401268h] ; __vbaStrVarVal
004CACB6  call [00401178h] ; __vbaCyVar
004CAE4C  call [00401178h] ; __vbaCyVar
004CAFE2  call [00401178h] ; __vbaCyVar
004CB17E  call [00401178h] ; __vbaCyVar
004CB1C0  call [00401190h] ; __vbaCyI2
004CB1D5  call [00401190h] ; __vbaCyI2
004CB1EA  call [00401190h] ; __vbaCyI2
004CB205  call [00401190h] ; __vbaCyI2
004CB279  call [0040135Ch] ; __vbaCastObj
004CB2B4  call [004011DCh] ; __vbaR8Cy
004CB2CA  call [004012F4h] ; __vbaFpCy
004CB300  call [004011DCh] ; __vbaR8Cy
004CB313  call [004012F4h] ; __vbaFpCy
004CB343  call [004011DCh] ; __vbaR8Cy
004CB356  call [004012F4h] ; __vbaFpCy
004CB38C  call [004011DCh] ; __vbaR8Cy
004CB39F  call [004012F4h] ; __vbaFpCy
004CB40A  call [004011DCh] ; __vbaR8Cy
004CB41D  call [004012F4h] ; __vbaFpCy
004CB488  call [004011DCh] ; __vbaR8Cy
004CB49B  call [004012F4h] ; __vbaFpCy
004CB4BE  call [004010F0h] ; __vbaCyAdd
004CB4EE  call [004013A4h] ; __vbaStrCy
004CB503  call [00401230h] ; rtcReplace
004CB518  call [00401084h] ; __vbaStrCat
004CB532  call [00401084h] ; __vbaStrCat
004CB578  call [00401084h] ; __vbaStrCat
004CB5A5  call [004013A4h] ; __vbaStrCy
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004CA4B5  n=2
+000000F0  004CA50E  n=1
+0000004C  004CA56D  n=1
+0000005C  004CA5C6  n=1
+00000070  004CA622  n=3
+00000074  004CA680  n=2
+000000A0  004CA989  n=1
+00000034  004CAAA3  n=5
+00000050  004CAAF1  n=1
+00000054  004CAB68  n=4
+00000028  004CAC0B  n=4
+00000080  004CB227  n=1
+00000040  004CB7DA  n=1
+0000001C  004CB96D  n=1
+00000044  004CB9E0  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004CA60E  push 004216ACh
004CA6C1  mov var_104, 00421708h
004CA6EB  mov var_124, 00421790h
004CA834  mov var_104, 004217C0h
004CABB2  mov var_104, 004214C4h
004CAD48  mov var_104, 00419E24h
004CAEDE  mov var_104, 00419DF4h
004CB07A  mov var_104, 00419E0Ch
004CB4D1  push 004214E8h
004CB4DC  push 004193D0h
004CB52D  push 004193D8h
004CB573  push 0041941Ch
004CB593  push 004193D0h
004CB5E4  push 00421168h
004CB630  push 00419438h
004CB650  push 004193D0h
004CB6EE  push 00421590h
004CB83F  mov edx, 00421830h
004CB850  mov edx, 0041857Ch
```

## 004CBB30 — CalcValoresPremioGarantidoSemIR_ate_26122001

Export: `Proc_15_34_4CBB30`, linha 31791; próxima entrada conhecida 4CD2C0; 1404 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004CCFCF / 004CCFE0. Identificação pelo contexto, não pelo nome do export.

```text
004CCFFF  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004CBB7E  call [004010F8h] ; __vbaOnError
004CBB90  call [004011ECh] ; __vbaNew
004CBEA4  call [0040126Ch] ; __vbaVarCat
004CBEB9  call [0040126Ch] ; __vbaVarCat
004CBECE  call [0040126Ch] ; __vbaVarCat
004CBEDC  call [00401268h] ; __vbaStrVarVal
004CBFED  call [0040126Ch] ; __vbaVarCat
004CBFFB  call [00401268h] ; __vbaStrVarVal
004CC446  call [00401178h] ; __vbaCyVar
004CC5DC  call [00401178h] ; __vbaCyVar
004CC772  call [00401178h] ; __vbaCyVar
004CC90E  call [00401178h] ; __vbaCyVar
004CC950  call [00401190h] ; __vbaCyI2
004CC965  call [00401190h] ; __vbaCyI2
004CC97A  call [00401190h] ; __vbaCyI2
004CC995  call [00401190h] ; __vbaCyI2
004CCA09  call [0040135Ch] ; __vbaCastObj
004CCA44  call [004011DCh] ; __vbaR8Cy
004CCA5A  call [004012F4h] ; __vbaFpCy
004CCA90  call [004011DCh] ; __vbaR8Cy
004CCAA3  call [004012F4h] ; __vbaFpCy
004CCAD3  call [004011DCh] ; __vbaR8Cy
004CCAE6  call [004012F4h] ; __vbaFpCy
004CCB1C  call [004011DCh] ; __vbaR8Cy
004CCB2F  call [004012F4h] ; __vbaFpCy
004CCB9A  call [004011DCh] ; __vbaR8Cy
004CCBAD  call [004012F4h] ; __vbaFpCy
004CCC18  call [004011DCh] ; __vbaR8Cy
004CCC2B  call [004012F4h] ; __vbaFpCy
004CCC4E  call [004010F0h] ; __vbaCyAdd
004CCC7E  call [004013A4h] ; __vbaStrCy
004CCC93  call [00401230h] ; rtcReplace
004CCCA8  call [00401084h] ; __vbaStrCat
004CCCC2  call [00401084h] ; __vbaStrCat
004CCD08  call [00401084h] ; __vbaStrCat
004CCD35  call [004013A4h] ; __vbaStrCy
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004CBC45  n=2
+000000F0  004CBC9E  n=1
+0000004C  004CBCFD  n=1
+0000005C  004CBD56  n=1
+00000070  004CBDB2  n=3
+00000074  004CBE10  n=2
+000000A0  004CC119  n=1
+00000034  004CC233  n=5
+00000050  004CC281  n=1
+00000054  004CC2F8  n=4
+00000028  004CC39B  n=4
+00000080  004CC9B7  n=1
+00000040  004CCF6A  n=1
+0000001C  004CD0FD  n=1
+00000044  004CD170  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004CBD9E  push 004216ACh
004CBE51  mov var_104, 00421708h
004CBE7B  mov var_124, 00421790h
004CBFC4  mov var_104, 004217C0h
004CC342  mov var_104, 004214C4h
004CC4D8  mov var_104, 00419E24h
004CC66E  mov var_104, 00419DF4h
004CC80A  mov var_104, 00419E0Ch
004CCC61  push 004214E8h
004CCC6C  push 004193D0h
004CCCBD  push 004193D8h
004CCD03  push 0041941Ch
004CCD23  push 004193D0h
004CCD74  push 00421168h
004CCDC0  push 00419438h
004CCDE0  push 004193D0h
004CCE7E  push 00421590h
004CCFCF  mov edx, 00421874h
004CCFE0  mov edx, 0041857Ch
```

## 004CD2C0 — FinalizarVenda

Export: `Proc_15_35_4CD2C0`, linha 33198; próxima entrada conhecida 4CDC20; 593 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004CD9B3 / 004CD9C1. Identificação pelo contexto, não pelo nome do export.

```text
004CD9D7  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004CD30E  call [004010F8h] ; __vbaOnError
004CD4F3  call [0040137Ch] ; __vbaLateIdSt
004CD52B  call [00401084h] ; __vbaStrCat
004CD544  call [00401024h] ; __vbaStrI4
004CD556  call [00401084h] ; __vbaStrCat
004CD56D  call [00401084h] ; __vbaStrCat
004CD5A9  call [00401084h] ; __vbaStrCat
004CD5CF  call [00401084h] ; __vbaStrCat
004CD5E8  call [00401024h] ; __vbaStrI4
004CD5FA  call [00401084h] ; __vbaStrCat
004CD611  call [00401084h] ; __vbaStrCat
004CD766  call [00401084h] ; __vbaStrCat
004CD78C  call [00401084h] ; __vbaStrCat
004CD7A5  call [00401024h] ; __vbaStrI4
004CD7B7  call [00401084h] ; __vbaStrCat
004CDA35  call [004012DCh] ; rtcErrObj
004CDA84  call [004012DCh] ; rtcErrObj
004CDB92  call [0040107Ch] ; __vbaResume
004CDBA3  call [0040107Ch] ; __vbaResume
004CDBA9  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000018  004CD36B  n=2
+0000007C  004CD3C6  n=2
+00000304  004CD420  n=1
+00000054  004CD44B  n=1
+000003B8  004CD4E1  n=1
+00000040  004CD6B6  n=2
+0000076C  004CD719  n=1
+0000001C  004CDAB1  n=1
+00000044  004CDB18  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004CD437  push 004218F8h
004CD509  mov edx, 00421940h
004CD526  push 004219B8h
004CD568  push 004219CCh
004CD5A4  push 004219F8h
004CD5CA  push 00421AA8h
004CD743  mov edx, 00421B70h
004CD761  push 00421C0Ch
004CD787  push 00421C4Ch
004CD9B3  mov edx, 004218D4h
004CD9C1  mov edx, 0041857Ch
```

## 004CDC20 — IniciarJogo

Export: `Proc_15_36_4CDC20`, linha 33794; próxima entrada conhecida 4CE2B0; 419 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004CE048 / 004CE056. Identificação pelo contexto, não pelo nome do export.

```text
004CE06C  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004CDC6E  call [004010F8h] ; __vbaOnError
004CDEE0  call [004012C4h] ; __vbaVarNot
004CDEE7  call [0040113Ch] ; __vbaBoolVarNull
004CE0CA  call [004012DCh] ; rtcErrObj
004CE119  call [004012DCh] ; rtcErrObj
004CE227  call [0040107Ch] ; __vbaResume
004CE238  call [0040107Ch] ; __vbaResume
004CE23E  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000018  004CDCCB  n=2
+0000007C  004CDD26  n=2
+00000304  004CDD80  n=2
+00000054  004CDDAB  n=1
+000001C8  004CDE2B  n=1
+00000710  004CDE96  n=1
+000007A4  004CDF31  n=1
+0000001C  004CE146  n=1
+00000044  004CE1AD  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004CDD97  push 00421A44h
004CE048  mov edx, 00421A28h
004CE056  mov edx, 0041857Ch
```

## 004CE2B0 — AchaJogoRodadaAtual

Export: `AchaJogoRodadaAtual`, linha 11154; próxima entrada conhecida 4CFD50; 1702 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004CFA92 / 004CFAA0. Identificação pelo contexto, não pelo nome do export.

```text
004CE92D  call 004A9530h
004CFAB6  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004CE313  call [004010F8h] ; __vbaOnError
004CE383  call [004011D4h] ; __vbaLateIdCallLd
004CE38D  call [004011C4h] ; __vbaCastObjVar
004CE455  call [004011D4h] ; __vbaLateIdCallLd
004CE45F  call [004011C4h] ; __vbaCastObjVar
004CE535  call [00401044h] ; __vbaLateIdCall
004CE55C  call [004011D4h] ; __vbaLateIdCallLd
004CE566  call [004011C4h] ; __vbaCastObjVar
004CE5EB  call [004011D4h] ; __vbaLateIdCallLd
004CE5F5  call [004011C4h] ; __vbaCastObjVar
004CE6B4  call [00401270h] ; rtcBeep
004CE6C1  call [00401270h] ; rtcBeep
004CE748  call [004010F4h] ; rtcMsgBox
004CE78F  call [004011D4h] ; __vbaLateIdCallLd
004CE799  call [004011C4h] ; __vbaCastObjVar
004CE90E  call [0040127Ch] ; __vbaI2Var
004CE98D  call [004011D4h] ; __vbaLateIdCallLd
004CE997  call [004011C4h] ; __vbaCastObjVar
004CEB03  call [004012E8h] ; __vbaI4Var
004CEBB6  call [00401044h] ; __vbaLateIdCall
004CEC07  call [004011D4h] ; __vbaLateIdCallLd
004CEC11  call [004011C4h] ; __vbaCastObjVar
004CED98  call [00401198h] ; __vbaVarTstEq
004CEDE5  call [00401270h] ; rtcBeep
004CEDF2  call [00401270h] ; rtcBeep
004CEE16  call [004011D4h] ; __vbaLateIdCallLd
004CEE20  call [004011C4h] ; __vbaCastObjVar
004CEF75  call [00401340h] ; rtcLeftCharVar
004CEF83  call [00401268h] ; __vbaStrVarVal
004CF018  call [00401110h] ; rtcDoEvents
004CF041  call [004011D4h] ; __vbaLateIdCallLd
004CF04B  call [004011C4h] ; __vbaCastObjVar
004CF113  call [004011D4h] ; __vbaLateIdCallLd
004CF11D  call [004011C4h] ; __vbaCastObjVar
004CF1BA  call [004011D4h] ; __vbaLateIdCallLd
004CF1C4  call [004011C4h] ; __vbaCastObjVar
; escritas candidatas de campos (receptor a confirmar, até 12)
004CF553  mov [ecx+0000007Ch], eax
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004CE2F7  n=1
+000000DC  004CE3BA  n=2
+00000080  004CE485  n=2
+00000034  004CE593  n=7
+00000050  004CE622  n=2
+00000054  004CE7C3  n=11
+00000028  004CE863  n=7
+00000334  004CEF34  n=3
+00000310  004CF91B  n=1
+0000001C  004CFB93  n=1
+00000044  004CFBFD  n=1
+00000008  004CFD14  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004CE6ED  mov var_A0, 00421D18h
004CE710  mov var_90, 00421C88h
004CE80D  mov var_90, 0041D8F0h
004CEA0B  mov var_90, 0041D8F0h
004CEC85  mov var_90, 0041D8F0h
004CEE94  mov var_90, 00421D3Ch
004CF238  mov var_90, 0041D8F0h
004CF452  mov var_90, 0041D8F0h
004CF78E  mov var_90, 00421D3Ch
004CF9BC  push 00421D54h
004CFA92  mov edx, 00421A7Ch
004CFAA0  mov edx, 0041857Ch
```

## 004CFD50 — VerRodadaJogoValido

Export: `Proc_15_37_4CFD50`, linha 34216; próxima entrada conhecida 4D0750; 610 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004D049A / 004D04A8. Identificação pelo contexto, não pelo nome do export.

```text
004D04BE  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004CFDA7  call [004010F8h] ; __vbaOnError
004CFDC6  call [004011ECh] ; __vbaNew
004CFFDF  call [00401024h] ; __vbaStrI4
004CFFF1  call [00401084h] ; __vbaStrCat
004D033C  call [004012E8h] ; __vbaI4Var
004D0388  call [00401270h] ; rtcBeep
004D0395  call [00401270h] ; rtcBeep
004D041C  call [004010F4h] ; rtcMsgBox
004D051C  call [004012DCh] ; rtcErrObj
004D056E  call [004012DCh] ; rtcErrObj
004D0682  call [0040107Ch] ; __vbaResume
004D0693  call [0040107Ch] ; __vbaResume
004D0699  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004D0345  mov [ecx+0000007Ch], eax
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004CFE7B  n=2
+000000F0  004CFED4  n=1
+0000004C  004CFF33  n=1
+0000005C  004CFF8C  n=1
+00000070  004D0012  n=1
+000000A0  004D0108  n=1
+00000054  004D01FA  n=1
+00000028  004D029A  n=1
+00000034  004D02F7  n=1
+0000001C  004D059B  n=1
+00000044  004D0605  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004CFFD4  push 00421D98h
004D0244  mov var_90, 0041DA18h
004D03C1  mov var_A0, 00421E54h
004D03E4  mov var_90, 00421E04h
004D049A  mov edx, 00421D6Ch
004D04A8  mov edx, 0041857Ch
```

## 004D0750 — SortearBola

Export: `Proc_15_38_4D0750`, linha 34829; próxima entrada conhecida 4D1A90; 1271 labels no intervalo.

Consumo sequencial e chamada do binder; apenas consumo escalar isolado anteriormente. Não recuperada equivalência do fluxo inteiro.

Contexto de erro: 004D17F7 / 004D1805. Identificação pelo contexto, não pelo nome do export.

```text
004D08C0  call 004ADD10h
004D13CF  call 0049EF10h
004D1426  call 00486EA0h
004D152A  call 00486EA0h
004D181B  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D079E  call [004010F8h] ; __vbaOnError
004D092F  call [0040100Ch] ; __vbaStrI2
004D0946  call [00401084h] ; __vbaStrCat
004D0A52  call [00401244h] ; __vbaI2Str
004D0AB2  call [0040135Ch] ; __vbaCastObj
004D0B40  call [00401244h] ; __vbaI2Str
004D0BEB  call [00401044h] ; __vbaLateIdCall
004D1396  call [00401244h] ; __vbaI2Str
004D139E  call [004011F4h] ; __vbaUI1I2
004D13F5  call [00401110h] ; rtcDoEvents
004D1541  call [00401184h] ; rtcUpperCaseVar
004D1592  call [0040100Ch] ; __vbaStrI2
004D15A9  call [00401084h] ; __vbaStrCat
004D15EC  call [0040126Ch] ; __vbaVarCat
004D1601  call [004012C0h] ; rtcImmediateIf
004D1612  call [00401268h] ; __vbaStrVarVal
004D1879  call [004012DCh] ; rtcErrObj
004D18CB  call [004012DCh] ; rtcErrObj
004D19DF  call [0040107Ch] ; __vbaResume
004D19F0  call [0040107Ch] ; __vbaResume
004D19F6  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004D0844  mov [edx+0000009Ch], cx
; slots observados, primeira VA e contagem (não resolve receptor)
+0000030C  004D07B4  n=2
+0000005C  004D07DC  n=3
+00000324  004D090D  n=1
+00000054  004D0967  n=8
+00000328  004D09D4  n=1
+000002FC  004D0A2D  n=1
+00000040  004D0A68  n=9
+000003D0  004D0BD9  n=1
+00000330  004D0C25  n=8
+00000050  004D0E2E  n=3
+000007B4  004D13E8  n=1
+00000334  004D140B  n=2
+000001C8  004D14CF  n=2
+00000310  004D1550  n=2
+000007B0  004D17E5  n=1
+0000001C  004D18F8  n=1
+00000044  004D1962  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D0941  push 00421EA4h
004D15A4  push 00421EC8h
004D17F7  mov edx, 00421E88h
004D1805  mov edx, 0041857Ch
```

## 004D1A90 — SortearBolaOLD

Export: `Proc_15_39_4D1A90`, linha 36103; próxima entrada conhecida 4D1D50; 187 labels no intervalo.

Salto 004D1AE4 -> 004D1CE6, sem corpo de negócio no caminho normal.

Contexto de erro: 004D1AF0 / 004D1AFE. Identificação pelo contexto, não pelo nome do export.

```text
004D1B14  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D1ADE  call [004010F8h] ; __vbaOnError
004D1B72  call [004012DCh] ; rtcErrObj
004D1BC1  call [004012DCh] ; rtcErrObj
004D1CCF  call [0040107Ch] ; __vbaResume
004D1CE0  call [0040107Ch] ; __vbaResume
004D1CE6  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004D1BEE  n=1
+00000044  004D1C55  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D1AF0  mov edx, 00421EF8h
004D1AFE  mov edx, 0041857Ch
```

## 004D1D50 — FinalizarRodada

Export: `Proc_15_40_4D1D50`, linha 36293; próxima entrada conhecida 4D38A0; 1707 labels no intervalo.

Chama sp_FinalizaRodada em 004D1F3F; consulta ganhadores e contém atualização de saldo de prêmios no cliente; zera +36/+38; consulta relógio e chama slots de continuação. Atomicidade e destinatários COM pendentes.

Contexto de erro: 004D35AA / 004D35B8. Identificação pelo contexto, não pelo nome do export.

```text
004D1F3F  call 004A3EE0h
004D2CA4  call 00487650h
004D33FA  call 004A1DE0h
004D3444  call 004A1DE0h
004D35CE  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D1D9E  call [004010F8h] ; __vbaOnError
004D1F50  call [004011ECh] ; __vbaNew
004D2168  call [00401084h] ; __vbaStrCat
004D217F  call [00401084h] ; __vbaStrCat
004D2196  call [00401084h] ; __vbaStrCat
004D21AF  call [00401024h] ; __vbaStrI4
004D21C1  call [00401084h] ; __vbaStrCat
004D2580  call [00401094h] ; rtcVarFromFormatVar
004D25A6  call [00401268h] ; __vbaStrVarVal
004D25AD  call [00401230h] ; rtcReplace
004D25BF  call [00401084h] ; __vbaStrCat
004D2619  call [00401084h] ; __vbaStrCat
004D278F  call [0040126Ch] ; __vbaVarCat
004D28A9  call [00401110h] ; rtcDoEvents
004D29C1  call [004011D4h] ; __vbaLateIdCallLd
004D29CB  call [004012E8h] ; __vbaI4Var
004D2D0D  call [00401270h] ; rtcBeep
004D2DB9  call [0040111Ch] ; rtcTrimVar
004D2DE1  call [004012E4h] ; __vbaVarTstNe
004D2EE0  call [00401254h] ; rtcVarBstrFromAnsi
004D2EF8  call [0040126Ch] ; __vbaVarCat
004D2F03  call [00401268h] ; __vbaStrVarVal
004D3037  call [00401084h] ; __vbaStrCat
004D304D  call [00401084h] ; __vbaStrCat
004D3064  call [00401084h] ; __vbaStrCat
004D30C6  call [00401094h] ; rtcVarFromFormatVar
004D3132  call [00401094h] ; rtcVarFromFormatVar
004D314D  call [0040126Ch] ; __vbaVarCat
004D3162  call [0040126Ch] ; __vbaVarCat
004D3177  call [0040126Ch] ; __vbaVarCat
004D3182  call [00401268h] ; __vbaStrVarVal
004D358F  call [0040137Ch] ; __vbaLateIdSt
004D362C  call [004012DCh] ; rtcErrObj
004D368A  call [004012DCh] ; rtcErrObj
004D37AA  call [0040107Ch] ; __vbaResume
004D37BB  call [0040107Ch] ; __vbaResume
; escritas candidatas de campos (receptor a confirmar, até 12)
004D2C78  mov [ecx+00000036h], 0000h
004D2C88  mov [edx+00000038h], 0000h
; slots observados, primeira VA e contagem (não resolve receptor)
+00000304  004D1DB4  n=2
+00000054  004D1DDF  n=6
+000001C8  004D1E5F  n=3
+0000030C  004D1EBF  n=1
+0000005C  004D1EE7  n=3
+0000002C  004D2005  n=3
+000000F0  004D205E  n=1
+0000004C  004D20BD  n=2
+00000070  004D21E2  n=1
+000000A0  004D22E4  n=1
+00000050  004D23D9  n=4
+00000028  004D24E3  n=2
+00000034  004D273C  n=1
+00000040  004D284F  n=1
+00000090  004D28C5  n=1
+00000080  004D2927  n=1
+000003AC  004D29AB  n=1
+00000030  004D2AC4  n=1
+00000044  004D2C0B  n=2
+00000730  004D2CC4  n=1
+00000310  004D2D23  n=8
+000007C4  004D345F  n=1
+0000075C  004D348C  n=1
+00000308  004D34B1  n=1
+000003C0  004D357D  n=1
+0000001C  004D36B7  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D1DCB  push 00421F40h
004D215E  push 00421F70h
004D2163  push 00422024h
004D217A  push 004220D0h
004D2191  push 00421FF8h
004D248D  mov var_EC, 00422258h
004D2524  mov var_FC, 00419DB0h
004D2586  push 00422204h
004D2591  push 004193D0h
004D2614  push 00422270h
004D2689  mov var_EC, 0041C4F8h
004D2A6E  mov var_EC, 0041D8B8h
004D3032  push 004222A0h
004D305F  push 004222E8h
004D307A  mov var_FC, 004222F8h
004D30CC  mov var_10C, 0041A7F4h
004D30E0  mov var_12C, 00420F38h
004D35AA  mov edx, 00421F1Ch
004D35B8  mov edx, 0041857Ch
```

## 004D38A0 — MostraBilheteMaisAvancado

Export: `Proc_15_41_4D38A0`, linha 38003; próxima entrada conhecida 4D3F70; 423 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004D3CCA / 004D3CD8. Identificação pelo contexto, não pelo nome do export.

```text
004D3AE1  call 004ADD10h
004D3CEE  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D38F0  call [00401194h] ; __vbaAryConstruct2
004D38FF  call [004010F8h] ; __vbaOnError
004D392A  call [0040111Ch] ; rtcTrimVar
004D394F  call [004012E4h] ; __vbaVarTstNe
004D3981  call [0040103Ch] ; __vbaLenBstr
004D39BE  call [00401164h] ; rtcMidCharVar
004D3A13  call [00401364h] ; rtcRightCharVar
004D3A1D  call [0040127Ch] ; __vbaI2Var
004D3AC0  call [00401164h] ; rtcMidCharVar
004D3BF0  call [00401164h] ; rtcMidCharVar
004D3C99  call [00401044h] ; __vbaLateIdCall
004D3D4C  call [004012DCh] ; rtcErrObj
004D3DA7  call [004012DCh] ; rtcErrObj
004D3EC1  call [0040107Ch] ; __vbaResume
004D3ED2  call [0040107Ch] ; __vbaResume
004D3ED8  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000039C  004D3C87  n=1
+0000001C  004D3DD4  n=1
+00000044  004D3E41  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D3CCA  mov edx, 00422308h
004D3CD8  mov edx, 0041857Ch
```

## 004D3F70 — MostraCartelaMaisAvancadaOLD

Export: `Proc_15_42_4D3F70`, linha 38429; próxima entrada conhecida 4D4230; 187 labels no intervalo.

Salto 004D3FC4 -> 004D41C6, sem corpo de negócio no caminho normal.

Contexto de erro: 004D3FD0 / 004D3FDE. Identificação pelo contexto, não pelo nome do export.

```text
004D3FF4  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D3FBE  call [004010F8h] ; __vbaOnError
004D4052  call [004012DCh] ; rtcErrObj
004D40A1  call [004012DCh] ; rtcErrObj
004D41AF  call [0040107Ch] ; __vbaResume
004D41C0  call [0040107Ch] ; __vbaResume
004D41C6  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004D40CE  n=1
+00000044  004D4135  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D3FD0  mov edx, 0042235Ch
004D3FDE  mov edx, 0041857Ch
```

## 004D4230 — AchaQtJogadoresBaterLinhaBingo

Export: `Proc_15_43_4D4230`, linha 38619; próxima entrada conhecida 4D4E40; 755 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004D4BCB / 004D4BD9. Identificação pelo contexto, não pelo nome do export.

```text
004D4BEF  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D427E  call [004010F8h] ; __vbaOnError
004D42F8  call [004011D4h] ; __vbaLateIdCallLd
004D4302  call [004011C4h] ; __vbaCastObjVar
004D442F  call [00401044h] ; __vbaLateIdCall
004D4582  call [0040127Ch] ; __vbaI2Var
004D45EE  call [0040100Ch] ; __vbaStrI2
004D4605  call [00401084h] ; __vbaStrCat
004D4798  call [004011D4h] ; __vbaLateIdCallLd
004D47A2  call [004011C4h] ; __vbaCastObjVar
004D48CF  call [00401044h] ; __vbaLateIdCall
004D4A22  call [0040127Ch] ; __vbaI2Var
004D4A8E  call [0040100Ch] ; __vbaStrI2
004D4AA5  call [00401084h] ; __vbaStrCat
004D4C4D  call [004012DCh] ; rtcErrObj
004D4C9C  call [004012DCh] ; rtcErrObj
004D4DAA  call [0040107Ch] ; __vbaResume
004D4DBB  call [0040107Ch] ; __vbaResume
004D4DC1  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+000000DC  004D433C  n=2
+00000080  004D43A2  n=2
+00000054  004D4452  n=4
+00000028  004D44E0  n=2
+00000034  004D453D  n=2
+00000310  004D45CF  n=4
+000001C8  004D46B9  n=2
+0000001C  004D4CC9  n=1
+00000044  004D4D30  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D449C  mov var_78, 00422410h
004D4600  push 00422438h
004D493C  mov var_78, 00422464h
004D4AA0  push 0042248Ch
004D4BCB  mov edx, 004223CCh
004D4BD9  mov edx, 0041857Ch
```

## 004D4E40 — AtuInfoRodada

Export: `AtuInfoRodada`, linha 12859; próxima entrada conhecida 4D5EC0; 1030 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004D5C24 / 004D5C32. Identificação pelo contexto, não pelo nome do export.

```text
004D57ED  call 004ADD10h
004D58B6  call 004872C0h
004D5C48  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D4E9A  call [004010F8h] ; __vbaOnError
004D4EE6  call [00401044h] ; __vbaLateIdCall
004D4F3E  call [004011D4h] ; __vbaLateIdCallLd
004D4F48  call [004011C4h] ; __vbaCastObjVar
004D5075  call [00401044h] ; __vbaLateIdCall
004D51DA  call [004012E8h] ; __vbaI4Var
004D535E  call [0040127Ch] ; __vbaI2Var
004D54E3  call [004012E8h] ; __vbaI4Var
004D5801  call [0040126Ch] ; __vbaVarCat
004D580C  call [00401268h] ; __vbaStrVarVal
004D59A8  call [0040103Ch] ; __vbaLenBstr
004D5CA6  call [004012DCh] ; rtcErrObj
004D5CFB  call [004012DCh] ; rtcErrObj
004D5E0F  call [0040107Ch] ; __vbaResume
004D5E20  call [0040107Ch] ; __vbaResume
004D5E26  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004D51E3  mov [ecx+00000070h], eax
004D5367  mov [ecx+00000074h], ax
004D54EC  mov [ecx+00000078h], eax
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004D4E87  n=1
+000000DC  004D4F82  n=1
+00000080  004D4FE8  n=1
+00000054  004D5098  n=7
+00000028  004D5138  n=5
+00000034  004D5195  n=3
+00000390  004D5791  n=1
+00000394  004D5898  n=6
+00000050  004D5963  n=1
+0000007C  004D5A18  n=2
+0000008C  004D5A9D  n=2
+0000076C  004D5C12  n=1
+0000001C  004D5D28  n=1
+00000044  004D5D92  n=1
+00000008  004D5EA1  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D50E2  mov var_98, 0041D8B8h
004D5266  mov var_98, 0041C678h
004D53EB  mov var_98, 00419DD8h
004D556F  mov var_98, 00419DF4h
004D569F  mov var_98, 00419E0Ch
004D57A8  mov var_A8, 00420520h
004D5C24  mov edx, 004224B8h
004D5C32  mov edx, 0041857Ch
```

## 004D5EC0 — ProxSorteio

Export: `Proc_15_44_4D5EC0`, linha 39377; próxima entrada conhecida 4D64C0; 409 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004D624B / 004D6259. Identificação pelo contexto, não pelo nome do export.

```text
004D5F47  call 004A4860h
004D5F9A  call 004A7190h
004D626F  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D5F0E  call [004010F8h] ; __vbaOnError
004D602F  call [0040124Ch] ; __vbaLateIdStAd
004D60DC  call [0040137Ch] ; __vbaLateIdSt
004D615D  call [0040137Ch] ; __vbaLateIdSt
004D6191  call [0040111Ch] ; rtcTrimVar
004D61DC  call [004012F0h] ; __vbaVarCmpEq
004D6203  call [004012C0h] ; rtcImmediateIf
004D6210  call [00401120h] ; __vbaBoolVar
004D62CD  call [004012DCh] ; rtcErrObj
004D631C  call [004012DCh] ; rtcErrObj
004D642A  call [0040107Ch] ; __vbaResume
004D643B  call [0040107Ch] ; __vbaResume
004D6441  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004D5F62  mov [ecx+00000044h], edx
004D5F68  mov [ecx+00000048h], eax
004D5F7C  mov [ecx+00000064h], ax
004D5F90  mov [ecx+0000005Ch], eax
; slots observados, primeira VA e contagem (não resolve receptor)
+000003A0  004D601D  n=3
+00000038  004D605B  n=1
+0000001C  004D6349  n=1
+00000044  004D63B0  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D624B  mov edx, 004224D8h
004D6259  mov edx, 0041857Ch
```

## 004D64C0 — VerHorarioSorteio

Export: `Proc_15_45_4D64C0`, linha 39789; próxima entrada conhecida 4D6DA0; 570 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004D6B1A / 004D6B28. Identificação pelo contexto, não pelo nome do export.

```text
004D651B  call 004A1DE0h
004D666F  call 004A1DE0h
004D67D1  call 004AE990h
004D6B09  call 004A3230h
004D6B3E  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D650E  call [004010F8h] ; __vbaOnError
004D659E  call [004010A4h] ; rtcDateDiff
004D65CE  call [00401158h] ; __vbaVarCmpGt
004D65D9  call [004011B4h] ; __vbaVarOr
004D65E0  call [0040113Ch] ; __vbaBoolVarNull
004D66C1  call [004010A4h] ; rtcDateDiff
004D66E6  call [00401004h] ; __vbaVarTstGt
004D6786  call [004011E0h] ; __vbaRedim
004D67C4  call [00401168h] ; __vbaVarZero
004D67EA  call [00401154h] ; __vbaErase
004D6803  call [00401084h] ; __vbaStrCat
004D6916  call [00401094h] ; rtcVarFromFormatVar
004D697F  call [00401094h] ; rtcVarFromFormatVar
004D6994  call [0040126Ch] ; __vbaVarCat
004D69A6  call [0040126Ch] ; __vbaVarCat
004D69BB  call [0040126Ch] ; __vbaVarCat
004D69C6  call [00401268h] ; __vbaStrVarVal
004D6AEE  call [004011A8h] ; __vbaI2I4
004D6B9C  call [004012DCh] ; rtcErrObj
004D6BEB  call [004012DCh] ; rtcErrObj
004D6CF9  call [0040107Ch] ; __vbaResume
004D6D0A  call [0040107Ch] ; __vbaResume
004D6D10  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+000007C0  004D6536  n=1
+00000730  004D6626  n=1
+00000040  004D6824  n=1
+0000031C  004D689F  n=2
+00000054  004D69DC  n=1
+000001C8  004D6A92  n=1
+0000001C  004D6C18  n=1
+00000044  004D6C7F  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D6595  push 0041D2BCh
004D66B8  push 0041D2BCh
004D67FA  push 00420BF8h
004D68B6  mov var_CC, 004205F0h
004D68CA  mov var_BC, 00420F38h
004D691C  mov var_DC, 00420D64h
004D6930  mov var_FC, 00419624h
004D6B1A  mov edx, 004224F4h
004D6B28  mov edx, 0041857Ch
```

## 004D6DA0 — ProximaProgramacao

Export: `Proc_15_46_4D6DA0`, linha 40362; próxima entrada conhecida 4D7AB0; 863 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004D7838 / 004D7846. Identificação pelo contexto, não pelo nome do export.

```text
004D6E29  call 004A4860h
004D6E54  call 004A7190h
004D785C  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D6DEE  call [004010F8h] ; __vbaOnError
004D6EE9  call [0040124Ch] ; __vbaLateIdStAd
004D7003  call [0040137Ch] ; __vbaLateIdSt
004D7176  call [0040137Ch] ; __vbaLateIdSt
004D72F4  call [0040127Ch] ; __vbaI2Var
004D7479  call [004012E8h] ; __vbaI4Var
004D74CE  call [004011D4h] ; __vbaLateIdCallLd
004D74EA  call [00401238h] ; __vbaDateStr
004D7598  call [00401094h] ; rtcVarFromFormatVar
004D7607  call [00401094h] ; rtcVarFromFormatVar
004D761C  call [0040126Ch] ; __vbaVarCat
004D762E  call [0040126Ch] ; __vbaVarCat
004D7643  call [0040126Ch] ; __vbaVarCat
004D764E  call [00401268h] ; __vbaStrVarVal
004D7753  call [0040137Ch] ; __vbaLateIdSt
004D779B  call [00401278h] ; __vbaDateVar
004D78BA  call [004012DCh] ; rtcErrObj
004D7909  call [004012DCh] ; rtcErrObj
004D7A17  call [0040107Ch] ; __vbaResume
004D7A28  call [0040107Ch] ; __vbaResume
004D7A2E  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
004D6E44  mov [eax+00000044h], ecx
004D6E4A  mov [eax+00000048h], edx
004D72FD  mov [edx+00000066h], ax
004D7482  mov [ecx+00000060h], eax
004D776C  mov [ecx+00000066h], 0000h
; slots observados, primeira VA e contagem (não resolve receptor)
+000003A0  004D6ED7  n=5
+00000050  004D6F18  n=1
+00000038  004D6F82  n=1
+00000054  004D7035  n=5
+00000028  004D70D5  n=3
+00000034  004D72AF  n=2
+0000031C  004D7521  n=2
+0000001C  004D7936  n=1
+00000044  004D799D  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D707F  mov var_B4, 0041C874h
004D71FC  mov var_B4, 0041C678h
004D7381  mov var_B4, 0041C874h
004D7538  mov var_D4, 004205F0h
004D754C  mov var_C4, 00420F38h
004D759E  mov var_E4, 00420D64h
004D75B2  mov var_104, 00419624h
004D77CE  push 004205F0h
004D7838  mov edx, 0042251Ch
004D7846  mov edx, 0041857Ch
```

## 004D7AB0 — CodigoAntigo

Export: `Proc_15_47_4D7AB0`, linha 41228; próxima entrada conhecida 4D7D70; 187 labels no intervalo.

Salto 004D7B04 -> 004D7D06, sem corpo de negócio no caminho normal.

Contexto de erro: 004D7B10 / 004D7B1E. Identificação pelo contexto, não pelo nome do export.

```text
004D7B34  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004D7AFE  call [004010F8h] ; __vbaOnError
004D7B92  call [004012DCh] ; rtcErrObj
004D7BE1  call [004012DCh] ; rtcErrObj
004D7CEF  call [0040107Ch] ; __vbaResume
004D7D00  call [0040107Ch] ; __vbaResume
004D7D06  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004D7C0E  n=1
+00000044  004D7C75  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004D7B10  mov edx, 00422548h
004D7B1E  mov edx, 0041857Ch
```

## 004D7D70 — Proc_15_48_4D7D70

Export: `Proc_15_48_4D7D70`, linha 41418; próxima entrada conhecida 4D89D0; 702 labels no intervalo.

Tabela de nomes de campos/propriedades (inclui matBolasSorteadas, QtBolaSorteada, NBolaAtual); não atribuir nome sp_Creditos à rotina.

```text
; runtime sem operações de limpeza (amostras até 36)
004D7EF3  call [004011E0h] ; __vbaRedim
004D7F55  call [00401168h] ; __vbaVarZero
004D7FA0  call [00401168h] ; __vbaVarZero
004D7FFA  call [00401168h] ; __vbaVarZero
004D8057  call [00401168h] ; __vbaVarZero
004D80B0  call [00401168h] ; __vbaVarZero
004D810D  call [00401168h] ; __vbaVarZero
004D816A  call [00401168h] ; __vbaVarZero
004D81C7  call [00401168h] ; __vbaVarZero
004D8224  call [00401168h] ; __vbaVarZero
004D8281  call [00401168h] ; __vbaVarZero
004D82DE  call [00401168h] ; __vbaVarZero
004D833B  call [00401168h] ; __vbaVarZero
004D83AE  call [00401168h] ; __vbaVarZero
004D840B  call [00401168h] ; __vbaVarZero
004D8468  call [00401168h] ; __vbaVarZero
004D84C5  call [00401168h] ; __vbaVarZero
004D8522  call [00401168h] ; __vbaVarZero
004D857F  call [00401168h] ; __vbaVarZero
004D85EB  call [00401168h] ; __vbaVarZero
004D864B  call [00401168h] ; __vbaVarZero
004D86AB  call [00401168h] ; __vbaVarZero
004D8721  call [00401168h] ; __vbaVarZero
004D8797  call [00401168h] ; __vbaVarZero
004D87F7  call [00401168h] ; __vbaVarZero
004D8857  call [00401168h] ; __vbaVarZero
004D88D5  call [00401168h] ; __vbaVarZero
004D88E3  call [004011F8h] ; rtcArray
004D894E  call [00401154h] ; __vbaErase
; referências a strings (endereços apenas; sem valores de configuração)
004D7EFC  mov var_3C, 00422568h
004D7F63  mov var_5C, 0042239Ch
004D7FAE  mov var_7C, 00422594h
004D8008  mov var_9C, 004225C4h
004D8065  mov var_BC, 00420F18h
004D80BE  mov var_DC, 004225ECh
004D811B  mov var_FC, 00422614h
004D8178  mov var_11C, 00422640h
004D81D5  mov var_13C, 00422660h
004D8232  mov var_15C, 0042268Ch
004D828F  mov var_17C, 004226B8h
004D82EC  mov var_19C, 004226E8h
004D8349  mov var_1BC, 00422720h
004D83BC  mov var_1DC, 0041DD20h
004D8419  mov var_1FC, 0041D8B8h
004D8476  mov var_21C, 0041C678h
004D84D3  mov var_23C, 00419DD8h
004D8530  mov var_25C, 0041DA18h
004D858D  mov var_27C, 00422740h
004D85F9  mov var_29C, 00422768h
```


## Complemento semântico — timers e despacho de cálculo

- 004B8C80: desabilita timer +308 (004B8D23), sai se campo +36 = 0 (004B8D7F). Calcula DateDiff("s", global 004DC284, Me+44) em 004B8DD0; IDIV 60 em 004B8DFC/004B8E1A, converte quociente e resto a I2, formata os dois com StrZero e concatena ":" (004B8E5D/004B8EA4). Caminho de atualização/SQL após a contagem ainda parcial. Helper TextoContagemInicio publicado.
- 004C1220: Me+78 (DWORD). Tipo 2 segue 004C12C6, tipos 3/4 seguem 004C132A, demais saem. A comparação com global 004DC280 é feita nos dois ramos, mas ambos os lados de cada comparação chamam o mesmo slot (+784 para tipo 2; +794 para 3/4). Helper SlotCalcValores devolve somente o offset. A identificação do método efetivo e as fórmulas de premiação continuam pendentes.

## Revisão prioritária

Consultar [REVISAO_PRIORITARIA_ESTADO.md](REVISAO_PRIORITARIA_ESTADO.md) para os recortes de Form_Load, tmrHora_Timer, IniciaRodada, AtuInfoRodada e FinalizarRodada, bem como os nove parâmetros de Form_Load e 56 constantes de cálculo verificadas.


## Revisão posterior

- [CALCVALORES_ANALISE.md](CALCVALORES_ANALISE.md): fórmulas e conversões Currency das oito rotinas.
- [COM_VTABLE_SLOTS.md](COM_VTABLE_SLOTS.md): métodos COM dos timers, ADO e fluxo de finalização.
- [INICIA_FINALIZA_RODADA.md](INICIA_FINALIZA_RODADA.md): Form_Load, gate de IniciaRodada e processamento de ganhadores em FinalizarRodada.
- [basTimerComSlotsRecuperados.bas](basTimerComSlotsRecuperados.bas): wrappers isolados dos métodos Timer/Label/TextBox/Recordset.
- [basFinalizaRodadaClienteRecuperado.bas](basFinalizaRodadaClienteRecuperado.bas): montagem offline do UPDATE de Jogador.Premios.


## Revisão de agenda e consultas

Quatro novos recortes: Form_Unload (004B6F90), VerRodadaJogoValido (004CFD50), ProxSorteio (004D5EC0) e ProximaProgramacao (004D6DA0); ver [relatório](REVISAO_AGENDA_CONSULTAS.md) e [fonte](basAgendaEstadoRecuperado.bas). Inclui refinamento da concatenação do título de Form_Load e hipótese chkEnviarEmail, sem afirmar nomes de DISPIDs ainda não confirmados.


## Revisão de eventos visuais e binders auxiliares

[REVISAO_EVENTOS_VISUAIS_BINDERS.md](REVISAO_EVENTOS_VISUAIS_BINDERS.md): recortes dos oito procedimentos 004B1690, 004B3B00, 004BCDF0, 004BF5E0, 004CE2B0, 004D38A0, 004D4230 e 004D64C0. [basEventosVisuaisRecuperados.bas](basEventosVisuaisRecuperados.bas) contém formatação, gates, argumentos de comandos e chamadas aos controles próprios em mocks. Não são corpos integrais. A comparação com TypeLib confirma Bilhete.Inicializa/NumerosCartela e Painel.ZeraPainel já mapeados nos OCXs.


## Revisão do ciclo e metadados

Consultar [REVISAO_CICLO_METADADOS.md](REVISAO_CICLO_METADADOS.md): seis recortes de ciclo (004B0730, 004B2140, 004B2610, 004BE0F0, 004CD2C0, 004CDC20) e classificação corrigida de 004D7D70 como rotina executável de registro de nomes e referências, com [26 campos comprovados](../../03_CONTRATOS/FORM_VARIAVEIS_NATIVAS.csv). O novo catálogo supera os nomes e tipos provisórios dos flags. O consumidor de 004DC038 permanece não confirmado.
