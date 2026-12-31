# AUD-816 — Reconciliação integral da ABI física de __vbaFreeVarList

Data: 2026-12-31  
Escopo: confirmação estática, callsite por callsite, da contagem de ponteiros VARIANT empilhados, contador e limpeza do caller.  
Segurança: análise somente de bytes/desmontagem; nenhum executável, DLL, OCX ou COM foi carregado/executado.

## Fontes e identidade

- Dump: `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`, branch `audit/dbbingo-origem-2004-20261215`.
- Blob SHA-1: `9ba3bf684baa6ad6703d36af49556887785a3179`.
- Tamanho: 303,598 caracteres; 11,117 linhas.
- Export de destino: `__vbaFreeVarList`, ordinal 245, RVA `0x1072A2`, VA `0x661072A2`, conforme AUD-814.
- Slot IAT do executável: `0040104C`; total de chamadas encontradas: 51.

## Método reproduzível

Para cada chamada `FF 15 4C 10 40 00`:

1. O push imediatamente anterior é decodificado como `push imm8`; o byte imediato é interpretado como N.
2. A sequência contígua anterior é percorrida para trás, aceitando pares `LEA reg,[slot]` imediatamente seguidos de `PUSH reg`. Esses pares representam os ponteiros de slots passados à rotina.
3. A primeira instrução após o CALL é verificada como `add esp, imm8`.
4. O número de pares é comparado com N e o ajuste do caller é comparado com `4 × (N + 1)` bytes: N ponteiros DWORD mais o DWORD do contador.

## Resultado agregado

- 51/51 callsites têm contador imediato decodificado.
- 51/51 têm todos os argumentos-pontes na sequência contígua formados por LEA+PUSH.
- 51/51 têm N igual ao número de ponteiros efetivamente identificados.
- 51/51 satisfazem simultaneamente a contagem e o cleanup esperado.

| N | Call sites |
|---:|---:|
| 2 | 6 |
| 3 | 3 |
| 4 | 34 |
| 7 | 2 |
| 9 | 2 |
| 15 | 2 |
| 16 | 1 |
| 18 | 1 |

A soma dos bytes limpos é sempre exatamente `4 × (N + 1)`; o helper retorna com `ret` simples, portanto a limpeza dos argumentos é responsabilidade do caller.

## Conclusão ABI física

O conjunto dos 51 callsites confirma o contrato físico da rotina: primeiro argumento = contador N; em seguida N ponteiros para slots VARIANT. A rotina processa o primeiro ponteiro recebido e percorre os demais por um cursor, conforme o fluxo no entrypoint documentado em AUD-814. O caller remove N+1 DWORDs após o retorno.

A ordem física dos ponteiros segue a ordem inversa dos PUSHs. O inventário não atribui significado de negócio aos temporários, não determina o VARTYPE de cada slot e não afirma qual recurso cada VARIANT contém em cada caminho. Também não substitui a análise de cada bloco de controle de fluxo.

## Artefato por callsite

O CSV `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_FREEVARLIST_CALLSITES_ABI_DETAIL.csv` registra os 51 callsites, N, quantidade de pares LEA/PUSH, opcode de cleanup, bytes removidos e veredito individual.

## Próxima etapa

Correlacionar os slots VARIANT identificados nos 51 callsites com suas inicializações/atribuições e com o helper interno `0x660FEA4C`, sem extrapolar para semântica de alto nível não demonstrada.
