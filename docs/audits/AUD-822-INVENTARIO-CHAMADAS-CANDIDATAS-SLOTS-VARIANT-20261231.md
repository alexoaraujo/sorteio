# AUD-822 — Inventário de endereços de slots passados a chamadas auxiliares

Data: 2026-12-31  
Branch: `reconstruction/vb6-source-parser-20261230`  
Fonte: `PE_MAP_A_3.txt`, blob SHA-1 `9ba3bf684baa6ad6703d36af49556887785a3179`.  
Entrada: AUD-821 reaching-definitions CSV, blob SHA-1 `904e4e20f1f8df7daa3e9e4b9f6b879b47f98682`.

## Objetivo

Investigar parte dos **173 slots** para os quais AUD-821 não encontrou store direto reconhecido alcançando a chamada de limpeza. A busca identifica sequências em que o slot é endereçado por `LEA reg,[EBP+disp]`, o mesmo registrador é empilhado e uma instrução `CALL` aparece em até três instruções seguintes. Isso é apenas evidência de endereço passado; não prova que a chamada escreve no slot.

## Resultado

- Slots sem store direto reconhecido na AUD-821: **173**.
- Slots com ao menos uma sequência candidata LEA/PUSH/CALL: **128**.
- Sequências candidatas encontradas: **315**.
- Alvos IAT distintos: **18** (inclui chamadas indiretas/outros não resolvidos).

| Alvo IAT | Sequências |
|---|---:|
| `004011D4` | 99 |
| `0040126C` | 76 |
| `0040104C` | 49 |
| `00401094` | 16 |
| `004010F4` | 13 |
| `004012C0` | 11 |
| `004012F8` | 9 |
| `004010A0` | 7 |
| `00401080` | 6 |
| `004012F0` | 5 |
| `indirect/other` | 4 |
| `004010A4` | 4 |
| `004012E8` | 4 |
| `00401268` | 4 |
| `00401278` | 3 |
| `00401254` | 2 |
| `00401204` | 2 |
| `004012D4` | 1 |

Alguns alvos já possuem nome no inventário parcial de IAT: `0040126C = __vbaVarCat`, `004011D4 = __vbaLateIdCallLd`, `0040104C = __vbaFreeVarList`. Os demais ficam sem nome neste relatório; não se infere identidade por semelhança de endereço.

## Limitações

- A janela LEA/PUSH/CALL é heurística e não acompanha a vida do registrador através de instruções intermediárias além do padrão reconhecido.
- O mesmo slot pode ser passado repetidamente; isso não implica inicialização ou mutação.
- A chamada pode ser leitura, comparação, concatenação, limpeza ou outra operação. Mesmo os alvos nomeados `__vbaVarCat` e `__vbaLateIdCallLd` exigem reconstrução de argumentos e contrato de saída antes de classificar escrita.
- A tabela de IAT disponível é parcial; alvos sem nome permanecem explicitamente não resolvidos.
- Não são analisados aliases, efeitos interprocedurais, caminhos de exceção nem conteúdo do registrador passado.

## Conclusão

O inventário fornece trilhas para a próxima auditoria: **128/173** slots sem reaching definition direto têm pelo menos uma sequência candidata de endereço passado a chamada. Nenhuma dessas sequências eleva, isoladamente, o estado do slot para “inicializado” ou “VARTYPE confirmado”. A próxima etapa deve resolver integralmente os alvos IAT e verificar, por ABI, quais chamadas recebem ponteiro de saída ou Variant BYREF.
