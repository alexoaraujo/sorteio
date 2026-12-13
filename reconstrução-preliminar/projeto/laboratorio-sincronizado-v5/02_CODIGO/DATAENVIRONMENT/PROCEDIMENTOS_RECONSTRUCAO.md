# DATAENVIRONMENT — reconstrução incremental por VA

Export de referência: [envJogoBingo.dsr](https://github.com/alexoaraujo/sorteio/blob/decompiler/decompiler/02_CODIGO_RECUPERADO/envJogoBingo.dsr) (blob b52f9302fe6d6075eb014c0a453094045d9ea684). 2 entradas. O bloco abaixo é um índice analítico de chamadas e efeitos, não a tradução integral, não uma sequência executável e não prova de CFG. Chamadas em ramos distintos aparecem na ordem do endereço. Slots COM sem receptor resolvido são candidatos apenas. Os endereços estão nos mapas PE verificados da etapa anterior. Nenhum código de produção executado.

## 0047ACD0 — DataEnvironment_Initialize

Export: `Proc_1_0_47ACD0`, linha 13; próxima entrada conhecida 47B890; 778 labels no intervalo.

DataEnvironment_Initialize: propriedades Data Source, Initial Catalog, User ID, Password; interface e valores não reconstruídos. Não copiar credenciais.

Contexto de erro: 0047B622 / 0047B630. Identificação pelo contexto, não pelo nome do export.

```text
0047B646  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
0047AD35  call [004010F8h] ; __vbaOnError
0047AD56  call [004011D4h] ; __vbaLateIdCallLd
0047AD60  call [004011C4h] ; __vbaCastObjVar
0047AF38  call [004011D4h] ; __vbaLateIdCallLd
0047AF42  call [004011C4h] ; __vbaCastObjVar
0047B119  call [004011D4h] ; __vbaLateIdCallLd
0047B123  call [004011C4h] ; __vbaCastObjVar
0047B2FB  call [004011D4h] ; __vbaLateIdCallLd
0047B305  call [004011C4h] ; __vbaCastObjVar
0047B4DD  call [004011D4h] ; __vbaLateIdCallLd
0047B4E7  call [004011C4h] ; __vbaCastObjVar
0047B512  call [004011D4h] ; __vbaLateIdCallLd
0047B51C  call [004011C4h] ; __vbaCastObjVar
0047B6A4  call [004012DCh] ; rtcErrObj
0047B6F3  call [004012DCh] ; rtcErrObj
0047B801  call [0040107Ch] ; __vbaResume
0047B812  call [0040107Ch] ; __vbaResume
0047B818  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000004  0047AD22  n=1
+0000001C  0047AD8A  n=5
+00000028  0047AE1E  n=4
+00000020  0047AEBC  n=5
+00000050  0047B5A6  n=1
+00000044  0047B787  n=1
+00000008  0047B875  n=1
; referências a strings (endereços apenas; sem valores de configuração)
0047ADD4  mov var_7C, 00418E9Ch
0047AFB6  mov var_7C, 00418EF8h
0047B197  mov var_7C, 00418F1Ch
0047B379  mov var_7C, 00418F30h
0047B622  mov edx, 00418E04h
0047B630  mov edx, 004183D8h
```

## 0047B890 — Proc_1_1_47B890

Export: `Proc_1_1_47B890`, linha 794; próxima entrada conhecida 47B960; 68 labels no intervalo.

Inicializa Variant global 004DC038 com Array("Empty") (BSTR literal, não vbEmpty). Helper publicado.

```text
; runtime sem operações de limpeza (amostras até 36)
0047B8D4  call [004011E0h] ; __vbaRedim
0047B90C  call [004011F8h] ; rtcArray
0047B917  call [00401154h] ; __vbaErase
; referências a strings (endereços apenas; sem valores de configuração)
0047B8DD  mov var_2C, 00418F60h
```


## Revisão posterior
Ver [REVISAO_DE_METHODLINKS_INIT.md](REVISAO_DE_METHODLINKS_INIT.md) para 14 contratos COM, 2 destinos nativos e 9 writes globais. Valores de conexão omitidos.
