# PEOS — readback do delta MSVBVM60 e originais
Data: 14/12/2026. Commit de execução f006339e52ed07a5ad326dd48303ced2ad27b589. Run [49299731191](https://github.com/alexoaraujo/sorteio/actions/runs/49299731191).
## Custódia
Prepare 4/4 testes PASS. Seis jobs de exportação SUCCESS. Consolidator FAILURE intencional (delta or low-level evidence incomplete). Oito ZIPs baixados e verificados individualmente (SHA-256 contra GitHub, CRC, conjunto/tamanho/hash dos membros e identidade do commit, projeto e origem). Projeto reanalisado SHA-256 4d83ddaf081ff7b4b951fc795bc740cb11ea2ad4328023c7a61a1b26c3a038e9. Fonte DLL SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.
| Artefato | ID | SHA-256 |
|---|---:|---|
| delta-plan | 16757366992 | 4a86cb15990ad5208157b2cc1f489df7fced448e1b1b0d1ba7620be1b1f2e08d |
| delta-delta-0 | 16760015599 | 1cf4b6876ee19ed61f10cfc8734684a7ff8ab8c467bb1742ff0ab052bee846bc |
| delta-delta-1 | 16759350715 | c6d5c3e7c1f684e1a4ad4ed5bc13cc1579ed607d4e8cc6cfc54e889dc6f5ca9b |
| delta-delta-2 | 16759750786 | aaf6c6d140110cff0c66c9efa9b083b67f519af7cc44fa2a69bfbb6249e3d2dd |
| delta-delta-3 | 16757596876 | 71e38b03371acbf8328923d18d483ac431a36f036ed4a158914b820d44e12ab0 |
| delta-low-fd05d | 16759215860 | 585aa18fb882bf3c0e4c4b11859ff34da797a651e7daa031d6fb35ea330ca25b |
| delta-low-103c99 | 16758956177 | b31e9265a62e2ed4926760db9507c3c326b07b7abb6bd2b3053bb2e12f98e22d |
| delta-report-1 | 16757577137 | 60acd2c62678115d356510908b08b5ca0ce9d9b179890888f3af7357c1a5ed2f |

## Resultado
82/82 novas funções com pseudocódigo candidato; 172 arquivos internos nos quatro lotes (sem manifestos); sem duplicatas ou funções ausentes. Dois lotes low-level geraram tabelas de instruções e p-code, mas firstpass também terminou por timeout: ProcCallEngine 25214ms, MethCallEngine 25217ms; nenhum C gerado. A consolidação confirmou 82 candidate e 2 unavailable. Autoanálise do snapshot permanece timeout.
## Evidência estática adicional
Comparação independente dos bytes por VA e limites de instrução contra objdump.asm do checkpoint histórico 16752856066, SHA-256 20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2; image base 0x66000000. Parse de linhas endereço/bytes do objdump e comparação de cada byte e comprimento com as tabelas Ghidra.
| Rotina | Instruções no corpo identificado | Bytes | Coincidência de bytes/limites | P-code não vazio |
|---|---:|---:|---:|---:|
| ProcCallEngine | 166 | 551 | 166/166 | 165 |
| MethCallEngine | 3 | 14 | 3/3 | 3 |
MethCallEngine termina em salto para RVA fd06c, que também aparece no corpo identificado de ProcCallEngine. Evidência de fluxo compartilhado, não prova de assinatura ou semântica integral. Corpo identificado pelo Ghidra pode ser incompleto. Não insistir no mesmo descompilador como único gate: analisar grafo compartilhado, entradas, blocos, referências, e distinguir evidência de instrução de tradução semântica.
## P0 negócio e próximos gates
Confronto da pasta Sorteio/ e dos candidatos do executável registrado em PEOS-P0-ORIGINAIS-20261214.md. A pasta tem 39 arquivos; nenhum SQL/MDF/LDF/BAK/TRN. As duas rotinas do runtime não precisam bloquear a revisão estática dos contratos do cliente, mas a recuperação integral MSVBVM60 e equivalência continuam HOLD. Não somar candidatos de snapshots como prova de cobertura certificada. A persistência BolasRodada continua bloqueada pela ausência do corpo SQL de sp_SORTEIO. Próximo gate técnico: grafo de blocos compartilhados e reconciliação dos corpos/tipos entre snapshots; próximo gate de negócio: obter T-SQL original/export de catálogo isolado. Originais preservados.
