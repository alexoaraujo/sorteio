# PROGRAMACAO — reconstrução incremental por VA

Export de referência: [frmProgramacao.frm](https://github.com/alexoaraujo/sorteio/blob/decompiler/decompiler/02_CODIGO_RECUPERADO/frmProgramacao.frm) (blob 42e535ab11414f132102f91edf6b1a81dade9f61). 19 entradas. O bloco abaixo é um índice analítico de chamadas e efeitos, não a tradução integral, não uma sequência executável e não prova de CFG. Chamadas em ramos distintos aparecem na ordem do endereço. Slots COM sem receptor resolvido são candidatos apenas. Os endereços estão nos mapas PE verificados da etapa anterior. Nenhum código de produção executado.

## 00490BB0 — cboTipoRodada_KeyPress

Export: `cboTipoRodada_UnknownEvent_10`, linha 9027; próxima entrada conhecida 490F00; 230 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 00490C8B / 00490C99. Identificação pelo contexto, não pelo nome do export.

```text
00490CAF  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
00490C15  call [004010F8h] ; __vbaOnError
00490C70  call [0040137Ch] ; __vbaLateIdSt
00490D0D  call [004012DCh] ; rtcErrObj
00490D5C  call [004012DCh] ; rtcErrObj
00490E6A  call [0040107Ch] ; __vbaResume
00490E7B  call [0040107Ch] ; __vbaResume
00490E81  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  00490C02  n=1
+0000036C  00490C5E  n=1
+0000001C  00490D89  n=1
+00000044  00490DF0  n=1
+00000008  00490EDA  n=1
; referências a strings (endereços apenas; sem valores de configuração)
00490C8B  mov edx, 00419314h
00490C99  mov edx, 00418510h
```

## 00490F00 — cmdApagar_Click

Export: `cmdApagar_UnknownEvent_9`, linha 886; próxima entrada conhecida 4913F0; 330 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 0049117E / 0049118C. Identificação pelo contexto, não pelo nome do export.

```text
004911A2  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
00490F65  call [004010F8h] ; __vbaOnError
00490F72  call [00401270h] ; rtcBeep
00490FED  call [004010F4h] ; rtcMsgBox
00491046  call [00401278h] ; __vbaDateVar
0049105D  call [00401278h] ; __vbaDateVar
00491163  call [0040137Ch] ; __vbaLateIdSt
00491200  call [004012DCh] ; rtcErrObj
0049124F  call [004012DCh] ; rtcErrObj
0049135D  call [0040107Ch] ; __vbaResume
0049136E  call [0040107Ch] ; __vbaResume
00491374  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  00490F52  n=1
+00000738  00491080  n=1
+000002FC  00491096  n=1
+00000054  004910C1  n=1
+00000394  00491151  n=1
+0000001C  0049127C  n=1
+00000044  004912E3  n=1
+00000008  004913CE  n=1
; referências a strings (endereços apenas; sem valores de configuração)
00490F9B  mov var_88, 0041CFE8h
00490FBE  mov var_78, 0041CF9Ch
0049117E  mov edx, 0041CF78h
0049118C  mov edx, 00418510h
```

## 004913F0 — cmdAtualizar_Click

Export: `cmdAtualizar_UnknownEvent_9`, linha 9260; próxima entrada conhecida 493D60; 2636 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 00493A86 / 00493A94. Identificação pelo contexto, não pelo nome do export.

```text
0049162C  call 004833F0h
004916DB  call 004833F0h
00493AAA  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
00491455  call [004010F8h] ; __vbaOnError
00491462  call [00401270h] ; rtcBeep
004914E6  call [004010F4h] ; rtcMsgBox
00491533  call [004011A8h] ; __vbaI2I4
004915C5  call [004011D4h] ; __vbaLateIdCallLd
004915DA  call [0040126Ch] ; __vbaVarCat
00491604  call [004011D4h] ; __vbaLateIdCallLd
00491612  call [0040126Ch] ; __vbaVarCat
00491619  call [00401278h] ; __vbaDateVar
0049166B  call [004011D4h] ; __vbaLateIdCallLd
00491683  call [0040126Ch] ; __vbaVarCat
004916B0  call [004011D4h] ; __vbaLateIdCallLd
004916C1  call [0040126Ch] ; __vbaVarCat
004916C8  call [00401278h] ; __vbaDateVar
0049179B  call [0040126Ch] ; __vbaVarCat
004917B0  call [0040126Ch] ; __vbaVarCat
004917C5  call [0040126Ch] ; __vbaVarCat
004917DA  call [0040126Ch] ; __vbaVarCat
004917E5  call [00401268h] ; __vbaStrVarVal
004938F6  call [00401110h] ; rtcDoEvents
0049397D  call [004011A8h] ; __vbaI2I4
004939D8  call [00401270h] ; rtcBeep
00493A59  call [004010F4h] ; rtcMsgBox
00493B08  call [004012DCh] ; rtcErrObj
00493B57  call [004012DCh] ; rtcErrObj
00493C65  call [0040107Ch] ; __vbaResume
00493C76  call [0040107Ch] ; __vbaResume
00493C7C  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  00491442  n=1
+000000A4  00491543  n=2
+0000034C  004915AF  n=1
+00000354  004915EE  n=1
+00000398  00491652  n=1
+00000358  00491697  n=1
+00000040  004917FB  n=1
+0000013C  004918E8  n=1
+00000034  00491970  n=1
+00000050  004919C7  n=2
+00000098  00491A3C  n=1
+0000004C  00491B0A  n=11
+00000030  00491BAA  n=11
+00000054  00491C07  n=11
+00000028  00491CA7  n=11
+0000002C  00491D3A  n=11
+00000044  00493892  n=2
+00000090  00493912  n=1
+0000001C  00493B84  n=1
+00000008  00493D47  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049148B  mov var_148, 0041CFE8h
004914AE  mov var_138, 0041D014h
0049173D  mov var_148, 0041D064h
00491751  mov var_158, 0041D0B8h
00491765  mov var_178, 0041A750h
00491B54  mov var_148, 0041C864h
00491C51  mov var_138, 0041D0ECh
00491DFF  mov var_148, 00419D84h
00491EFC  mov var_138, 00419D84h
004920AA  mov var_148, 00419DC0h
004921A7  mov var_138, 00419DC0h
00492355  mov var_148, 00419DF4h
00492452  mov var_138, 00419DF4h
00492600  mov var_148, 00419E0Ch
004926FD  mov var_138, 00419E0Ch
004928AB  mov var_148, 00419E64h
004929A8  mov var_138, 00419E64h
00492B56  mov var_148, 00419EB4h
00492C53  mov var_138, 00419EB4h
00492E01  mov var_148, 00419E90h
```

## 00493D60 — cmdChecaInconsistencia_Click

Export: `cmdChecaInconsistencia_UnknownEvent_9`, linha 2961; próxima entrada conhecida 494A40; 855 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004947A2 / 004947B0. Identificação pelo contexto, não pelo nome do export.

```text
004947C6  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
00493DC5  call [004010F8h] ; __vbaOnError
00493DF0  call [00401278h] ; __vbaDateVar
00493E30  call [004011D4h] ; __vbaLateIdCallLd
00493E3A  call [00401120h] ; __vbaBoolVar
00493E66  call [004011D4h] ; __vbaLateIdCallLd
00493E70  call [00401120h] ; __vbaBoolVar
00493EDA  call [00401044h] ; __vbaLateIdCall
00493F26  call [004011D4h] ; __vbaLateIdCallLd
00493F30  call [00401120h] ; __vbaBoolVar
00493F64  call [00401238h] ; __vbaDateStr
00493FF7  call [004011D4h] ; __vbaLateIdCallLd
00494001  call [004011C4h] ; __vbaCastObjVar
00494017  call [004011D4h] ; __vbaLateIdCallLd
00494021  call [004011C4h] ; __vbaCastObjVar
00494037  call [004011D4h] ; __vbaLateIdCallLd
0049406E  call [004010A4h] ; rtcDateDiff
0049407B  call [004012E8h] ; __vbaI4Var
00494420  call [004011D4h] ; __vbaLateIdCallLd
0049442A  call [004011C4h] ; __vbaCastObjVar
00494440  call [004011D4h] ; __vbaLateIdCallLd
0049444A  call [004011C4h] ; __vbaCastObjVar
00494460  call [004011D4h] ; __vbaLateIdCallLd
0049446A  call [00401278h] ; __vbaDateVar
004944B3  call [00401044h] ; __vbaLateIdCall
004945D9  call [0040137Ch] ; __vbaLateIdSt
0049461E  call [0040100Ch] ; __vbaStrI2
00494630  call [00401084h] ; __vbaStrCat
00494646  call [00401254h] ; rtcVarBstrFromAnsi
0049466C  call [0040126Ch] ; __vbaVarCat
00494681  call [0040126Ch] ; __vbaVarCat
0049468C  call [00401268h] ; __vbaStrVarVal
00494787  call [0040137Ch] ; __vbaLateIdSt
00494824  call [004012DCh] ; rtcErrObj
00494879  call [004012DCh] ; rtcErrObj
0049498D  call [0040107Ch] ; __vbaResume
0049499E  call [0040107Ch] ; __vbaResume
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  00493DB2  n=1
+0000038C  00493E1A  n=6
+00000100  00494176  n=2
+000000AC  0049435A  n=1
+000002FC  004944FA  n=2
+00000054  00494525  n=2
+00000394  004945C7  n=2
+0000001C  004948A6  n=1
+00000044  00494910  n=1
+00000008  00494A1A  n=1
; referências a strings (endereços apenas; sem valores de configuração)
00493F5F  push 0041D190h
00493F7F  mov var_94, 0041C864h
00494062  push 0041893Ch
004940F5  mov var_94, 0041D1A8h
004941F6  mov var_94, 0041D1A8h
004943A8  mov var_94, 0041C864h
00494614  push 0041D1D0h
0049464C  mov var_94, 0041D1DCh
004947A2  mov edx, 0041D150h
004947B0  mov edx, 00418510h
```

## 00494A40 — cmdFechar_Click

Export: `cmdFechar_UnknownEvent_9`, linha 11899; próxima entrada conhecida 494DD0; 241 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 00494B63 / 00494B71. Identificação pelo contexto, não pelo nome do export.

```text
00494B87  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
00494AA5  call [004010F8h] ; __vbaOnError
00494BE5  call [004012DCh] ; rtcErrObj
00494C34  call [004012DCh] ; rtcErrObj
00494D42  call [0040107Ch] ; __vbaResume
00494D53  call [0040107Ch] ; __vbaResume
00494D59  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  00494A92  n=1
+00000010  00494B0D  n=1
+0000001C  00494C61  n=1
+00000044  00494CC8  n=1
+00000008  00494DB2  n=1
; referências a strings (endereços apenas; sem valores de configuração)
00494B63  mov edx, 00419C4Ch
00494B71  mov edx, 00418510h
```

## 00494DD0 — cmdProcessar_Click

Export: `cmdProcessar_UnknownEvent_9`, linha 1219; próxima entrada conhecida 496850; 1739 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004965B1 / 004965BF. Identificação pelo contexto, não pelo nome do export.

```text
004952EC  call 004AE990h
004965D5  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
00494E35  call [004010F8h] ; __vbaOnError
00494E79  call [004011D4h] ; __vbaLateIdCallLd
00494E8E  call [0040126Ch] ; __vbaVarCat
00494EB8  call [004011D4h] ; __vbaLateIdCallLd
00494EC9  call [0040126Ch] ; __vbaVarCat
00494ED0  call [00401278h] ; __vbaDateVar
00494F48  call [004011D4h] ; __vbaLateIdCallLd
00494F5D  call [0040126Ch] ; __vbaVarCat
00494F87  call [004011D4h] ; __vbaLateIdCallLd
00494F98  call [0040126Ch] ; __vbaVarCat
00494F9F  call [00401278h] ; __vbaDateVar
00495030  call [0040124Ch] ; __vbaLateIdStAd
004950B0  call [004011D4h] ; __vbaLateIdCallLd
004950C5  call [00401080h] ; __vbaVarCmpNe
004950EF  call [004011D4h] ; __vbaLateIdCallLd
00495107  call [004012F0h] ; __vbaVarCmpEq
00495115  call [00401204h] ; __vbaVarAnd
0049511C  call [0040113Ch] ; __vbaBoolVarNull
00495165  call [00401270h] ; rtcBeep
004951EF  call [004010F4h] ; rtcMsgBox
00495258  call [00401044h] ; __vbaLateIdCall
004952A4  call [004011E0h] ; __vbaRedim
004952DF  call [00401168h] ; __vbaVarZero
00495305  call [00401154h] ; __vbaErase
00495314  call [00401084h] ; __vbaStrCat
00495547  call [0040100Ch] ; __vbaStrI2
0049555E  call [00401084h] ; __vbaStrCat
004955EA  call [004012C0h] ; rtcImmediateIf
00495648  call [0040126Ch] ; __vbaVarCat
00495664  call [004012C0h] ; rtcImmediateIf
00495675  call [00401268h] ; __vbaStrVarVal
00495852  call [004011D4h] ; __vbaLateIdCallLd
00495954  call [004011D4h] ; __vbaLateIdCallLd
00495A56  call [004011D4h] ; __vbaLateIdCallLd
00495B58  call [004011D4h] ; __vbaLateIdCallLd
00495C5A  call [004011D4h] ; __vbaLateIdCallLd
; escritas candidatas de campos (receptor a confirmar, até 12)
00495514  mov [eax+0000003Ah], dx
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  00494E22  n=1
+0000039C  00494E63  n=1
+00000384  00494EA2  n=1
+000003A0  00494F32  n=1
+00000388  00494F71  n=1
+0000038C  0049501E  n=2
+0000036C  0049509A  n=2
+0000035C  004950D9  n=3
+000000C0  00495356  n=2
+00000050  004953CC  n=1
+00000078  004954B8  n=1
+00000308  00495528  n=1
+00000054  0049568B  n=1
+00000100  004957CD  n=11
+00000364  0049593E  n=1
+00000368  00495A40  n=1
+00000374  00495B42  n=1
+00000360  00495C44  n=1
+00000370  00495D46  n=1
+00000378  00495E48  n=1
+000000AC  00496286  n=1
+00000380  004962EE  n=1
+000000D4  0049642F  n=1
+0000001C  004966B2  n=1
+00000044  0049671C  n=1
+00000008  00496831  n=1
; referências a strings (endereços apenas; sem valores de configuração)
00495191  mov var_D4, 0041CFE8h
004951B4  mov var_C4, 0041D22Ch
0049530B  push 0041D294h
00495559  push 0041D2A8h
00495594  mov var_D4, 0041893Ch
0049574C  mov var_C4, 0041D0ECh
0049581B  mov var_C4, 00419D84h
0049591D  mov var_C4, 00419DC0h
00495A1F  mov var_C4, 00419DF4h
00495B21  mov var_C4, 00419E0Ch
00495C23  mov var_C4, 00419E64h
00495D25  mov var_C4, 00419EB4h
00495E27  mov var_C4, 00419E90h
00495F29  mov var_C4, 00419DD8h
0049603F  mov var_C4, 00419EF8h
00496122  mov var_C4, 0041D0FCh
00496337  push 0041D2BCh
0049641B  push 0041C864h
00496526  mov var_D4, 0041CFE8h
00496549  mov var_C4, 0041D2DCh
```

## 00496850 — cmdVisualizar_Click

Export: `cmdVisualizar_UnknownEvent_9`, linha 8058; próxima entrada conhecida 4975C0; 966 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004972F2 / 00497300. Identificação pelo contexto, não pelo nome do export.

```text
00497316  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004968B5  call [004010F8h] ; __vbaOnError
004968FB  call [004011D4h] ; __vbaLateIdCallLd
00496937  call [00401094h] ; rtcVarFromFormatVar
00496963  call [004011D4h] ; __vbaLateIdCallLd
004969AB  call [00401094h] ; rtcVarFromFormatVar
004969D7  call [004011D4h] ; __vbaLateIdCallLd
00496A1F  call [00401094h] ; rtcVarFromFormatVar
00496A4B  call [004011D4h] ; __vbaLateIdCallLd
00496A93  call [00401094h] ; rtcVarFromFormatVar
00496AC2  call [0040126Ch] ; __vbaVarCat
00496AD7  call [0040126Ch] ; __vbaVarCat
00496ADE  call [00401278h] ; __vbaDateVar
00496AEA  call [0040119Ch] ; __vbaDateR8
00496B19  call [0040126Ch] ; __vbaVarCat
00496B2E  call [0040126Ch] ; __vbaVarCat
00496B35  call [00401278h] ; __vbaDateVar
00496B41  call [0040119Ch] ; __vbaDateR8
00496C92  call [0040137Ch] ; __vbaLateIdSt
00496CDB  call [004011D4h] ; __vbaLateIdCallLd
00496D25  call [0040137Ch] ; __vbaLateIdSt
00496D71  call [004011D4h] ; __vbaLateIdCallLd
00496DBB  call [0040137Ch] ; __vbaLateIdSt
00496E07  call [004011D4h] ; __vbaLateIdCallLd
00496E51  call [0040137Ch] ; __vbaLateIdSt
00496E9D  call [004011D4h] ; __vbaLateIdCallLd
00496EE7  call [0040137Ch] ; __vbaLateIdSt
00496F32  call [00401044h] ; __vbaLateIdCall
00496F6E  call [004011D4h] ; __vbaLateIdCallLd
00496F7C  call [00401268h] ; __vbaStrVarVal
00496F92  call [00401010h] ; rtcSaveSetting
00496FDD  call [004011D4h] ; __vbaLateIdCallLd
00496FEB  call [00401268h] ; __vbaStrVarVal
00497001  call [00401010h] ; rtcSaveSetting
0049704C  call [004011D4h] ; __vbaLateIdCallLd
0049705A  call [00401268h] ; __vbaStrVarVal
00497070  call [00401010h] ; rtcSaveSetting
; escritas candidatas de campos (receptor a confirmar, até 12)
00496CAB  mov [eax+00000038h], 0000h
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004968A2  n=1
+0000034C  004968E5  n=4
+00000354  0049694A  n=3
+00000398  004969BE  n=3
+00000358  00496A32  n=3
+00000738  00496B64  n=1
+0000073C  00496C22  n=2
+00000350  00496C80  n=2
+0000039C  00496D13  n=1
+00000384  00496DA9  n=1
+000003A0  00496E3F  n=1
+00000388  00496ED5  n=1
+0000035C  00496F20  n=1
+0000038C  0049714A  n=1
+00000308  00497226  n=1
+00000054  00497251  n=1
+0000001C  004973F0  n=1
+00000044  00497457  n=1
+00000008  004975A1  n=1
; referências a strings (endereços apenas; sem valores de configuração)
00496904  mov var_140, 0041D33Ch
0049696C  mov var_160, 0041D358h
004969E0  mov var_170, 0041D33Ch
00496A54  mov var_190, 0041D358h
00496C2F  mov var_140, 0041D370h
00496F83  push 0041D3BCh
00496F88  push 0041D3A0h
00496F8D  push 0041D390h
00496FF2  push 0041D3D4h
00496FF7  push 0041D3A0h
00496FFC  push 0041D390h
00497061  push 0041D3ECh
00497066  push 0041D3A0h
0049706B  push 0041D390h
004970D0  push 0041D400h
004970D5  push 0041D3A0h
004970DA  push 0041D390h
004971A4  mov var_140, 0041D414h
004972F2  mov edx, 0041D310h
00497300  mov edx, 00418510h
```

## 004975C0 — Form_Load

Export: `Form_Load`, linha 4216; próxima entrada conhecida 499870; 2273 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004995EA / 004995F8. Identificação pelo contexto, não pelo nome do export.

```text
00497650  call 00481A90h
0049960E  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
00497625  call [004010F8h] ; __vbaOnError
0049763B  call [0040135Ch] ; __vbaCastObj
004976BE  call [004012ECh] ; rtcGetSetting
004976D5  call [0040118Ch] ; __vbaStrCmp
0049770D  call [004012F8h] ; rtcGetDateVar
00497745  call [004012ECh] ; rtcGetSetting
00497795  call [0040137Ch] ; __vbaLateIdSt
00497807  call [004012ECh] ; rtcGetSetting
00497857  call [0040137Ch] ; __vbaLateIdSt
0049787A  call [004012F8h] ; rtcGetDateVar
00497894  call [004010A0h] ; rtcDateAdd
004978CC  call [004012ECh] ; rtcGetSetting
0049791C  call [0040137Ch] ; __vbaLateIdSt
00497992  call [004012ECh] ; rtcGetSetting
004979E2  call [0040137Ch] ; __vbaLateIdSt
00497A0A  call [004012F8h] ; rtcGetDateVar
00497A50  call [0040137Ch] ; __vbaLateIdSt
00497AC6  call [0040137Ch] ; __vbaLateIdSt
00497AE0  call [004012F8h] ; rtcGetDateVar
00497AFA  call [004010A0h] ; rtcDateAdd
00497B40  call [0040137Ch] ; __vbaLateIdSt
00497BC0  call [0040137Ch] ; __vbaLateIdSt
00497C26  call [004012ECh] ; rtcGetSetting
00497C76  call [0040137Ch] ; __vbaLateIdSt
00497CDE  call [004012ECh] ; rtcGetSetting
00497D2E  call [0040137Ch] ; __vbaLateIdSt
00497D96  call [004012ECh] ; rtcGetSetting
00497DE6  call [0040137Ch] ; __vbaLateIdSt
00497E4E  call [004012ECh] ; rtcGetSetting
00497E9E  call [0040137Ch] ; __vbaLateIdSt
00497F06  call [004012ECh] ; rtcGetSetting
00497F56  call [0040137Ch] ; __vbaLateIdSt
00497FBE  call [004012ECh] ; rtcGetSetting
0049800E  call [0040137Ch] ; __vbaLateIdSt
00498076  call [004012ECh] ; rtcGetSetting
004980C6  call [0040137Ch] ; __vbaLateIdSt
; escritas candidatas de campos (receptor a confirmar, até 12)
004981A0  mov [edx+0000003Ah], 0000h
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  00497612  n=1
+0000034C  00497783  n=2
+00000354  00497845  n=2
+00000398  0049790A  n=2
+00000358  004979D0  n=2
+0000035C  00497C64  n=1
+00000364  00497D1C  n=1
+00000368  00497DD4  n=1
+00000374  00497E8C  n=1
+00000360  00497F44  n=1
+0000036C  00497FFC  n=1
+00000370  004980B4  n=1
+00000378  0049816C  n=1
+00000308  004981B6  n=1
+00000054  004981E1  n=2
+00000738  00498283  n=1
+000002FC  00498299  n=1
+00000028  004983E0  n=12
+00000050  00498439  n=1
+00000030  004984DA  n=1
+0000004C  0049854C  n=11
+00000048  004985EE  n=11
+0000001C  004996E8  n=1
+00000044  0049974F  n=1
+00000008  0049984E  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004976AF  push 0041D3BCh
004976B4  push 0041D3A0h
004976B9  push 0041D390h
00497736  push 0041D3BCh
0049773B  push 0041D3A0h
00497740  push 0041D390h
004977BE  mov var_80, 0041D444h
004977F8  push 0041D3D4h
004977FD  push 0041D3A0h
00497802  push 0041D390h
0049788B  push 0041AC14h
004978BD  push 0041D3ECh
004978C2  push 0041D3A0h
004978C7  push 0041D390h
00497949  mov var_80, 0041D45Ch
00497983  push 0041D400h
00497988  push 0041D3A0h
0049798D  push 0041D390h
00497A6F  mov var_80, 0041D444h
00497AF1  push 0041AC14h
```

## 00499870 — Form_Unload

Export: `Form_Unload`, linha 6492; próxima entrada conhecida 499ED0; 458 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 00499C5F / 00499C6D. Identificação pelo contexto, não pelo nome do export.

```text
00499C83  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004998D5  call [004010F8h] ; __vbaOnError
00499905  call [004011D4h] ; __vbaLateIdCallLd
00499913  call [00401268h] ; __vbaStrVarVal
00499929  call [00401010h] ; rtcSaveSetting
00499974  call [004011D4h] ; __vbaLateIdCallLd
00499982  call [00401268h] ; __vbaStrVarVal
00499998  call [00401010h] ; rtcSaveSetting
004999E3  call [004011D4h] ; __vbaLateIdCallLd
004999F1  call [00401268h] ; __vbaStrVarVal
00499A07  call [00401010h] ; rtcSaveSetting
00499A52  call [004011D4h] ; __vbaLateIdCallLd
00499A60  call [00401268h] ; __vbaStrVarVal
00499A76  call [00401010h] ; rtcSaveSetting
00499AC1  call [004011D4h] ; __vbaLateIdCallLd
00499ACF  call [00401268h] ; __vbaStrVarVal
00499AE5  call [00401010h] ; rtcSaveSetting
00499B30  call [004011D4h] ; __vbaLateIdCallLd
00499B3E  call [00401268h] ; __vbaStrVarVal
00499B54  call [00401010h] ; rtcSaveSetting
00499B9F  call [004011D4h] ; __vbaLateIdCallLd
00499BAD  call [00401268h] ; __vbaStrVarVal
00499BC3  call [00401010h] ; rtcSaveSetting
00499C0E  call [004011D4h] ; __vbaLateIdCallLd
00499C1C  call [00401268h] ; __vbaStrVarVal
00499C32  call [00401010h] ; rtcSaveSetting
00499CE1  call [004012DCh] ; rtcErrObj
00499D30  call [004012DCh] ; rtcErrObj
00499E3E  call [0040107Ch] ; __vbaResume
00499E4F  call [0040107Ch] ; __vbaResume
00499E55  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  004998C2  n=1
+0000035C  004998EF  n=1
+00000364  0049995E  n=1
+00000368  004999CD  n=1
+00000374  00499A3C  n=1
+00000360  00499AAB  n=1
+0000036C  00499B1A  n=1
+00000370  00499B89  n=1
+00000378  00499BF8  n=1
+0000001C  00499D5D  n=1
+00000044  00499DC4  n=1
+00000008  00499EAE  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049991A  push 00419D84h
0049991F  push 0041D3A0h
00499924  push 0041D390h
00499989  push 00419DC0h
0049998E  push 0041D3A0h
00499993  push 0041D390h
004999F8  push 00419DF4h
004999FD  push 0041D3A0h
00499A02  push 0041D390h
00499A67  push 00419E0Ch
00499A6C  push 0041D3A0h
00499A71  push 0041D390h
00499AD6  push 0041D474h
00499ADB  push 0041D3A0h
00499AE0  push 0041D390h
00499B45  push 00419DD8h
00499B4A  push 0041D3A0h
00499B4F  push 0041D390h
00499BB4  push 00419EB4h
00499BB9  push 0041D3A0h
```

## 00499ED0 — grd_AfterDelete

Export: `grd_UnknownEvent_C`, linha 7179; próxima entrada conhecida 49A3F0; 346 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 0049A168 / 0049A176. Identificação pelo contexto, não pelo nome do export.

```text
0049A18C  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
00499F35  call [004010F8h] ; __vbaOnError
00499F89  call [0040100Ch] ; __vbaStrI2
00499FA0  call [00401084h] ; __vbaStrCat
0049A029  call [004012C0h] ; rtcImmediateIf
0049A081  call [0040126Ch] ; __vbaVarCat
0049A09D  call [004012C0h] ; rtcImmediateIf
0049A0AE  call [00401268h] ; __vbaStrVarVal
0049A1EA  call [004012DCh] ; rtcErrObj
0049A239  call [004012DCh] ; rtcErrObj
0049A347  call [0040107Ch] ; __vbaResume
0049A358  call [0040107Ch] ; __vbaResume
0049A35E  call [004010E0h] ; __vbaExitProc
; escritas candidatas de campos (receptor a confirmar, até 12)
00499F56  mov [ecx+0000003Ah], ax
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  00499F22  n=1
+00000308  00499F6A  n=1
+00000054  0049A0C4  n=1
+0000001C  0049A266  n=1
+00000044  0049A2CD  n=1
+00000008  0049A3C9  n=1
; referências a strings (endereços apenas; sem valores de configuração)
00499F9B  push 0041D2A8h
00499FD3  mov var_B8, 0041893Ch
0049A168  mov edx, 0041D684h
0049A176  mov edx, 00418510h
```

## 0049A3F0 — grd_HeadClick

Export: `grd_UnknownEvent_14`, linha 7528; próxima entrada conhecida 49A830; 311 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 0049A5C4 / 0049A5D2. Identificação pelo contexto, não pelo nome do export.

```text
0049A5E8  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0049A455  call [004010F8h] ; __vbaOnError
0049A4CF  call [004011D4h] ; __vbaLateIdCallLd
0049A4D9  call [004011C4h] ; __vbaCastObjVar
0049A4EF  call [004011D4h] ; __vbaLateIdCallLd
0049A4F9  call [004011C4h] ; __vbaCastObjVar
0049A50F  call [004011D4h] ; __vbaLateIdCallLd
0049A646  call [004012DCh] ; rtcErrObj
0049A695  call [004012DCh] ; rtcErrObj
0049A7A3  call [0040107Ch] ; __vbaResume
0049A7B4  call [0040107Ch] ; __vbaResume
0049A7BA  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  0049A442  n=1
+0000038C  0049A4B9  n=1
+000000D4  0049A53A  n=1
+0000001C  0049A6C2  n=1
+00000044  0049A729  n=1
+00000008  0049A817  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049A5C4  mov edx, 0041D6A8h
0049A5D2  mov edx, 00418510h
```

## 0049A830 — txtQt_BolaMaxima_LostFocus

Export: `txtQt_BolaMaxima_UnknownEvent_1`, linha 3819; próxima entrada conhecida 49AE30; 394 labels no intervalo.

Validação de Qt_BolaMaxima: mensagens para abaixo de 15 e acima de 90; mutações exatas e foco pendentes.

Contexto de erro: 0049ABC0 / 0049ABCE. Identificação pelo contexto, não pelo nome do export.

```text
0049ABE4  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0049A895  call [004010F8h] ; __vbaOnError
0049A8D2  call [004011D4h] ; __vbaLateIdCallLd
0049A8EE  call [004013B0h] ; rtcR8ValFromBstr
0049A8F4  call [00401140h] ; __vbaFpR8
0049A96A  call [00401270h] ; rtcBeep
0049A9E8  call [004010F4h] ; rtcMsgBox
0049AA33  call [004011D4h] ; __vbaLateIdCallLd
0049AA4F  call [004013B0h] ; rtcR8ValFromBstr
0049AA55  call [00401140h] ; __vbaFpR8
0049AACB  call [00401270h] ; rtcBeep
0049AB49  call [004010F4h] ; rtcMsgBox
0049ABA2  call [00401044h] ; __vbaLateIdCall
0049AC42  call [004012DCh] ; rtcErrObj
0049AC91  call [004012DCh] ; rtcErrObj
0049AD9F  call [0040107Ch] ; __vbaResume
0049ADB0  call [0040107Ch] ; __vbaResume
0049ADB6  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  0049A882  n=1
+00000360  0049A8BC  n=3
+0000001C  0049ACBE  n=1
+00000044  0049AD25  n=1
+00000008  0049AE10  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049A993  mov var_8C, 0041CFE8h
0049A9B6  mov var_7C, 0041D704h
0049AAF4  mov var_8C, 0041CFE8h
0049AB17  mov var_7C, 0041D76Ch
0049ABC0  mov edx, 0041D6C8h
0049ABCE  mov edx, 00418510h
```

## 0049AE30 — txtVl_Bingo_KeyPress

Export: `txtVl_Bingo_UnknownEvent_11`, linha 6953; próxima entrada conhecida 49B170; 223 labels no intervalo.

Encaminha KeyAscii ByRef a Me+72C em 0049AEAF; implementação desse slot não resolvida.

Contexto de erro: 0049AEFD / 0049AF0B. Identificação pelo contexto, não pelo nome do export.

```text
0049AF21  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0049AE95  call [004010F8h] ; __vbaOnError
0049AF7F  call [004012DCh] ; rtcErrObj
0049AFCE  call [004012DCh] ; rtcErrObj
0049B0DC  call [0040107Ch] ; __vbaResume
0049B0ED  call [0040107Ch] ; __vbaResume
0049B0F3  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  0049AE82  n=1
+0000072C  0049AEAF  n=1
+0000001C  0049AFFB  n=1
+00000044  0049B062  n=1
+00000008  0049B14C  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049AEFD  mov edx, 00419FB8h
0049AF0B  mov edx, 00418510h
```

## 0049B170 — txtVl_Cartela_KeyPress

Export: `txtVl_Cartela_UnknownEvent_11`, linha 7842; próxima entrada conhecida 49B490; 213 labels no intervalo.

KeyPress: ponto -> vírgula, ByRef; helper publicado.

Contexto de erro: 0049B219 / 0049B227. Identificação pelo contexto, não pelo nome do export.

```text
0049B23D  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0049B1D5  call [004010F8h] ; __vbaOnError
0049B1E7  call [0040105Ch] ; rtcAnsiValueBstr
0049B201  call [0040105Ch] ; rtcAnsiValueBstr
0049B29B  call [004012DCh] ; rtcErrObj
0049B2EA  call [004012DCh] ; rtcErrObj
0049B3F8  call [0040107Ch] ; __vbaResume
0049B409  call [0040107Ch] ; __vbaResume
0049B40F  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  0049B1C2  n=1
+0000001C  0049B317  n=1
+00000044  0049B37E  n=1
+00000008  0049B468  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049B1E2  push 004193D0h
0049B219  mov edx, 00419FE8h
0049B227  mov edx, 00418510h
```

## 0049B490 — txtVl_Linha_KeyPress

Export: `txtVl_Linha_UnknownEvent_11`, linha 660; próxima entrada conhecida 49B7D0; 223 labels no intervalo.

Encaminha KeyAscii ByRef a Me+72C em 0049B50F.

Contexto de erro: 0049B55D / 0049B56B. Identificação pelo contexto, não pelo nome do export.

```text
0049B581  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0049B4F5  call [004010F8h] ; __vbaOnError
0049B5DF  call [004012DCh] ; rtcErrObj
0049B62E  call [004012DCh] ; rtcErrObj
0049B73C  call [0040107Ch] ; __vbaResume
0049B74D  call [0040107Ch] ; __vbaResume
0049B753  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  0049B4E2  n=1
+0000072C  0049B50F  n=1
+0000001C  0049B65B  n=1
+00000044  0049B6C2  n=1
+00000008  0049B7AC  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049B55D  mov edx, 0041A01Ch
0049B56B  mov edx, 00418510h
```

## 0049B7D0 — txtVl_Serie_KeyPress

Export: `txtVl_Serie_UnknownEvent_11`, linha 434; próxima entrada conhecida 49BB10; 223 labels no intervalo.

Encaminha KeyAscii ByRef a Me+72C em 0049B84F.

Contexto de erro: 0049B89D / 0049B8AB. Identificação pelo contexto, não pelo nome do export.

```text
0049B8C1  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0049B835  call [004010F8h] ; __vbaOnError
0049B91F  call [004012DCh] ; rtcErrObj
0049B96E  call [004012DCh] ; rtcErrObj
0049BA7C  call [0040107Ch] ; __vbaResume
0049BA8D  call [0040107Ch] ; __vbaResume
0049BA93  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  0049B822  n=1
+0000072C  0049B84F  n=1
+0000001C  0049B99B  n=1
+00000044  0049BA02  n=1
+00000008  0049BAEC  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049B89D  mov edx, 0041A04Ch
0049B8AB  mov edx, 00418510h
```

## 0049BB10 — Abre_rsGrid

Export: `Proc_10_16_49BB10`, linha 12143; próxima entrada conhecida 49E0A0; 2286 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 0049DD70 / 0049DD7E. Identificação pelo contexto, não pelo nome do export.

```text
0049BEA8  call 004AE990h
0049BF25  call 004AE990h
0049DD94  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0049BB5E  call [004010F8h] ; __vbaOnError
0049BB7C  call [00401278h] ; __vbaDateVar
0049BB91  call [004011ECh] ; __vbaNew
0049BDD5  call [00401198h] ; __vbaVarTstEq
0049BE60  call [004011E0h] ; __vbaRedim
0049BE9B  call [00401168h] ; __vbaVarZero
0049BEC1  call [00401154h] ; __vbaErase
0049BEDD  call [004011E0h] ; __vbaRedim
0049BF18  call [00401168h] ; __vbaVarZero
0049BF3E  call [00401154h] ; __vbaErase
0049BF4E  call [00401084h] ; __vbaStrCat
0049BF64  call [00401084h] ; __vbaStrCat
0049BF7B  call [00401084h] ; __vbaStrCat
0049BF92  call [00401084h] ; __vbaStrCat
0049BFA8  call [00401084h] ; __vbaStrCat
0049BFBF  call [00401084h] ; __vbaStrCat
0049BFD6  call [00401084h] ; __vbaStrCat
0049C1FF  call [004011ECh] ; __vbaNew
0049C2F1  call [004011A8h] ; __vbaI2I4
0049CDEB  call [004011A8h] ; __vbaI2I4
0049D14D  call [00401238h] ; __vbaDateStr
0049D2B3  call [004010A4h] ; rtcDateDiff
0049D2C0  call [004012E8h] ; __vbaI4Var
0049D7F7  call [00401278h] ; __vbaDateVar
0049D826  call [00401110h] ; rtcDoEvents
0049DA22  call [004011A8h] ; __vbaI2I4
0049DA5E  call [0040100Ch] ; __vbaStrI2
0049DA75  call [00401084h] ; __vbaStrCat
0049DB13  call [004012C0h] ; rtcImmediateIf
0049DB74  call [0040126Ch] ; __vbaVarCat
0049DB90  call [004012C0h] ; rtcImmediateIf
0049DBA1  call [00401268h] ; __vbaStrVarVal
0049DCD6  call [0040135Ch] ; __vbaCastObj
0049DD52  call [0040124Ch] ; __vbaLateIdStAd
0049DDF2  call [004012DCh] ; rtcErrObj
0049DE59  call [004012DCh] ; rtcErrObj
; escritas candidatas de campos (receptor a confirmar, até 12)
0049DA2B  mov [ecx+0000003Ah], ax
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  0049BC46  n=3
+000000F0  0049BC9F  n=1
+0000004C  0049BCFE  n=1
+0000005C  0049BD57  n=1
+00000070  0049BDFD  n=2
+000000A0  0049C109  n=2
+00000054  0049C241  n=13
+0000001C  0049C2A1  n=3
+00000028  0049C3F9  n=9
+00000030  0049C5AB  n=1
+00000024  0049C855  n=1
+00000034  0049C95E  n=5
+00000050  0049CBF4  n=2
+00000078  0049CCE0  n=1
+00000038  0049D0CD  n=1
+00000100  0049D39B  n=3
+000000AC  0049D64E  n=1
+00000090  0049D842  n=1
+00000098  0049D977  n=1
+00000068  0049D9DB  n=1
+00000308  0049DA3F  n=1
+00000080  0049DC84  n=1
+0000038C  0049DD40  n=1
+00000044  0049DEF9  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049BDE9  push 0041C90Ch
0049BF44  push 0041C950h
0049BF49  push 0041C98Ch
0049BF76  push 0041B4C8h
0049BF8D  push 0041D7D4h
0049BFD1  push 0041D7ECh
0049CA90  push 0041D1A8h
0049D148  push 0041D190h
0049D1C5  mov var_FC, 0041D0ECh
0049D2A7  push 0041893Ch
0049D31A  mov var_FC, 0041D1A8h
0049D402  mov var_FC, 0041D1A8h
0049D4EA  mov var_FC, 0041D1A8h
0049D6F9  mov var_FC, 0041D0ECh
0049DA70  push 0041D2A8h
0049DAB1  mov var_10C, 0041893Ch
0049DD70  mov edx, 0041C8F0h
0049DD7E  mov edx, 00418510h
```

## 0049E0A0 — Habilitar

Export: `Proc_10_17_49E0A0`, linha 14432; próxima entrada conhecida 49EC60; 841 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 0049EA04 / 0049EA12. Identificação pelo contexto, não pelo nome do export.

```text
0049EA28  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0049E0EE  call [004010F8h] ; __vbaOnError
0049E152  call [0040137Ch] ; __vbaLateIdSt
0049E1C8  call [0040137Ch] ; __vbaLateIdSt
0049E23E  call [0040137Ch] ; __vbaLateIdSt
0049E2B4  call [0040137Ch] ; __vbaLateIdSt
0049E323  call [0040137Ch] ; __vbaLateIdSt
0049E389  call [0040137Ch] ; __vbaLateIdSt
0049E3EF  call [0040137Ch] ; __vbaLateIdSt
0049E455  call [0040137Ch] ; __vbaLateIdSt
0049E4BB  call [0040137Ch] ; __vbaLateIdSt
0049E521  call [0040137Ch] ; __vbaLateIdSt
0049E587  call [0040137Ch] ; __vbaLateIdSt
0049E5ED  call [0040137Ch] ; __vbaLateIdSt
0049E653  call [0040137Ch] ; __vbaLateIdSt
0049E6B9  call [0040137Ch] ; __vbaLateIdSt
0049E71F  call [0040137Ch] ; __vbaLateIdSt
0049E785  call [0040137Ch] ; __vbaLateIdSt
0049E7EB  call [0040137Ch] ; __vbaLateIdSt
0049E851  call [0040137Ch] ; __vbaLateIdSt
0049E8B7  call [0040137Ch] ; __vbaLateIdSt
0049E91D  call [0040137Ch] ; __vbaLateIdSt
0049E983  call [0040137Ch] ; __vbaLateIdSt
0049E9E9  call [0040137Ch] ; __vbaLateIdSt
0049EA86  call [004012DCh] ; rtcErrObj
0049EAD5  call [004012DCh] ; rtcErrObj
0049EBE3  call [0040107Ch] ; __vbaResume
0049EBF4  call [0040107Ch] ; __vbaResume
0049EBFA  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000034C  0049E140  n=1
+00000354  0049E1B6  n=1
+00000398  0049E22C  n=1
+00000358  0049E2A2  n=1
+0000035C  0049E311  n=1
+00000364  0049E377  n=1
+00000368  0049E3DD  n=1
+00000374  0049E443  n=1
+00000360  0049E4A9  n=1
+00000370  0049E50F  n=1
+00000378  0049E575  n=1
+0000036C  0049E5DB  n=1
+0000039C  0049E641  n=1
+00000384  0049E6A7  n=1
+000003A0  0049E70D  n=1
+00000388  0049E773  n=1
+00000380  0049E7D9  n=1
+000003A8  0049E83F  n=1
+0000037C  0049E8A5  n=1
+0000038C  0049E90B  n=1
+000003A4  0049E971  n=1
+00000394  0049E9D7  n=1
+0000001C  0049EB02  n=1
+00000044  0049EB69  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049EA04  mov edx, 0041D82Ch
0049EA12  mov edx, 00418510h
```

## 0049EC60 — Proc_10_18_49EC60

Export: `Proc_10_18_49EC60`, linha 15276; próxima entrada conhecida 49EF10; 194 labels no intervalo.

Tabela de nomes rsGrid, Fl_Definir, Qt_Rodada, qryInsereProgramacao; nome de entrada não confirmado.

```text
; runtime sem operações de limpeza (amostras até 36)
0049ECCC  call [004011E0h] ; __vbaRedim
0049ED45  call [00401168h] ; __vbaVarZero
0049ED90  call [00401168h] ; __vbaVarZero
0049EDE4  call [00401168h] ; __vbaVarZero
0049EE56  call [00401168h] ; __vbaVarZero
0049EE64  call [004011F8h] ; rtcArray
0049EEA1  call [00401154h] ; __vbaErase
; referências a strings (endereços apenas; sem valores de configuração)
0049ECD5  mov var_34, 0041C9D4h
0049ED53  mov var_54, 0041D664h
0049ED96  mov var_74, 0041D2C4h
0049EDF2  mov var_94, 0041D850h
```


## Revisão nativa — geração, persistência e grade

A geração usa Filter por Data (00495356), EOF (004953CC), AddNew condicional (004954B8), atribuições dos campos, Update (00496286), DoEvents (004962D4) e DateAdd("n", intervalo, atual) (00496340). O teste x87 em 00495276–00495281 inclui o limite final; 0049636F retorna ao teste. Fl_HabilitarPreVenda=True e Situacao=0 em 0049602B e 0049610E. O encerramento limpa Filter e ordena por Data (0049642F).

A atualização não repete o DateAdd: formata limites em 0049162C/004916DB, executa DELETE inclusivo via Connection.Execute (004917FB), clona rsGrid (004918E8), percorre EOF e copia onze campos ao Command, Execute (00493892), DoEvents (004938F6), MoveNext (00493912). Transação não comprovada. O helper 004833F0 formata data; não é o próprio executor do DELETE.

Form_Load cria onze parâmetros Input; ver ../../03_CONTRATOS/PROGRAMACAO_PARAMETROS.csv. HeadClick usa Columns(ColIndex).DataField e Sort (0049A53A); ver ../../03_CONTRATOS/GRID_DISPIDS.csv. Os offsets de métodos dispinterface não são slots de interfaces duais. Delete disponível na TypeLib não resolve automaticamente cmdApagar.

O módulo basFluxoProgramacaoRecuperado.bas contém helpers isolados, não substituição integral do formulário. Tipos de argumentos dos helpers, inicialização do objeto, guardas de teste e passagem de controles são adaptações; não há teste VB6/ADO. Validações, VBGuard, consumidor global 004DC038 e metadados DSX permanecem pendentes.


## Consolidação da revisão de programação e auxiliares

Ver [REVISAO_PROGRAMACAO_AUXILIARES.md](REVISAO_PROGRAMACAO_AUXILIARES.md). Os quatro recortes paralelos de cmdAtualizar, cmdProcessar, Form_Load e grd_HeadClick foram incorporados ao manifesto; os outros onze procedimentos antes apenas rastreados receberam recortes/contratos no [novo módulo](basProgramacaoEstadoRecuperado.bas). [Campos nativos](../../03_CONTRATOS/PROGRAMACAO_VARIAVEIS_NATIVAS.csv): quatro nomes, offsets e tipos ByRef verificados no PE. A cobertura inicial de 19/19 não implica corpos integrais.
