# SORTEIO — reconstrução de PKs, FKs, índices e relacionamentos

**Revisão:** 2026-12-15  
**Branch:** `decompiler`  
**Commit consultado:** `bd7603a343c9003e89944f6fe11bb9bebb7608ba`  
**Modo:** auditoria estática e catálogo PostgreSQL em transação READ ONLY.  
**Resultado:** PARTIAL / HOLD — relações de consulta recuperadas; constraints e índices originais ainda não comprovados.

## 1. Proveniência e reconciliação dos arquivos SQL

O arquivo atualmente acessível na Library como `dbBingo.sql` foi materializado somente para calcular seu hash, sem alteração do arquivo:

- SHA-256: `25cff2355957ada01f823e68d5cdfc9662e0d199c0758e11fc4c5515bb678de9`
- Tamanho: 164.810 bytes
- Linhas: 3.148
- `CREATE TABLE`: 177
- Colunas: 1.279
- `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CREATE INDEX`, `IDENTITY`, `DEFAULT`: zero
- `CREATE/ALTER PROCEDURE`, `CREATE VIEW`, `CREATE TRIGGER`, `CREATE FUNCTION`: zero

**Divergência de proveniência:** relatórios anteriores da branch registravam outro artefato `dbBingo.sql`, com SHA-256 `a89bebb8b0589bcdcd12e960137b621b1bb7700d00c2d8089aeb85a727201429` e 165.602 bytes. O arquivo agora acessível tem hash e tamanho diferentes. Não tratar os dois arquivos como byte-idênticos nem substituir um pelo outro. Ambos os relatos apontam 177 tabelas, mas a cadeia de custódia precisa manter as versões separadas.

O arquivo atual contém `CREATE DATABASE dbBingo`, mas aponta para arquivos físicos `D:\projeto_new\projeto_Data_AUDIT.MDF` e `D:\projeto_new\projeto_Log_AUDIT.LDF`. Isso não fornece o catálogo interno de índices, chaves ou módulos do MDF que originou o sistema.

## 2. Validação do destino Neon

Destino consultado:

- Projeto: `sorteio` — `nameless-night-66571837`
- Branch: `main` — `br-still-voice-b64d17jd`
- Database: `dbbingo`
- PostgreSQL: `18.7`

A consulta foi executada em transação explicitamente READ ONLY:

| Elemento | Resultado |
|---|---:|
| Tabelas no schema dbo | 177 |
| Colunas | 1.279 |
| PRIMARY KEY | 0 |
| FOREIGN KEY | 0 |
| UNIQUE | 0 |
| CHECK | 261 |
| Índices em dbo | 0 |

As 261 CHECK preservam os limites dos tipos SQL Server convertidos (por exemplo, `tinyint` e `money`). Não representam chaves relacionais. O destino continua Schema Only, sem constraints inferidas ou linhas de negócio importadas.

## 3. Relacionamentos explicitamente usados pelo executável

As seguintes igualdades aparecem em consultas recuperadas do `Sorteio.exe` ou nos contratos de consulta ADO da branch. Elas provam que o cliente usa esses pares para JOIN; **não provam** que o SQL Server original declarava FOREIGN KEY, nem que a coluna referenciada era UNIQUE.

| Coluna de origem | Coluna de destino | Evidência | Classificação |
|---|---|---|---|
| `GanhadoresRodada.Cd_Jogador` | `JOGADOR.CD_JOGADOR` | LEFT JOIN na consulta de finalização | JOIN confirmado; FK não confirmada |
| `JOGADOR.Cd_Franquia` | `CadFranquia.Cd_Franquia` | LEFT JOIN na consulta de finalização | JOIN confirmado; FK não confirmada |
| `Rodadas_Pausadas.Cd_UsuPausa` | `USUARIOS.CD_USUARIO` | LEFT JOIN do recordset rsPausa | JOIN confirmado; FK não confirmada |
| `Rodada_Jogadas.Cd_Jogada` | `CadJogada.Cd_Jogada` | LEFT JOIN documentado na consulta de jogadas | JOIN confirmado; FK não confirmada |
| `Programacao.TipoRodada` | `DescTipoRodada.Cd_TipoRodada` | LEFT JOIN do recordset rsAcompProgramacao | JOIN confirmado; FK não confirmada |
| `Programacao.Situacao` | `DescSituacaoProgramacao.Cd_SituacaoProgramacao` | LEFT JOIN do recordset rsAcompProgramacao | JOIN confirmado; FK não confirmada |

A consulta de finalização usa `GanhadoresRodada.ID_Rodada` para filtrar a rodada atual. Outros comandos leem/alteram `Rodadas` por `ID_Rodada`; o Form_Load também insere `Rodada_EmailGanhador.ID_Rodada`. Esses usos sugerem relações lógicas com `Rodadas.ID_Rodada`, mas não contêm JOIN entre as tabelas nem provam constraints FK.

## 4. Limites específicos das quatro tabelas prioritárias

### BolasRodada

DDL acessível: `Chave int NOT NULL`, `ID_Rodada int NOT NULL`, `BolaNum tinyint NOT NULL`, `BolaSorteada tinyint NOT NULL`, `Fl_Cancelada int NOT NULL`.

- O listing principal de `Sorteio.exe` não contém os literais `BolasRodada`, `BolaNum` ou `Fl_Cancelada`.
- O cliente chama `sp_SORTEIO` com `ID_Rodada`, `BolaSorteada`, `Fl_Cancelar` como Inputs e quatro Outputs. Não envia `Chave` nem `BolaNum`.
- O corpo T-SQL de `sp_SORTEIO` não foi recuperado; não há DML direto em `BolasRodada` comprovado no executável.
- Consultas de leitura de `BolasRodada` descritas em relatórios correlatos pertencem ao Gerencial, não devem ser atribuídas ao `Sorteio.exe`.

**Conclusão:** PK, FK, mecanismo de geração de `Chave`, origem de `BolaNum` e índices de `BolasRodada` permanecem desconhecidos. Não criar PK em `Chave` nem FK em `ID_Rodada` por convenção.

### Rodadas

`ID_Rodada` é NOT NULL e é usado em consultas e UPDATEs do cliente. Isso faz dele um candidato natural a identificador, mas não demonstra unicidade nem PK. `ID_Programacao` é nullable; a relação com `Programacao.ID_Programacao` permanece candidata, sem JOIN/constraint comprovados no material recuperado.

### JOGADOR

`CD_JOGADOR` é NOT NULL e participa do JOIN com `GanhadoresRodada`; `Cd_Franquia` participa do JOIN com `CadFranquia`. O uso como chave de junção não prova unicidade, PK ou FK no banco original.

### TransFinan

O DDL lista `Cd_Transacao`, `Cd_Gerador`, `Cd_Jogador`, `Cd_Pagador`, `Cd_UsuLiberacao`, `Cd_UsuGeracao`, `Cd_UsuConf` e `Cd_Franquia`, mas não declara constraints. Nenhuma consulta ou comando para `TransFinan` foi recuperado no escopo do executável `Sorteio.exe`. Relações com `JOGADOR`, `USUARIOS` ou `CadFranquia` não serão declaradas sem examinar o Gerencial/financeiro correspondente ou o catálogo SQL Server original.

## 5. PKs e índices: candidatos não equivalem a definições recuperadas

Campos usados como identificadores/joins e que merecem confirmação no catálogo original:

- `Rodadas.ID_Rodada`
- `JOGADOR.CD_JOGADOR`
- `CadFranquia.Cd_Franquia`
- `CadJogada.Cd_Jogada`
- `USUARIOS.CD_USUARIO`
- `DescTipoRodada.Cd_TipoRodada`
- `DescSituacaoProgramacao.Cd_SituacaoProgramacao`

Nenhum deles será promovido a PK/UNIQUE sem comprovar unicidade e a definição original. `BolasRodada.Chave` e `TransFinan.Cd_Transacao` não têm prova suficiente no executável SORTEIO para receber uma chave.

Consultas recuperadas indicam padrões que podem orientar uma futura avaliação de índices, sem provar que esses índices existiam:

- `Rodadas`: filtros/UPDATE por `ID_Rodada`.
- `GanhadoresRodada`: filtro por `ID_Rodada` e JOIN por `Cd_Jogador`.
- `Rodadas_Pausadas`: filtro por `ID_Rodada` e JOIN por `Cd_UsuPausa`.
- `Rodada_Jogadas`: filtro por `ID_Rodada`, `Fl_Jogou` e ordenação por `Ordem`.
- `Programacao`: filtro/ordenação por `Data`, com joins pelos campos `TipoRodada` e `Situacao`.

Não criar esses índices antes de obter dados/cardinalidade e validar planos. Para `BolasRodada`, o padrão de leitura conhecido vem do Gerencial correlato; para `TransFinan`, não há workload SORTEIO recuperado. Ambos ficam fora da lista de índices comprovados.

## 6. Bloqueios e próximo gate

A reconstrução fiel de PK/FK/UNIQUE/índices exige um destes artefatos da mesma versão do sistema:

1. backup SQL Server `.BAK` restaurável;
2. MDF e LDF correspondentes, com consistência verificada;
3. export de catálogo produzido em cópia isolada do banco;
4. scripts históricos de implantação contendo constraints e índices.

Relatórios anteriores descrevem um MDF `dbBingo.mdf` de 8 MiB, versão SQL Server 2016, sem o LDF correspondente acessível naquela rodada. O arquivo `dbBingo.sql` atual não substitui esse catálogo. Não anexar, reparar ou reconstruir log nos originais. O script complementar `INSPECIONAR_CATALOGO_SQLSERVER_READONLY.sql` foi preparado para executar somente SELECTs em uma cópia consultável.

**Status:** relações de JOIN do cliente recuperadas; constraints e índices do SQL Server original não comprovados; `BolasRodada` e `TransFinan` permanecem HOLD. Nenhuma PK/FK/UNIQUE/índice foi criada no Neon e nenhum arquivo original foi alterado.

## 7. Addendum após recepção do catálogo e análise do Gerencial — 2026-12-15

O gate anterior de obtenção do catálogo foi concluído: os relatórios `catalago_dbBingo_AUDIT.rpt` e `CHECKDB_dbBingo_AUDIT.rpt` foram recebidos. O catálogo SQL Server 2008 R2 SP3 contém 177 tabelas e 1.279 colunas, mas não registra PK, FK, UNIQUE ou índices convencionais. O relatório de reconciliação com Neon confirmou os mesmos 177 nomes de tabelas e a mesma assinatura de 1.279 colunas.

A análise complementar do código VB6 descompilado `Gerencial/Gerencial.bas` no repositório `alexoaraujo/loto`, branch `loto`, blob `f99358d5a888170a9496b21c73d8aff05ab415a6`, localizou joins explícitos:
- `GanhadoresRodada.ID_Rodada = Rodadas.ID_Rodada`;
- `Jogador.Cd_Jogador = GanhadoresRodada.Cd_Jogador`;
- `TransFinan.Cd_Jogador = Jogador.Cd_Jogador`;
- `TransFinan.Cd_Pagador = CadConta.Cd_Conta`;
- `TransFinan.Cd_Franquia = CadFranquia.Cd_Franquia`;
- `TransFinan.Cd_UsuLiberacao = Usuarios.Cd_Usuario`.

O código de bolas usa `BolasRodada.ID_Rodada` como filtro e `BolaNum` como ordenação; não foi tratado como FK formal nem como chave composta.

**Novo estado:** relações de aplicação comprovadas por SQL recuperado; constraints formais ainda ausentes no catálogo; unicidade e órfãos pendentes de profiling dos dados. O script `VALIDAR_RELACIONAMENTOS_DADOS_READONLY_SQLSERVER2008R2.sql` foi publicado para executar somente SELECTs na cópia `dbBingo_AUDIT`.

Relatórios:
- [Reconciliação SQL Server × Neon](RECONCILIACAO_CATALOGO_SQLSERVER_NEON_DBBINGO_20261215.md)
- [Matriz de relacionamentos lógicos e referências do código](MATRIZ_RELACIONAMENTOS_LOGICOS_GERENCIAL_SORTEIO_20261215.md)

Script:
- [Profiling READ-ONLY de candidatos a chaves e relacionamentos](VALIDAR_RELACIONAMENTOS_DADOS_READONLY_SQLSERVER2008R2.sql)

Nenhuma chave ou índice foi criada no Neon.
