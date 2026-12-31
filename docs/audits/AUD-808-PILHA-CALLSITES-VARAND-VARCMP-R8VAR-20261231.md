# AUD-808 — Auditoria de pilha dos callsites VarAnd/VarCmp/R8Var — 2026-12-31

## Objetivo

Correlacionar os imports resolvidos em AUD-803/AUD-804/AUD-805 com os bytes e instruções dos callsites nativos em `PE_MAP_A_3.txt`. A finalidade é verificar a quantidade de argumentos fisicamente preparados e identificar discrepâncias antes de inferir semântica.

## Proveniência

- Repositório: `alexoaraujo/sorteio`.
- Branch de evidência: `audit/dbbingo-origem-2004-20261215`.
- Fonte: `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`.
- Blob SHA-1 anteriormente registrado: `9ba3bf684baa6ad6703d36af49556887785a3179`.
- Executável: `Sorteio/Sorteio.exe`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- Import slots resolvidos em AUD-803; exports runtime em AUD-804.
- Nenhum binário executado/carregado.

## 1. Callsite 00495115 — slot IAT 00401204 (__vbaVarAnd)

Trecho:

```asm
004950F8  push eax
004950F9  lea ecx, [ebp-0xDC]
004950FF  push ecx
00495100  lea edx, [ebp-0x88]
00495106  push edx
00495107  call dword ptr [004012F0] ; __vbaVarCmpEq
0049510D  push eax
0049510E  lea eax, [ebp-0x98]
00495114  push eax
00495115  call dword ptr [00401204] ; __vbaVarAnd
```

O callsite apresenta três DWORDs empilhados antes de VarCmpEq e apenas dois DWORDs novos entre o retorno de VarCmpEq e a chamada VarAnd. Entretanto, o wrapper runtime associado a VarAnd em `661095C9` executa três pushes de argumentos e termina com `ret 0x0c`. Essa divergência não deve ser resolvida por suposição.

Pendências específicas:
- determinar se há um argumento já presente no topo da pilha que não foi produzido no bloco imediatamente anterior;
- reconstituir o estado ESP desde o prólogo até 00495115, incluindo caminhos condicionais e calls anteriores;
- verificar se a associação export → wrapper `661095C9` corresponde ao ponto de entrada efetivamente alcançado pelo IAT;
- validar bytes/relocações da entrada IAT e o mapeamento exato do export.

Até fechar a divergência, não afirmar que os dois pushes mostrados representam todos os argumentos de VarAnd nem mapear posições para pvarLeft/pvarRight/pvarResult.

## 2. Callsite 00495107 — slot IAT 004012F0 (__vbaVarCmpEq)

O bloco imediatamente anterior prepara três DWORDs: um valor em EAX e dois endereços locais `[ebp-0xDC]` e `[ebp-0x88]`. O slot IAT está resolvido como `__vbaVarCmpEq` e o export runtime registrado é `660D9962`.

A desmontagem em torno de `660D9962` inclui caminhos de vtable/erro; por isso, o endereço exportado não pode ser descrito como wrapper simples sem conferir o início real do fluxo e os aliases de export. A correlação do callsite com o núcleo `66109696` continua sustentada pelo caminho runtime descrito em AUD-804/AUD-807, mas o ABI completo do ponto de entrada exportado exige uma conferência adicional.

## 3. Callsite 0049632B — slot IAT 004012D4 (__vbaR8Var)

Trecho:

```asm
00496320  lea edx, [ebp-0xCC]
00496326  push edx
00496327  lea eax, [ebp-0x58]
0049632A  push eax
0049632B  call dword ptr [004012D4] ; __vbaR8Var
00496331  sub esp, 8
00496334  fstp qword ptr [esp]
```

Dois ponteiros são empilhados antes do call. Isso parece incompatível com a entrada simples de `__vbaR8Var` em AUD-806, que lê um ponteiro em `[ebp+8]` e termina com `ret 4`. O segundo DWORD pode pertencer a um estado de pilha/argumento externo ou a uma entrada thunk/alias, mas não será descartado sem reconstruir o ESP. A materialização posterior de ST0 em qword na pilha é comprovada por `sub esp,8` e `fstp qword ptr [esp]`.

## 4. Reavaliação de ABI

As divergências observadas em VarAnd e R8Var exigem uma revisão conjunta de:
- endereços de export e seus primeiros bytes;
- aliases/forwarders de exports;
- import thunks e endereços efetivos de entrada;
- pushes, pops, add esp e ret N em todos os caminhos;
- estado ESP na entrada de cada callsite.

Não corrigir os contratos C# ou Python enquanto essas divergências estiverem abertas. A evidência de nome IAT continua confirmada; o ABI dos callsites permanece parcialmente pendente.

## 5. Impacto em C# e Python

Nenhuma alteração de código foi feita. A próxima etapa deve fechar os dois estados de pilha e verificar a entrada real dos exports antes de criar fixtures para VarAnd e R8Var.

## Salvaguardas

- Nenhum EXE/DLL/OCX/TypeLib foi executado ou carregado.
- Nenhuma ativação COM foi realizada.
- Nenhum banco foi acessado.
- Nenhuma credencial foi reconstruída.
- Nenhum original foi alterado.
- Nenhum merge foi realizado.

## Conclusão

AUD-808 documenta uma discrepância real entre o número de argumentos visíveis nos callsites e as convenções de retorno observadas nos helpers runtime. Em vez de forçar uma interpretação, marca a correlação ABI de VarAnd e R8Var como pendente e direciona a próxima análise para o estado completo da pilha e os endereços efetivos de entrada.
