# Base de conhecimento regenerável

Gerar com `python decompiler/16_AUTOMACAO/recovery_engine.py --out decompiler/17_BASE_CONHECIMENTO/generated`. O banco não substitui as fontes versionadas. Consulte `../16_AUTOMACAO/README.md`.

## Marco 03 — grafo histórico inicial
`historical_graph.py` normaliza 26 tabelas DE selecionadas com proveniência por arquivo/linha, SHA-256 de PE e RVA. Revalida bytes e destinos relativos no binário original sem executar código. `me_slot` permanece candidato indireto, sem promoção. Divergências são preservadas e bloqueiam a CI. O grafo distingue registros de evidência e arestas únicas; não prova alcance ou equivalência. O workflow independente `03-knowledge-graph.yml` produz SQLite e JSONL sem aguardar Ghidra. A integração dos resultados do Marco 02 permanece pendente.
