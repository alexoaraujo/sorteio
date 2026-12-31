# AUD-734 — Correlação exata do DE_CALL_GRAPH com a listagem VB6

**Data:** 2026-12-30  
**Branch de implementação:** `reconstruction/vb6-source-parser-20261230`  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**CSV:** `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_CALL_GRAPH.csv`  
**Blob SHA-256 Git:** `259e40422a3645c7d35663a921bd3f8d8924d9dc`  
**Listagem:** `Sorteio_reconstruido_REV32_AQ.bas`, blob `9ce69a0ca503c17f12af5dd7d2d695f462d77e68`

## 1. Método

Foi criado `tools/vb6_callgraph_correlator.py`. O correlator compara exclusivamente os campos `procedure_va` e `target_va` com os endereços da listagem, após normalização para oito dígitos hexadecimais. Preserva `kind`, `call_va`, `slot`, `instruction_hex`, `basis` e `receiver_hex`. Não usa nome de procedimento, formulário, slot ou receiver para inferir igualdade de VA.

## 2. Resultado integral reproduzido

| Tipo de aresta | Linhas | Origem VA exata | Destino VA exato |
|---|---:|---:|---:|
| `rel32` | 241 | 241 | 241 |
| `me_slot` | 61 | 61 | 61 |
| **Total** | **302** | **302** | **302** |

A listagem possui 142 endereços únicos. Todos os 302 callgraph rows têm VA de procedimento e VA de destino que coincidem exatamente com algum endereço do índice da listagem.

## 3. Qualidade da origem dos endereços

As correspondências não têm todas a mesma força de evidência:

| Campo correlacionado | Endereço de comentário de assinatura | Endereço de nome heurístico |
|---|---:|---:|
| `procedure_va` (origem da aresta) | 122 | 180 |
| `target_va` (destino da aresta) | 16 | 286 |

Portanto, embora a igualdade hexadecimal seja exata para todas as linhas, a maioria dos endereços de procedimento/destino do callgraph se correlaciona com endereços extraídos heuristicamente de nomes gerados pelo decompilador. Esses 180/286 casos permanecem explicitamente heurísticos e exigem confirmação independente por mapa PE, limites de função e bytes.

## 4. Bases das chamadas indiretas

As 61 linhas `me_slot` preservam a classificação de evidência já documentada em AUD-729:

| Basis | Quantidade |
|---|---:|
| `anchored_base` | 43 |
| `callsite_signature_correlated_base` | 17 |
| `pubvardesc_anchored_base` | 1 |

A correlação VA não altera esses níveis. O receiver efetivo, IID/interface, ABI e dispatch runtime continuam pendentes, conforme AUD-729.

## 5. Validação executada

No Windows autorizado, Python 3.14.7:

- 2 testes unitários aprovados.
- `py_compile` concluído sem erro.
- Execução sobre os 302 registros completos.
- Resultado: 241 `rel32`, 61 `me_slot`, 302 origens com VA exata e 302 destinos com VA exata.
- Saída temporária: `callgraph-correlation/correlation.json`.

## 6. Interpretação e limites

A correspondência exata demonstra que os VAs presentes no callgraph também aparecem no índice de procedimentos da listagem. Não prova que todas as arestas executam em runtime, nem que os pseudocódigos representam integralmente o método real. Em particular, os 286 destinos cuja referência da listagem veio de nome heurístico não devem ser apresentados como entradas nativas independentemente confirmadas.

Nenhum EXE, DLL, OCX, typelib ou objeto COM foi carregado ou executado. Nenhum banco de dados foi acessado. Os artefatos originais permanecem inalterados.

## 7. Próxima ação

Priorizar confirmação independente dos 286 destinos heurísticos e 180 VAs de origem heurísticos por meio dos mapas PE/intervalos de procedimento e registros de bytes. Depois consolidar as evidências com os 104 alvos MethodLinks, evitando contar a mesma VA como múltiplas confirmações independentes.

**Conclusão:** 302/302 arestas têm VAs de origem e destino presentes no índice da listagem. A igualdade é exata; a qualidade probatória dos endereços subjacentes é mista e continua sinalizada.
