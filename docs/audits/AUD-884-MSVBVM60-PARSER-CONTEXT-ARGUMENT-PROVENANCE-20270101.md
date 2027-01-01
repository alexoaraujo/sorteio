# AUD-884 — Parser case-6 no frame de 66008D68: proveniência do argumento de contexto
Date: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Binary: bundled `MSVBVM60.DLL`, SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`
ImageBase: `0x66000000`

## 1. Escopo

Continuação limitada da AUD-882 para resolver a origem local do argumento `[EBP+0x0C]` usado pelo parser case-6 em `6601F8E6–6601F8EC`. Não foi executado o programa, nem foi identificada dinamicamente uma instância COM.

## 2. Prova de que o bloco case-6 compartilha o frame de 66008D68

Prólogo da rotina em `66008D68`:

```asm
66008D68  push ebp
66008D69  mov  ebp, esp
66008D6B  sub  esp, 40h
66008D6E  mov  ecx, [ebp+0Ch]
...
66008D77  mov  esi, [ebp+08h]
...
66008D82  mov  eax, [esi+2Ch]
66008D85  mov  edi, [esi+50h]
66008D88  movzx ebx, word ptr [esi+46h]
66008D8C  mov  [ecx+94h], eax
66008D93  mov  eax, ebx
66008D95  dec  ebx
66008D96  test eax, eax
66008D98  jne  6601F86C
```

A transferência condicional em `66008D98` chega diretamente ao bloco que contém o dispatch do parser. O bloco não estabelece um novo EBP: reutiliza o frame criado em `66008D68`. O fluxo passa por `6601F86C`, chega ao seletor em `6601F8C0` e alcança o case-6:

```asm
6601F8C0  mov eax, [ebx+28h]
6601F8C3  and eax, 0Fh
...
6601F8DA  jbe 6601F8E6
6601F8DC  push 7
6601F8DE  pop ecx
6601F8DF  cmp eax, ecx
6601F8E1  ja 6601F8E6
6601F8E3  mov [ebp+08h], ecx
6601F8E6  push [ebp+08h]
6601F8E9  push [ebp+0Ch]
6601F8EC  call 6606DAF0
```

Os blocos em `6601F86C–6601FA80` são alcançados a partir do frame de `66008D68`; a sequência de `66008D98 -> 6601F86C` é a evidência de ligação de fluxo e frame, não uma mera proximidade de endereços.

## 3. Interpretação ABI da chamada à factory

A factory `6606DAF0` lê o seletor em `[EBP+0Ch]` e o primeiro argumento em `[EBP+08h]`. Como o chamador empilha primeiro `[EBP+08h]` e depois `[EBP+0Ch]`, a chamada efetiva é:

- primeiro argumento da factory = argumento `[EBP+0Ch]` da rotina `66008D68`;
- segundo argumento da factory = argumento `[EBP+08h]` da rotina `66008D68` (ou o valor normalizado para 3–7 em alguns ramos).

O argumento `[EBP+0Ch]` não é um valor local não inicializado. Em `66008D6E`, ele é carregado em ECX e usado como base para escrever `[ECX+0x94] = [ESI+0x2C]`. Em seguida, o mesmo argumento é encaminhado como primeiro parâmetro para `6606DAF0`. No case-6, `6606E054` lê o contexto armazenado no wrapper em `[EBX+0x10]`, executa o lookup e `6606E088` registra o resultado nesse mesmo contexto.

Isso fecha a proveniência local do campo `wrapper+0x10` até o parâmetro de contexto da rotina `66008D68`.

## 4. O que ainda não está provado

- A identidade semântica da rotina `66008D68` além de seu contrato estrutural observado.
- O caller ou mecanismo de dispatch que fornece os dois argumentos à entrada `66008D68`; a varredura de ponteiros absolutos no arquivo não encontrou ponteiro literal para `66008D68`, e não foi localizado call E8 direto nessa verificação.
- Que o argumento de contexto seja a instância original do DataEnvironment do Sorteio, ou uma instância MSDERUN específica.
- Que a chave de 16 bytes em `[EBP+0x30]` seja byte-a-byte o GUID do descritor embutido em `0040D8FC`.
- Que a execução estática analisada seja alcançada pelo processo original em runtime.

## 5. Efeito na conclusão da AUD-882

A incerteza anterior sobre a origem do primeiro argumento da factory foi reduzida: a origem local está comprovada como o parâmetro de contexto de `66008D68`, que é usado no frame para gravar `context+0x94` e depois passado à factory. A identidade concreta desse contexto e a proveniência externa do argumento continuam pendentes.

Não altera o estado dos objetivos 6 e 7, nem os 23 comandos DSX pendentes. Não cria novo callsite DSX confirmado.

## 6. Método e limites

O binário analisado é exclusivamente a cópia bundled identificada no cabeçalho. A desmontagem x86 foi feita com Capstone 5.0.7 e o mapeamento PE com pefile 2024.8.26. Endereços VA pertencem a ImageBase `0x66000000`. Não misturar com o `MSVBVM60.DLL` de `C:\Windows\SysWOW64`, que possui hash diferente.
