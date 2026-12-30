# AUD-410 — Resolução da importação e implementação de __vbaResume no MSVBVM60 6.00.9782

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** resolver estaticamente a IAT 0x0040107C do Sorteio.exe e comparar os dois argumentos usados pelo handler de erro de IniciaRodada com o corpo nativo da rotina importada.

## 1. Resolução PE da IAT

Foi feita leitura binária estática dos diretórios PE do executável original e da cópia empacotada de MSVBVM60.DLL, sem carregar nenhum dos arquivos.

- Slot IAT no executável: VA **0x0040107C** (RVA 0x107C).
- DLL importada: **MSVBVM60.DLL**.
- Import name resolvido pelo thunk correspondente: **__vbaResume**.
- Na DLL 6.00.9782, o nome resolve para ordinal **391**.
- Export RVA: **0x000E3EA6**.
- Export VA com ImageBase 0x66000000: **0x660E3EA6**.

A cópia da DLL usada é a identificada em AUD-375: versão 6.00.9782, SHA-256 3EF32E0152CC3FA07C417E6AADF9EAD83A17B5FDEE73799044E1BD7564725D6E.

## 2. Corpo de __vbaResume

Desmontagem x86 obtida diretamente dos bytes da DLL:

```asm
660E3EA6  push ebp
660E3EA7  mov ebp, esp
660E3EA9  push ecx
660E3EAA  push esi
660E3EAB  push edi
660E3EAC  push dword ptr [6610EE7C]
660E3EB2  call dword ptr [660010B8] ; TlsGetValue
660E3EB8  mov edi, eax
660E3EBA  mov eax, fs:[0]
660E3EC0  mov [ebp-4], eax
660E3EC3  mov esi, [ebp-4]
660E3EC6  and dword ptr [edi+98h], 0
660E3ECD  test byte ptr [esi+10h], 2
660E3ED1  jne 660E3EDA
660E3ED3  push 14h
660E3ED5  call 660CDDB3
660E3EDA  add edi, 78h
660E3EDD  push edi
660E3EDE  call 6600E194
660E3EE3  and dword ptr [esi+10h], 0FFFFFFFDh
660E3EE7  cmp dword ptr [ebp+8], -2
660E3EEB  je 660E3F02
660E3EED  cmp dword ptr [ebp+8], -1
660E3EF1  jne 660E3EFC
660E3EF3  push dword ptr [esi+18h]
660E3EF6  push esi
660E3EF7  call 660E4038
660E3EFC  pop edi
660E3EFD  pop esi
660E3EFE  leave
660E3EFF  ret 4
660E3F02  push dword ptr [esi+18h]
660E3F05  push esi
660E3F06  call 660E4063
660E3F0B  jmp 660E3EFC
```

Observações diretamente demonstradas:
- A rotina consulta contexto associado a TLS por `TlsGetValue`, usando o índice/global em 0x6610EE7C.
- Consulta e altera campos do contexto de exceção/estado recuperado por `FS:[0]`.
- O argumento é comparado literalmente com -2 e -1.
- **-2** encaminha para helper interno **0x660E4063**.
- **-1** encaminha para helper interno **0x660E4038**.
- Outros valores não entram nesses dois ramos especiais e seguem para o epílogo comum após a preparação de estado observada.

## 3. Diferença dos dois helpers

Desmontagem dos dois destinos:

```asm
; 0x660E4038 — caminho selecionado por __vbaResume(-1)
mov eax, [esp+4]
push 660E3FD3
mov ecx, [eax+0Ch]
push [eax+8]
movsx edx, word ptr [ecx+2]
lea eax, [edx+eax+0Ch]
push eax
mov eax, [ecx+14h]
mov ecx, [esp+14h]
push [eax+ecx*4+4]
call 66103DAC
ret 8

; 0x660E4063 — caminho selecionado por __vbaResume(-2)
mov eax, [esp+4]
push 660E3FD3
mov ecx, [eax+0Ch]
push [eax+8]
movsx edx, word ptr [ecx+2]
lea eax, [edx+eax+0Ch]
push eax
mov eax, [ecx+14h]
mov ecx, [esp+14h]
push [eax+ecx*4]
call 66103DAC
ret 8
```

A diferença observável é a seleção de DWORDs adjacentes na tabela apontada por `[ecx+14h]`: o helper 0x660E4038 lê o elemento com deslocamento adicional de 4 bytes; o helper 0x660E4063 lê o elemento no deslocamento-base. Ambos encaminham os dados ao helper comum 0x66103DAC e recebem o mesmo callback/cleanup 0x660E3FD3.

## 4. Correlação com IniciaRodada

Combinando a desmontagem original do formulário (AUD-409) com o corpo da DLL:

| Origem no formulário | Código VBGuard copiado para var_228 | Argumento passado | Destino nativo |
|---|---:|---:|---|
| 0x004BC758–0x004BC761 | 4 | -2 | 0x660E4063 |
| 0x004BC769–0x004BC772 | 5 | -1 | 0x660E4038 |

Portanto, a diferença entre os caminhos não é apenas uma convenção inferida pelos rótulos do diálogo: os argumentos selecionam dois helpers internos diferentes na versão de runtime analisada, e esses helpers consultam posições distintas de uma tabela de destinos/handlers.

## 5. Limites da conclusão

Esta etapa **não** atribui rótulos funcionais definitivos como “retry”, “ignore”, “Resume Next” ou “Resume label” aos elementos da tabela. A desmontagem mostra a seleção de entradas adjacentes e a passagem ao helper 0x66103DAC, mas a semântica completa requer reconstruir o layout da estrutura de contexto, o significado dos campos e a implementação do dispatcher 0x66103DAC.

Também não se conclui que todos os runtimes VB6 implementem a mesma lógica; a evidência é específica à cópia 6.00.9782 analisada.

## 6. Segurança e execução

- Apenas leitura dos bytes PE e desmontagem estática.
- Sorteio.exe e MSVBVM60.DLL não foram executados nem carregados.
- Nenhum OCX/ActiveX foi registrado ou executado.
- Nenhum banco foi conectado; nenhuma procedure, SQL ou DML foi executada.
- Nenhum arquivo de main foi alterado; sem merge ou promoção.
- Nenhum código C# ou Python foi alterado nesta etapa.
