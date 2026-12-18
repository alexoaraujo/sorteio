# AUD-01 — Matriz HEAD e checkpoints

Data: 2026-12-18
Repositório: `alexoaraujo/sorteio`
Branch de referência: `decompiler`
Commit-base auditado: `b28b3433c25c94fffea736aa7d25db0f26793ee6`

## Reconciliação de referências
| Elemento | Valor observado | Interpretação |
|---|---|---|
| HEAD | `b28b3433c25c94fffea736aa7d25db0f26793ee6` | Fotografia da branch |
| Roadmap observed_commit | `17790289bd6ad4a88e1d8193085b9f0201ec2c35` | Valor gravado no roadmap; não coincide com HEAD |
| Commit de análise REV32-BQ | `0fb62b8133eee2a84e1d8193085b9f0201ec2c35` | Base do workflow/artefato BQ |
| Distância BQ → HEAD | 13 commits à frente, 0 atrás | Existem alterações posteriores a reconciliar |

## Matriz de checkpoints
| Marco | Estado registrado | Evidência/resumo | Pendência |
|---|---|---|---|
| 01 | PASS | Custódia e automação PASS; recuperação semântica PARTIAL | Consumidores globais indiretos e invariantes excepcionais |
| 02 | PASS | 3 de 3 checkpoints verificados; readback independente | Recuperação semântica parcial |
| 03 | PASS | Índice local, automação e readback independente | Não confundir inventário estático com runtime |
| 04 | PASS | Grafo estático; 297 arestas indiretas, 198 próprias e 192 chamadas próprias | Receptores confirmados: zero no registro |
| 05 | PARTIAL | Revisões sucessivas de descritores, callbacks e handlers | Etapas 2, 4, 10 e 11 parciais; consumidores não fechados |
| 06 | BLOCKED | Preparação e CI estática implementadas | Compilador VB6 licenciado e VM Windows isolada não disponíveis/verificados |

## Conclusão
O roadmap não deve ser atualizado por simples substituição de SHA. O observed_commit precisa ser reconciliado com alterações posteriores e checkpoints preservados. PASS de CI não comprova equivalência funcional do executável.

## Limites
Nenhum binário foi executado; não houve compilação VB6, ativação COM ou conexão SQL Server nesta auditoria. Os arquivos reconstruídos e checkpoints originais permanecem inalterados.