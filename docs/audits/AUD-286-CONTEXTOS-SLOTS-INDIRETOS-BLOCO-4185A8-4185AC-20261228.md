# AUD-286 — Comparação dos contextos e slots indiretos que recebem 004185A8/004185AC

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-285. Foram comparados os contextos dos cinco endereços que referenciam `004185A8` e dos dois que referenciam `004185AC`, identificando os slots de chamada indireta imediatamente envolvidos quando o contexto permitiu fazê-lo.

## 2. Contextos de 004185A8

| Referência | Evidência local observada |
|---|---|
| 0047EC7D | Imediato `004185A8`; sequência de preparação de argumentos; chamada indireta por `[00401198]` em `0047EC98` |
| 0047ECDB | Imediato `004185A8`; preparação de estrutura local, seguida por chamada direta a `0040C690` em `0047ECFA` e gravações em campos locais |
| 00481FAB | Imediato `004185A8`; sequência de preparação de argumentos; chamada indireta por `[0040133C]` no mesmo bloco |
| 0048FB05 | Imediato `004185A8`; sequência de preparação de argumentos; chamada indireta por `[0040130C]` |
| 004D8C92 | Imediato `004185A8`; chamada indireta por `[00401084]` |

A sequência em `0047ECDB` difere dos demais contextos examinados: após o endereço do bloco, a rotina inicializa valores locais, chama `0040C690` e copia campos para uma estrutura local. Não foi reduzida artificialmente ao mesmo padrão de chamada indireta.

## 3. Contextos de 004185AC

As duas referências ao início do payload são:

| Referência | Evidência local observada |
|---|---|
| 0047A178 | Imediato `004185AC`, dois argumentos locais e chamada indireta por `[004010A8]` |
| 0047A4C8 | Mesmo padrão de preparação de argumentos e chamada indireta por `[004010A8]` |

Os dois contextos são equivalentes nos bytes examinados. Isso distingue o uso do endereço do payload (`004185AC`) do uso do início do registro (`004185A8`).

## 4. Bytes estáticos dos slots

Os slots usados nos contextos acima contêm os seguintes bytes iniciais:

| Slot | Primeiros 16 bytes |
|---|---|
| 00401084 | `24 53 02 66 4B AC 10 66 61 B1 0D 66 24 CB 0E 66` |
| 004010A8 | `DE 4A 02 66 71 17 0E 66 94 8B 10 66 12 A3 0E 66` |
| 00401198 | `CE AB 10 66 BC 5B 0E 66 74 18 0E 66 8B 9C 02 66` |
| 0040130C | `CA 06 10 66 89 87 10 66 75 4E 0E 66 38 8D 10 66` |
| 0040133C | `35 A2 10 66 EE 48 02 66 5E CC 0E 66 1E CC 0E 66` |

Os bytes são consistentes com a região compacta de slots cuja codificação ainda não foi resolvida na AUD-276. A varredura encontrou muitas referências adicionais a esses slots em outras regiões do executável; portanto, são pontos compartilhados, não destinos privados deste bloco.

Não foram convertidos os padrões de palavras de 16 bits em VAs ou funções presumidas. O alvo final de cada chamada permanece desconhecido.

## 5. Conclusões

1. Os cinco usos do início do registro `004185A8` não passam todos pelo mesmo slot: foram observados `00401198`, `0040133C`, `0040130C` e `00401084`, além de um contexto de inicialização de estrutura com chamada direta a `0040C690`.
2. Os dois usos do payload `004185AC` compartilham o slot `004010A8`.
3. A diferença entre ponteiro para o início do registro e ponteiro para o payload é preservada; não se presume que sejam argumentos intercambiáveis.
4. Os destinos dos slots permanecem sem resolução, e os bytes estáticos não demonstram a função dos helpers.
5. A natureza do payload de 49 bytes permanece indeterminada.

## 6. Próxima sequência prioritária

- Inspecionar o uso de `00401084`, `004010A8`, `00401198`, `0040130C` e `0040133C` em conjunto com o formato compactado da região `00401000–00401400`.
- Comparar o comportamento estrutural dos chamadores sem atribuir semântica aos slots antes de resolver sua codificação.
- Preservar o bloco de 49 bytes como dado opaco até que uma transformação ou consumidor demonstrável explique seu formato.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
