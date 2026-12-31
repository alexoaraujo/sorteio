# AUD-820 — Expansão da decodificação de stores dos slots VARIANT

Data: 2026-12-31  
Branch: `reconstruction/vb6-source-parser-20261230`  
Fonte: `PE_MAP_A_3.txt`, blob SHA-1 `9ba3bf684baa6ad6703d36af49556887785a3179`.

## Método

Além de `C7 /0` (AUD-819), esta passagem reconhece `89 /r` (store de registrador de 32 bits) e `88 /r` (store de registrador de 8 bits) quando o destino é memória EBP-relative com displacement de 8 ou 32 bits. A análise usa bytes crus, não apenas mnemônicos.

## Resultado

- Argumentos avaliados: **253/253**.
- Com store direto reconhecido mais próximo: **151**.
- Sem store direto reconhecido: **102**.

| Classe do store mais próximo | Argumentos |
|---|---:|
| `imm32` | 151 |
| `unresolved` | 102 |

O imediato é apresentado apenas para stores de imediato. Stores de registrador provam uma escrita direta no endereço decodificado, mas não identificam o valor do registrador nem seu VARTYPE.

## Limites

A escolha do store mais próximo por endereço não resolve reaching definitions, caminhos condicionais, saltos, chamadas que alteram o slot, cópias indiretas, aliases ou estados excepcionais. Portanto, os resultados não são confirmação semântica de tipo. Slots sem store reconhecido podem ser inicializados por helpers, cópias, outros opcodes ou caminhos não decodificados.

## Artefato

`DE_FREEVARLIST_SLOT_NEAREST_DECODED_STORES.csv` — uma linha por argumento, com store mais próximo reconhecido, classe, VA, bytes e status de evidência.

## Próxima etapa

Construir CFG e análise de reaching definitions por procedimento, incluindo chamadas de helpers Variant e escritas indiretas; manter tipos candidatos separados dos confirmados.
