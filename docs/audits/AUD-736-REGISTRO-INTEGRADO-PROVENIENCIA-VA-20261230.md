# AUD-736 — Registro integrado de proveniência VA

**Data:** 2026-12-30  
**Branch:** reconstruction/vb6-source-parser-20261230  
**Entradas:** listagem REV32_AQ, DE_CALL_GRAPH.csv, FORM_METHODLINKS_V4.csv

## 1. Objetivo

Consolidar em um registro por endereço virtual as ocorrências da listagem de procedimentos, as arestas de origem/destino do call graph e os destinos native_jmp do MethodLinks. O join é exclusivamente por VA normalizado. O registro preserva a origem de cada endereço e não transforma coincidência em prova de semântica ou runtime.

Ferramenta: tools/vb6_va_register.py. Saídas reproduzíveis: va-register.json e va-register.csv.

## 2. Estatísticas obtidas na listagem integral

| Indicador | Quantidade |
|---|---:|
| VAs únicos no registro | 142 |
| VAs presentes na listagem | 142 |
| VAs com endereço vindo de comentário de assinatura | 59 |
| VAs com endereço heurístico vindo de nome gerado | 83 |
| VAs usados como origem em arestas do call graph | 124 |
| VAs usados como destino em arestas do call graph | 67 |
| VAs presentes como destino MethodLinks native_jmp | 104 |

As categorias de proveniência da listagem permanecem separadas: 59 endereços de comentários e 83 heurísticos. A cobertura de origem/destino do call graph pode se sobrepor; os números são contagens de VAs distintos com pelo menos uma referência, não somas de arestas.

## 3. Integração com verificações anteriores

- AUD-733: 104/104 destinos MethodLinks native_jmp têm correspondência exata no índice de endereços da listagem.
- AUD-734: 302/302 arestas do call graph têm origem e destino presentes no índice, com ressalva de que muitos destinos/origens vêm de nomes heurísticos.
- AUD-735: 302/302 callsites do call graph passaram pela verificação de bytes contra os nove mapas PE_MAP, incluindo 241 destinos REL32 recalculados e 61 instruções indiretas FF /2 com slot validado.

Essas medidas descrevem evidências diferentes e não devem ser somadas como se fossem confirmações independentes de 3 conjuntos disjuntos.

## 4. Validação de software

No Windows autorizado, Python 3.14.7:
- 2 testes do registro VA aprovados.
- Suíte completa: 11 testes aprovados (3 do parser, 2 MethodLinks, 2 callgraph, 2 PE_MAP, 2 registro VA).
- py_compile para parser e quatro utilitários concluído sem erro.
- Registro JSON/CSV gerado a partir dos arquivos integrais.

## 5. Pendências preservadas

1. Confirmar independentemente os 83 endereços heurísticos do índice de procedimentos por limites de função e evidência PE.
2. Resolver receiver efetivo, IID/interface, ABI e semântica das 61 chamadas me_slot.
3. Correlacionar eventos e controles com os endereços e manter os 50 candidatos de nome de evento como pendentes até confirmação.
4. Validar a reconstrução de .vbp, .frm, .frx, .bas e .cls originais; o índice da listagem não equivale a fonte VB6 editável.
5. Manter separados os registros comprovados, candidatos e inferidos.

## 6. Conclusão

O índice integrado contém 142 VAs e liga as referências do parser, call graph e MethodLinks sem inferência por nomes. Ele fornece uma base única para a próxima fase de recuperação de procedimentos e eventos. Não demonstra, por si só, reconstrução integral do programa VB6 nem execução dos dispatches.
