# AUD-294 — Interseção de slots indiretos nos três procedimentos modVBGuard

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-293. Foram comparadas as ocorrências do padrão x86 `FF 15 imm32` nas janelas dos três procedimentos:
- `Proc_16_0`: `004D89D0–004D9580`;
- `Proc_16_1`: `004D9580–004D96F0`;
- `Proc_16_2`: `004D96F0–004D9B60`.

O objetivo foi identificar slots compartilhados e separar frequência de uso de destino resolvido.

## 2. Contagem por procedimento

| Procedimento | Ocorrências FF 15 | Slots únicos |
|---|---:|---:|
| Proc_16_0 | 109 | 23 |
| Proc_16_1 | 16 | 11 |
| Proc_16_2 | 32 | 21 |
| **Total** | **157** | — |

## 3. Slots presentes nos três procedimentos

A interseção exata dos três conjuntos contém quatro slots:

| Slot | Proc_16_0 | Proc_16_1 | Proc_16_2 |
|---|---:|---:|---:|
| 00401040 | Sim | Sim | Sim |
| 0040104C | Sim | Sim | Sim |
| 004012B8 | Sim | Sim | Sim |
| 004013A8 | Sim | Sim | Sim |

Esses quatro slots são usados em procedimentos com bases locais distintas:
- `Proc_16_0` carrega `0040C598`;
- `Proc_16_1` carrega `0040C5E8`;
- `Proc_16_2` carrega `0040C5F8`.

Isso demonstra compartilhamento de pontos de chamada indireta entre o procedimento principal e seus dois subprocedimentos.

## 4. Interseções parciais

| Par | Slots compartilhados |
|---|---|
| Proc_16_0 ∩ Proc_16_1 | 00401040, 0040104C, 004012B8, 004013A8 |
| Proc_16_0 ∩ Proc_16_2 | 004010A8, 0040129C, 00401358, 00401040, 0040104C, 004012B8, 00401034, 004013A8 |
| Proc_16_1 ∩ Proc_16_2 | 00401040, 0040104C, 004013A8, 004012B8, 00401288 |

A maior sobreposição é entre o procedimento principal e `Proc_16_2`, coerente com o número maior de slots distintos em `Proc_16_2`. Não se infere uma hierarquia funcional apenas dessa sobreposição.

## 5. Limites

1. As contagens referem-se a ocorrências do padrão de chamada indireta `FF 15 imm32` nas janelas especificadas.
2. Os quatro slots comuns estão na região compacta `00401000–004013B0`, cuja codificação permanece não resolvida.
3. Compartilhar um slot não prova que os chamadores executem a mesma operação nem que o destino runtime seja invariável.
4. Nenhum slot foi convertido em endereço linear ou identificado como método COM/ADO.

## 6. Próxima sequência prioritária

- Examinar o conteúdo e a relação entre os quatro slots comuns, comparando seus contextos nos três procedimentos.
- Investigar se os valores retornados por essas chamadas são usados em condições, atribuições ou chamadas subsequentes.
- Manter a hipótese de helper/dispatch compartilhado separada da identificação funcional.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — nomes dos quatro slots compartilhados (AUD-300)

A interseção entre os três procedimentos agora se resolve como:
- `00401040` = `__vbaStrVarMove`;
- `0040104C` = `__vbaFreeVarList`;
- `004012B8` = `__vbaStrCopy`;
- `004013A8` = `__vbaFreeStr`.

São helpers do runtime VB6, não destinos desconhecidos de métodos COM/ADO.
