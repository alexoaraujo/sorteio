# AUD-349 — Call sites do slot vtable +328 e contexto de EBP-48 — 2026-12-29

## Escopo e integridade

Análise estática do executável de referência `main:Sorteio/Sorteio.exe`, SHA/blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, 909.312 bytes, ImageBase `0x00400000`. A seção `.text` tem RVA e RawPointer `0x1000`, portanto os offsets de arquivo examinados correspondem aos endereços virtuais usados abaixo após somar a ImageBase.

Não houve execução do binário, acesso ao banco, alteração do executável ou promoção/merge da branch. Escopo restrito aos frames e call sites identificados.

## 1. Varredura global do slot +328

A varredura de `.text` por chamadas indiretas x86 com deslocamento de vtable `0x328` (formas ModRM `FF /2 [reg+disp32]`) encontrou dois call sites:

| Endereço | Procedimento do inventário | Destino da referência via `__vbaObjSet` |
|---|---|---|
| `004BCED9` | `Proc_15_21_4BCDF0` | `[EBP-0x30]` |
| `004D09D4` | `Proc_15_38_4D0750` | `[EBP-0x48]` |

Ambos pertencem ao objeto VB `frmSorteioRandomico`, conforme o inventário de procedures em `Sorteio/decompile/Sorteio.txt`. Isso estabelece reutilização do mesmo deslocamento de vtable em dois métodos do mesmo módulo/objeto VB, mas não revela por si só IID, interface COM formal, assinatura de tipo ou semântica de negócio.

## 2. Call site 004D09D4 — origem imediata de EBP-48

Bytes em `004D09CB–004D09EA`:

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

A IAT `004010FC` resolve para `MSVBVM60.DLL!__vbaObjSet`. Assim, o retorno da chamada virtual em `004D09D4` é passado como valor à atribuição de objeto cujo destino é o local `[EBP-0x48]`. O retorno do helper é guardado em `[EBP-0x100]`.

## 3. Predecessores locais e sucessores imediatos

O bloco imediatamente anterior inclui a limpeza da trilha BSTR e a preparação do estado de erro:
- `004D09B0–004D09C3`: prepara/libera a trilha associada ao local `[EBP-0x34]` e ao helper de string.
- `004D09C4–004D09CA`: define o estado local de tratamento de erro (`[EBP-0x04] = 0x0C`) e prepara o receptor `[EBP+0x08]`.
- `004D09CB–004D09E5`: chamada virtual +328 e atribuição descrita acima.

Sucessores:
- `004D09E5–004D09F2`: compara o global em `[004DC16C]` com zero e executa um desvio condicional (`JNZ +0x1C`).
- O caminho seguinte contém tratamento/registro de erro e converge para operações subsequentes.
- `004D0A20–004D0A3A`: há outra chamada virtual, agora no slot `+0x2FC`, seguida de `__vbaObjSet` para outro local (`[EBP-0x3C]`), sem confundir esse destino com `[EBP-0x48]`.

A sequência confirma que o retorno de +328 alimenta especificamente `[EBP-0x48]`; as chamadas virtuais posteriores usam slots e locais distintos.

## 4. Comparação com 004BCED9

Trecho em `Proc_15_21_4BCDF0`:

```
004BCED0  8B 45 08             MOV EAX,[EBP+0x08]
004BCED3  8B 08                MOV ECX,[EAX]
004BCED5  8B 55 08             MOV EDX,[EBP+0x08]
004BCED8  52                   PUSH EDX
004BCED9  FF 91 28 03 00 00    CALL DWORD PTR [ECX+0x328]
004BCEDF  50                   PUSH EAX
004BCEE0  8D 45 D0             LEA EAX,[EBP-0x30]
004BCEE3  50                   PUSH EAX
004BCEE4  FF 15 FC 10 40 00    CALL DWORD PTR [004010FC]
004BCEEA  89 85 48 FF FF FF    MOV [EBP-0xB8],EAX
```

A sequência tem a mesma estrutura essencial: receptor recebido em `[EBP+0x08]`, chamada indireta no slot +328, retorno em EAX, destino local passado a `__vbaObjSet`. Neste segundo procedimento, o destino é `[EBP-0x30]`, não `[EBP-0x48]`.

O paralelismo é evidência de que o slot +328 é reutilizado em dois procedimentos do mesmo objeto VB e que ambos os retornos são tratados como referências de objeto pelo runtime. Não é suficiente para concluir que os dois objetos retornados tenham a mesma coclass, lifetime, função ou contrato formal.

## 5. Varredura de referências a EBP-48 no frame 004D0750

A busca no intervalo do frame por endereçamento explícito de `[EBP-0x48]` encontrou:
- `004D09DB`: endereço passado a `__vbaObjSet`;
- `004D0B14`, `004D0ECC`, `004D109D`, `004D126E`, `004D1A16`: endereço preparado para os ciclos de `__vbaFreeObjList` documentados em AUD-346;
- `004D0D3D`, `004D0F0E`: endereço usado em outras sequências de objeto;
- `004D10DF`: endereço passado a método COM no slot +40.

Não foi encontrada referência endereçada a esse local antes de `004D09DB` no intervalo do frame. Em particular, não apareceu preparação anterior do endereço de `[EBP-0x48]` para `__vbaObjSet` nem outro call site +328 dentro deste frame.

Isso fortalece `004D09DF` como primeiro produtor explícito observado para o local dentro da sequência examinada. Não prova, isoladamente, a primeira definição dinâmica em todos os caminhos: essa afirmação exigiria grafo de fluxo de controle completo, incluindo destinos de saltos, caminhos de exceção e eventuais efeitos indiretos de chamadas anteriores.

## 6. Conclusões e limites

1. A varredura do código executável encontrou exatamente dois call sites do slot de vtable +328: `004BCED9` e `004D09D4`.
2. Ambos estão em procedures do objeto VB `frmSorteioRandomico`.
3. Ambos passam o retorno da chamada virtual a `__vbaObjSet`, mas atribuem a locais diferentes: `[EBP-0x30]` e `[EBP-0x48]`.
4. No frame `004D0750`, a primeira referência explícita encontrada a `[EBP-0x48]` é o endereço passado a `__vbaObjSet` em `004D09DF`.
5. A trilha de string `[EBP-0x34]` e o objeto atribuído a `[EBP-0x48]` permanecem separados.
6. O slot +328, seu nome, assinatura formal, IID, interface, coclass e semântica de negócio continuam não identificados. A semelhança dos call sites não autoriza nomeá-los.
7. A varredura estática por padrões de chamada x86 e referências locais não equivale a uma prova de alcançabilidade de todos os caminhos; a classificação como primeira atribuição em todos os caminhos permanece em aberto.

## Próxima sequência prioritária — AUD-350

- Reconstruir o grafo de fluxo de controle integral do frame `004D0750–004D1A90`, incluindo todos os saltos condicionais/incondicionais e os destinos internos.
- Classificar cada referência a `[EBP-0x48]` por leitura, escrita, passagem por referência e limpeza.
- Examinar o contrato e os usos posteriores do local `[EBP-0x30]` em `Proc_15_21_4BCDF0`, sem presumir identidade entre os objetos retornados.
- Verificar se metadados de projeto, typelib ou referências de interface disponíveis no executável permitem resolver o slot +328; se não, registrar formalmente a lacuna.
