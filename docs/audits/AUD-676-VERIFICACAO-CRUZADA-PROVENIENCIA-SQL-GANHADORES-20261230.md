# AUD-676 — Verificação cruzada da proveniência do SQL de ganhadores

Data: 2026-12-30  
Branch de trabalho: `docs/aud-242-form-descriptor-20261228`  
HEAD-base: `b665d9df35e15c5bbdee5ed4da29d7b57eb30f34`

## Objetivo

Verificar se o export primário citado por AUD-387 pode ser recuperado da outra branch examinada em AUD-668, ou se os arquivos SQL ali existentes fornecem evidência equivalente para `sp_SORTEIO_Ganhadores` e `GanhadoresRodada`.

## Resultado da inspeção de árvores

- Branch auditada: `docs/aud-242-form-descriptor-20261228`, HEAD-base `b665d9df35e15c5bbdee5ed4da29d7b57eb30f34`; a árvore recursiva contém 562 arquivos e nenhum arquivo `.sql`/ `.SQL`. O caminho `original/SQL/schema/schema_Procedures_dbBingo.sql` não está presente.
- Branch do relatório mestre: `docs/relatorio-mestre-reconstrucao-20261224`, HEAD `b40745b49b5207338c17dcd53537e101963c31da`; os únicos arquivos SQL identificados na árvore são:
  - `src/draw_engine/001_schema.sql`, blob `0f72c7440f545d7e4d61380c7af0f8741438b572`;
  - `src/draw_engine/002_ticket_projection_schema.sql`, blob `f802664a146d8db1cae52decb1f5bcd0524aec76`;
  - `src/draw_engine/003_award_ledger_schema.sql`, blob `52322176f250bc3a718b1a1ffdfce4747d9904ec`.
- Esses três arquivos pertencem ao protótipo isolado `src/draw_engine` e definem estruturas do modelo RebuildDraw; não são o export original do dbBingo nem substituem a definição de `sp_SORTEIO_Ganhadores`.
- A busca de código por `sp_SORTEIO_Ganhadores`, `GanhadoresRodada` e `Cd_Jogada Vl_Premio` não retornou fontes SQL primárias indexadas. A busca não é prova de inexistência fora do índice, mas não localizou evidência adicional.

## Conclusão

A segunda branch não recupera o export SQL primário ausente. Os schemas SQL do protótipo histórico não devem ser confundidos com o schema legado de produção. O conteúdo de AUD-387 sobre lifecycle continua sendo uma transcrição documental sem readback primário independente nesta revisão; não foi revalidado. Não há definição primária disponível de `sp_SORTEIO_Ganhadores`, nem schema primário verificável para `GanhadoresRodada`.

## Consequências para implementação

1. Manter bloqueada a implementação de `sp_SORTEIO_Ganhadores`, projeção de ganhadores e persistência de prêmios baseada apenas nas transcrições.
2. Não copiar `001_schema.sql`, `002_ticket_projection_schema.sql` ou `003_award_ledger_schema.sql` para os projetos C#/Python como se fossem schema legado.
3. Solicitar/recuperar o export original com origem, data, versão e hash, incluindo definições de procedures e tabelas relacionadas.
4. Após obtenção, comparar definições e dependências com as strings VB6 e os contratos documentados, em revisão estática.

## Segurança e integridade

Somente leitura de árvores Git e pesquisa de código. Nenhum merge, cherry-pick, cópia de schema, conexão SQL, execução de procedure, binário legado, DLL, OCX, ActiveX ou alteração de Registry. Nenhuma escrita em `main` ou `decompiler`.
