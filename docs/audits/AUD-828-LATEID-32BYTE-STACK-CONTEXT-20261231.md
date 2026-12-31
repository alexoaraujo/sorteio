# AUD-828 — Contexto de pilha dos callsites LateId com ajuste de 32 bytes

**Data:** 2026-12-31  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Base:** AUD-827 — epílogos de `__vbaVarCat` e `__vbaLateIdCallLd`  
**Comparação:** branch `docs/aud-242-form-descriptor-20261228`; o SHA-256 do executável atual coincide com o valor registrado em AUD-242.

## 1. Objetivo

Determinar se os três `ADD ESP, 0x20` que aparecem imediatamente após chamadas a `__vbaLateIdCallLd` representam oito argumentos exclusivos desse helper ou se refletem uma sequência de chamadas e valores de pilha pendentes.

## 2. Exports auxiliares identificados

O inventário de imports do executável identifica os seguintes IATs:

| IAT no Sorteio.exe | Helper | Ordinal | Export VA | Epílogo verificado | Limpeza pelo callee |
|---|---|---:|---:|---|---:|
| `0x004011C4` | `__vbaCastObjVar` | 179 | `0x660D9BF3` | `5E C2 08 00` (`pop esi; ret 0x08`) em `+0x2A`; RET em `0x660D9C1E` | 8 bytes |
| `0x004010FC` | `__vbaObjSet` | 349 | `0x660D9A69` | `5E C2 08 00` (`pop esi; ret 0x08`) em `+0x13`; RET em `0x660D9A7D` | 8 bytes |
| `0x004011D4` | `__vbaLateIdCallLd` | 283 | `0x66108B65` | `RET` em `0x66108B83` | 0 bytes |
| `0x0040116C` | `__vbaChkstk` | 182 | `0x660F576A` | `lea esp,[ecx-0x10]` em `0x660F5792`; `5F 59 C3` (`pop edi; pop ecx; ret`) em `0x660F57C0` | 0 bytes; reserva EAX bytes |

A desmontagem foi realizada sobre `Sorteio/MSVBVM60.DLL` como PE32 x86, sem carregar ou executar a DLL.

O wrapper exportado `__vbaLateIdCallLd` lê os slots `[ebp+08h]`, `[ebp+0Ch]`, `[ebp+10h]` e `[ebp+14h]`, e calcula `lea eax, [ebp+18h]` antes de chamar o helper interno. Isso é compatível com quatro slots fixos seguidos por um vetor/cauda de argumentos na pilha. Portanto, os ajustes de 16 e 32 bytes podem refletir caudas de tamanhos diferentes; essa interpretação ainda não está provada, porque os três casos de 32 bytes também têm estado de pilha pendente proveniente das chamadas anteriores.

## 3. Procedimentos chamadores e sequências observadas

A associação foi obtida cruzando os endereços com os intervalos `procedure_start_va` / `procedure_end_exclusive_va` já inventariados em `DE_FREEVARLIST_CALLSITES_PROCEDURES.csv` (blob `a54d5efbcd848d8ff5e11018ab7f0db3e2415294`). Os três callsites pertencem a dois procedimentos:

| Callsite | Procedimento | Intervalo estático |
|---|---|---|
| `00494017` | `frmProgramacao.frm cmdChecaInconsistencia_UnknownEvent_9` | `00493D60`–`00494A40` |
| `00494440` | `frmProgramacao.frm cmdChecaInconsistencia_UnknownEvent_9` | `00493D60`–`00494A40` |
| `0049A4EF` | `frmProgramacao.frm grd_UnknownEvent_14` | `0049A3F0`–`0049A830` |

Os três callsites apresentam a mesma estrutura geral:

1. existe um ajuste anterior `ADD ESP, 0x10`;
2. ocorre uma chamada a `__vbaCastObjVar`;
3. ocorre uma chamada a `__vbaObjSet`;
4. ocorre a chamada a `__vbaLateIdCallLd`;
5. imediatamente depois, o caller executa `ADD ESP, 0x20`.

| Callsite LateId (32 bytes) | Procedimento | Ajuste anterior | CastObjVar | ObjSet | LateId | Ajuste posterior | Próximo LateId (16 bytes) |
|---|---|---|---|---|---|---|---|
| `00494017` | `cmdChecaInconsistencia` | `00493FFD` | `00494001` | `0049400C` | `00494017` | `0049401D: ADD ESP,20h` | `00494037`, ajuste `0049403D: ADD ESP,10h` |
| `00494440` | `cmdChecaInconsistencia` | `00494426` | `0049442A` | `00494435` | `00494440` | `00494446: ADD ESP,20h` | `00494460`, ajuste `00494466: ADD ESP,10h` |
| `0049A4EF` | `grd_UnknownEvent_14` | `0049A4D5` | `0049A4D9` | `0049A4E4` | `0049A4EF` | `0049A4F5: ADD ESP,20h` | `0049A50F`, ajuste `0049A515: ADD ESP,10h` |

Em cada procedimento, logo após o bloco de 32 bytes há outra sequência para o mesmo export `__vbaLateIdCallLd`, desta vez seguida por `ADD ESP, 0x10`. Isso reforça que 16/32 são ajustes do caller dependentes da sequência e não uma convenção fixa do export.

Cada janela ampliada contém cinco instruções `PUSH` explícitas (20 bytes) entre o ajuste anterior e o ajuste posterior. As duas chamadas auxiliares anteriores ao LateId possuem epílogos `RET 0x08`, totalizando 16 bytes de limpeza pelo callee; o LateId termina em `RET` simples.

### 3.1. Relação com o stack probe

Os três procedimentos chamadores executam `mov eax, 0x10` e chamam o thunk `0x0040C690` antes da sequência de helpers:
- `00494017`: stack probe em `00493FA1`;
- `00494440`: stack probe em `004943CA`;
- `0049A4EF`: stack probe em `0049A482`.

O thunk `0x0040C690` salta para o IAT `0x0040116C`, resolvido no inventário como `MSVBVM60.DLL!__vbaChkstk` (ordinal 182, VA `0x660F576A`). O pedido observado em EAX é de 16 bytes. Essa alocação/probe é uma hipótese relevante para explicar a diferença entre os ajustes de 16 e 32 bytes, mas ainda não será tratada como causa até que o epílogo de `__vbaChkstk` e o saldo de ESP desde o prólogo sejam verificados.

### 3.2. Epílogo e efeito de pilha de `__vbaChkstk`

O export `__vbaChkstk` foi desmontado a partir de `0x660F576A` (ordinal 182). O epílogo termina em `0x660F57C0` com os bytes `5F 59 C3` (`pop edi; pop ecx; ret`): não há imediato de limpeza de argumentos.

O corpo usa EAX como tamanho solicitado e altera ESP para reservar essa quantidade de bytes; também copia o cabeçalho da pilha para a nova posição e toca/zera a área reservada. Assim, com `EAX=0x10`, o efeito do helper é reservar **16 bytes** e retornar sem remover os argumentos que o caller já havia empilhado. Nos três procedimentos, há três DWORDs empilhados antes do stack probe; eles permanecem no contexto da pilha, deslocados pela alocação. A componente de estado introduzida por essa sequência é, portanto, **12 bytes de argumentos + 16 bytes de área reservada = 28 bytes**, antes de considerar as chamadas seguintes.

A desmontagem de `__vbaChkstk` foi arquivada no artefato CI `18363057083` (workflow `53045202419`). A execução `53045559563` também validou no runner a identidade do export, o epílogo `RET` simples e os bytes `8D 61 F0` da alteração de ESP.

A hipótese `28 + 4 = 32` fica **retirada como explicação do ajuste final**. Os três pushes anteriores ao probe (12 bytes) e a reserva de 16 bytes identificam 28 bytes de contexto criado nessa sequência, mas não provam que esse contexto permaneça pendente até o `ADD ESP, 0x20`. A desmontagem integral revelou uma chamada indireta pela vtable em `[reg+0x38C]` antes da cadeia de helpers; seu contrato de limpeza não foi identificado. O saldo local de 4 bytes continua correto apenas para a janela entre o ajuste anterior de 16 bytes e o LateId alvo, não como saldo integral do procedimento. Ver AUD-829 para a análise e a pendência da ABI da chamada indireta.

### 3.3. Reconciliação ampliada das três sequências de 32 bytes (AUD-832)

A análise da região completa de \`frmProgramacao\` relacionou os três callsites de vtable abaixo aos três LateId finais com \`ADD ESP,0x20\`:

| Chamada vtable | Stack probe | LateId final | Ajuste final |
|---|---|---|---:|
| \`00493FE1\` | \`00493FA1\` | \`00494017\` | 32 |
| \`0049440A\` | \`004943CA\` | \`00494440\` | 32 |
| \`0049A4B9\` | \`0049A482\` | \`0049A4EF\` | 32 |

Em cada sequência, a moldura imediatamente anterior à chamada vtable contém:
- três pushes antes do probe: 12 bytes;
- reserva \`__vbaChkstk(EAX=0x10)\`: 16 bytes;
- cinco pushes explícitos depois do probe: 20 bytes;
- push do receptor \`[EBP+0x8]\`: 4 bytes.

Após a chamada vtable, a cadeia observada contém dois \`__vbaObjSet\` (\`RET 8\` cada), um \`__vbaCastObjVar\` (\`RET 8\`), dois \`__vbaLateIdCallLd\` (\`RET\` simples), e ajustes do caller de 16 e 32 bytes. Os pushes dos cinco helpers somam 36 bytes; as limpezas dos três helpers com \`RET 8\` somam 24 bytes; os dois ajustes do caller somam 48 bytes. Portanto, os 72 bytes de pushes fora da reserva local são exatamente cobertos por 24+48 bytes de limpeza conhecida.

O saldo algébrico que resta é **a reserva local de 16 bytes menos a limpeza ainda desconhecida do destino vtable \`+0x38C\`**. Se o destino não limpar argumentos, os 16 bytes permanecem como área temporária até o epílogo do procedimento; se limpar 16 bytes, a pilha fica balanceada antes desse epílogo. A evidência do caller, isoladamente, não escolhe entre esses casos.

Assim, o \`ADD ESP,0x20\` não representa oito argumentos do \`__vbaLateIdCallLd\`, nem prova por si só a limpeza do slot \`+0x38C\`. A convenção do destino vtable continua pendente. O CSV AUD-832 registra os três pushes pré-probe, o bloco de quatro DWORDs e os cinco pushes pós-probe por callsite.

## 4. Resultado aritmético limitado à janela visível

Na janela estreita, os cinco pushes visíveis somam 20 bytes; \`__vbaCastObjVar\` e \`__vbaObjSet\` limpam 8 bytes cada; \`__vbaLateIdCallLd\` limpa zero; e o caller executa \`ADD ESP,0x20\`. O saldo aritmético de 4 bytes é correto **apenas para essa janela isolada**. A análise ampliada da seção 3.3 demonstra que há pushes anteriores ao probe, a reserva local de 16 bytes, o push do receptor e chamadas intermediárias adicionais.

**Conclusão revisada:** os 32 bytes não podem ser interpretados como prova de oito argumentos fornecidos exclusivamente a \`__vbaLateIdCallLd\`. A cadeia completa fecha os pushes conhecidos fora da reserva local; permanece desconhecida somente a limpeza que o destino vtable \`+0x38C\` possa aplicar à área de 16 bytes. Não se atribui \`RET n\` ao destino indireto sem seu epílogo ou contrato comprovado.

## 5. Artefato auditável

`AUD-828-LATEID-32BYTE-STACK-CONTEXT-20261231.csv` registra, por callsite, os endereços dos pushes, as chamadas aos três helpers, os endereços dos epílogos, os bytes limpos por cada callee e o saldo aritmético limitado à janela visível.

## 6. Desmontagem dos procedimentos completos e pendências

A CI executou `objdump` sobre os intervalos completos dos dois procedimentos chamadores, incluindo seus prólogos e as três chamadas-alvo. Os arquivos `caller-cmdChecaInconsistencia.asm` e `caller-grd-UnknownEvent-14.asm` foram incluídos no artefato do workflow `53044674625` (artefato `18362214385`). A desmontagem confirma as posições dos callsites, mas ainda não equivale a uma simulação completa do ESP.

Pendências:
1. Rastrear a pilha desde o prólogo de cada procedimento, contabilizando todos os `PUSH`, `POP`, `SUB/ADD ESP`, chamadas diretas e chamadas COM via vtable.
2. Inventariar as convenções de limpeza de todos os helpers intermediários que participam desses procedimentos.
3. Confirmar se os slots adicionais lidos por `__vbaLateIdCallLd` representam argumentos variádicos, valores ocultos ou estruturas de temporários.
4. Não converter o ajuste de 32 bytes em contagem de parâmetros sem evidência de toda a cadeia.

## Segurança e integridade

Somente leitura de bytes PE, tabelas de import/export e desmontagem estática. Nenhuma execução do aplicativo, carregamento de DLL, invocação COM/ActiveX, alteração de registro ou modificação dos binários originais.

**Status AUD-828:** evidência suficiente para rejeitar a interpretação simplista de “oito argumentos do LateId”; saldo completo da pilha dos três chamadores permanece pendente.
