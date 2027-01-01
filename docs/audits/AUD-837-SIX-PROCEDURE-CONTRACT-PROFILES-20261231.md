# AUD-837 — Perfis de contrato dos seis procedimentos VB6

**Data:** 2026-12-31  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Referências:** AUD-832, AUD-833, AUD-834, AUD-835 e AUD-836.

## 1. Objetivo

Consolidar, por procedimento, os limites nativos, a observação linear de ESP, a estrutura do CFG direto, os callsites indiretos e o alcance atual dos contratos ABI. O perfil serve como base rastreável para reconstrução de procedimentos; não é uma assinatura VB6 completa nem uma declaração de tipos.

## 2. Inventário consolidado

| Procedimento | Intervalo nativo | Registros ESP | Blocos CFG | Arestas diretas | Calls vtable | Calls não resolvidas |
|---|---|---:|---:|---:|---:|---:|
| `cmdChecaInconsistencia_UnknownEvent_9` | `00493D60–00494A40` | 419 | 50 | 61 | 6 | 67 |
| `cmdProcessar_UnknownEvent_9` | `00494DD0–00496850` | 717 | 84 | 107 | 2 | 134 |
| `cmdVisualizar_UnknownEvent_9` | `00496850–004975C0` | 520 | 27 | 29 | 1 | 89 |
| `grd_UnknownEvent_14` | `0049A3F0–0049A830` | 170 | 22 | 25 | 1 | 29 |
| `Proc_10_16_49BB10` | `0049BB10–0049E0A0` | 927 | 205 | 270 | 1 | 191 |
| `Proc_10_17_49E0A0` | `0049E0A0–0049EC60` | 327 | 20 | 21 | 2 | 45 |

Totais: 3.080 registros lineares de ESP, 104 stack probes, 408 blocos básicos, 513 arestas diretas, 13 chamadas vtable e 555 chamadas sem ABI resolvida.

## 3. Evidência de parâmetros e ABI

O perfil registra nomes e limites nativos correlacionados com o inventário do decompilador. Para as 13 chamadas indiretas, o receptor `[EBP+0x8]` está confirmado. Isso não permite declarar que todos os procedimentos tenham uma assinatura-fonte de um parâmetro: o receptor foi observado nos callsites vtable e não equivale à declaração formal de parâmetros do procedimento.

As assinaturas VB6 completas, tipos dos parâmetros e papéis semânticos permanecem **não recuperados** pelas evidências consolidadas nesta etapa. A ABI de helpers é parcial: AUD-833 confirma contratos específicos de `__vbaLateIdStAd`, `__vbaLateIdSt` e `__vbaFreeObj`; outros calls continuam não resolvidos, e os alvos vtable não têm identidade ou limpeza de callee comprovadas.

## 4. Leitura conservadora do CFG

Os 119 blocos sem alcançabilidade por arestas diretas não são classificados como código morto. O CFG ainda não contém todos os destinos indiretos nem todas as arestas SEH. Os 270 blocos com conflitos de estado de pilha representam divergência entre predecessores diretos, não prova de corrupção.

A contagem de chamadas sem ABI (555) é mantida por procedimento e comparada com AUD-834; não se atribui efeito de pilha aos alvos sem contrato confirmado.

## 5. Artefatos e automação

- Script: `tools/vb6_procedure_contract_profiles.py`.
- Testes: `tools/tests/test_vb6_procedure_contract_profiles.py`.
- Ledger: `decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-837-SIX-PROCEDURE-CONTRACT-PROFILES-20261231.csv`.
- O workflow gera o perfil a partir dos CSVs AUD-834/AUD-835 e dos frames AUD-832 gerados novamente a partir do disassembly, compara com o ledger versionado e valida os totais.

## 6. Próxima etapa

A etapa de reconstrução de classes e eventos deve relacionar os procedimentos aos objetos/forms, eventos, controles, propriedades e interfaces. Os nomes de eventos atuais permanecem rótulos do decompilador quando assim identificados; os nomes `UnknownEvent` não devem ser convertidos em eventos VB6 específicos sem evidência de metadados de formulário, vtable ou callsite.

**Status:** seis perfis de procedimento consolidados e automatizados; assinaturas completas, tipos de parâmetros e parte dos contratos ABI continuam pendentes.
