# AUD-342 — RECLASSIFICAÇÃO DO LOCAL [EBP-0x34] E IDENTIFICAÇÃO DO RECEPTOR VTABLE — 2026-12-29

## Objetivo

Resolver a natureza do local `[EBP-0x34]` no procedimento iniciado em `0x004D0750`, verificar os argumentos dos despachos `vtable+0x54` e corrigir interpretações anteriores que o tratavam como ponteiro de objeto COM.

## Fonte e método

- Repositório: `alexoaraujo/sorteio`.
- Binário de referência: `main:Sorteio/Sorteio.exe`.
- Tamanho observado: 909.312 bytes.
- ImageBase: `0x00400000`.
- Procedimento delimitado em AUD-341: `0x004D0750–0x004D1A90`.
- Análise estática de bytes e resolução da IAT PE; executável não iniciado.

## Resolução de IAT relevante

A tabela de importação PE confirma:

| IAT VA | Símbolo |
|---|---|
| `00401358` | `MSVBVM60.__vbaStrMove` |
| `004012B8` | `MSVBVM60.__vbaStrCopy` |
| `004013A8` | `MSVBVM60.__vbaFreeStr` |
| `004013AC` | `MSVBVM60.__vbaFreeObj` |
| `004010FC` | `MSVBVM60.__vbaObjSet` |
| `00401108` | `MSVBVM60.__vbaObjSetAddref` |

## Evidência decisiva: [EBP-0x34] é armazenamento de string

No procedimento iniciado em `004D0750`, os seguintes pontos passam o endereço do local para helpers de string:

- `004D08D1`: `LEA ECX,[EBP-0x34]`; chamada IAT `00401358` (`__vbaStrMove`).
- `004D08EE`: `LEA ECX,[EBP-0x34]`; chamada IAT `004013A8` (`__vbaFreeStr`).
- `004D0EC3`: `LEA ECX,[EBP-0x34]`; chamada IAT `004013A8` (`__vbaFreeStr`).
- `004D1094`: `LEA ECX,[EBP-0x34]`; chamada IAT `004013A8` (`__vbaFreeStr`).
- `004D1265`: `LEA ECX,[EBP-0x34]`; chamada IAT `004013A8` (`__vbaFreeStr`).
- `004D1487`: `LEA ECX,[EBP-0x34]`; chamada IAT `004013A8` (`__vbaFreeStr`).

O padrão de inicialização/uso/limpeza e as chamadas explícitas a `__vbaStrMove` e `__vbaFreeStr` estabelecem que `[EBP-0x34]` é um local BSTR/string, não um receptor de objeto COM.

## Reinterpretação das chamadas vtable +0x54

Em `004D1020–004D10B0`, a sequência é:

```asm
MOV ECX,[EBP-0x34]
PUSH ECX
MOV EDX,[EBP-0x10]
MOV EAX,[EDX]
MOV ECX,[EBP-0x10]
PUSH ECX
CALL DWORD PTR [EAX+0x54]
```

Na codificação real, o local do receptor é `[EBP-0xF0]` (disp32 `F0 FE FF FF`), enquanto `[EBP-0x34]` é carregado e passado como argumento. Portanto:
- receptor: objeto/interface armazenado em `[EBP-0xF0]`;
- argumento: conteúdo BSTR de `[EBP-0x34]`;
- despacho: slot `+0x54` do receptor.

O mesmo arranjo reaparece em `004D11BD–004D1211`: o conteúdo de `[EBP-0x34]` é passado como argumento, e o receptor é carregado de `[EBP-0xF0]` antes do despacho `+0x54`.

Isso não revela o nome do método nem o IID/interface. Apenas estabelece o papel de argumento string e o local do receptor nesse frame.

## Correções dos relatórios anteriores

1. A interpretação de `[EBP-0x34]` como objeto COM no frame iniciado em `004D0750` fica **revogada**. Trata-se de local BSTR/string.
2. Os acessos em `004D1040` e `004D1211` não carregam o receptor COM de `[EBP-0x34]`; carregam a string argumento. O receptor usado no despacho está em `[EBP-0xF0]`.
3. As referências ao helper `__vbaFreeStr` são incompatíveis com a hipótese de que esse local seja, nesse frame, um ponteiro de interface COM.
4. A cadeia COM sugerida em AUD-339/AUD-340 não deve ser usada como grafo de identidade de objetos entre procedimentos. AUD-341 já separou os frames; este relatório reclassifica também a natureza do local no frame `004D0750`.
5. A cadeia independente do frame `004D4230` continua em investigação; nenhuma equivalência com os locais do frame `004CE2B0` é afirmada.

## Conclusões

- `[EBP-0x34]` no procedimento `004D0750` é string BSTR.
- `[EBP-0xF0]` é o local usado como receptor nos despachos `+0x54` examinados.
- O slot `+0x54` recebe, nesse contexto, pelo menos um argumento BSTR.
- O método COM, IID, coclass e semântica da string ainda não foram identificados.
- A origem da string BSTR e a inicialização do receptor `[EBP-0xF0]` permanecem pendentes.

## Próxima etapa prioritária

AUD-343: rastrear separadamente a proveniência do receptor `[EBP-0xF0]` no frame `004D0750`, identificar o helper interno chamado em `004D08A?` e recuperar a origem do BSTR `[EBP-0x34]`. Resolver o receptor antes de tentar nomear o slot `+0x54`.

## Segurança

Análise estática somente. Nenhuma execução do `Sorteio.exe`, conexão/operação de banco, DML, alteração de registro, registro de ActiveX/OCX, build, deploy, merge ou promoção para `main` foi realizada.
