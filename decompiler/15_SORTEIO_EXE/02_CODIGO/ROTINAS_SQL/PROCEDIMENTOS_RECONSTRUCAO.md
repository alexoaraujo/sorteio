# ROTINAS_SQL — reconstrução incremental por VA

Export de referência: [RotinasSQL.bas](https://github.com/alexoaraujo/sorteio/blob/decompiler/decompiler/02_CODIGO_RECUPERADO/RotinasSQL.bas) (blob 6d8ccbe283da7e64dede0a414430e454f155a427). 3 entradas. O bloco abaixo é um índice analítico de chamadas e efeitos, não a tradução integral, não uma sequência executável e não prova de CFG. Chamadas em ramos distintos aparecem na ordem do endereço. Slots COM sem receptor resolvido são candidatos apenas. Os endereços estão nos mapas PE verificados da etapa anterior. Nenhum código de produção executado.

## 00481A90 — ConfiguraFormSQL

Export: `Proc_3_0_481A90`, linha 2; próxima entrada conhecida 4833F0; 1549 labels no intervalo.

ConfiguraFormSQL: inspeção de Tag e ajustes de conexão/estilo para ISGDATA, TRUEDBGRID, TDBGRID; dependências e slots de controles ainda não resolvidos.

Contexto de erro: 00483126 / 00483134. Identificação pelo contexto, não pelo nome do export.

```text
0048314A  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
00481ADE  call [004010F8h] ; __vbaOnError
00481AED  call [004010F8h] ; __vbaOnError
00481B94  call [004010DCh] ; __vbaForEachCollObj
00481BBB  call [0040133Ch] ; __vbaLateMemCallLd
00481BC9  call [00401184h] ; rtcUpperCaseVar
00481C0A  call [00401260h] ; __vbaInStrVar
00481C18  call [004012CCh] ; __vbaVarTextTstGt
00481C9F  call [004010CCh] ; __vbaLateMemSt
00481CF8  call [004010CCh] ; __vbaLateMemSt
00481D10  call [00401300h] ; __vbaLateMemCall
00481D34  call [0040133Ch] ; __vbaLateMemCallLd
00481D42  call [00401184h] ; rtcUpperCaseVar
00481D82  call [0040133Ch] ; __vbaLateMemCallLd
00481D93  call [00401184h] ; rtcUpperCaseVar
00481DD4  call [00401260h] ; __vbaInStrVar
00481DE6  call [00401078h] ; __vbaVarTextCmpGt
00481E06  call [00401260h] ; __vbaInStrVar
00481E1B  call [00401078h] ; __vbaVarTextCmpGt
00481E29  call [004011B4h] ; __vbaVarOr
00481E30  call [0040113Ch] ; __vbaBoolVarNull
00481EE6  call [004010CCh] ; __vbaLateMemSt
00481F4D  call [0040133Ch] ; __vbaLateMemCallLd
00481F57  call [004011B8h] ; __vbaVarLateMemSt
00481F91  call [00401274h] ; __vbaCheckType
00481FC8  call [0040133Ch] ; __vbaLateMemCallLd
00481FD9  call [00401088h] ; __vbaVarTextTstEq
00482004  call [00401274h] ; __vbaCheckType
00482068  call [004010CCh] ; __vbaLateMemSt
004820C1  call [004010CCh] ; __vbaLateMemSt
0048211A  call [004010CCh] ; __vbaLateMemSt
00482160  call [0040133Ch] ; __vbaLateMemCallLd
00482177  call [00401260h] ; __vbaInStrVar
00482185  call [004012CCh] ; __vbaVarTextTstGt
00482214  call [0040133Ch] ; __vbaLateMemCallLd
0048221E  call [004011A4h] ; __vbaObjVar
00482225  call [00401300h] ; __vbaLateMemCall
; slots observados, primeira VA e contagem (não resolve receptor)
+00000218  00481B18  n=1
+00000300  00482280  n=4
+00000060  004822AA  n=7
+000002FC  00482A59  n=3
+0000001C  00483224  n=1
+00000044  0048328B  n=1
; referências a strings (endereços apenas; sem valores de configuração)
00481BAE  push 0041A21Ch
00481BCF  mov var_D0, 0041A228h
00481C96  push 0041A238h
00481CEF  push 0041A25Ch
00481D07  push 0041A290h
00481D27  push 0041A21Ch
00481D48  mov var_D0, 0041A2A4h
00481D72  push 0041A21Ch
00481D99  mov var_F0, 0041A2C0h
00481EDA  push 0041A2D0h
00481F36  push 0041A314h
00481F3D  push 0041A2F8h
00481FBB  push 0041A21Ch
00481FFB  push 0041A168h
0048205F  push 0041A078h
004820B8  push 00419B24h
00482111  push 0041A328h
00482127  mov var_D0, 0041A348h
00482153  push 0041A21Ch
004821BB  mov var_D0, 0041A354h
```

## 004833F0 — FormataData

Export: `Proc_3_1_4833F0`, linha 1554; próxima entrada conhecida 483880; 298 labels no intervalo.

FormataData: Val(Format(hhmmss)) <> 0 seleciona formato com hora; caso contrário apenas data. Constante Double 0 verificada no PE. Ver basFormataDataRecuperada.bas.

Contexto de erro: 004835F2 / 00483600. Identificação pelo contexto, não pelo nome do export.

```text
00483616  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0048343E  call [004010F8h] ; __vbaOnError
00483494  call [00401094h] ; rtcVarFromFormatVar
004834A2  call [00401268h] ; __vbaStrVarVal
004834A9  call [004013B0h] ; rtcR8ValFromBstr
004834AF  call [00401140h] ; __vbaFpR8
0048355E  call [00401094h] ; rtcVarFromFormatVar
004835CB  call [00401094h] ; rtcVarFromFormatVar
00483674  call [004012DCh] ; rtcErrObj
004836C3  call [004012DCh] ; rtcErrObj
004837D1  call [0040107Ch] ; __vbaResume
004837E2  call [0040107Ch] ; __vbaResume
004837E8  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+0000001C  004836F0  n=1
+00000044  00483757  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0048344B  mov var_98, 0041A5ECh
00483515  mov var_98, 0041A600h
00483582  mov var_98, 0041A62Ch
004835F2  mov edx, 0041A5D0h
00483600  mov edx, 00418428h
```

## 00483880 — VersaoModulo

Export: `Proc_3_2_483880`, linha 1855; próxima entrada conhecida 485D00; 2248 labels no intervalo.

VersaoModulo: lê configuração, consulta Versao, lê VersaoMaior/VersaoMenor/Revisao e compara versões. Não reconstruído o fluxo completo.

Contexto de erro: 00485975 / 00485983. Identificação pelo contexto, não pelo nome do export.

```text
004850C1  call 004ADD10h
00485280  call 004ADD10h
004852A3  call 004ADD10h
004853AE  call 004ADD10h
0048556D  call 004ADD10h
00485590  call 004ADD10h
00485999  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004838CE  call [004010F8h] ; __vbaOnError
004838DD  call [004010F8h] ; __vbaOnError
0048393D  call [004012ECh] ; rtcGetSetting
00483954  call [00401130h] ; __vbaStrTextCmp
00483ABA  call [00401084h] ; __vbaStrCat
00483AD1  call [00401084h] ; __vbaStrCat
004840CD  call [0040126Ch] ; __vbaVarCat
004840E2  call [0040126Ch] ; __vbaVarCat
004840F7  call [0040126Ch] ; __vbaVarCat
0048410C  call [0040126Ch] ; __vbaVarCat
00484477  call [0040100Ch] ; __vbaStrI2
0048448E  call [00401084h] ; __vbaStrCat
004844A8  call [0040100Ch] ; __vbaStrI2
004844BA  call [00401084h] ; __vbaStrCat
004844D1  call [00401084h] ; __vbaStrCat
004844EB  call [0040100Ch] ; __vbaStrI2
004844FD  call [00401084h] ; __vbaStrCat
00484557  call [00401130h] ; __vbaStrTextCmp
0048456C  call [00401270h] ; rtcBeep
00484867  call [00401254h] ; rtcVarBstrFromAnsi
00484C72  call [00401254h] ; rtcVarBstrFromAnsi
00484C81  call [00401254h] ; rtcVarBstrFromAnsi
00484CBA  call [00401084h] ; __vbaStrCat
00484CDB  call [00401084h] ; __vbaStrCat
00484CF2  call [00401084h] ; __vbaStrCat
00484D0C  call [0040100Ch] ; __vbaStrI2
00484D1E  call [00401084h] ; __vbaStrCat
00484D35  call [00401084h] ; __vbaStrCat
00484D4F  call [0040100Ch] ; __vbaStrI2
00484D61  call [00401084h] ; __vbaStrCat
00484D78  call [00401084h] ; __vbaStrCat
00484D92  call [0040100Ch] ; __vbaStrI2
00484DA4  call [00401084h] ; __vbaStrCat
00484DBB  call [00401084h] ; __vbaStrCat
00484E61  call [0040126Ch] ; __vbaVarCat
00484E76  call [0040126Ch] ; __vbaVarCat
; slots observados, primeira VA e contagem (não resolve receptor)
+0000002C  00483A53  n=1
+000000A0  00483B5A  n=1
+00000034  00483BD3  n=7
+00000050  00483C2A  n=1
+00000054  00483CA7  n=6
+00000028  00483D47  n=6
+00000014  004841DA  n=6
+000000B8  0048423A  n=2
+000000C0  00484331  n=2
+000000C8  00484428  n=2
+00000080  0048570A  n=1
+0000001C  00485A8B  n=1
+00000044  00485AFE  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0048392D  push 0041A6ACh
00483938  push 0041A694h
0048394F  push 0041A6C0h
00483AAF  push 0041A700h
00483ACC  push 0041A750h
00483CF1  mov var_1D8, 0041A758h
00483DE8  mov var_1E8, 004193D0h
00483E59  mov var_1F8, 0041A774h
00483F50  mov var_208, 004193D0h
00483FC1  mov var_218, 0041A790h
00484489  push 004193D0h
004844CC  push 004193D0h
004848CA  mov var_1E8, 0041A758h
00484A1E  mov var_208, 0041A774h
00484B72  mov var_228, 0041A790h
00484CAF  push 0041A8E4h
00484CD0  push 0041A7B4h
00484CED  push 0041A7E0h
00484D30  push 004193D0h
00484D73  push 004193D0h
```



## Consolidação dos auxiliares

[Revisão](../PROGRAMACAO/REVISAO_PROGRAMACAO_AUXILIARES.md): ConfiguraFormSQL 00481A90 — predicados Tag; VersaoModulo 00483880 — composição e comparação textual inicial. [Fonte de teste](basConfiguracaoVersaoRecuperado.bas). Nenhum valor de conexão ou decisão final de controle de versão reproduzido; ambos parciais.
