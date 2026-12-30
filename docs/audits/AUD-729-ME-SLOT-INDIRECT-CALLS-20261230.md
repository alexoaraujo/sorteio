# AUD-729 — 61 chamadas indiretas ME/slot validadas contra PE e MethodLinks

**Data:** 2026-12-30  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**Fonte:** `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_CALL_GRAPH.csv`  
**Blob SHA:** `259e40422a3645c7d35663a921bd3f8d8924d9dc`  
**Correlação MethodLinks:** `FORM_METHODLINKS_V4.csv`, blob `2bf9a7b909127c2ccb49187c8d11c6b5c10b9ab4`  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da escrita:** `82ffb7b52f1d8732de9ea94bec24106ac80fd030`

## 1. Resultado

O grafo estático contém 302 arestas: 241 `rel32` e 61 `me_slot`. As 241 arestas `rel32` já aparecem no subconjunto de AUD-725. As **61 chamadas `me_slot`** são chamadas indiretas adicionais, por receiver + offset de slot.

Tabela integral: [AUD-729-ME-SLOT-INDIRECT-CALLS-61.csv](./AUD-729-ME-SLOT-INDIRECT-CALLS-61.csv).

| Medida | Resultado |
|---|---:|
| Callsites `me_slot` | 61 |
| VAs de callsite distintos | 61 |
| VAs de destino distintos | 30 |
| Slots distintos | 28 |
| Destinos que coincidem com MethodLinks do mesmo formulário/slot | 61/61 |
| Call sites que coincidem com as tabelas AUD-727 e AUD-728 | 0 |

## 2. Validação de bytes e slot

Cada uma das 61 chamadas foi conferida contra o arquivo PE_MAP indicado na própria linha do grafo:
- endereço de origem presente no mapa;
- bytes da instrução iguais ao campo `instruction_hex`;
- mnemônico `call`;
- deslocamento little-endian da instrução `FF /2` igual ao campo `slot`;
- origem dentro do intervalo do procedimento declarado.

**Resultado:** 61/61 bytes coincidentes, 61/61 instruções `call`, 61/61 offsets de slot coincidentes e 61/61 intervalos de procedimento válidos.

## 3. Correlação com MethodLinks

Para cada callsite, o alvo estático foi cruzado com `FORM_METHODLINKS_V4.csv` usando formulário, slot e `target_va`. Todos os **61/61** registros encontraram correspondência.

| Base registrada | Quantidade |
|---|---:|
| `anchored_base` | 43 |
| `callsite_signature_correlated_base` | 17 |
| `pubvardesc_anchored_base` | 1 |

A coluna `basis` foi preservada. O vínculo é estático e não demonstra o objeto receiver efetivo em runtime.

## 4. Diferença em relação às demais tabelas

- AUD-725: arestas diretas `call rel32`/`jmp rel32`.
- AUD-727: callsites COM por vtable de fluxo, timers e ADO.
- AUD-728: accessors de controles.
- AUD-729: chamadas `FF /2` por receiver + slot, com alvo correlacionado ao MethodLinks do formulário.

Os 61 callsites de AUD-729 não se repetem nas 502 linhas de AUD-727 nem nas 306 linhas de AUD-728. Não devem ser confundidos com chamadas REL32: o destino é obtido por correlação do slot/MethodLink, não por displacement relativo da instrução.

## 5. Pendências

1. Validar a identidade do receiver em cada caminho e a interface/IID efetiva.
2. Resolver os 57 nomes divergentes identificados em AUD-726 sem renomeação especulativa.
3. Confirmar ABI e semântica dos métodos por typelib e contratos de formulário.
4. Não afirmar dispatch runtime: nenhuma interface COM foi invocada e nenhum OCX/ActiveX foi carregado.
5. A cobertura continua limitada às 61 chamadas presentes no grafo; não é inventário integral de todos os dispatches indiretos do PE.

**Conclusão:** as 61 chamadas `me_slot` têm bytes, slot, intervalo e alvo MethodLink correlacionados de forma consistente. A ligação estática é confirmada; a identidade e semântica do dispatch runtime permanecem pendentes.
