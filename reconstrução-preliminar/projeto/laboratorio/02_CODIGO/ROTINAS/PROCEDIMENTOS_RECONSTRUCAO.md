# ROTINAS — reconstrução incremental por VA

Export de referência: [qryBINGO.bas](https://github.com/alexoaraujo/sorteio/blob/decompiler/decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas) (blob 9611d8c76bc6657c6c6f2aab93a6e7615ff6b147). 4 entradas. O bloco abaixo é um índice analítico de chamadas e efeitos, não a tradução integral, não uma sequência executável e não prova de CFG. Chamadas em ramos distintos aparecem na ordem do endereço. Slots COM sem receptor resolvido são candidatos apenas. Os endereços estão nos mapas PE verificados da etapa anterior. Nenhum código de produção executado.

## 004ADD10 — StrZero

Export: `Proc_11_17_4ADD10`, linha 19536; próxima entrada conhecida 4AE070; 235 labels no intervalo.

StrZero: Format com String de zeros, reconstruído anteriormente.

Contexto de erro: 004ADDE4 / 004ADDF2. Identificação pelo contexto, não pelo nome do export.

```text
004ADE08  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004ADD5E  call [004010F8h] ; __vbaOnError
004ADD9D  call [00401248h] ; rtcStringVar
004ADDB3  call [00401094h] ; rtcVarFromFormatVar
004ADE66  call [004012DCh] ; rtcErrObj
004ADEB5  call [004012DCh] ; rtcErrObj
004ADFC3  call [0040107Ch] ; __vbaResume
004ADFD4  call [0040107Ch] ; __vbaResume
004ADFDA  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004ADEE2  n=1
+00000044  004ADF49  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004ADDE4  mov edx, 0041CCD4h
004ADDF2  mov edx, 00418568h
```

## 004AE070 — CRIPTO

Export: `Proc_11_18_4AE070`, linha 19774; próxima entrada conhecida 4AE990; 567 labels no intervalo.

CRIPTO: referências a conversão hexadecimal, Mid, Asc e padZero; não traduzido o corpo.

Contexto de erro: 004AE6C6 / 004AE6D4. Identificação pelo contexto, não pelo nome do export.

```text
004AE620  call 004AF690h
004AE6EA  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004AE0D6  call [004010F8h] ; __vbaOnError
004AE10F  call [0040103Ch] ; __vbaLenBstr
004AE117  call [004011A8h] ; __vbaI2I4
004AE197  call [00401164h] ; rtcMidCharVar
004AE1CA  call [00401304h] ; __vbaVarAdd
004AE20C  call [004012E8h] ; __vbaI4Var
004AE21A  call [00401254h] ; rtcVarBstrFromAnsi
004AE23D  call [00401084h] ; __vbaStrCat
004AE2D2  call [004010D4h] ; rtcIsMissing
004AE314  call [0040103Ch] ; __vbaLenBstr
004AE31C  call [004011A8h] ; __vbaI2I4
004AE3A3  call [0040114Ch] ; rtcMidCharBstr
004AE3B5  call [0040105Ch] ; rtcAnsiValueBstr
004AE3CF  call [00401268h] ; __vbaStrVarVal
004AE3D6  call [0040114Ch] ; rtcMidCharBstr
004AE3E8  call [0040105Ch] ; rtcAnsiValueBstr
004AE3FC  call [00401254h] ; rtcVarBstrFromAnsi
004AE417  call [00401304h] ; __vbaVarAdd
004AE492  call [004010B4h] ; __vbaLenVar
004AE499  call [00401088h] ; __vbaVarTextTstEq
004AE50D  call [0040103Ch] ; __vbaLenBstr
004AE515  call [004011A8h] ; __vbaI2I4
004AE595  call [00401164h] ; rtcMidCharVar
004AE5A3  call [00401268h] ; __vbaStrVarVal
004AE5AA  call [0040105Ch] ; rtcAnsiValueBstr
004AE5CF  call [004012B4h] ; rtcHexVarFromVar
004AE631  call [00401084h] ; __vbaStrCat
004AE748  call [004012DCh] ; rtcErrObj
004AE7A3  call [004012DCh] ; rtcErrObj
004AE8BD  call [0040107Ch] ; __vbaResume
004AE8CE  call [0040107Ch] ; __vbaResume
004AE8D4  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004AE7D0  n=1
+00000044  004AE83D  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004AE19D  mov var_D8, 0041F868h
004AE2E6  mov var_B8, 0041CBA0h
004AE6C6  mov edx, 0041CB8Ch
004AE6D4  mov edx, 00418568h
```

## 004AE990 — fSQL

Export: `Proc_11_19_4AE990`, linha 20344; próxima entrada conhecida 4AF690; 839 labels no intervalo.

fSQL: itera ParamArray; strings com aspas escapadas, vazia/Null -> Null; datas ISO e hora se não meia-noite; tipos Currency/Single/Double/Decimal via Currency com separador decimal ponto; outros concat; remove primeira vírgula. Ver basFSQLRecuperado.bas.

Contexto de erro: 004AF3B5 / 004AF3C3. Identificação pelo contexto, não pelo nome do export.

```text
004AF3D9  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004AE9DE  call [004010F8h] ; __vbaOnError
004AEA08  call [00401264h] ; __vbaUbound
004AEA10  call [004011A8h] ; __vbaI2I4
004AEA2E  call [004011C8h] ; __vbaLbound
004AEA36  call [004011A8h] ; __vbaI2I4
004AEA79  call [004012FCh] ; __vbaAryLock
004AEAED  call [00401014h] ; __vbaVargParmRef
004AEAF4  call [004011B0h] ; rtcVarType
004AEB04  call [00401398h] ; __vbaAryUnlock
004AEB10  call [004011A8h] ; __vbaI2I4
004AEB38  call [004011A8h] ; __vbaI2I4
004AEBE4  call [0040102Ch] ; __vbaVarVargNofree
004AEBEF  call [004010B4h] ; __vbaLenVar
004AEBFD  call [004012CCh] ; __vbaVarTextTstGt
004AEC88  call [00401084h] ; __vbaStrCat
004AECBE  call [0040102Ch] ; __vbaVarVargNofree
004AECC9  call [00401268h] ; __vbaStrVarVal
004AECD0  call [00401230h] ; rtcReplace
004AECE2  call [00401084h] ; __vbaStrCat
004AECF9  call [00401084h] ; __vbaStrCat
004AED37  call [00401084h] ; __vbaStrCat
004AED59  call [004011A8h] ; __vbaI2I4
004AEDA0  call [004012FCh] ; __vbaAryLock
004AEE1C  call [00401014h] ; __vbaVargParmRef
004AEE27  call [00401094h] ; rtcVarFromFormatVar
004AEE31  call [00401398h] ; __vbaAryUnlock
004AEE6F  call [00401084h] ; __vbaStrCat
004AEEAC  call [004012FCh] ; __vbaAryLock
004AEF28  call [00401014h] ; __vbaVargParmRef
004AEF33  call [00401094h] ; rtcVarFromFormatVar
004AEF3D  call [00401398h] ; __vbaAryUnlock
004AEF72  call [00401084h] ; __vbaStrCat
004AEF91  call [00401130h] ; __vbaStrTextCmp
004AEFCC  call [004012C0h] ; rtcImmediateIf
004AEFF5  call [0040126Ch] ; __vbaVarCat
004AF00A  call [0040126Ch] ; __vbaVarCat
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004AF4B9  n=1
+00000044  004AF523  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004AEC83  push 0041F884h
004AECA0  push 0041F890h
004AECA5  push 0041A750h
004AECF4  push 0041A750h
004AED32  push 0041F89Ch
004AED73  mov var_E8, 0041D358h
004AEE6A  push 0041F884h
004AEE7F  mov var_E8, 0041F8ACh
004AEF8C  push 0041D190h
004AEFD2  mov var_118, 0041A750h
004AF171  push 004193D0h
004AF230  push 0041F89Ch
004AF3B5  mov edx, 0041F874h
004AF3C3  mov edx, 00418568h
```

## 004AF690 — padZero

Export: `Proc_11_20_4AF690`, linha 21186; próxima entrada conhecida 4AFC20; 362 labels no intervalo.

padZero: Trim, preenchimento opcional de zeros, reconstruído anteriormente.

Contexto de erro: 004AF993 / 004AF9A1. Identificação pelo contexto, não pelo nome do export.

```text
004AF9B7  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004AF6DE  call [004010F8h] ; __vbaOnError
004AF6EF  call [004010D4h] ; rtcIsMissing
004AF736  call [0040102Ch] ; __vbaVarVargNofree
004AF73D  call [0040113Ch] ; __vbaBoolVarNull
004AF773  call [0040111Ch] ; rtcTrimVar
004AF797  call [0040111Ch] ; rtcTrimVar
004AF7F0  call [004010B4h] ; __vbaLenVar
004AF7FB  call [00401008h] ; __vbaVarSub
004AF802  call [004012E8h] ; __vbaI4Var
004AF810  call [00401248h] ; rtcStringVar
004AF828  call [0040126Ch] ; __vbaVarCat
004AF892  call [0040111Ch] ; rtcTrimVar
004AF8E5  call [004010B4h] ; __vbaLenVar
004AF8F0  call [00401008h] ; __vbaVarSub
004AF8F7  call [004012E8h] ; __vbaI4Var
004AF905  call [00401248h] ; rtcStringVar
004AF92C  call [0040111Ch] ; rtcTrimVar
004AF947  call [0040126Ch] ; __vbaVarCat
004AFA15  call [004012DCh] ; rtcErrObj
004AFA64  call [004012DCh] ; rtcErrObj
004AFB72  call [0040107Ch] ; __vbaResume
004AFB83  call [0040107Ch] ; __vbaResume
004AFB89  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004AFA91  n=1
+00000044  004AFAF8  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004AF993  mov edx, 0041F8CCh
004AF9A1  mov edx, 00418568h
```



## Recorte CRIPTO

004AE070: [relatório](../PROGRAMACAO/REVISAO_PROGRAMACAO_AUXILIARES.md) e [helper ASCII](basHexLegadoRecuperado.bas), apenas conversão hexadecimal de 004AE4E1..004AE694. A transformação completa, argumentos opcionais, segredos e handlers não foram reconstruídos. Status parcial.
