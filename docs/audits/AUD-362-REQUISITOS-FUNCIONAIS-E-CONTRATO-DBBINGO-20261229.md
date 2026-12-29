# AUD-362 — Requisitos de funcionalidade e contrato do banco dbBINGO

**Data:** 2026-12-29  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Escopo:** preparar a evolução dos projetos C# e Python para aplicações funcionais, preservando o modelo de dados original.

## 1. Diretriz de reconstrução

Os projetos `reconstruction/sorteio_csharp` e `reconstruction/sorteio_python` deixam de ser tratados como produto final. O classificador de `004D0750` permanece como módulo de evidência isolado. A aplicação deverá ser reconstruída por fluxos funcionais completos, com camada de domínio, serviços, persistência, interface e testes de integração.

O objetivo de equivalência é o comportamento observável do Sorteio.exe VB6, não a reprodução literal de limitações históricas. Otimizações são permitidas desde que mantenham regras, dados, validações e resultados compatíveis.

## 2. Evidência do banco já disponível

O roadmap do repositório registra:
- artefato SQL Server MDF dbBINGO: 2.359.296 bytes;
- SQL Server version 661, 288 páginas;
- 177 tabelas e 1.279 colunas;
- 527 colunas NOT NULL e 752 nullable;
- MDF sem páginas de dados de usuário identificadas nessa extração;
- arquivo de log referenciado, mas não fornecido;
- dump PostgreSQL de esquema: 177 tabelas, 1.279 colunas, 261 CHECK constraints, zero rotinas e zero linhas de dados;
- correspondência estrutural declarada entre schema MDF e Neon;
- cruzamento estático dos 17 comandos SQL identificados no DSX: 17/17 correspondidos a tabelas/colunas, sem nomes ausentes ou placeholders divergentes;
- seis assinaturas de stored procedures sem corpos disponíveis no MDF.

A evidência DAO confirma instância licenciada de DAO.DBEngine.35/36 e reconhecimento de prefixos Access/ODBC. A conexão ODBC específica com SQL Server/dbBINGO pelo caminho DAO ainda não foi provada. Portanto, não assumir Jet/DAO como substituto do SQL Server nem presumir que todo acesso passa pelo mesmo provider.

Referências internas:
- `decompiler/21_RECOVERY_CONTROL/roadmap.json` (métricas e estado do schema);
- `decompiler/33_ALTERACONFIG/REV32_BG_READBACK_2026-12-18.md` (DAO DBEngine e limites);
- `decompiler/33_ALTERACONFIG/REV32_BF_READBACK_2026-12-18.md` (normalização de connection string e prefixos);
- `Sorteio/decompile/ANALISE_GeraSenhaMetaNEW_REV33.md` (consulta comprovada a `_TabCod`, chave `Cd_Meta`, campo `ULTIMO`).

## 3. O que ainda falta para afirmar compatibilidade integral

O inventário agregado de 177/1.279 não basta para gerar consultas corretas. Antes de implementar repositórios de domínio, precisamos de:
1. DDL completo por tabela: nome, coluna, tipo, tamanho, precisão, escala, nulabilidade, default e collation.
2. PKs, FKs, índices únicos e não únicos, CHECK constraints e triggers.
3. Corpos/definições das seis stored procedures (ou prova de que o aplicativo não as invoca).
4. As 17 consultas DSX completas, parâmetros, tipos e ordem dos parâmetros, além dos callsites/receptores.
5. Todas as consultas SQL inline encontradas nos módulos VB6, com parâmetros e semântica de transação.
6. Mapa dos fluxos críticos: sorteio, concursos, cartelas, apuração, usuários/permissões, configurações e relatórios — cada domínio só deve ser implementado quando houver evidência concreta no VB6/DSX/schema.
7. Identificação inequívoca do provider usado em cada fluxo: SQL Server/ODBC, DAO/Jet ou ADO, sem inferir apenas pela presença de strings.

O schema-only crosswalk é evidência de compatibilidade de nomes/tipos para os 17 comandos examinados, não prova de equivalência funcional nem de integridade transacional.

## 4. Arquitetura alvo compartilhada

Cada aplicação terá a mesma separação lógica, implementada idiomaticamente:

- **Domain:** entidades e regras extraídas do VB6, sem dependência de provider.
- **Application:** casos de uso, validações, coordenação e transações.
- **Infrastructure:** adaptador SQL Server usando schema original; adaptadores adicionais somente quando comprovados.
- **Presentation:** interface própria da linguagem, sem copiar o layout VB6 antes de recuperar o catálogo de formulários/controles.
- **Compatibility:** funções auxiliares para comportamento VB6 que precise ser preservado, isoladas e testadas.
- **Tests:** testes unitários, golden tests contra evidência estática e integração contra banco de teste com schema fiel e dados sintéticos.

C# deverá usar provider SQL Server suportado (Microsoft.Data.SqlClient) com parâmetros tipados e async; Python deverá usar driver SQL Server suportado (pyodbc) com parâmetros vinculados. Nenhuma string SQL com concatenação de entrada do usuário. Transações explícitas nos casos de uso multi-etapa. Sem migrações destrutivas e sem alterações no schema original.

## 5. Regras de segurança e fidelidade

- Não conectar ao banco de produção/Neon nesta etapa.
- Não consultar ou alterar dados reais.
- Não inventar tabelas, campos, stored procedures ou regras de negócio.
- Não usar SQLite como substituto silencioso do SQL Server.
- Não executar Sorteio.exe, registrar/carregar ActiveX ou fazer build/deploy sem etapa/autorização própria.
- Testes futuros usarão banco isolado, schema validado e dados sintéticos.
- Otimizações devem preservar resultados, ordem de operações relevante, regras de arredondamento, datas, nulabilidade e semântica de transações.
- Nenhuma promoção/merge para `main`.

## 6. Estado dos projetos após AUD-361

Os projetos atuais continuam protótipos técnicos de classificação de um ramo, não aplicações funcionais. Esta auditoria não os rotula como completos. O primeiro passo da implementação funcional é gerar um manifesto versionado do schema e um inventário de consultas/callsites, antes de criar qualquer repositório de domínio.

## 7. Próxima sequência prioritária — AUD-363

1. Recuperar o artefato de schema completo que sustenta as métricas 177/1.279 e publicá-lo em formato legível/versionado, sem dados de usuário.
2. Recuperar o crosswalk das 17 consultas DSX e as seis assinaturas de stored procedures.
3. Enumerar SQL inline e objetos DataEnvironment/ADO/DAO por formulário.
4. Construir manifesto canônico de schema com hash e validação automática em C# e Python.
5. Só então implementar os primeiros casos de uso completos com SQL parametrizado e testes em banco isolado.
6. Registrar explicitamente cada lacuna de semântica VB6; não substituir lacunas por suposições.

**Conclusão:** o uso da estrutura dbBINGO é requisito obrigatório. Com os artefatos atuais, há prova do tamanho e de parte da compatibilidade do schema, mas ainda não há material suficiente para alegar que uma aplicação C# ou Python funcional e integral já possa operar fielmente sobre todas as tabelas e fluxos.
