# AUD-344 — PROVENIÊNCIA PARCIAL DE [EBP-0x48] E FLUXO DE SAÍDA — 2026-12-29

## Escopo e fonte

- Binário: `main:Sorteio/Sorteio.exe`.
- SHA do blob: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.
- Tamanho: 909.312 bytes; ImageBase `0x00400000`.
- Procedimento: `0x004D0750–0x004D1A90`.
- Método: inspeção estática de bytes x86 e rastreamento de operandos; sem execução do executável.

## Correção de nomenclatura do slot local

O deslocamento codificado como `B8` em ModRM com base EBP é disp8 assinado `-0x48`. Assim, as instruções `8B 45 B8`, `8B 4D B8`, `8B 55 B8` leem `[EBP-0x48]`. Não confundir esse disp8 com o disp32 `F0 FE FF FF` que identifica `[EBP-0x110]`.

## Referências localizadas a [EBP-0x48]

| VA | Bytes | Operação |
|---|---|---|
| `004D0D93` | `8B 55 B8 89 95 F0 FE FF FF` | EDX recebe `[EBP-0x48]`; o valor é copiado para `[EBP-0x110]` |
| `004D0F64` | `8B 4D B8 89 8D F0 FE FF FF` | ECX recebe `[EBP-0x48]`; o valor é copiado para `[EBP-0x110]` |
| `004D10DF` | `8D 45 B8 50 6A 03 ... FF 52 40` | endereço de `[EBP-0x48]` é passado na chamada indireta por slot `+0x40` |
| `004D1135` | `8B 45 B8 89 85 F0 FE FF FF` | EAX recebe `[EBP-0x48]`; o valor é copiado para `[EBP-0x110]` |
| `004D126E` | `8D 45 B8 50 ... FF 15 58 10 40 00` | endereço de `[EBP-0x48]` é passado à função importada em IAT `00401058` |

Não foram encontradas gravações diretas por instruções `MOV [EBP-0x48],reg` ou `MOV [EBP-0x48],imm` na janela examinada. Isso não exclui escrita indireta por chamada que recebe o endereço local.

## Evidência de parâmetro por referência em chamada de interface

Em `004D10DF`, a sequência observada é:

```asm
004D10DF  LEA EAX,[EBP-0x48]
          PUSH EAX
          PUSH 3
          ; carrega objeto local [EBP-0x108] e sua vtable
          CALL DWORD PTR [EDX+0x40]
```

A chamada indireta usa slot `+0x40` e recebe o endereço de `[EBP-0x48]` como argumento explícito, além do valor imediato `3`. Isso é compatível com um parâmetro de saída ou entrada/saída, mas sem a assinatura da interface ou o contrato do método não é possível afirmar que o método grava o local, nem identificar o tipo do valor.

Após essa chamada, o procedimento lê `[EBP-0x48]` em `004D1135` e copia o valor para `[EBP-0x110]`. O encadeamento temporal é consistente com a chamada anterior como possível produtora do valor, mas ainda não prova que essa é a primeira definição: há leituras anteriores em `004D0D93` e `004D0F64`, que exigem reconstrução dos caminhos de controle e da inicialização em blocos anteriores.

Em `004D126E`, o endereço do mesmo local é passado à IAT `00401058`. Sem a resolução nominal e sem o contrato do helper, esta chamada é registrada apenas como consumidor do endereço; não é classificada como inicialização.

## Relação com o receptor

O valor carregado de `[EBP-0x48]` é copiado para `[EBP-0x110]` em três locais, e `[EBP-0x110]` é usado como receptor dos despachos `vtable+0x54` documentados em AUD-343. Isso fornece a cadeia local observável:

`[EBP-0x48] → [EBP-0x110] → despacho indireto +0x54`.

A cadeia é de fluxo de dados dentro do mesmo frame; não determina a identidade COM, IID, coclass ou nome do método.

## BSTR [EBP-0x34]

Esta etapa não resolveu a origem semântica da string BSTR `[EBP-0x34]`. Permanece válida a distinção estabelecida em AUD-342/AUD-343: a string é argumento nos despachos relevantes, não o receptor. A origem literal/dinâmica, a concatenação e a conversão da string exigem varredura própria dos caminhos de atribuição e dos helpers de string.

## Limites e próxima etapa

1. Reconstruir o fluxo de controle anterior a `004D0D93` para localizar a primeira definição válida de `[EBP-0x48]`.
2. Resolver a IAT `00401058` nominalmente e conferir sua assinatura/convenção de uso antes de interpretar a chamada em `004D126E`.
3. Decodificar o método COM de slot `+0x40` a partir de metadados/vtable e determinar o significado dos argumentos `3` e `&[EBP-0x48]`.
4. Manter separada a análise da string BSTR `[EBP-0x34]`.
5. Não atribuir nomes a interfaces ou métodos com base apenas no número do slot.

## Segurança e integridade

Análise estática somente. Nenhuma execução de `Sorteio.exe`, conexão/operação de banco, DML, alteração de registro, registro de ActiveX/OCX, build, deploy, merge ou promoção para `main` foi realizada.
