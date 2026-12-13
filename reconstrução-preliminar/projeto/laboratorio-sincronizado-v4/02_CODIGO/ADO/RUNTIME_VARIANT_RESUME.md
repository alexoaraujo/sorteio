# MSVBVM60 — inicialização do frame e despacho de Resume

Evidência estática do DLL distribuído em main/Sorteio/MSVBVM60.DLL.
Blob Git: 794c35890febf980e4d86402a72bb58d83139110.
ImageBase preferencial 66000000. Endereços abaixo são preferenciais do DLL, não endereços observados em processo.

## __vbaChkstk — ordinal 182, RVA 000F576A

Janela de bytes lida diretamente da tabela de exports e desmontada separadamente com GNU objdump, modo i386:

```
51 57 50 3d 00 10 00 00 8d 4c 24 10 72 14 81 e9
00 10 00 00 2d 00 10 00 00 85 01 3d 00 10 00 00
73 ec 2b c8 8b c4 85 01 8d 61 f0 8b 08 89 0c 24
8b 48 04 89 4c 24 04 8b 48 08 89 4c 24 08 8b 48
0c 89 4c 24 0c 59 8d 7c 24 0c c1 e9 02 b8 00 00
00 00 f3 ab 5f 59 c3
```

004A5D70: push ebp; mov ebp,esp; sub esp,18h; dois pushes SEH; mov eax,170h; call 0040C690 (__vbaChkstk). A rotina do DLL preserva os registros e o endereço de retorno na nova pilha. Para esse tamanho, menor que 1000h, o ramo 660F5776 pula a sondagem em páginas. Assumindo DF=0 conforme convenção usual x86, 660F57AF recupera o tamanho, 660F57B0 seleciona destino, 660F57B4 divide por quatro, 660F57B7 zera EAX e 660F57BC usa REP STOSD.

Derivação relativa a EBP: ESP antes de CALL = EBP-20h; entrada do DLL = EBP-24h; três pushes = EBP-30h; ECX inicial = EBP-20h; ECX após subtração = EBP-190h. A região escrita tem 92 DWORDs, de EBP-190h a EBP-21h inclusive. Os 16 bytes de var_30, var_2C, var_28, var_24 estão contidos nessa região. O VARTYPE inicial é zero (VT_EMPTY).

O listing do binder mostra var_30 explicitamente na limpeza de erro 004A70F3 e os quatro DWORDs na cópia 004A7162..004A7176. Não foi encontrada atribuição nominal nesses locais nos caminhos normais. O resultado normal Empty é agora inferência estática fortemente sustentada, não certificado: falta excluir todos os aliases, efeitos de runtime e caminhos excepcionais. Não trocar o adaptador de teste por uma Function operacional com retorno fixo.

## __vbaResume — ordinal 391, RVA 000E3EA6

A leitura dos bytes e a desmontagem confirmaram:
- 660E3EE7 cmp [ebp+8], -2; JE 660E3F02; CALL 660E4063 em 660E3F06.
- 660E3EED cmp [ebp+8], -1; JNE 660E3EFC; CALL 660E4038 em 660E3EF7.
- 660E4057: FF 74 88 04, push [eax+ecx*4+4].
- 660E4082: FF 34 88, push [eax+ecx*4].
- Os dois helpers chamam 66103DAC e retornam com RET 8.

Isso distingue seleção de entrada atual (-2) e próxima entrada (-1) na tabela interna. Corrobora Resume e Resume Next, sem determinar a instrução de retomada de cada binder. Não se trata de execução ou prova de que uma operação externa possa ser repetida com segurança.

A bancada basEquivRuntimeProbes.bas possui controles de linguagem para Variant não atribuído, Resume e Resume Next. São testes de VB6 a compilar futuramente; não chamam o DLL por endereço nem o executável original.
