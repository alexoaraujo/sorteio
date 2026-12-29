# AUD-291 — Padrão recorrente de chamadas a modVBGuard.Proc_16_0 e slot 004012C8

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação das AUD-284/AUD-289/AUD-290. Foi feita varredura byte a byte da região raw-backed de `.text` para instruções candidatas `E8 rel32` cujo destino calculado fosse `004D89D0`, seguida de busca pelo padrão de chamada indireta `FF 15 C8 12 40 00` nos bytes seguintes. Também foi contada a ocorrência do padrão indireto em todo o mesmo intervalo.

## 2. Resultado quantitativo

- 123 ocorrências do padrão `E8 rel32` cujo destino calculado é `004D89D0`;
- em todas as 123 ocorrências, o padrão `FF 15 C8 12 40 00` aparece nos 40 bytes seguintes;
- 359 ocorrências do padrão `FF 15 C8 12 40 00` no intervalo examinado;
- os 359 usos do slot não são uma relação um-para-um com os 123 candidatos a chamada para `004D89D0`: o slot também aparece em outros contextos sem uma chamada precedente a `004D89D0`.

Foram inspecionados 14 contextos distribuídos pelo executável; os bytes mostraram sequências de instruções coerentes, com preparação de argumentos, chamada `E8` a `004D89D0` e chamada indireta posterior por `[004012C8]`. Os sete contextos de envJogoBingo/RotinasSQL documentados nas AUD-284/AUD-290 fazem parte desse conjunto.

## 3. Exemplos validados

| VA da chamada a 004D89D0 | Bytes E8 rel32 | VA do slot indireto subsequente |
|---|---|---:|
| 0047A1CF | `E8 FC E7 05 00` | 004012C8 |
| 0047A51F | `E8 AC E4 05 00` | 004012C8 |
| 0047A97D | `E8 4E E0 05 00` | 004012C8 |
| 0047B646 | `E8 85 D3 05 00` | 004012C8 |
| 0047BA5F | `E8 6C CF 05 00` | 004012C8 |
| 0047D14B | `E8 80 B8 05 00` | 004012C8 |
| 0047D527 | `E8 A4 B4 05 00` | 004012C8 |

Os exemplos adicionais validados incluem `0047F9AC`, `0048041C`, `00486C2E` e `004D181B`. Os endereços de exemplo são amostras de contextos, não uma lista completa de todos os 123.

## 4. Slot 004012C8

Os primeiros 32 bytes a partir de `004012C8` são:

```text
AD 47 02 66 96 AC 10 66 75 54 0F 66 F7 86 0E 66
B0 4E 0F 66 41 50 02 66 22 DE 00 66 FE FF 0F 66
```

O endereço está dentro da região compacta `00401000–004013B0` documentada na AUD-287. O padrão não se converte em VA linear coerente por leitura DWORD simples. O destino efetivo da chamada indireta continua sem resolução.

## 5. Interpretação limitada

1. `modVBGuard.Proc_16_0_4D89D0` é um alvo comum de numerosas chamadas relativas distribuídas pelo executável.
2. Nos 14 contextos inspecionados, a chamada a `004D89D0` é seguida por preparação de argumentos e chamada indireta por `[004012C8]`.
3. A frequência de 359 ocorrências do slot mostra que `004012C8` também é usado em outros contextos, sem a chamada precedente observada.
4. O padrão é compatível com um componente compartilhado de guarda/adaptação antes de chamadas indiretas, mas essa função é hipótese, não semântica comprovada.
5. Não se atribui ao slot `004012C8` uma interface, método, função de banco ou destino específico.

## 6. Próxima sequência prioritária

- Comparar os argumentos preparados antes das chamadas a `004D89D0` em grupos de procedimentos e verificar se há convenções distintas.
- Examinar a rotina `004D89D0` e suas chamadas para determinar se retorna um objeto, estado ou valor de controle usado pelo chamador.
- Investigar a codificação do slot `004012C8` dentro da região `0x66xx`, sem assumir que os DWORDs são VAs.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — resolução do slot 004012C8 (AUD-300)

A IAT/INT identifica `004012C8` como `MSVBVM60.DLL!__vbaFreeStrList`. Portanto, as chamadas indiretas posteriores às 123 ocorrências candidatas de CALL a `004D89D0` são operações de limpeza de lista de strings do runtime VB6. A contagem de 359 ocorrências do slot permanece válida. A interpretação anterior do slot como destino opaco de dispatch está revogada; a finalidade de `modVBGuard.Proc_16_0` continua a exigir análise própria.
