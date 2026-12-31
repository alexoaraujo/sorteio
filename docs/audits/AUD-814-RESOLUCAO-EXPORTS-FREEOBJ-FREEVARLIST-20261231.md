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


## 8. Addendum — ABI de __vbaFreeVarList reconciliada com o callsite

A aparente divergência de offsets decorreu do `push esi` entre a primeira leitura do segundo argumento e a leitura subsequente do contador. Recalculando os offsets após essa instrução, o frame fica coerente e a ABI física pode ser fechada.

### Entry point com offsets anotados

Na entrada, ESP aponta para o endereço de retorno:

- `[ESP+4]`: argumento 1, contador.
- `[ESP+8]`: argumento 2, ponteiro para a primeira variável VARIANT.
- `[ESP+0xC]`: argumento 3, ponteiro para a segunda variável VARIANT (e sequência de ponteiros seguintes, se count for maior).

Fluxo:

1. `mov ecx,[esp+8]` captura o primeiro ponteiro VARIANT.
2. `push esi` preserva ESI.
3. `lea esi,[esp+0x10]` aponta para o argumento 3 original, isto é, o próximo ponteiro VARIANT.
4. `call 0x660FEA4C` processa o primeiro VARIANT através do helper interno.
5. Depois do push de ESI, `[esp+8]` corresponde a `[esp_original+4]`, portanto ao argumento 1 (contador), não ao argumento 2. O código compara esse contador com 1.
6. Para cada item restante, lê um DWORD em `[esi]`, avança ESI em 4 bytes e chama novamente `0x660FEA4C`. O loop executa count-1 vezes.
7. Restaura registradores e retorna com `ret` simples; a pilha de argumentos é limpa pelo caller.

Assim, a ABI física é: primeiro argumento = quantidade de ponteiros; segundo argumento = primeiro ponteiro para VARIANT; argumentos seguintes = ponteiros adicionais para VARIANT. O chamador deve empilhar os ponteiros em ordem inversa e, por último, o contador. O helper não remove os argumentos da pilha.

### Confirmação no callsite de CMDProcessar

O chamador executa:

```asm
0049635C lea eax, [ebp-0x68] ; ponteiro VARIANT #2
0049635F push eax
00496360 lea ecx, [ebp-0x58] ; ponteiro VARIANT #1
00496363 push ecx
00496364 push 2              ; count
00496366 call [0040104C]     ; __vbaFreeVarList
0049636C add esp, 0x0C
```

Na entrada do helper, a disposição é: argumento 1 = 2; argumento 2 = `&[ebp-0x58]`; argumento 3 = `&[ebp-0x68]`. O helper processa exatamente esses dois ponteiros VARIANT conforme o contador. O `add esp,0x0C` confirma que o caller limpa os três DWORDs, compatível com o `ret` simples do export.

### Helper interno 0x660FEA4C

O alvo chamado pelo loop começa com bytes `56 8B F1 66 8B 0E 66 83 F9 08 ...`: salva ESI, copia ECX para ESI e lê o VARTYPE no início da estrutura apontada. Para tipos abaixo de 8, o fluxo observado zera o DWORD inicial e retorna; tipos a partir de 8 seguem para tratamento adicional em `0x6610395E`. O endereço é usado como helper interno pelo export, mas não foi associado aqui a um nome de export público. A semântica completa de todos os tipos e recursos gerenciados continua fora do escopo deste addendum.

### Conclusão atualizada

A ABI de lista está agora confirmada no nível físico: `count, ptr1, ptr2, ...`, com ponteiros de VARIANT e limpeza de pilha pelo caller. Isso fecha a interpretação do callsite com dois temporários sem extrapolar o comportamento interno de cada VARTYPE.


## 9. Addendum — ramificações observadas no helper de limpeza VARIANT (0x660FEA4C)

O helper chamado por `__vbaFreeVarList` recebe em ECX o endereço do VARIANT. O início observado é `push esi; mov esi,ecx; mov cx,[esi]; cmp cx,8`. Para VARTYPE abaixo de 8, o fluxo simples zera o DWORD inicial da estrutura e retorna. Para tipos iguais ou superiores a 8, segue para `0x6610395E`, que testa flags e despacha por tipo.

Ramos relevantes confirmados na desmontagem:

- Flag BYREF (bit `0x4000`, testada em CH com máscara `0x40`): segue para o caminho de limpeza do descritor sem liberar o recurso apontado. A descrição aqui limita-se ao ramo observado; não presume semântica de todos os casos BYREF compostos.
- VARTYPE 8 (BSTR): lê o ponteiro em `[esi+8]`, chama OLEAUT32 `SysFreeString` pelo IAT `0x660019E8` (RVA IAT `0x19E8`) e zera o DWORD inicial.
- VARTYPE 9 (interface): lê o ponteiro em `[esi+8]`, chama o método vtable `+8` (Release) e zera o DWORD inicial.
- Flag ARRAY (bit `0x2000`, testada em CH com máscara `0x20`): o ramo acessa o SAFEARRAY, ajusta uma flag no descritor e chama OLEAUT32 `SafeArrayDestroy` pelo IAT `0x66001A48` (RVA IAT `0x1A48`), depois zera o DWORD inicial.
- Outros tipos gerenciados caem no caminho que chama OLEAUT32 `VariantClear` pelo IAT `0x660019E0` (RVA IAT `0x19E0`).

Os três nomes OLEAUT32 foram conferidos no inventário de imports da própria DLL: `VariantClear` em IAT RVA 6624 (`0x19E0`), `SysFreeString` em 6632 (`0x19E8`) e `SafeArrayDestroy` em 6728 (`0x1A48`). Isso confirma a identidade dos alvos IAT sem execução do runtime.

Este mapeamento descreve somente os ramos concretos identificados. Não substitui a especificação completa de `VariantClear`, não cobre todas as combinações de VARTYPE/flags e não atribui um nome de export público ao helper interno `0x660FEA4C`.


## 10. Automação reprodutível da resolução de exports

Foi acrescentado ao repositório um parser PE de exports, exclusivamente estático:

- `tools/vb6_pe_export_inventory.py`: lê DOS/COFF/Optional Header, seções, Export Directory, arrays de funções/nomes/ordinais, converte RVA em offset raw, calcula VA e identifica forwarders.
- `tools/tests/test_vb6_pe_export_inventory.py`: cobre export nomeado direto, ordinal derivado, forwarder, PE inválido e índice ordinal fora dos limites.
- Workflow atualizado: `.github/workflows/vb6-typelib-parser-validation.yml`, incluindo compilação, testes focados e leitura da DLL original.

A validação automatizada da DLL exige tamanho 1.386.496 bytes, ImageBase `0x66000000`, Export Directory RVA `0x23000` e os pares exatos:

- `__vbaFreeObj`: ordinal 129, RVA `0x0D9A27`, VA `0x660D9A27`, sem forwarder.
- `__vbaFreeVarList`: ordinal 245, RVA `0x1072A2`, VA `0x661072A2`, sem forwarder.

### GitHub Actions

- Run ID: `53001492901` (run number 34).
- Commit do workflow executado: `15fb421fd4b18c60db42c9c8d5ca2872eda54c76`.
- Resultado final: `completed / success`.
- Parser/test modules: compilação Python concluída.
- Testes focados PE import: concluídos com sucesso.
- Testes focados PE export: concluídos com sucesso.
- Validação da export directory da DLL original: concluída com sucesso.
- Testes Python de contratos de controle: concluídos com sucesso.
- Build C# .NET 8: concluído com sucesso.
- Testes TypeLib focados e suíte completa `tools/tests`: concluídos com sucesso.
- Parser de imports do executável, desmontagem PE dirigida e inventário dos quatro OCXs: concluídos com sucesso.

A execução é análise de bytes em ambiente GitHub Actions. Não equivale a executar o aplicativo VB6, carregar a DLL, ativar COM ou validar comportamento em runtime.
