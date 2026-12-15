# Base de conhecimento regenerável

Gerar com `python decompiler/16_AUTOMACAO/recovery_engine.py --out decompiler/17_BASE_CONHECIMENTO/generated`. O banco não substitui as fontes versionadas. Consulte `../16_AUTOMACAO/README.md`.

## Marco 03 — grafo histórico inicial
`historical_graph.py` normaliza 26 tabelas DE selecionadas com proveniência por arquivo/linha, SHA-256 de PE e RVA. Revalida bytes e destinos relativos no binário original sem executar código. `me_slot` permanece candidato indireto, sem promoção. Divergências são preservadas e bloqueiam a CI. O grafo distingue registros de evidência e arestas únicas; não prova alcance ou equivalência. O workflow independente `03-knowledge-graph.yml` produz SQLite e JSONL sem aguardar Ghidra. A integração dos resultados do Marco 02 permanece pendente.

## Marco 04/05 — índice COM/DSX
`com_dsx_graph.py` cruza as tabelas históricas, verifica bytes de chamadas e ponteiros MethodLink, compara IID/slot com a TypeLib ADO 2.5 e produz JSON/SQLite. A correspondência física de IID e slot não prova a identidade dinâmica do receptor. As 23 pendências DSX são preservadas; nenhuma chamada nova é promovida automaticamente.

## 2026-12-14 — Marco 02 revalidado / Marco 03 em integração
Run 49331508314 / custody 151811866672 / artifact 16781225928: 42/42 checkpoints, 14/14 componentes, 16/16 jobs. MSVBVM60: 4793 funções candidatas, autoanalysis timeout, 81321 referências lineares, 5058 limites divergentes. A custódia não prova completude semântica. Novo `batch_knowledge.py` fixa 44 ZIPs por ID, tamanho e SHA-256, cruza os manifestos com o relatório de custódia e os originais atuais, verifica bytes das arestas lineares, incorpora registros em SQLite sobre o snapshot integrado 16774104126 (1416 registros históricos). Índices por hash/RVA e proveniência por membro/linha; candidatos Ghidra e divergências permanecem separados de evidências históricas. CI do Marco 03 deve comprovar a ingestão real antes de declarar PASS. Não repetir desmontagem nem promover 23 DSX inconclusivos; próximo passo: integrar a saída aos resolvedores COM/MethodLinks e DSX.


## Auditoria do dbBingo.mdf original
Foi recebido um MDF SQL Server 2008 R2 e analisado somente o catálogo do sistema. O hash SHA-256 é 4a2c637219ac72d9d4e33d1a75d4602d83c129cdc56bf0642203f7117217a0af. Foram confirmadas 177 tabelas/1.279 colunas e correspondência exata de schema com Neon main (MD5 normalizado 0fbb925807214ee58777e5afb6c0614a). O snapshot contém 0 linhas estimadas e 0 páginas de dados de usuário; há referência a um LDF separado não fornecido. Consulte DBBINGO_MDF_SCHEMA_AUDIT.md, dbbingo_mdf_schema_summary.json e dbbingo_mdf_dsx_schema.json. A crosswalk de DSX é estritamente estrutural e não confirma chamadas runtime.


## Auditoria do dbBingo.mdf original
Foi recebido um MDF SQL Server 2008 R2 e analisado somente o catálogo do sistema. O hash SHA-256 é 4a2c637219ac72d9d4e33d1a75d4602d83c129cdc56bf0642203f7117217a0af. Foram confirmadas 177 tabelas/1.279 colunas e correspondência exata de schema com Neon main (MD5 normalizado 0fbb925807214ee58777e5afb6c0614a). O snapshot contém 0 linhas estimadas e 0 páginas de dados de usuário; há referência a um LDF separado não fornecido. Consulte DBBINGO_MDF_SCHEMA_AUDIT.md, dbbingo_mdf_schema_summary.json e dbbingo_mdf_dsx_schema.json. A crosswalk de DSX é estritamente estrutural e não confirma chamadas runtime.


## Readback CI crosswalk MDF × DSX — PASS_SCHEMA_ONLY
Workflow 49441556070 concluído PASS; job schema-crosswalk; artefato 16833189487, 1.680 bytes, SHA-256 2588fd73dbfeaff02489c298e0a6c9e1da92236560785368e69d49fe3e8c06a2. CSVs originais reconciliados: 23 IDs pendentes = 11 com Recordset + 12 command-only; distribuição correta = 17 SQL + 6 stored procedures. Os 17 SQL foram confrontados com o schema original do MDF (9 tabelas/109 colunas): 17/17 compatíveis; 0 tabelas ausentes, 0 colunas qualificadas/DML ausentes e 0 divergências de placeholders. O MDF contém 0 corpos de stored procedures; as 6 chamadas mantêm apenas assinatura DSX. A prova é estrutural: 0 novas chamadas DSX confirmadas, 0 receptores runtime confirmados e 23 pendentes permanecem sem promoção. Próxima fronteira: rastrear callsites/receptores e recuperar corpos SQL fora do MDF.
