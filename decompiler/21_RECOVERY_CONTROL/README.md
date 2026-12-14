# Controle de recuperação

O catálogo fixa arquivos ZIP históricos por ID, tamanho e SHA-256 publicados pelo GitHub. O workflow baixa e verifica arquivos sem extrair ou executar binários. A auditoria não promove a semântica nem relabela commits antigos. O gate de custódia dos arquivos existentes é distinto do gate de completude das fases; faltas permanecem explícitas. Relatórios de MSVBVM60 preservam snapshots separados. `roadmap.json` é um snapshot observado, não status em tempo real. Atualizar por evidência e não por porcentagem estimada. O workflow é somente leitura.



## 2026-12-14 — controle de marcos e custódia de artifacts
Base e87db71. Inventário, grafo histórico e COM/DSX aprovados (runs 49310943001/49310943010/49310943083). 35 binários, 413 arquivos de evidências, 19.534 linhas CSV, 550 arestas relativas únicas verificadas, 122 ponteiros MethodLinks correspondentes; 23 DSX inconclusivos. Batch 49310943113: 13/14 jobs aprovados, MSVBVM60 cancelado no Ghidra; custódia final HOLD. Runs MSVBVM60 segmentado/retomada/delta mantêm HOLD por recuperação incompleta; não mesclar snapshots. Corrigido comparador MDAC para aceitar exclusivamente caminho histórico equivalente, preservando manifesto e hashes. Catálogo de artifacts fixados por ID/hash e workflow de auditoria histórica criados. Próximo: confirmar auditoria, identificar fases faltantes, recuperar MSVBVM60 seletivamente; provisionar VB6 e manter metas de equivalência em aberto.
