# AUD-796 — Def-use de __vbaObjSet nos 15 callsites LateId — 2026-12-31

## Objetivo

Determinar o que o helper `__vbaObjSet` faz na sequência dos 15 callsites LateId e rastrear os valores/locais imediatamente passados ao `__vbaLateIdCallLd`.

## Fontes e integridade

### Executável Sorteio.exe
- `Sorteio/Sorteio.exe`, Git blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, 909.312 bytes.
- PE Import Directory / FirstThunk: AUD-795.
- PE map: `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`, blob SHA `9ba3bf684baa6ad6703d36af49556887785a3179`.

### Runtime MSVBVM60.DLL
- `decompiler/sorteio_original/MSVBVM60.DLL`, Git blob SHA `794c35890febf980e4d86402a72bb58d83139110`, 1.386.496 bytes.
- Export `__vbaObjSet`: ordinal 349, VA `660D9A69`.
- Runtime disassembly artifact: Actions run `49289183316`, artifact `16752856066`.
- ZIP SHA-256 verificado: `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- `capstone.asm`: 12.838.690 bytes; `objdump.asm`: 39.086.952 bytes.
- Trechos usados: `660D9A69` e `66105DFD` em `capstone.asm`. Nenhum binário foi executado ou carregado.

## 1. Wrapper exportado __vbaObjSet

Trecho de `capstone.asm`:

```asm
660D9A69  push esi
660D9A6A  mov esi, [esp+08]
660D9A6E  push 1
660D9A70  push esi
660D9A71  push [esp+14]
660D9A75  call 66105DFD
660D9A7A  mov eax, [esi]
660D9A7C  pop esi
660D9A7D  ret 8
```

A leitura posicional do stack mostra que o wrapper recebe dois argumentos: endereço do slot de destino e ponteiro de objeto de origem. Ele chama a rotina interna `66105DFD` com os argumentos reordenados e flag literal 1; após a chamada, devolve o conteúdo do slot de destino em EAX.

## 2. Rotina interna 66105DFD

```asm
66105DFD  cmp word ptr [esp+0C], 0
66105E03  push esi
66105E04  mov esi, [esp+08]
66105E08  jne 66105E14
66105E0A  test esi, esi
66105E0C  je 66105E14
66105E0E  mov eax, [esi]
66105E10  push esi
66105E11  call [eax+04]
66105E14  mov eax, [esp+0C]
66105E18  mov ecx, [eax]
66105E1A  mov [eax], esi
66105E1C  test ecx, ecx
66105E1E  je 66105E26
66105E20  mov eax, [ecx]
66105E22  push ecx
66105E23  call [eax+08]
66105E26  pop esi
66105E27  ret 0C
```

### Semântica sustentada pelo fluxo

- O terceiro argumento controla a aquisição de referência: se for zero, e o novo objeto não for nulo, o código chama o slot vtable `+4` do objeto novo (AddRef).
- O helper lê o valor anterior no slot de destino e grava o ponteiro novo.
- Se o valor anterior não for nulo, chama o slot vtable `+8` do objeto anterior (Release).
- O wrapper `__vbaObjSet` passa flag 1; portanto, neste caminho específico, o ramo condicional de AddRef é ignorado. O Release do valor anterior continua aplicável.
- O wrapper devolve o valor armazenado no slot de destino.

Isto é evidência direta de atribuição de referência de objeto com política de ownership/contagem de referências controlada pela flag. Não é seguro simplificar como “sempre faz AddRef”: a flag usada pelo wrapper exportado é 1 e pula esse ramo.

## 3. Def-use nos 15 callsites

Em cada bloco, a chamada virtual do controle produz EAX. O código empilha esse EAX e o endereço de um local; chama `__vbaObjSet`; empilha o objeto retornado em EAX; e empilha outro local antes de chamar `__vbaLateIdCallLd`.

| Controle | Vtable slot | Call ObjSet | Destino ObjSet | Call LateId | 1º local LateId |
|---|---:|---:|---:|---:|---:|
| txtDt_Inicio | 039C | 00494E6E | [ebp-44] | 00494E79 | [ebp-58] |
| txtHr_Inicio | 0384 | 00494EAD | [ebp-48] | 00494EB8 | [ebp-78] |
| txtDt_Fim | 03A0 | 00494F3D | [ebp-44] | 00494F48 | [ebp-58] |
| txtHr_Fim | 0388 | 00494F7C | [ebp-48] | 00494F87 | [ebp-78] |
| cboTipoRodada | 036C | 004950A5 | [ebp-44] | 004950B0 | [ebp-58] |
| txtVl_Cartela | 035C | 004950E4 | [ebp-48] | 004950EF | [ebp-78] |
| txtVl_Cartela | 035C | 00495847 | [ebp-44] | 00495852 | [ebp-58] |
| txtVl_Serie | 0364 | 00495949 | [ebp-44] | 00495954 | [ebp-58] |
| txtVl_Linha | 0368 | 00495A4B | [ebp-44] | 00495A56 | [ebp-58] |
| txtVl_Bingo | 0374 | 00495B4D | [ebp-44] | 00495B58 | [ebp-58] |
| txtQt_BolaMaxima | 0360 | 00495C4F | [ebp-44] | 00495C5A | [ebp-58] |
| cboTipoSerie | 0370 | 00495D51 | [ebp-44] | 00495D5C | [ebp-58] |
| txtQt_CartJogador | 0378 | 00495E53 | [ebp-44] | 00495E5E | [ebp-58] |
| cboTipoRodada | 036C | 00495F55 | [ebp-44] | 00495F60 | [ebp-58] |
| txtIntervalo | 0380 | 004962F9 | [ebp-44] | 00496304 | [ebp-58] |

### Padrão de argumentos por callsite

Exemplo `00494E79`:

```asm
00494E63  call [eax+039C]       ; resultado virtual em EAX
00494E69  push eax              ; objeto de origem
00494E6A  lea edx, [ebp-44]     ; endereço do destino
00494E6D  push edx
00494E6E  call [004010FC]       ; __vbaObjSet
00494E74  push eax              ; objeto lido do destino após ObjSet
00494E75  lea eax, [ebp-58]     ; local passado em primeiro lugar ao LateId
00494E78  push eax
00494E79  call [004011D4]       ; __vbaLateIdCallLd
```

A mesma forma foi conferida nos 15 blocos do PE map. Os dois endereços de locals são offsets de frame, não nomes VB6 recuperados. A classificação como destino de ObjSet e primeiro local do LateId decorre da posição efetiva dos argumentos na chamada.

## 4. Consequências para a reconstrução

1. Os 15 callsites não passam um objeto COM arbitrário inferido: recebem o valor retornado por uma chamada virtual do controle identificado pelo slot.
2. `__vbaObjSet` copia esse ponteiro para um local temporário e devolve o conteúdo armazenado.
3. O retorno de `__vbaObjSet` é então empilhado como segundo argumento do wrapper LateId; um segundo local é empilhado como primeiro argumento.
4. A identidade do membro COM/DISPID, os argumentos de Invoke e o significado de cada primeiro local LateId continuam pendentes. Não inferir que o local é necessariamente pVarResult, DISPPARAMS ou VARIANT sem concluir a análise do wrapper `66107922` e da rotina de preparação.
5. Os imediatos `0x2E` nos combos continuam associados às chamadas virtuais anteriores, não ao DISPID LateId.

## 5. Próxima etapa — AUD-797

- Reavaliar `66107922` com a nova informação de que o segundo argumento de LateId é o objeto retornado por ObjSet.
- Seguir o ponteiro local passado como primeiro argumento e reconstruir a estrutura que chega a `IDispatch::Invoke`.
- Recuperar o objeto/IDispatch real e os campos de DISPPARAMS por callsite.
- Só atribuir DISPID/invkind/membro após correlacionar stack, VARIANT e objeto.

## Salvaguardas

- Apenas bytes e desmontagem estática; não executar nem carregar DLL/EXE/OCX.
- Nenhuma conexão ou escrita em banco.
- Nenhuma credencial reconstruída.
- Nenhum merge realizado.

## Conclusão

AUD-796 fecha o elo anterior ao LateId: cada um dos 15 callsites chama um método virtual do controle, atribui o ponteiro retornado a um local via `__vbaObjSet`, e passa o ponteiro resultante ao wrapper `__vbaLateIdCallLd` junto com um segundo local. O comportamento de atribuição/Release está sustentado pelo wrapper e pela rotina interna do runtime; os detalhes finais de Invoke permanecem pendentes.


## Aditivo de correlação — AUD-797

A análise da pilha foi continuada até `IDispatch::Invoke`. Os dois valores staged antes da chamada virtual permanecem como argumentos terceiro/quarto do wrapper LateId; o terceiro é encaminhado como DISPID. Com os TypeLibs, os 15 callsites foram identificados como acessos ao membro `Value`: DISPID 0 nos controles TDBNumber/TDBDate/TDBTime e DISPID 0x2E em _DSSDBCombo. A tabela completa consta em AUD-797 e `DE_CMDPROCESSAR_LATEID_VALUE_CORRELACAO.csv`. A interpretação antiga que atribuía 0x2E à chamada virtual fica supersedida.
