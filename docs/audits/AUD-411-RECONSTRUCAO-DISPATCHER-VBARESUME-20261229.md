# AUD-411 — Reconstrução do dispatcher de transferência de controle usado por __vbaResume

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** desmontar estaticamente o destino comum 0x66103DAC e a rotina callback 0x660E3FD3 chamados pelos helpers selecionados por __vbaResume.

## 1. Dispatcher 0x66103DAC

Desmontagem x86 da DLL MSVBVM60 6.00.9782:

```asm
66103DAC  push ebp
66103DAD  mov ebp, esp
66103DAF  mov ecx, [ebp+14h]
66103DB2  mov ebx, [ebp+08h]
66103DB5  mov esp, [ebp+10h]
66103DB8  mov ebp, [ebp+0Ch]
66103DBB  call ecx
66103DBD  jmp ebx
```

Com a convenção de chamada observada nos helpers 0x660E4038 e 0x660E4063, os quatro argumentos são:
- [ebp+08h]: DWORD carregado em EBX e usado como destino final do salto;
- [ebp+0Ch]: DWORD carregado em EBP;
- [ebp+10h]: DWORD carregado em ESP, substituindo a pilha corrente;
- [ebp+14h]: endereço chamado por call ecx após a troca de ESP/EBP.

A rotina não retorna pelo fluxo convencional: depois de chamar o callback, executa jmp ebx. Isso caracteriza um trampoline de transferência de controle que restaura contexto de pilha/frame e transfere execução ao destino armazenado no primeiro argumento. Não é evidência suficiente para nomear esse destino como Resume Next, retry ou ignore.

## 2. Construção dos argumentos nos dois caminhos

| Caminho | Helper | Origem do destino |
|---|---|---|
| __vbaResume(-1) | 0x660E4038 | DWORD em [eax + ecx*4 + 4] |
| __vbaResume(-2) | 0x660E4063 | DWORD em [eax + ecx*4] |

Nos dois casos, eax começa como o ponteiro recebido pelo helper; ecx é carregado de [eax+0Ch]; edx recebe o WORD com sinal em [ecx+2]; o endereço eax + edx + 0Ch é passado como segundo argumento; [eax+8] é passado como terceiro argumento; e o endereço fixo 0x660E3FD3 é passado como quarto argumento, tornando-se o callback chamado pelo dispatcher.

A diferença entre -1 e -2 é a seleção de duas entradas consecutivas da tabela: o helper de -1 usa índice com deslocamento adicional de um DWORD; o helper de -2 usa o índice-base.

## 3. Callback 0x660E3FD3

Desmontagem observada:

```asm
660E3FD3  push ebp
660E3FD4  mov ebp, esp
660E3FD6  push ecx
660E3FD7  push esi
660E3FD8  mov esi, [660010B8]
660E3FDE  push [6610EE7C]
660E3FE4  call esi
660E3FE6  mov ecx, [eax+44h]
...
660E401F  call dword ptr [66001148]
...
660E4029  push [6610EE7C]
660E402F  call esi
660E4031  and dword ptr [eax+44h], 0
660E4035  pop esi
660E4036  leave
660E4037  ret
```

0x660010B8 já foi identificado em AUD-380 como TlsGetValue. O callback consulta o bloco TLS, examina o DWORD em [TLS+44h] e, sob condições de limite de pilha, chama a função importada em 0x66001148, podendo depois zerar [TLS+44h]. O import em 0x66001148 não foi identificado nesta etapa e permanece sem rótulo semântico.

## 4. Conclusões sustentadas

1. __vbaResume(-1) e __vbaResume(-2) selecionam entradas diferentes de uma tabela de destino.
2. Ambos passam pelo mesmo dispatcher 0x66103DAC.
3. O dispatcher instala novo ESP e EBP, chama um callback e salta para um endereço selecionado da tabela.
4. O callback fixo 0x660E3FD3 executa manutenção condicionada ao estado TLS e a um limite de pilha; a API chamada via IAT 0x66001148 permanece não identificada.
5. A estrutura e a semântica exatas dos destinos ainda dependem de mapear quem constrói a tabela e rastrear o formato do frame de exceção.

## 5. Limitações e segurança

- Não se atribuem nomes funcionais às duas entradas da tabela.
- Não se equipara -1 a ignorar nem -2 a tentar novamente sem rastrear os destinos concretos.
- Apenas leitura dos bytes e desmontagem estática da DLL candidata.
- Sorteio.exe, MSVBVM60.DLL e OCX/ActiveX não foram executados/carregados.
- Nenhum banco foi conectado; nenhuma procedure, SQL ou DML foi executada.
- Nenhum arquivo de main foi alterado; sem merge ou promoção.
- Nenhum código C# ou Python foi alterado nesta etapa.