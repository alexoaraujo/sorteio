# R98 — proveniência de entrada e argumento em 6605B680

Data: 2026-12-23  
Módulo: `decompiler/sorteio_original/MSVBVM60.DLL`  
Método: análise estática PE x86, Capstone e CFG limitado; nenhum binário foi executado.

## 1. Conclusão

**A entrada proprietária e a origem estrutural de `[ESP+14h]` estão resolvidas.**

- Entrada da função proprietária: `6605B67C`.
- Caller direto: `66059C7D`, CALL em `66059D10`.
- Argumento passado: `ESI`, empilhado em `66059D0F`.
- Origem de ESI no caller: primeiro argumento de `66059C7D`, carregado em `66059C80`.
- O mesmo ponteiro é passado como `this` para `660653AB` em um segundo caminho da mesma função.

## 2. Frame da função proprietária

Bytes/instruções confirmados:

```asm
6605B67C  53             push ebx
6605B67D  55             push ebp
6605B67E  56             push esi
6605B67F  57             push edi
6605B680  8B 7C 24 14    mov edi, [esp+14h]
...
6605B74C  5F             pop edi
6605B74D  5E             pop esi
6605B74E  5D             pop ebp
6605B74F  5B             pop ebx
6605B750  C2 04 00       ret 4
```

Na entrada convencional de CALL, antes do prólogo:
- `[ESP]` contém o endereço de retorno;
- `[ESP+4]` contém o primeiro argumento.

Depois dos quatro PUSH:
- `[ESP+0]` = EDI salvo;
- `[ESP+4]` = ESI salvo;
- `[ESP+8]` = EBP salvo;
- `[ESP+0Ch]` = EBX salvo;
- `[ESP+10h]` = endereço de retorno;
- `[ESP+14h]` = primeiro argumento.

O `RET 4` é coerente com a limpeza de um único argumento de 32 bits pelo callee. A v85 encontrou 17 candidatos de prólogo na janela; somente `6605B67C` teve CFG limitado alcançável até `6605B680`.

## 3. Caller direto e origem de ESI

O caminho confirmado no caller `66059C7D`:

```asm
66059C7D  push ebx
66059C7E  push ebp
66059C7F  push esi
66059C80  mov esi, [esp+10h]
...
66059D0F  push esi
66059D10  call 6605B67C
```

Após salvar três registradores no caller, `[ESP+10h]` é o primeiro argumento que `66059C7D` recebeu. ESI permanece sem redefinição até o PUSH que alimenta `6605B67C`.

## 4. Prova path-sensitive do mesmo receiver

A mesma função `66059C7D` tem um segundo caminho:

```asm
66059F01  jne 6605A045
6605A045  mov ecx, esi
6605A047  call 660653AB
```

O validador v97 reconstrói dois caminhos independentes:
- `66059C7D → 66059D10`: 32 nós no CFG;
- `66059C7D → 66059F01 → 6605A045`: 21 nós no CFG.

Em ambos, a única definição de ESI é `66059C80: MOV ESI,[ESP+10h]`. Não há POP nem redefinição de ESI nesses caminhos. O validador agora falha se:
- qualquer um dos dois destinos não for alcançável;
- ESI tiver qualquer definição adicional em um dos caminhos;
- os CALLs diretos não estiverem em `66059D10` e `6605A047`.

Portanto, o argumento recebido em `[ESP+14h]` por `6605B680` é o mesmo ponteiro de objeto que `660653AB` recebe em ECX como `this` nessa rota.

## 5. Relação com 66068595

`66068595` usa um receiver-base em EDI e acessa o campo `[EDI+30h]`. O objeto passado a `660653AB` também usa o campo `[ECX+30h]`; a análise registra compatibilidade estrutural do layout.

Ainda não está provado que a instância seja a mesma da rota `660687A4 → 66068595`. A v96 encontrou quatro CALLs diretos para `66068595` e 32 referências de dados para `660687A4`, compatíveis com dispatch indireto. Essa comparação é uma questão separada e não reabre a proveniência de `[ESP+14h]`.

## 6. Evidências reproduzíveis

| Revisão | Run | Resultado |
|---|---|---|
| v85 | [51247654211](https://github.com/alexoaraujo/sorteio/actions/runs/51247654211) | Entrada `6605B67C`, prólogo e CFG até `6605B680`. |
| v86 | [51247871368](https://github.com/alexoaraujo/sorteio/actions/runs/51247871368) | Caller `66059C7D`, PUSH ESI e CALL direto. |
| v87 | [51248222701](https://github.com/alexoaraujo/sorteio/actions/runs/51248222701) | Definição de ESI em `66059C80`. |
| v88 | [51248396858](https://github.com/alexoaraujo/sorteio/actions/runs/51248396858) | Três callers diretos de `66059C7D`. |
| v89 | [51248783251](https://github.com/alexoaraujo/sorteio/actions/runs/51248783251) | Nenhum owner identificado pelos prólogos x86 comuns pesquisados. |
| v90 | [51248987612](https://github.com/alexoaraujo/sorteio/actions/runs/51248987612) | Registradores empilhados nos três CALLs upstream. |
| v91–v93 | [51249184564](https://github.com/alexoaraujo/sorteio/actions/runs/51249184564), [51249298323](https://github.com/alexoaraujo/sorteio/actions/runs/51249298323), [51249382940](https://github.com/alexoaraujo/sorteio/actions/runs/51249382940) | Owner `660653AB` e bloco de continuação. |
| v94–v96 | [51249511008](https://github.com/alexoaraujo/sorteio/actions/runs/51249511008), [51249707603](https://github.com/alexoaraujo/sorteio/actions/runs/51249707603), [51249845506](https://github.com/alexoaraujo/sorteio/actions/runs/51249845506) | Setup de ECX e referências estáticas. |
| v97 | [51250508818](https://github.com/alexoaraujo/sorteio/actions/runs/51250508818) | **PASS com asserts path-sensitive** para ambos os caminhos de ESI. |

Artefato principal v97: [sorteio-66059C7D-shared-owner-esi-v97](https://github.com/alexoaraujo/sorteio/actions/runs/51250508818/artifacts/17627737126), ID `17627737126`.

## 7. Limites

- A análise integral Ghidra do DLL excedeu o limite de 620 segundos em duas execuções. A prova acima é independente: foi produzida por bytes PE, disassembly Capstone, xrefs diretos e CFG limitado.
- Não foi executado nem modificado EXE/DLL/OCX/TLB original.
- A identidade de instância com o receiver separado de `66068595` permanece não provada.
- Este relatório não reconstrói nem automatiza lógica de autorização ou credenciais.
