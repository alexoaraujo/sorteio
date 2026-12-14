# PEOS — descoberta dbBingo e catálogo Neon (READ-ONLY)

Data: 2026-12-14. Escopo: localização de dbBingo e confronto com os contratos SQL do Sorteio. Base Git 683fdec08e07f8270d60640f1a31a61ff7778b56. A conexão Neon voltou a autenticar. Foram enumeradas duas organizações, 11 projetos e 39 branches existentes, consultando os nomes dos bancos de todas as branches. Nenhum nome dbBingo (independente de maiúsculas/minúsculas) encontrado. Catálogo SQL consultado apenas nos cinco ambientes LotoGames, sem ler registros das tabelas de aplicação. Demais projetos: apenas metadados de infraestrutura. Nenhuma alteração no Neon, criação de branch, mudança de plano ou execução de rotinas de negócio.

## Ambientes relevantes

| Projeto | ID | Branch | ID | Banco | Tabelas | Views | Rotinas de usuário |
|---|---|---|---|---|---:|---:|---:|
| Lotogames | flat-flower-48802524 | production | br-lively-mud-b6lv5aek | neondb | 0 | 0 | 0 |
| lotogames-next | late-sound-66925376 | main | br-bold-recipe-b62kw5rq | loto_audit | 0 | 0 | 0 |
| lotogames-next | late-sound-66925376 | etapa-11 | br-shiny-credit-b67vws0h | loto_audit | 31 | 1 | 1 |
| lotogames-next | late-sound-66925376 | etapa-16-homologacao | br-lucky-leaf-b6f2arye | loto_audit | 31 | 1 | 1 |
| lotogames-next | late-sound-66925376 | etapa-17-security-hardening | br-shy-king-b6gxbm6r | loto_audit | 31 | 1 | 1 |

Nenhuma correspondência de schema ou relação denominada dbbingo, BolasRodada, GanhadoresRodada ou Sorteio nos ambientes consultados (nomes das relações pesquisados também com underscore). Única rotina de usuário nas três branches populadas: catalog.lab_review_transition, PL/pgSQL, não SECURITY DEFINER na etapa 17. Busca em prosrc não encontrou referências aos objetos históricos investigados. Não prova ausência em arquivos externos, outros servidores ou outros nomes semânticos.

## Catálogo da etapa 17

PostgreSQL 18.7; transações de catálogo explicitamente READ ONLY, current_setting('transaction_read_only') = on. 8 schemas funcionais (accounting, affiliates, audit, catalog, games, identity, migration, payments) e public vazio. 31 tabelas, 1 view, 159 colunas incluindo a view, 56 índices, 31 PK, 31 FK, 22 UNIQUE, 40 CHECK, 135 constraints NOT NULL, 0 triggers de usuário, 0 rules em pg_rules (não inclui a regra interna da view), 1 função e 0 procedures. 31 tabelas com RLS habilitado, 0 com FORCE RLS, 27 políticas explícitas, 11 tabelas sem política explícita. Ausência de política não equivale a acesso aberto. O owner possui BYPASSRLS; leitor e runtime não possuem BYPASSRLS nem superuser. Grants visíveis para games/migration: reader SELECT nas 13 tabelas, runtime SELECT em 6. Não foram executados testes de autorização ou DML.

## Reconciliação semântica preliminar

| Fonte histórica (DDL/ADO) | Objeto moderno candidato | Limite |
|---|---|---|
| BolasRodada.Chave int | games.recorded_result.id uuid | Não é equivalência de identidade |
| BolasRodada.ID_Rodada int | games.round.id uuid; recorded_result.play_id uuid | FK de recorded_result aponta para games.play, não diretamente para round; vínculo semântico requer prova |
| BolasRodada.BolaNum tinyint | games.recorded_result.sequence_no integer | Correspondência nominal, regra histórica não comprovada |
| BolasRodada.BolaSorteada tinyint | games.recorded_result.ball smallint | Correspondência nominal, domínio e contrato históricos não certificados |
| BolasRodada.Fl_Cancelada int | Sem coluna correspondente em games.recorded_result | Lacuna de modelo; não presumir comportamento |
| GanhadoresRodada | games.recorded_prize | Registro de prêmio associado a recorded_card; não demonstra regras do legado |
| sp_SORTEIO, sp_FinalizaRodada, sp_BolaSorteada | Nenhuma rotina homônima encontrada | Corpo histórico não recuperado |

O catálogo moderno é evidência de uma implementação distinta, não da origem SQL Server. Contratos ADO históricos (3 inputs e 4 outputs de sp_SORTEIO) permanecem descritos em decompiler/11_SQL/ETAPA_07_SP_SORTEIO_PERSISTENCIA.md. A tabela moderna possui PK, FK, duas UNIQUE e duas CHECK; não comprova o comportamento transacional, cancelamento ou saídas da procedure histórica. Nenhuma rotina nova foi implementada nem chamada. Nenhum conteúdo de migration.legacy_row, dados pessoais ou financeiros foi lido.

## Gates

Conexão: PASS. Descoberta de dbBingo: NOT FOUND no escopo acessível. Inventário de metadados dos cinco ambientes relevantes: PASS (parcial em relação à auditoria integral de dbBingo, pois o alvo não foi localizado). Contratos cliente ADO: evidência estática existente. Corpo SQL original, persistência, equivalência: HOLD. Próxima ação: obter identificação exata de outro ambiente que contenha o banco ou exportar catálogo/definições do SQL Server de cópia isolada, sem dados. O script de leitura de catálogo já está em decompiler/11_SQL/INSPECIONAR_DB_BINGO_READONLY.sql. Não criar um dbBingo vazio para mascarar a ausência de evidência.
