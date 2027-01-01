# AUD-836 — Resolução conservadora de chamadas indiretas e slots vtable

**Data:** 2026-12-31  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Referências:** AUD-829, AUD-830, AUD-831, AUD-832, AUD-834 e AUD-835.

## 1. Objetivo

Correlacionar os callsites indiretos confirmados com o procedimento chamador, o receptor e os offsets de vtable; cruzar esses offsets com o corpus TypeLib MSFT/SLTG já inventariado; e registrar explicitamente o que ainda não pode ser resolvido.

A análise é estática. Não executa `Sorteio.exe`, não carrega DLL/OCX e não presume identidade de interface ou ABI a partir de semelhança de código.

## 2. Evidências correlacionadas

O ledger AUD-832 gerado a partir do disassembly contém 13 chamadas:
- 12 chamadas pelo slot `[vtable+0x38C]`;
- uma chamada pelo slot `[vtable+0x37C]`, em `0049E8A5`.

As 12 chamadas `+0x38C` cruzam exatamente com AUD-829. As 13 chamadas têm receptor carregado de `[EBP+0x8]`; os procedimentos associados pertencem a `frmProgramacao`. A chamada `+0x37C` em `Proc_10_17_49E0A0` compartilha o receptor com a chamada `+0x38C` adjacente, mas isso não prova assinaturas iguais.

## 3. Busca de offsets TypeLib

O teste cruza:
- 37 registros SLTG `vtblpos` de `OLEPRO32.DLL`;
- 238 offsets de vtable no segundo recurso MSFT de `MSVBVM60.DLL`;
- 29 TypeInfos nesse recurso MSFT, com maior offset `0x68`;
- resumo do inventário COM/TypeLib já validado em AUD-830.

Não há correspondência `0x38C` no corpus pesquisado. Isso restringe a conclusão ao conjunto de TypeLibs inventariado. Não prova que a interface seja privada, dinâmica, pertencente ao runtime ou inexistente em outro componente.

## 4. Resultado

| Indicador | Resultado |
|---|---:|
| Call sites correlacionados | 13 |
| Slot `+0x37C` | 1 |
| Slot `+0x38C` | 12 |
| Receptores `[EBP+0x8]` confirmados | 13 |
| Registros SLTG verificados | 37 |
| Offsets MSVBVM60 verificados | 238 |
| Correspondências TypeLib em `0x38C` | 0 |
| Interfaces/alvos resolvidos | 0 |
| Interfaces/alvos ainda não resolvidos | 13 |

A ausência de correspondência TypeLib é um resultado negativo do corpus, não uma identificação do destino.

## 5. O que permanece em aberto

1. Identidade concreta da interface e do objeto cujo vtable é consultado.
2. Endereço/implementação dos métodos nos slots `+0x37C` e `+0x38C`.
3. Assinaturas, tipos dos argumentos e semântica do imediato `0x8001000D`.
4. Se o bloco de quatro DWORDs representa uma estrutura conhecida.
5. Convenção de chamada e limpeza de pilha executada pelo destino.
6. Arestas de saltos indiretos e SEH no CFG; AUD-836 não inventa destinos sem evidência.
7. Expansão da matriz ABI para os callsites de helpers ainda desconhecidos.

## 6. Automação

- Implementação: `tools/vb6_indirect_vtable_resolution.py`.
- Testes: `tools/tests/test_vb6_indirect_vtable_resolution.py`.
- Ledger versionado: `decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-836-INDIRECT-VTABLE-RESOLUTION-20261231.csv`.
- O workflow `VB6 TypeLib parser validation` gera o relatório usando o CSV de frames recém-extraído, confere-o contra o ledger versionado e valida as contagens/limites do corpus TypeLib.

## 7. Próxima sequência

A etapa seguinte deve avançar para a reconstrução de procedimentos: combinar boundaries e nomes recuperados de `Sorteio.txt`, listagens de assembly, chamadas diretas, chamadas por slot, parâmetros observáveis e contratos ABI já confirmados. Assinaturas ainda desconhecidas devem continuar marcadas como parciais, com proveniência por endereço e callsite.

**Status:** correlação do lado do caller e busca TypeLib automatizadas; identidade do callee, assinatura e ABI permanecem não resolvidas. Nenhum merge para `main` foi realizado.
