# AUD-412 — Estrutura observável da tabela de destinos e seleção alternativa no runtime VB6

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** aprofundar estaticamente as rotinas adjacentes aos helpers de `__vbaResume`, em particular `0x660E408D`, sem atribuir semântica de alto nível não demonstrada.

## 1. Rotina 0x660E408D: busca em uma lista de registros

A desmontagem estática observada em `MSVBVM60.DLL` 6.00.9782 inclui:

```asm
660E408D  push ebp
660E408E  mov ebp, esp
660E4090  push ecx
660E4091  mov eax, [ebp+8]
660E4094  and dword ptr [ebp-4], 0
660E4098  and dword ptr [ebp+8], 0
660E409C  push ebx
660E409D  mov ecx, [eax+1Ch]
660E40A0  mov edx, [eax+0Ch]
660E40A3  mov [eax+18h], ecx
660E40A7  mov ecx, [edx+10h]
660E40AB  mov esi, [ecx]
660E40AD  test esi, esi
660E40AF  jle 660E40C6
660E40B1  lea edi, [ecx+4]
660E40B4  mov ebx, [eax+14h]
660E40B7  cmp ebx, [edi]
660E40B9  je 660E40EA
660E40BB  inc dword ptr [ebp+8]
660E40BE  add edi, 8
660E40C1  cmp [ebp+8], esi
660E40C4  jl 660E40B4
660E40C6  movsx ecx, word ptr [edx+2]
660E40CA  or dword ptr [eax+10h], 2
660E40CE  push 660E3FD3
660E40D3  push [eax+8]
660E40D6  lea eax, [ecx+eax+0Ch]
660E40DA  push eax
660E40DB  push [ebp-4]
660E40DE  call 66103DAC
```

Se a comparação em `0x660E40B7` encontra correspondência, o caminho em `0x660E40EA` carrega o DWORD em `[ecx + índice*8 + 8]` e o guarda no local `[ebp-4]`, que é então entregue ao dispatcher. Se a busca não encontra correspondência (ou a lista está vazia), o local permanece zero e a rotina marca o bit `0x2` em `[eax+10h]` antes de despachar.

## 2. Formato mínimo inferível da lista

Somente para o trecho observado, a estrutura apontada por `[edx+10h]` comporta:
- primeiro DWORD: quantidade de registros;
- registros com stride de 8 bytes;
- primeiro DWORD de cada registro: chave comparada com `[eax+14h]`;
- segundo DWORD de cada registro: valor selecionado como destino/código entregue ao dispatcher.

Esse é um formato mínimo local derivado dos acessos de memória; não prova o nome ou o propósito global da estrutura. O endereço selecionado é usado como primeiro argumento do dispatcher `0x66103DAC`, que o carrega em EBX e salta para ele depois do callback.

## 3. Relação com os dois caminhos de __vbaResume

Os helpers previamente identificados continuam distintos:

| Argumento | Helper | DWORD escolhido |
|---|---|---|
| `__vbaResume(-1)` | `0x660E4038` | `[table + index*4 + 4]` |
| `__vbaResume(-2)` | `0x660E4063` | `[table + index*4]` |

A rotina `0x660E408D` revela um mecanismo relacionado de seleção de destino por busca em registros, com fallback para destino zero e sinalização de bit no contexto. Ainda não há evidência suficiente para afirmar que sua lista seja a mesma tabela usada diretamente pelos dois helpers, nem que a seleção de `-1`/`-2` percorra essa rotina.

## 4. Rotina adjacente 0x660E40F6

O início da rotina seguinte observado no fluxo linear:

```asm
660E40F6  call 660D8F25
660E40FB  mov ecx, [esp+4]
660E40FF  push 660E3FD3
660E4104  mov [ecx+10h], eax
660E4107  mov eax, [ecx+0Ch]
660E410A  push [ecx+8]
660E410D  movsx edx, word ptr [eax+2]
660E4111  lea ecx, [edx+ecx+0Ch]
660E4115  push ecx
660E4116  push [eax+4]
660E4119  call 66103DAC
660E411E  ret 4
```

Ela obtém um valor por `0x660D8F25`, grava-o em `[contexto+10h]` e encaminha outro valor de `[frame+4]` ao dispatcher. O contrato de `0x660D8F25` e a estrutura completa dos argumentos ainda não foram estabelecidos; por isso, não se atribui a esta rotina um nome funcional.

## 5. Próximas verificações necessárias

1. Identificar a rotina `0x660D8F25` e a origem do valor que ela retorna.
2. Rastrear a inicialização dos campos `[frame+0Ch]`, `[frame+14h]`, `[frame+1Ch]` e da lista `[frame+0Ch]+10h`.
3. Determinar se a lista de registros de `0x660E408D` e a tabela de DWORDs consultada por `0x660E4038`/`0x660E4063` pertencem ao mesmo objeto/frame ou a mecanismos distintos.
4. Só então mapear os destinos efetivos selecionados pelos argumentos -1 e -2.

## 6. Limites de execução

- Leitura e desmontagem estática da DLL candidata; sem carregar ou executar o runtime.
- Nenhuma execução do `Sorteio.exe` ou de OCX/ActiveX.
- Nenhuma conexão com banco, execução de procedure, SQL ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.