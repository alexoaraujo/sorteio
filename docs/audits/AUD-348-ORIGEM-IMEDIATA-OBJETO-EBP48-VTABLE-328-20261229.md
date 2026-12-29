# AUD-348 — Origem da referência atribuída a EBP-48 e método virtual +328 — 2026-12-29

## Escopo e evidência primária

Frame: `004D0750–004D1A90`. Binário `main:Sorteio/Sorteio.exe`, ImageBase `0x00400000`, SHA/blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.

A sequência de instruções em `004D09CB–004D09EA`:

```
004D09CB  8B 55 08             MOV EDX,[EBP+0x08]
004D09CE  8B 02                MOV EAX,[EDX]
004D09D0  8B 4D 08             MOV ECX,[EBP+0x08]
004D09D3  51                   PUSH ECX
004D09D4  FF 90 28 03 00 00    CALL DWORD PTR [EAX+0x328]
004D09DA  50                   PUSH EAX
004D09DB  8D 55 B8             LEA EDX,[EBP-0x48]
004D09DE  52                   PUSH EDX
004D09DF  FF 15 FC 10 40 00    CALL DWORD PTR [004010FC]
004D09E5  89 85 00 FF FF FF    MOV [EBP-0x100],EAX
```

A IAT `004010FC` está resolvida pela tabela PE como `MSVBVM60.DLL!__vbaObjSet`.

## 1. Origem imediata do valor

O objeto receptor usado para a chamada virtual é carregado de `[EBP+0x08]`. A instrução `MOV EAX,[EDX]` obtém a tabela virtual desse objeto; em seguida, `CALL [EAX+0x328]` invoca o slot de deslocamento `+0x328`, passando o próprio ponteiro `[EBP+0x08]) como argumento explícito.

O resultado da chamada virtual em EAX é empilhado em `004D09DA`. Logo depois, o endereço de destino `[EBP-0x48]` é empilhado em `004D09DE`, e o helper `__vbaObjSet` é chamado em `004D09DF`.

A ordem é compatível com atribuição de uma referência de objeto retornada pelo método virtual ao local local `[EBP-0x48]`. A chamada ao helper retorna EAX, que o código guarda em `[EBP-0x100]` em `004D09E5`.

## 2. O que está demonstrado

- O objeto de origem da chamada virtual é obtido de `[EBP+0x08]`.
- O método é invocado pelo slot de vtable `+0x328`.
- O resultado dessa chamada é passado a `__vbaObjSet`.
- O endereço de destino passado ao helper é `[EBP-0x48]`.
- Portanto, `004D09DF` é um ponto de atribuição de objeto ao local `[EBP-0x48]`, com valor vindo do retorno da chamada virtual imediatamente anterior.

## 3. O que não está demonstrado

- O nome do método virtual no slot `+0x328`, sua assinatura formal, IID, interface ou coclass.
- O tipo concreto do objeto retornado.
- Se o método virtual cria, recupera, compartilha ou apenas retorna uma referência existente.
- Se existe caminho alternativo que atribua o local antes deste bloco em execução.
- Se esta é a primeira atribuição dinâmica em todos os caminhos do procedimento.

A sequência é a primeira atribuição explícita encontrada até aqui no fluxo linear examinado, mas a classificação como primeira inicialização global depende de reconstrução integral dos predecessores e dos caminhos de exceção/erro.

## 4. Relação com o ciclo de vida

A atribuição em `004D09DF` é coerente com as posteriores operações já documentadas: o valor de `[EBP-0x48]` é copiado para `[EBP-0x110]` em três pontos e o endereço do local participa das chamadas `__vbaFreeObjList` de AUD-346. Isso sustenta a classificação do local como referência de objeto gerenciada pelo runtime VB dentro deste frame.

A trilha BSTR `[EBP-0x34]` continua independente.

## Conclusão

AUD-348 estabelece uma cadeia imediata de produção/atribuição observável:

`[EBP+0x08] → chamada virtual vtable+0x328 → EAX retornado → __vbaObjSet → [EBP-0x48]`.

A origem imediata do valor está localizada, mas o contrato semântico do slot `+0x328` e a identidade do objeto permanecem não identificados. Não se deve atribuir nome de negócio ao método ou ao objeto sem evidência de typelib, metadados COM ou outro contrato independente.

## Próxima sequência

AUD-349: reconstruir os predecessores e sucessores do bloco `004D09CB–004D09EA`, verificar se o método virtual `+0x328` tem outros call sites com contrato recuperável e identificar todos os caminhos que podem alcançar a primeira atribuição. Manter o escopo restrito ao frame `004D0750`.
