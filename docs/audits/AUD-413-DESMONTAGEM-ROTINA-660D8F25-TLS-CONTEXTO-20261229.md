# AUD-413 — Desmontagem de 0x660D8F25 e dependências imediatas do runtime VB6

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** resolver estaticamente o alvo de chamada observado em 0x660E40F6 e documentar apenas o contrato de máquina demonstrado.

## 1. Evidência de 0x660D8F25

Desmontagem da DLL empacotada `MSVBVM60.DLL` (ImageBase 0x66000000), sem carregamento ou execução:

```asm
660D8F25  push ebp
660D8F26  mov ebp, esp
660D8F28  push ecx
660D8F29  lea eax, [ebp-4]
660D8F2C  push esi
660D8F2D  push eax
660D8F2E  call 660CDE13
660D8F33  mov eax, [ebp-4]
660D8F36  push eax
660D8F37  mov esi, [eax+1Ch]
660D8F3A  call 660D8351
660D8F3F  call 660CDE2E
660D8F44  mov eax, esi
660D8F46  pop esi
660D8F47  leave
660D8F48  ret
```

O retorno é o DWORD que estava em `[objeto+0x1C]`, capturado antes de chamar 0x660D8351. A função não recebe argumentos explícitos na sua própria pilha e retorna esse valor em EAX.

## 2. Aquisição e limpeza do contexto TLS

`0x660CDE13`:
- chama `TlsGetValue` através do IAT em 0x660010B8, usando índice TLS global 0x6610EE7C;
- calcula `TLS_context + 0x78`;
- grava esse endereço no argumento de saída recebido;
- lê também `[TLS_context+0x10]`, mas o valor não é usado no trecho observado.

`0x660CDE2E`:
- recupera novamente o mesmo valor TLS;
- zera DWORD `[TLS_context+0x10]`;
- limpa o bit 0 de WORD `[TLS_context+0x76]`.

Isto demonstra dependência do contexto TLS e limpeza de dois campos após a chamada intermediária. Não identifica por si só a semântica de alto nível desses campos.

## 3. Rotina intermediária 0x660D8351

O trecho observado:
- obtém um objeto por chamada indireta no IAT 0x66001A14, passando endereço local de saída;
- se o HRESULT/retorno for negativo, salta diretamente ao epílogo;
- caso contrário, lê callback em `[objeto+0x18]`, chama-o se não nulo e zera o campo;
- invoca métodos da vtable do objeto em offsets +0x0C, +0x10, +0x14, +0x18, +0x1C e +0;
- em caminho condicional, libera outro objeto por método de vtable +8;
- libera o objeto principal por método de vtable +8.

Sem identificar a interface/contrato do IAT 0x66001A14 e os objetos concretos, não se atribui nome COM ou propósito funcional à sequência.

## 4. Relação com 0x660E40F6

O chamador adjacente previamente observado faz:

```asm
660E40F6  call 660D8F25
660E40FB  mov ecx, [esp+4]
660E40FF  push 660E3FD3
660E4104  mov [ecx+10h], eax
...
660E4119  call 66103DAC
```

Portanto, o retorno de 0x660D8F25 é gravado em `[contexto+0x10]` antes de o fluxo encaminhar outro destino ao dispatcher. A relação exata entre esse valor e a lista de registros descrita em AUD-412 permanece aberta.

## 5. Conclusões e limites

- 0x660D8F25 é um wrapper que obtém contexto TLS, chama uma rotina de tratamento/liberação de objeto, limpa campos TLS e devolve o DWORD previamente lido em `[objeto+0x1C]`.
- Não há evidência suficiente para chamar esse DWORD de endereço de handler, frame de exceção, código de erro ou destino de Resume.
- Não foi identificado o contrato do IAT 0x66001A14 nem as interfaces dos objetos manipulados.
- A hipótese de que esse caminho e as tabelas consultadas por `__vbaResume(-1/-2)` compartilham uma única estrutura permanece não demonstrada.

## 6. Segurança e escopo

- Apenas leitura estática e desmontagem da DLL candidata 6.00.9782.
- Nenhuma execução do `Sorteio.exe`, da DLL ou de OCX/ActiveX.
- Nenhuma conexão com banco, SQL, procedure ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
