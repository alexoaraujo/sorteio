# AUD-352 — Reconstrução de chamadas e atribuições nos blocos 4D0A44, 4D0C80 e 4D0E00 — 2026-12-29

## 1. Escopo

Leitura estática direta do binário `main:Sorteio/Sorteio.exe`, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Os endereços abaixo são VAs com ImageBase `0x00400000`; a seção `.text` usa RawPointer/RVA `0x1000`, de modo que o offset bruto deste trecho coincide com o RVA.

Não houve execução do EXE, acesso ao banco, alteração de `main`, build, deploy ou promoção da branch de auditoria.

## 2. Bloco 004D0A44–004D0B30

### 2.1 Preparação e chamada indireta +40

Em `004D0A44` começa a sequência:
```asm
004D0A44  LEA ECX,[EBP-0xC0]
004D0A47  PUSH ECX
004D0A48  MOV EDX,[EBP+0x08]
004D0A4B  MOV EAX,[EDX+0xA0]
004D0A51  PUSH EAX
004D0A52  CALL DWORD PTR [00401244]
004D0A58  PUSH EAX
004D0A59  MOV ECX,[EBP-0xF8]
004D0A5F  MOV EDX,[ECX]
004D0A61  MOV EAX,[EBP-0xF8]
004D0A67  PUSH EAX
004D0A68  CALL DWORD PTR [EDX+0x40]
```

O primeiro helper recebe o endereço de um temporário local e o valor lido do campo `[obj+0xA0]`; seu retorno EAX é empilhado como argumento adicional antes da chamada COM por slot `+0x40`. O receptor da chamada indireta é o objeto temporário `[EBP-0xF8]`. Não há evidência aqui para nomear o slot ou declarar o significado do campo `+0xA0`.

### 2.2 Tratamento do retorno e atribuição a [EBP-0x44]

O retorno EAX da chamada `+0x40` é guardado em `[EBP-0xFC]` e comparado com zero. O caminho não negativo salta sobre a construção do erro; no caminho alternativo, o código prepara dados de erro e chama o helper de runtime. Na continuação:
```asm
004D0AAE  MOV EAX,[EBP-0xC0]
004D0AB3  PUSH EAX
004D0AB4  CALL DWORD PTR [0040135C]
004D0ABA  PUSH EAX
004D0ABB  LEA ECX,[EBP-0x44]
004D0ABE  PUSH ECX
004D0ABF  CALL DWORD PTR [004010FC]
```

A sequência prova que o retorno do helper em `0040135C` é usado como valor de origem e que o endereço de `[EBP-0x44]` é o destino passado a `MSVBVM60.DLL!__vbaObjSet` (IAT `004010FC`). Não prova, isoladamente, que o objeto venha diretamente da chamada COM +40: entre ambas há leitura de `[EBP-0xC0]` e uma chamada de helper. A identidade/semântica do valor retornado por `0040135C` permanece não determinada neste relatório.

### 2.3 Atribuição a [EBP-0x40]

Em seguida, `004D0AC4–004D0B04` lê o objeto apontado por `[EBP-0x100]`, chama o slot `+0x5C` desse receptor e trata o resultado:
```asm
004D0AC4  MOV EDX,[EBP-0x100]
004D0ACA  MOV EAX,[EDX]
004D0ACC  MOV ECX,[EBP-0x100]
004D0AD2  PUSH ECX
004D0AD3  CALL DWORD PTR [EAX+0x5C]
...
004D0AF4  PUSH EDX
004D0AF5  MOV EAX,[EBP-0xFC]
004D0AFB  PUSH EAX
004D0AFC  CALL DWORD PTR [004010A8]
004D0B02  MOV [EBP-0x144],EAX
```
O local `[EBP-0x40]` não é destino nesta sequência imediata. A evidência de `004D0A44`/outros blocos para esse local deve continuar separada; não se deve atribuir a ele o retorno desta chamada sem uma instrução de transferência explícita.

## 3. Bloco 004D0C80–004D0D50

A sequência em `004D0C9B` copia o conteúdo de `[EBP-0x40]` para o temporário `[EBP-0x100]`. Em seguida, o código obtém o objeto em `[EBP+0x08]`, lê seu campo `+0xA0`, prepara o receptor temporário e chama o slot `+0x54`:
```asm
004D0C9B  MOV EAX,[EBP-0x40]
004D0C9E  MOV [EBP-0x100],EAX
004D0CA4  MOV ECX,[EBP+0x08]
004D0CA7  MOV EDX,[ECX+0xA0]
004D0CAD  PUSH EDX
004D0CAE  MOV EAX,[EBP-0x100]
004D0CB4  MOV ECX,[EAX]
004D0CB6  MOV EDX,[EBP-0x100]
004D0CBC  PUSH EDX
004D0CBD  CALL DWORD PTR [ECX+0x54]
```
O retorno EAX é salvo em `[EBP-0xFC]`; há teste de sinal e caminho de erro semelhante ao bloco anterior. O retorno não é atribuído diretamente a `[EBP-0x40]` nesse trecho. O slot +54 recebe o temporário que contém a cópia do valor de `[EBP-0x40]` e o valor derivado de `[obj+0xA0]`; o contrato permanece desconhecido.

Ao final do bloco, `004D0D00–004D0D0C` forma endereços `[EBP-0x40]` e `[EBP-0x3C]` para a lista de limpeza. O salto incondicional em `004D0D10` transfere o controle para `004D137C` (destino calculado a partir do fim da instrução e do deslocamento relativo), portanto o trecho não segue linearmente para o bloco `004D0D16`.

## 4. Bloco 004D0E00–004D10E0

O segmento começa no meio de uma sequência de tratamento de retorno anterior. Em `004D0E10`, o conteúdo de `[EBP-0x40]` é copiado para `[EBP-0x100]`. Depois:
```asm
004D0E10  MOV ECX,[EBP-0x40]
004D0E13  MOV [EBP-0x100],ECX
004D0E19  LEA EDX,[EBP-0xCC]
004D0E1F  PUSH EDX
004D0E20  MOV EAX,[EBP-0x100]
004D0E26  MOV ECX,[EAX]
004D0E28  MOV EDX,[EBP-0x100]
004D0E2E  PUSH EDX
004D0E2F  CALL DWORD PTR [ECX+0x50]
```
A chamada usa slot `+0x50`, não +54. Seu retorno EAX é armazenado em `[EBP-0xFC]`, testado e, no caminho de sucesso, guardado por helper em outro temporário. O endereço `[EBP-0xCC]` é passado como argumento por referência. Não se atribui semântica ao slot +50.

Mais adiante, em `004D0E70–004D0E80`, o código passa `[EBP-0xCC]` e o objeto temporário `[EBP-0x110]` à chamada indireta `+0x54`. O retorno é testado e tratado em `[EBP-0xEC]`. A lista de limpeza em `004D0EC0–004D0EE0` inclui os endereços `[EBP-0x48]`, `[EBP-0x44]`, `[EBP-0x40]` e `[EBP-0x3C]`.

O próximo bloco inicia outra sequência independente: em `004D0EF0–004D0F20`, o receptor `[EBP-0xF8]` é usado em chamada indireta +40, com `[EBP-0xBC]` passado por referência. O resultado é testado; a sequência não autoriza equiparar o receptor `[EBP-0xF8]` a qualquer dos quatro locais de limpeza.

## 5. Constatações e limites

- O bloco `004D0A44` mostra uma chamada +40 cujo retorno é testado, seguida de um fluxo separado que termina em `__vbaObjSet([EBP-0x44], retorno de helper)`.
- O bloco `004D0C9B` prova uma cópia de `[EBP-0x40]` para `[EBP-0x100]` antes de uma chamada +54. Isso estabelece a origem imediata do argumento receptor nessa chamada, não a origem inicial do objeto.
- O bloco `004D0E10` também copia `[EBP-0x40]`, mas chama +50; o trecho posterior chama +54 com outro temporário. Não se deve colapsar os slots +40, +50 e +54.
- Os testes de retorno e caminhos de erro foram identificados localmente; a auditoria não reivindica CFG completo, dominância global ou equivalência semântica entre chamadas.
- Os deslocamentos `+0x40`, `+0x50`, `+0x54`, `+0x5C` e `+0xA0` não são nomes de métodos nem contratos COM.

## 6. Próxima sequência

AUD-353: decodificar os produtores dos temporários `[EBP-0xF8]`, `[EBP-0x100]`, `[EBP-0x110]`, `[EBP-0xCC]` e `[EBP-0xC0]` dentro deste frame; mapear os call sites de slots +40/+50/+54/+5C e seus argumentos; e verificar recursos/metadata PE por typelib, CLSID, IID ou nomes de interface que possam sustentar uma identificação independente. Manter `main` apenas como referência.
