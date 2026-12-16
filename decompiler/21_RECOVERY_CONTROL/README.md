# Controle de recuperação

O catálogo fixa arquivos ZIP históricos por ID, tamanho e SHA-256 publicados pelo GitHub. O workflow baixa e verifica arquivos sem extrair ou executar binários. A auditoria não promove a semântica nem relabela commits antigos. O gate de custódia dos arquivos existentes é distinto do gate de completude das fases; faltas permanecem explícitas. Relatórios de MSVBVM60 preservam snapshots separados. `roadmap.json` é um snapshot observado, não status em tempo real. Atualizar por evidência e não por porcentagem estimada. O workflow é somente leitura.



## 2026-12-14 — controle de marcos e custódia de artifacts
Base e87db71. Inventário, grafo histórico e COM/DSX aprovados (runs 49310943001/49310943010/49310943083). 35 binários, 413 arquivos de evidências, 19.534 linhas CSV, 550 arestas relativas únicas verificadas, 122 ponteiros MethodLinks correspondentes; 23 DSX inconclusivos. Batch 49310943113: 13/14 jobs aprovados, MSVBVM60 cancelado no Ghidra; custódia final HOLD. Runs MSVBVM60 segmentado/retomada/delta mantêm HOLD por recuperação incompleta; não mesclar snapshots. Corrigido comparador MDAC para aceitar exclusivamente caminho histórico equivalente, preservando manifesto e hashes. Catálogo de artifacts fixados por ID/hash e workflow de auditoria histórica criados. Próximo: confirmar auditoria, identificar fases faltantes, recuperar MSVBVM60 seletivamente; provisionar VB6 e manter metas de equivalência em aberto.

## 2026-12-15 — auditoria contratual C3 e diagnóstico twinBASIC
Lote C3: seis módulos-fonte revisados; 13 VAs analisados, incluindo 004A5D70 (`sp_EfetivaCompraCartelas`). Foram registrados os limites dos adaptadores, ausência do Variant de retorno/handler nativo em `sp_CompraCartelas`, diferença de subtipo das flags entre criação e reuso e os contratos ainda não provados. `checks_planned=0`, `checks_executed=0`, `compiled=false`, `certified_files=0`.

Workflow 52 / twinBASIC BETA 1062: o pacote e o harness oficial fixado foram baixados e verificados, mas `tbbroker install` falhou porque o IDE não expôs a porta DevTools do WebView2; compilação e 12 checks não começaram. O artefato 16944106856 foi extraído independentemente. Workflow 52 foi instrumentado para capturar a presença/versão do WebView2 e o estado do processo IDE; nova execução 49696205609 está em andamento. Não se presume ausência de WebView2, problema de licença ou defeito do compilador sem evidência.

Permanecem: 23 DSX pendentes; 1.470 avaliações VB6 originais sem execução; zero arquivos certificados; objetivos 6 e 7 abertos. A preparação estática e o twinBASIC x86 não substituem a validação nativa VB6 nem a equivalência funcional.

## 2026-12-16 — correção do diagnóstico twinBASIC
O artefato 16951868633 confirmou WebView2 Runtime 131.0.2903.86 instalado, executável presente e nenhum processo twinBASIC ativo na coleta pós-falha. Correção: o código oficial fixado de `tbbroker.mjs` já passa `TB_BROKER=off` internamente a `tbbuild`; o override externo adicionado temporariamente no workflow era redundante e foi removido (commit `3f576e22966cff8bcdf136b0abec2c16db91913c`). Assim, a causa de `the IDE never exposed a debug port` permanece indeterminada. Run 49698575760 segue sob observação, sem crédito ao override. Próxima instrumentação deve capturar stdout/stderr separados do `tbbuild` e eventos de falha do Windows durante a janela de inicialização. Nenhuma compilação/check validado.
