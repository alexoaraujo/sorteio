# ADO — reconstrução incremental por VA

Export de referência: [qryBINGO.bas](https://github.com/alexoaraujo/sorteio/blob/decompiler/decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas) (blob 9611d8c76bc6657c6c6f2aab93a6e7615ff6b147). 16 entradas. O bloco abaixo é um índice analítico de chamadas e efeitos, não a tradução integral, não uma sequência executável e não prova de CFG. Chamadas em ramos distintos aparecem na ordem do endereço. Slots COM sem receptor resolvido são candidatos apenas. Os endereços estão nos mapas PE verificados da etapa anterior. Nenhum código de produção executado.

## 0049EF10 — sp_SORTEIO

Export: `Proc_11_0_49EF10`, linha 38; próxima entrada conhecida 4A11E0; 2233 labels no intervalo.

Sete parâmetros e quatro copybacks já mapeados; handler 004A0F89 chama 004D89D0, compara resultado 3/4/5; ramos 4/5 chamam __vbaResume(-2)/__vbaResume(-1), sem atribuir sintaxe VB6 até confirmar o runtime. Não deduzir transação ou corpo SQL.

Contexto de erro: 004A0F65 / 004A0F73. Identificação pelo contexto, não pelo nome do export.

```text
004A0F89  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0049EF5E  call [004010F8h] ; __vbaOnError
0049EF75  call [00401200h] ; __vbaObjIs
0049EF92  call [004011ECh] ; __vbaNew
004A0AB4  call [0040127Ch] ; __vbaI2Var
004A0C30  call [0040127Ch] ; __vbaI2Var
004A0F31  call [00401120h] ; __vbaBoolVar
004A0FE7  call [004012DCh] ; rtcErrObj
004A1036  call [004012DCh] ; rtcErrObj
004A1144  call [0040107Ch] ; __vbaResume
004A1155  call [0040107Ch] ; __vbaResume
004A115B  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  0049F057  n=12
+00000050  0049F0B0  n=1
+00000030  0049F10C  n=12
+0000004C  0049F167  n=18
+00000048  0049F207  n=7
+00000040  0049FC0B  n=1
+00000044  0049FC95  n=3
+0000002C  0049FE74  n=7
+0000001C  004A1063  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0049F0F8  push 0041D89Ch
0049F1F3  push 0041D8B8h
0049F373  push 0041D8D0h
0049F4F5  push 00418944h
0049F683  push 0041D8F0h
0049F805  push 0041D908h
0049F98B  push 0041D938h
0049FB0D  push 0041D94Ch
0049FD8D  mov var_7C, 0041D8B8h
0049FF2C  mov var_7C, 0041D8D0h
004A00CB  mov var_7C, 00418944h
004A0278  mov var_7C, 0041D8F0h
004A0419  mov var_7C, 0041D908h
004A05BA  mov var_7C, 0041D938h
004A0759  mov var_7C, 0041D94Ch
004A09C8  mov var_7C, 0041D8F0h
004A0B44  mov var_7C, 0041D908h
004A0CC2  mov var_7C, 0041D938h
004A0E45  mov var_7C, 0041D94Ch
004A0F65  mov edx, 0041D89Ch
```

## 004A11E0 — sp_NovaRodada

Export: `Proc_11_1_4A11E0`, linha 2274; próxima entrada conhecida 4A1DE0; 768 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004A1B67 / 004A1B75. Identificação pelo contexto, não pelo nome do export.

```text
004A1B8B  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A122E  call [004010F8h] ; __vbaOnError
004A1246  call [00401200h] ; __vbaObjIs
004A1263  call [004011ECh] ; __vbaNew
004A1BE9  call [004012DCh] ; rtcErrObj
004A1C38  call [004012DCh] ; rtcErrObj
004A1D46  call [0040107Ch] ; __vbaResume
004A1D57  call [0040107Ch] ; __vbaResume
004A1D5D  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A132C  n=3
+00000050  004A1385  n=1
+00000030  004A13E1  n=3
+0000004C  004A143C  n=4
+00000048  004A14DB  n=2
+0000002C  004A18A3  n=2
+00000044  004A1AE8  n=2
+0000001C  004A1C65  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A13CD  push 0041D988h
004A14C7  push 0041C678h
004A1649  push 0041D9A8h
004A17BA  mov var_7C, 0041C678h
004A195B  mov var_7C, 0041D9A8h
004A1B67  mov edx, 0041D988h
004A1B75  mov edx, 00418534h
```

## 004A1DE0 — Dt_Servidor

Export: `Proc_11_2_4A1DE0`, linha 3045; próxima entrada conhecida 4A25E0; 516 labels no intervalo.

Recordset.Open com SELECT getDate(); ler Dt_Atual e converter Date; ver basRetornosADORecuperados.bas.

Contexto de erro: 004A236B / 004A2379. Identificação pelo contexto, não pelo nome do export.

```text
004A238F  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A1E2E  call [004010F8h] ; __vbaOnError
004A1E46  call [00401200h] ; __vbaObjIs
004A1E63  call [004011ECh] ; __vbaNew
004A233A  call [00401278h] ; __vbaDateVar
004A23ED  call [004012DCh] ; rtcErrObj
004A243C  call [004012DCh] ; rtcErrObj
004A254A  call [0040107Ch] ; __vbaResume
004A255B  call [0040107Ch] ; __vbaResume
004A2561  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  004A1F2F  n=1
+000000F0  004A1F88  n=1
+0000004C  004A1FE7  n=1
+0000005C  004A2040  n=1
+000000A0  004A211A  n=1
+000000A4  004A2196  n=1
+00000054  004A21FE  n=1
+00000028  004A2298  n=1
+00000034  004A22F5  n=1
+0000001C  004A2469  n=1
+00000044  004A24D0  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A209C  mov var_80, 0041DC60h
004A224B  mov var_80, 0041DCA0h
004A236B  mov edx, 0041DC44h
004A2379  mov edx, 00418534h
```

## 004A25E0 — rsPausa

Export: `Proc_11_3_4A25E0`, linha 4341; próxima entrada conhecida 4A3230; 777 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004A2F99 / 004A2FA7. Identificação pelo contexto, não pelo nome do export.

```text
004A2FBD  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A262E  call [004010F8h] ; __vbaOnError
004A2646  call [00401200h] ; __vbaObjIs
004A2663  call [004011ECh] ; __vbaNew
004A27DA  call [00401084h] ; __vbaStrCat
004A28B6  call [0040102Ch] ; __vbaVarVargNofree
004A29E2  call [004011ECh] ; __vbaNew
004A2E0A  call [0040102Ch] ; __vbaVarVargNofree
004A2F73  call [0040135Ch] ; __vbaCastObj
004A301B  call [004012DCh] ; rtcErrObj
004A306A  call [004012DCh] ; rtcErrObj
004A3178  call [0040107Ch] ; __vbaResume
004A3189  call [0040107Ch] ; __vbaResume
004A318F  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A272F  n=2
+00000050  004A2788  n=1
+00000030  004A27FB  n=2
+0000004C  004A285F  n=3
+00000048  004A28FA  n=1
+0000002C  004A2AAE  n=2
+000000F0  004A2B07  n=1
+0000005C  004A2BBF  n=1
+000000A0  004A2C9D  n=1
+000000A4  004A2EB4  n=1
+0000013C  004A2F20  n=1
+0000001C  004A3097  n=1
+00000044  004A30FE  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A27D0  push 0041DD4Ch
004A27D5  push 0041DDC4h
004A28E6  push 0041D8B8h
004A2D6A  mov var_80, 0041D8B8h
004A2F99  mov edx, 0041DD38h
004A2FA7  mov edx, 00418534h
```

## 004A3230 — sp_AtualizaSituacaoProgramacao

Export: `Proc_11_4_4A3230`, linha 5121; próxima entrada conhecida 4A3EE0; 817 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004A3C69 / 004A3C77. Identificação pelo contexto, não pelo nome do export.

```text
004A3C8D  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A327E  call [004010F8h] ; __vbaOnError
004A3296  call [00401200h] ; __vbaObjIs
004A32B3  call [004011ECh] ; __vbaNew
004A3CEB  call [004012DCh] ; rtcErrObj
004A3D3A  call [004012DCh] ; rtcErrObj
004A3E48  call [0040107Ch] ; __vbaResume
004A3E59  call [0040107Ch] ; __vbaResume
004A3E5F  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A337C  n=3
+00000050  004A33D5  n=1
+00000030  004A3431  n=3
+0000004C  004A348C  n=4
+00000048  004A352E  n=2
+00000044  004A37C3  n=3
+0000002C  004A39AC  n=2
+0000001C  004A3D67  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A341D  push 0041DF0Ch
004A351A  push 0041D0FCh
004A36A0  push 0041C864h
004A38BC  mov var_7C, 0041C864h
004A3A64  mov var_7C, 0041D0FCh
004A3C69  mov edx, 0041DEC8h
004A3C77  mov edx, 00418534h
```

## 004A3EE0 — sp_FinalizaRodada

Export: `Proc_11_5_4A3EE0`, linha 5941; próxima entrada conhecida 4A4860; 612 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004A45E8 / 004A45F6. Identificação pelo contexto, não pelo nome do export.

```text
004A460C  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A3F2E  call [004010F8h] ; __vbaOnError
004A3F46  call [00401200h] ; __vbaObjIs
004A3F63  call [004011ECh] ; __vbaNew
004A466A  call [004012DCh] ; rtcErrObj
004A46B9  call [004012DCh] ; rtcErrObj
004A47C7  call [0040107Ch] ; __vbaResume
004A47D8  call [0040107Ch] ; __vbaResume
004A47DE  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A402C  n=2
+00000050  004A4085  n=1
+00000030  004A40E1  n=2
+0000004C  004A413C  n=2
+00000048  004A41DC  n=1
+00000044  004A42EB  n=3
+0000002C  004A44CC  n=1
+0000001C  004A46E6  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A40CD  push 0041DF78h
004A41C8  push 0041D8B8h
004A43E5  mov var_7C, 0041D8B8h
004A45E8  mov edx, 0041DF78h
004A45F6  mov edx, 00418534h
```

## 004A4860 — sp_AtuInfoRodada_Config

Export: `Proc_11_6_4A4860`, linha 6556; próxima entrada conhecida 4A5D70; 1327 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004A5AB3 / 004A5AC1. Identificação pelo contexto, não pelo nome do export.

```text
004A5AD7  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A48AE  call [004010F8h] ; __vbaOnError
004A48C6  call [00401200h] ; __vbaObjIs
004A48E3  call [004011ECh] ; __vbaNew
004A5769  call [00401278h] ; __vbaDateVar
004A58F3  call [004012E8h] ; __vbaI4Var
004A5A7F  call [0040127Ch] ; __vbaI2Var
004A5B35  call [004012DCh] ; rtcErrObj
004A5B87  call [004012DCh] ; rtcErrObj
004A5C9B  call [0040107Ch] ; __vbaResume
004A5CAC  call [0040107Ch] ; __vbaResume
004A5CB2  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A49B8  n=7
+00000050  004A4A11  n=1
+00000030  004A4A6D  n=7
+0000004C  004A4AC8  n=9
+00000048  004A4B7D  n=3
+00000044  004A4FA6  n=3
+0000002C  004A519C  n=3
+0000001C  004A5BB4  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A4A59  push 0041DFA0h
004A4B69  push 0041C864h
004A4CF5  push 0041DFD4h
004A4E83  push 0041C678h
004A50A0  mov var_8C, 0041C864h
004A5254  mov var_8C, 0041DFD4h
004A53FF  mov var_8C, 0041C678h
004A5671  mov var_8C, 0041C864h
004A57FB  mov var_8C, 0041C874h
004A5987  mov var_8C, 0041C678h
004A5AB3  mov edx, 0041DFA0h
004A5AC1  mov edx, 00418534h
```

## 004A5D70 — sp_CompraCartelas

Export: `Proc_11_7_4A5D70`, linha 7886; próxima entrada conhecida 4A7190; 1274 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004A6EDD / 004A6EEB. Identificação pelo contexto, não pelo nome do export.

```text
004A6F01  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A5DBE  call [004010F8h] ; __vbaOnError
004A5DD6  call [00401200h] ; __vbaObjIs
004A5DF3  call [004011ECh] ; __vbaNew
004A6B89  call [004012C0h] ; rtcImmediateIf
004A6D72  call [004012C0h] ; rtcImmediateIf
004A6F5F  call [004012DCh] ; rtcErrObj
004A6FB1  call [004012DCh] ; rtcErrObj
004A70C5  call [0040107Ch] ; __vbaResume
004A70D6  call [0040107Ch] ; __vbaResume
004A70DC  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A5EC8  n=5
+00000050  004A5F21  n=1
+00000030  004A5F7D  n=5
+0000004C  004A5FD8  n=8
+00000048  004A6084  n=4
+00000044  004A6655  n=3
+0000002C  004A6842  n=4
+0000001C  004A6FDE  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A5F69  push 0041E020h
004A6070  push 0041C4F8h
004A61FE  push 0041E058h
004A638C  push 0041E064h
004A6526  push 0041E0A0h
004A674F  mov var_8C, 0041C4F8h
004A68FA  mov var_8C, 0041E058h
004A6AA7  mov var_BC, 0041E064h
004A6C90  mov var_BC, 0041E0A0h
004A6EDD  mov edx, 0041DFF8h
004A6EEB  mov edx, 00418534h
```

## 004A7190 — rsAcompProgramacao

Export: `Proc_11_8_4A7190`, linha 9163; próxima entrada conhecida 4A7BA0; 638 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004A78EF / 004A78FD. Identificação pelo contexto, não pelo nome do export.

```text
004A7913  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A71DE  call [004010F8h] ; __vbaOnError
004A71F6  call [00401200h] ; __vbaObjIs
004A7213  call [004011ECh] ; __vbaNew
004A7393  call [00401084h] ; __vbaStrCat
004A73AA  call [00401084h] ; __vbaStrCat
004A73C1  call [00401084h] ; __vbaStrCat
004A73D8  call [00401084h] ; __vbaStrCat
004A73EF  call [00401084h] ; __vbaStrCat
004A7403  call [00401024h] ; __vbaStrI4
004A7415  call [00401084h] ; __vbaStrCat
004A742C  call [00401084h] ; __vbaStrCat
004A7534  call [004011ECh] ; __vbaNew
004A7971  call [004012DCh] ; rtcErrObj
004A79C6  call [004012DCh] ; rtcErrObj
004A7ADA  call [0040107Ch] ; __vbaResume
004A7AEB  call [0040107Ch] ; __vbaResume
004A7AF1  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A72E8  n=1
+00000050  004A7341  n=1
+00000030  004A744D  n=1
+00000040  004A74D1  n=1
+0000002C  004A7609  n=1
+000000F0  004A7662  n=1
+0000004C  004A76C1  n=1
+0000005C  004A771A  n=1
+000000A0  004A7801  n=1
+000000A4  004A787E  n=1
+0000001C  004A79F3  n=1
+00000044  004A7A5D  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A7389  push 0041E278h
004A738E  push 0041E354h
004A73A5  push 0041E46Ch
004A73BC  push 0041E4D8h
004A73D3  push 0041E660h
004A73EA  push 0041E72Ch
004A7427  push 0041E780h
004A78EF  mov edx, 0041E248h
004A78FD  mov edx, 00418534h
```

## 004A7BA0 — VerStatusRodada

Export: `Proc_11_9_4A7BA0`, linha 10828; próxima entrada conhecida 4A8C20; 1024 labels no intervalo.

Consulta StatusRodada e Dt; retorno Long com IIf(IsNull(...),-1,...); retorno isolado em basRetornosADORecuperados.bas. Destino ByRef de Dt ainda a validar.

Contexto de erro: 004A8993 / 004A89A1. Identificação pelo contexto, não pelo nome do export.

```text
004A89B7  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A7BEE  call [004010F8h] ; __vbaOnError
004A7C06  call [00401200h] ; __vbaObjIs
004A7C23  call [004011ECh] ; __vbaNew
004A7FEF  call [004011ECh] ; __vbaNew
004A8692  call [00401278h] ; __vbaDateVar
004A87DC  call [004011A0h] ; rtcIsNull
004A893F  call [004012C0h] ; rtcImmediateIf
004A8949  call [004012E8h] ; __vbaI4Var
004A8A15  call [004012DCh] ; rtcErrObj
004A8A64  call [004012DCh] ; rtcErrObj
004A8B72  call [0040107Ch] ; __vbaResume
004A8B83  call [0040107Ch] ; __vbaResume
004A8B89  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A7CF5  n=5
+00000050  004A7D4E  n=1
+00000030  004A7DAA  n=2
+0000004C  004A7E05  n=3
+00000048  004A7EAE  n=1
+00000040  004A7F8C  n=1
+0000002C  004A80C0  n=2
+000000F0  004A8119  n=1
+0000005C  004A81D1  n=1
+000000A0  004A82B6  n=1
+000000A4  004A84E6  n=1
+00000054  004A8550  n=3
+00000034  004A864D  n=1
+0000001C  004A8A91  n=1
+00000044  004A8AF8  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A7D96  push 0041E59Ch
004A7E9A  push 0041D8B8h
004A8385  mov var_84, 0041D8B8h
004A859D  mov var_84, 0041CA04h
004A8724  mov var_84, 0041DA18h
004A884F  mov var_94, 0041DA18h
004A8993  mov edx, 0041E7A4h
004A89A1  mov edx, 00418534h
```

## 004A8C20 — rsQtJogadorRodada

Export: `Proc_11_10_4A8C20`, linha 11855; próxima entrada conhecida 4A9530; 577 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004A929D / 004A92AB. Identificação pelo contexto, não pelo nome do export.

```text
004A92C1  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A8C6E  call [004010F8h] ; __vbaOnError
004A8C86  call [00401200h] ; __vbaObjIs
004A8CA3  call [004011ECh] ; __vbaNew
004A8E17  call [00401084h] ; __vbaStrCat
004A8EFD  call [004011ECh] ; __vbaNew
004A931F  call [004012DCh] ; rtcErrObj
004A936E  call [004012DCh] ; rtcErrObj
004A947C  call [0040107Ch] ; __vbaResume
004A948D  call [0040107Ch] ; __vbaResume
004A9493  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A8D6C  n=1
+00000050  004A8DC5  n=1
+00000030  004A8E38  n=1
+00000040  004A8E9A  n=1
+0000002C  004A8FC5  n=1
+000000F0  004A901E  n=1
+0000004C  004A907D  n=1
+0000005C  004A90D6  n=1
+000000A0  004A91B2  n=1
+000000A4  004A922E  n=1
+0000001C  004A939B  n=1
+00000044  004A9402  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A8E0D  push 0041E83Ch
004A8E12  push 0041E8B0h
004A929D  mov edx, 0041E7C8h
004A92AB  mov edx, 00418534h
```

## 004A9530 — sp_AtuStatusRodada

Export: `Proc_11_11_4A9530`, linha 13472; próxima entrada conhecida 4AA570; 1037 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004AA2EF / 004AA2FD. Identificação pelo contexto, não pelo nome do export.

```text
004AA313  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004A957E  call [004010F8h] ; __vbaOnError
004A9596  call [00401200h] ; __vbaObjIs
004A95B3  call [004011ECh] ; __vbaNew
004AA371  call [004012DCh] ; rtcErrObj
004AA3C0  call [004012DCh] ; rtcErrObj
004AA4CE  call [0040107Ch] ; __vbaResume
004AA4DF  call [0040107Ch] ; __vbaResume
004AA4E5  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004A967C  n=4
+00000050  004A96D5  n=1
+00000030  004A9731  n=4
+0000004C  004A978C  n=6
+00000048  004A982E  n=3
+00000040  004A9C1A  n=1
+00000044  004A9CA4  n=3
+0000002C  004A9E87  n=3
+0000001C  004AA3ED  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004A981A  push 0041DA18h
004A999C  push 0041E9BCh
004A9B28  push 0041D8B8h
004A9D9E  mov var_7C, 0041DA18h
004A9F3F  mov var_7C, 0041E9BCh
004AA0EC  mov var_7C, 0041D8B8h
004AA2EF  mov edx, 0041E8F0h
004AA2FD  mov edx, 00418534h
```

## 004AA570 — sp_InterrompeRodada

Export: `Proc_11_12_4AA570`, linha 14512; próxima entrada conhecida 4AAF50; 633 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004AACD0 / 004AACDE. Identificação pelo contexto, não pelo nome do export.

```text
004AACF4  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004AA5BE  call [004010F8h] ; __vbaOnError
004AA5D6  call [00401200h] ; __vbaObjIs
004AA5F3  call [004011ECh] ; __vbaNew
004AAD52  call [004012DCh] ; rtcErrObj
004AADA1  call [004012DCh] ; rtcErrObj
004AAEAF  call [0040107Ch] ; __vbaResume
004AAEC0  call [0040107Ch] ; __vbaResume
004AAEC6  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004AA6BC  n=2
+00000050  004AA715  n=1
+00000030  004AA771  n=2
+0000004C  004AA7CC  n=2
+00000048  004AA86C  n=1
+00000040  004AA94A  n=1
+00000044  004AA9D4  n=3
+0000002C  004AABB4  n=1
+0000001C  004AADCE  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004AA75D  push 0041E9E0h
004AA858  push 0041D8B8h
004AAACD  mov var_7C, 0041D8B8h
004AACD0  mov edx, 0041E9E0h
004AACDE  mov edx, 00418534h
```

## 004AAF50 — sp_RestartaVendaRodada

Export: `Proc_11_13_4AAF50`, linha 15148; próxima entrada conhecida 4AB930; 633 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004AB6B0 / 004AB6BE. Identificação pelo contexto, não pelo nome do export.

```text
004AB6D4  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004AAF9E  call [004010F8h] ; __vbaOnError
004AAFB6  call [00401200h] ; __vbaObjIs
004AAFD3  call [004011ECh] ; __vbaNew
004AB732  call [004012DCh] ; rtcErrObj
004AB781  call [004012DCh] ; rtcErrObj
004AB88F  call [0040107Ch] ; __vbaResume
004AB8A0  call [0040107Ch] ; __vbaResume
004AB8A6  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004AB09C  n=2
+00000050  004AB0F5  n=1
+00000030  004AB151  n=2
+0000004C  004AB1AC  n=2
+00000048  004AB24C  n=1
+00000040  004AB32A  n=1
+00000044  004AB3B4  n=3
+0000002C  004AB594  n=1
+0000001C  004AB7AE  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004AB13D  push 0041E7F0h
004AB238  push 0041D8B8h
004AB4AD  mov var_7C, 0041D8B8h
004AB6B0  mov edx, 0041E7F0h
004AB6BE  mov edx, 00418534h
```

## 004AB930 — sp_AtuTempoRodada

Export: `Proc_11_14_4AB930`, linha 15784; próxima entrada conhecida 4AC310; 633 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004AC090 / 004AC09E. Identificação pelo contexto, não pelo nome do export.

```text
004AC0B4  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004AB97E  call [004010F8h] ; __vbaOnError
004AB996  call [00401200h] ; __vbaObjIs
004AB9B3  call [004011ECh] ; __vbaNew
004AC112  call [004012DCh] ; rtcErrObj
004AC161  call [004012DCh] ; rtcErrObj
004AC26F  call [0040107Ch] ; __vbaResume
004AC280  call [0040107Ch] ; __vbaResume
004AC286  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004ABA7C  n=2
+00000050  004ABAD5  n=1
+00000030  004ABB31  n=2
+0000004C  004ABB8C  n=2
+00000048  004ABC2C  n=1
+00000040  004ABD0A  n=1
+00000044  004ABD94  n=3
+0000002C  004ABF74  n=1
+0000001C  004AC18E  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004ABB1D  push 0041E444h
004ABC18  push 0041D8B8h
004ABE8D  mov var_7C, 0041D8B8h
004AC090  mov edx, 0041E444h
004AC09E  mov edx, 00418534h
```

## 004AC310 — rsInfoRodadaAtual

Export: `Proc_11_15_4AC310`, linha 16420; próxima entrada conhecida 4ACC40; 584 labels no intervalo.

Corpo ainda não traduzido integralmente; operações recuperadas abaixo.

Contexto de erro: 004AC9B1 / 004AC9BF. Identificação pelo contexto, não pelo nome do export.

```text
004AC9D5  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004AC35E  call [004010F8h] ; __vbaOnError
004AC376  call [00401200h] ; __vbaObjIs
004AC393  call [004011ECh] ; __vbaNew
004AC507  call [00401084h] ; __vbaStrCat
004AC51E  call [00401084h] ; __vbaStrCat
004AC60E  call [004011ECh] ; __vbaNew
004ACA33  call [004012DCh] ; rtcErrObj
004ACA82  call [004012DCh] ; rtcErrObj
004ACB90  call [0040107Ch] ; __vbaResume
004ACBA1  call [0040107Ch] ; __vbaResume
004ACBA7  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000028  004AC45C  n=1
+00000050  004AC4B5  n=1
+00000030  004AC53F  n=1
+00000040  004AC5AB  n=1
+0000002C  004AC6D7  n=1
+000000F0  004AC730  n=1
+0000004C  004AC78F  n=1
+0000005C  004AC7E8  n=1
+000000A0  004AC8C3  n=1
+000000A4  004AC940  n=1
+0000001C  004ACAAF  n=1
+00000044  004ACB16  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004AC4FD  push 0041EA48h
004AC502  push 0041EAC8h
004AC519  push 0041EB58h
004AC9B1  mov edx, 0041EA20h
004AC9BF  mov edx, 00418534h
```


## Caminho normal de sp_FinalizaRodada — 004A3EE0

O cache em [004DC138]+38 é testado em 004A3F46. Se Nothing, cria Command (004A3F63), guarda em cache, configura ActiveConnection (+28, 004A402C), CommandType 4 (+50, 004A4085), CommandText (+30, 004A40E1), obtém Parameters (+4C), cria ID_Rodada (3,1,4, valor VT_I4) em 004A41DC, Append (+28 em receptor Parameters, 004A424E) e Execute (+44, 004A42EB). Salto 004A435E -> 004A45DC exclui o segundo ramo. Se cache existe, busca Parameters.Item por nome (+30, 004A442F), atribui Value (+2C, 004A44CC) e Execute 004A4569. Em ambas as execuções há dois Variants Missing e options -1; objeto retornado é liberado. Não há evidência de duas execuções no caminho normal de uma chamada. O adaptador [basFinalizaRodadaRecuperado.bas](basFinalizaRodadaRecuperado.bas) exige fábrica/mock fornecidos pelo teste. O corpo SQL e o tratamento de erro completo ainda faltam.

Para sp_AtuInfoRodada_Config, 004A4FA6 e 004A5591 têm a mesma assinatura do Command.Execute (receptor associado a 0041C3F0). 004A5C1E possui cinco argumentos adicionais e referência de interface 004188D4: **não** classificar como terceiro Execute sem resolver receptor e ramo.


## Receptor COM e métodos ADO resolvidos

A matriz de 463 chamadas está em [COM_VTABLE_CALLS_TIMERS_ADO.csv](../../03_CONTRATOS/COM_VTABLE_CALLS_TIMERS_ADO.csv); o resumo de 37 pares IID/slot está em [COM_VTABLE_SLOT_MAP.csv](../../03_CONTRATOS/COM_VTABLE_SLOT_MAP.csv). Para os binders, o caminho Command15 é:

- `+28 put_ActiveConnection`, `+30 put_CommandText`, `+40 put_Prepared`, `+50 put_CommandType`;
- `+48 CreateParameter`, `+4C get_Parameters`, `+44 Execute`;
- coleção ADODynaCollection `+28 Append`;
- Parameters `+30 get_Item`;
- Parameter `+28 get_Value` e `+2C put_Value`.

O binder `sp_FinalizaRodada` confirma o cache: na primeira chamada cria o Command, configura-o, cria o parâmetro ID_Rodada e faz Append; na reutilização obtém Parameters.Item("ID_Rodada"), faz Parameter.Value e executa. O primeiro e o segundo Execute estão em 004A42EB e 004A4569. Os ramos são mutuamente exclusivos no caminho normal.

## Copybacks ByRef confirmados

[ADO_BYREF_COPYBACK.csv](../../03_CONTRATOS/ADO_BYREF_COPYBACK.csv) registra sete retornos que são escritos de volta nos argumentos do chamador.

### sp_SORTEIO — quatro parâmetros Output

Os quatro parâmetros têm Direction=2 (adParamOutput), não InputOutput:

| Parâmetro | Conversão nativa | Destino | VA |
|---|---|---|---|
| Cd_Jogada | __vbaI2Var | arg_14 (Integer) | 004A0ABD |
| Qt_JogadoresParaBater | __vbaI2Var | arg_18 (Integer) | 004A0C39 |
| Cartela | __vbaStrVarMove + __vbaStrMove | arg_1C (BSTR/String) | 004A0DB9 |
| FimRodada | __vbaBoolVar | arg_20 (Boolean) | 004A0F3A |

Os tipos ADO são adInteger para os três parâmetros numéricos e adVarChar(255) para Cartela. ADO adInteger convertido para VB Integer/Boolean é uma conversão observada, não uma inferência de tipo SQL.

### sp_AtuInfoRodada_Config — três parâmetros InputOutput

| Parâmetro | Conversão nativa | Destino | VA |
|---|---|---|---|
| Data | __vbaDateVar; fstp real8 | arg_C (Date) | 004A5772 |
| Id_Programacao | __vbaI4Var | arg_10 (Long) | 004A58FC |
| Cd_Rodada | __vbaI2Var | arg_14 (Integer) | 004A5A88 |

Os três têm Direction=3 (adParamInputOutput). O binder copia os valores convertidos para o chamador depois de obter os valores dos parâmetros ADO.

## Tratamento de erros corrigido

Os call sites usam IID `A4C466B8-499F-101B-BB78-00AA00383CBB` (`VBA._ErrObject`):
- slot +1C = Err.Number (getter);
- slot +44 = Err.Raise, com o número do erro e quatro argumentos Variant Missing para Source, Description, HelpFile e HelpContext.

Portanto, +44 **não** é Err.Clear. No handler 004A0F89, a rotina 004D89D0 recebe os contextos módulo/procedimento e devolve uma decisão numérica. O ramo 3 reemite o erro com Err.Raise; o ramo 4 chama __vbaResume(-2); o ramo 5 chama __vbaResume(-1). O corpo de 004D89D0 ainda não está no export disponível; não atribuir a ele uma interface visual ou nomes de botões sem recuperar seu corpo.

## Outros pontos de contrato

- `sp_CompraCartelas` é o contexto do binder, mas o CommandText configurado é `sp_EfetivaCompraCartelas` (VA 004A5D70). Manter ambos os nomes na documentação; não normalizar a discrepância.
- `sp_AtualizaSituacaoProgramacao` e `sp_AtuStatusRodada` usam CommandType=1 (adCmdText) e texto UPDATE, não stored procedure.
- `Dt_Servidor`, `rsPausa`, `rsAcompProgramacao`, `VerStatusRodada`, `rsQtJogadorRodada` e `rsInfoRodadaAtual` usam comandos de texto/Recordset.
