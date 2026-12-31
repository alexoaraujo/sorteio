# AUD-814 — Resolução direta dos exports __vbaFreeObj e __vbaFreeVarList

Data: 2026-12-31  
Escopo: análise estática da DLL VB6, tabela de exports e callsites de limpeza posteriores a rtcDateAdd.  
Segurança: nenhum binário foi executado ou carregado; nenhuma ativação COM foi realizada.

## 1. Identidade e integridade da DLL

- Repositório/caminho: `alexoaraujo/sorteio`, `Sorteio/MSVBVM60.DLL`.
- Git blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`.
- SHA-256 previamente calculado para o mesmo blob: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.
- PE32, ImageBase `0x66000000`.
- Export Directory RVA `0x23000`, tamanho `0x511E`.
- Ordinal base 100; NumberOfFunctions 1911; NumberOfNames 635.
- Os nomes foram cruzados diretamente por `AddressOfNames`, com índice ordinal obtido em `AddressOfNameOrdinals`, e RVA em `AddressOfFunctions`. O RVA foi testado contra o intervalo da Export Directory para identificar forwarders.

## 2. Exports resolvidos

| Nome | Índice na tabela | Ordinal | RVA | VA | Forwarder |
|---|---:|---:|---:|---:|---|
| `__vbaFreeObj` | 29 | 129 | `0x0D9A27` | `0x660D9A27` | Não |
| `__vbaFreeVarList` | 145 | 245 | `0x1072A2` | `0x661072A2` | Não |

A resolução é independente dos endereços anteriormente inferidos a partir de posições no dump de desmontagem. Os valores antigos `0x66024FD4` e `0x66100073` permanecem formalmente retirados e não devem ser reutilizados como entrypoints desses exports.

## 3. __vbaFreeObj — entrypoint e comportamento comprovado

Bytes no entrypoint `0x660D9A27`:

```asm
660D9A27  push esi
660D9A28  mov  esi, ecx
660D9A2A  mov  eax, [esi]
660D9A2C  test eax, eax
660D9A2E  je   660D9A39
660D9A30  mov  ecx, [eax]
660D9A32  push eax
660D9A33  call dword ptr [ecx+8]
660D9A36  and  dword ptr [esi], 0
660D9A39  pop  esi
660D9A3A  ret
```

Conclusões diretamente sustentadas pelo fluxo:

1. O endereço do slot/variável que contém o ponteiro do objeto chega em `ECX`.
2. O helper lê o ponteiro armazenado nesse slot.
3. Se o ponteiro não for nulo, obtém o vtable e chama o método no deslocamento `+8`, passando o próprio ponteiro do objeto na pilha. No ABI COM usual, esse slot corresponde a `IUnknown::Release`; a identificação da chamada pelo deslocamento e pelo argumento é evidência estática.
4. Depois da chamada, zera o DWORD do slot.
5. Se o ponteiro já for nulo, apenas retorna.
6. A função termina com `ret` simples: não remove argumentos da pilha. O argumento de entrada é passado em `ECX`, não como argumento de pilha.

### Callsite do projeto

Em `00496353–00496356`:

```asm
00496353 lea ecx, [ebp-0x44]
00496356 call [004013AC] ; __vbaFreeObj
```

O callsite passa em ECX o endereço da variável local `[ebp-0x44]`, consistente com o contrato observado no entrypoint. Não há push de argumento nem limpeza de pilha após a chamada.

## 4. __vbaFreeVarList — entrypoint identificado; ABI ainda em análise

Bytes e desmontagem no entrypoint `0x661072A2`:

```asm
661072A2  mov  ecx, [esp+8]
661072A6  push esi
661072A7  lea  esi, [esp+0x10]
661072AB  call 660FEA4C
661072B0  mov  eax, [esp+8]
661072B4  cmp  eax, 1
661072B7  jbe  661072CB
661072B9  push edi
661072BA  lea  edi, [eax-1]
661072BD  mov  ecx, [esi]
661072BF  add  esi, 4
661072C2  call 660FEA4C
661072C7  dec  edi
661072C8  jne  661072BD
661072CA  pop  edi
661072CB  pop  esi
661072CC  ret
```

O export está identificado com segurança, mas a interpretação completa dos parâmetros e do helper interno `0x660FEA4C` ainda não está fechada. A rotina usa valores de pilha e um cursor em ESI, chama repetidamente o helper interno e retorna sem remover argumentos (`ret` simples). Não se atribui aqui uma assinatura C, ordem semântica de parâmetros ou número de itens liberados sem reconciliar o frame do caller e o contrato de `0x660FEA4C`.

### Callsite do projeto

```asm
0049635C lea eax, [ebp-0x68]
0049635F push eax
00496360 lea ecx, [ebp-0x58]
00496363 push ecx
00496364 push 2
00496366 call [0040104C] ; __vbaFreeVarList
0049636C add esp, 0x0C
```

Fatos observáveis: três DWORDs são empilhados antes da chamada e o caller recupera 12 bytes após o retorno. A ordem física é a ordem inversa dos pushes, mas a correspondência semântica de cada posição com os registradores/locais consumidos pelo helper ainda requer rastreamento completo. Não se declara que o literal `2` seja necessariamente uma contagem sem demonstrar o contrato de todos os argumentos.

## 5. Atualização do contrato IAT

O CSV `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv` foi atualizado:

- IAT `004013AC` → `__vbaFreeObj` → ordinal 129 → VA `0x660D9A27`.
- IAT `0040104C` → `__vbaFreeVarList` → ordinal 245 → VA `0x661072A2`.
- Ambos marcados como `confirmed`, com origem na Import Directory e na Export Directory da DLL identificada por hash.

## 6. Pendências técnicas seguintes

1. Desmontar e identificar o contrato do helper interno `0x660FEA4C`.
2. Reconciliar o frame de `__vbaFreeVarList` com o callsite, sem presumir a semântica do literal 2.
3. Rastrear os VARIANTs `[ebp-0x58]` e `[ebp-0x68]` desde suas inicializações até a limpeza.
4. Conferir se há outros callsites de ambos os helpers no executável e comparar padrões.
5. Só então formalizar a assinatura de alto nível e atualizar o parser/contratos de reconstrução.

## 7. Limites

Esta auditoria resolve identidade, ordinal, RVA e VA dos exports e descreve o fluxo de `__vbaFreeObj`. Não prova comportamento de runtime do programa, não executa a DLL, não valida COM, e não fecha ainda a ABI semântica de `__vbaFreeVarList`. Nenhum código-fonte reconstruído foi alterado com base em hipóteses.
