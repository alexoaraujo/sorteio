# AUD-293 — Slots indiretos e referências de dados em modVBGuard.Proc_16_1/Proc_16_2

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-292. Foram examinadas as janelas:
- `Proc_16_1`: `004D9580–004D96F0`;
- `Proc_16_2`: `004D96F0–004D9B60`.

Foram contadas ocorrências do padrão x86 `FF 15 imm32`, registrados os slots imediatos e cruzadas as referências DWORD absolutas para dados já catalogados.

## 2. Ocorrências de chamadas indiretas

### Proc_16_1 — 16 ocorrências do padrão FF 15

| Slot | Ocorrências |
|---|---:|
| 00401248 | 1 |
| 00401040 | 1 |
| 0040104C | 2 |
| 00401308 | 1 |
| 0040109C | 1 |
| 0040122C | 1 |
| 004013A8 | 5 |
| 00401294 | 1 |
| 00401324 | 1 |
| 004012B8 | 1 |
| 00401288 | 1 |
| **Total** | **16** |

### Proc_16_2 — 32 ocorrências do padrão FF 15

| Slot | Ocorrências |
|---|---:|
| 004012B8 | 1 |
| 0040129C | 2 |
| 004010A8 | 4 |
| 0040118C | 1 |
| 0040130C | 2 |
| 00401220 | 2 |
| 00401028 | 2 |
| 00401034 | 2 |
| 00401264 | 1 |
| 004011C8 | 1 |
| 00401114 | 2 |
| 00401268 | 1 |
| 004010D0 | 1 |
| 00401398 | 2 |
| 00401198 | 1 |
| 00401040 | 1 |
| 00401358 | 1 |
| 004013A8 | 2 |
| 004013AC | 1 |
| 0040104C | 1 |
| 00401288 | 1 |
| **Total** | **32** |

Slots compartilhados entre os dois procedimentos: `00401040`, `0040104C`, `004012B8`, `00401288` e `004013A8`. Todos estão na região compacta de slots ainda não decodificada.

## 3. Referências de dados em Proc_16_2

Foram observadas referências DWORD absolutas para:
- `00418F58`, em `004D971F` e `004D97CE`;
- `00419C8C`, em `004D9770` e `004D9810`;
- `00419C7C`, em `004D9793` e `004D9833`.

A região `00418F58` contém campos DWORD antes do texto UTF-16LE `Empty`, que começa em `00418F60`; portanto, a referência é para a estrutura, não para o início textual. `00419C8C` é um registro, não um descriptor, conforme AUD-253. `00419C7C` é um bloco binário adjacente já observado nas auditorias anteriores; sua função permanece não resolvida.

Nenhuma referência DWORD para a faixa `00418000–0041A000` foi observada na janela de `Proc_16_1`.

## 4. Correção de interpretação de candidatos E8

Uma varredura byte a byte simples pode localizar bytes `E8` dentro de operandos de outras instruções. Na janela de `Proc_16_2`, o byte `E8` em `004D9AD1` pertence ao operando/displacement da instrução `89 45 E8`; a instrução seguinte começa em `004D9AD2` com `E9 rel32`. Portanto, `004D9AD1` não foi contado como CALL. Esse exemplo reforça que candidatos E8 devem ser validados por limites de instrução.

## 5. Limites

1. Foram contadas 16 e 32 ocorrências do padrão de chamada indireta `FF 15 imm32` nas duas janelas.
2. Os slots permanecem sem destino resolvido; não foram convertidos em VAs lineares.
3. A repetição de slots demonstra compartilhamento estrutural, não a semântica das funções apontadas.
4. As referências a `418F58`, `419C8C` e `419C7C` não comprovam acesso a banco nem alteração de dados.
5. A ausência de referências de dados na janela de `Proc_16_1` limita-se à faixa examinada e ao padrão DWORD absoluto.

## 6. Próxima sequência prioritária

- Comparar os slots comuns dos dois subprocedimentos com os slots usados pelo chamador `Proc_16_0`.
- Examinar o valor retornado pelos slots em cada contexto, sem resolver funções pelo nome ou proximidade.
- Correlacionar `00419C8C` e `00419C7C` aos consumidores exatos, preservando a distinção entre registro e bloco binário.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
