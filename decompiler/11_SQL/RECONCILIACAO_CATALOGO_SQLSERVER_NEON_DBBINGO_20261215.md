# SORTEIO — Reconciliação do catálogo SQL Server 2008 R2 × Neon PostgreSQL 18

**Data dos relatórios:** 2026-12-14  
**Registro de auditoria:** 2026-12-15  
**Branch Git:** `decompiler`  
**Escopo:** catálogo e metadados; nenhuma linha de negócio foi consultada nesta reconciliação.  
**Neon:** transação explicitamente `READ ONLY`; nenhuma alteração foi executada.

## 1. Evidências recebidas

Arquivos analisados nesta etapa:

- `CHECKDB_dbBingo_AUDIT.rpt`
- `catalago_dbBingo_AUDIT.rpt` (nome do arquivo recebido, preservado)

O catálogo foi extraído de:
- Servidor: `DESKTOP-C84FVAL`
- SQL Server: `Microsoft SQL Server 2008 R2 (SP3) - 10.50.6220.0`
- Edição: Express with Advanced Services (64-bit)
- Banco: `dbBingo_AUDIT`
- Estado: `ONLINE`
- Compatibility level: `100`
- Collation: `Latin1_General_CI_AS`
- Recovery model: `SIMPLE`
- `AUTO_CLOSE = ON`
- `is_read_only = 0`

Arquivos registrados em `sys.database_files`:
- MDF: `D:\Program Files\Microsoft SQL Server\MSSQL10_50.MSSQLSERVER\MSSQL\DATA\dbBingo_AUDIT.mdf` — 672 páginas de 8 KiB.
- LDF: `D:\Program Files\Microsoft SQL Server\MSSQL10_50.MSSQLSERVER\MSSQL\DATA\dbBingo_AUDIT_log.LDF` — 296 páginas de 8 KiB.

## 2. Catálogo SQL Server — contagens observadas

| Categoria | Quantidade |
|---|---:|
| Tabelas de usuário | 177 |
| Colunas | 1.279 |
| Colunas NOT NULL | 527 |
| Colunas NULL | 752 |
| Colunas IDENTITY | 0 |
| Colunas calculadas | 0 |
| PK constraints | 0 |
| FK constraints | 0 |
| UNIQUE constraints | 0 |
| Índices convencionais | 0 |
| CHECK constraints | 0 |
| DEFAULT constraints | 0 |
| Defaults legados vinculados | 0 |
| Rules | 0 |
| Triggers | 0 |
| Procedures / functions / views | 0 |
| Dependências estáticas | 0 |
| Synonyms | 0 |
| User-defined types | 0 |
| Extended properties | 0 |
| CLR modules | 0 |

A consulta de índices retornou 177 linhas, todas com `index_id = 0` e `type_desc = HEAP`. São as 177 tabelas sem índice; não são 177 índices criados.

Distribuição dos tipos SQL Server nas 1.279 colunas:

| Tipo | Colunas |
|---|---:|
| int | 385 |
| varchar | 291 |
| tinyint | 132 |
| money | 129 |
| smallint | 84 |
| char | 82 |
| datetime | 78 |
| smalldatetime | 35 |
| text | 18 |
| float | 15 |
| nvarchar | 12 |
| bigint | 12 |
| ntext | 4 |
| numeric | 1 |
| image | 1 |

## 3. Quatro tabelas prioritárias no catálogo SQL Server

| Tabela | Colunas | NOT NULL | NULL | IDENTITY | PK/FK/índice |
|---|---:|---:|---:|---:|---|
| `BolasRodada` | 5 | 5 | 0 | 0 | Nenhum registrado |
| `Rodadas` | 38 | 22 | 16 | 0 | Nenhum registrado |
| `JOGADOR` | 46 | 21 | 25 | 0 | Nenhum registrado |
| `TransFinan` | 20 | 9 | 11 | 0 | Nenhum registrado |

Nomes de colunas confirmados:
- `BolasRodada`: `Chave`, `ID_Rodada`, `BolaNum`, `BolaSorteada`, `Fl_Cancelada`.
- `Rodadas`: 38 colunas, começando por `ID_Rodada`, `Dt_IniRodada`, `Hr_IniRodada`, `Dt_FimRodada`, `Hr_FimRodada`, `Cd_Rodada` e seguindo com quantidades, valores e estados.
- `JOGADOR`: 46 colunas, começando por `Cd_Franquia`, `Cd_Associado`, `CD_JOGADOR`, `NOME`, `SEXO`, `APELIDO`, `SENHA`.
- `TransFinan`: 20 colunas, começando por `Cd_Transacao`, `Cd_Gerador`, `Cd_Jogador`, `Dt_Transacao`, `Valor`.

O catálogo SQL Server não registra chaves formais para essas tabelas. A presença de nomes como `ID_Rodada` ou `CD_JOGADOR` não permite declarar PK/FK por inferência.

## 4. Reconciliação com Neon PostgreSQL 18

A inspeção foi executada no projeto Neon `nameless-night-66571837`, branch `main` (`br-still-voice-b64d17jd`), database `dbbingo`, servidor PostgreSQL `18.7`.

### 4.1 Tabelas

Comparação exata, sensível a maiúsculas/minúsculas, dos nomes das tabelas no schema `dbo`:

- SQL Server: 177 tabelas.
- Neon: 177 tabelas.
- Ausentes no Neon: 0.
- Extras no Neon: 0.
- Correspondência exata de nomes: PASS.

### 4.2 Colunas e tipos

- SQL Server: 1.279 colunas.
- Neon: 1.279 colunas.
- Foi calculada uma assinatura MD5 canônica ordenada por tabela e posição de coluna, considerando nome da tabela, ordinal, nome da coluna, tipo PostgreSQL esperado pela conversão e nulabilidade.
- Assinatura esperada derivada do catálogo SQL Server: `ccdddc2dd0b975bc302b8b76c25e7aa8`.
- Assinatura calculada diretamente no Neon: `ccdddc2dd0b975bc302b8b76c25e7aa8`.
- Resultado: correspondência integral das 1.279 colunas, ordem, nomes, tipos mapeados e nulabilidade: PASS.

Mapeamentos de tipo comprovados pela assinatura:
- SQL Server `tinyint` → PostgreSQL `smallint`, com CHECK de faixa 0–255.
- SQL Server `money` → PostgreSQL `numeric(19,4)`, com CHECK dos limites do tipo money.
- `int` → `integer`.
- `datetime` e `smalldatetime` → `timestamp without time zone`.
- `float` → `double precision`.
- `text` / `ntext` → `text`.
- `image` → `bytea`.
- `varchar`, `nvarchar`, `char`, `bigint`, `smallint` e `numeric` preservam os comprimentos/precisão correspondentes conforme o mapeamento.

### 4.3 Constraints e índices no Neon

| Categoria no PostgreSQL | Quantidade |
|---|---:|
| CHECK | 261 |
| NOT NULL | 527 |
| PRIMARY KEY | 0 |
| FOREIGN KEY | 0 |
| UNIQUE | 0 |
| Índices (`pg_index`) | 0 |
| Colunas identity | 0 |
| Sequences no schema dbo | 0 |

Os 261 CHECKs foram reconciliados exatamente com a emulação dos tipos de origem:
- 132 verificações de faixa `0 <= valor <= 255`, correspondentes às 132 colunas SQL Server `tinyint`.
- 129 verificações dos limites de `money`, correspondentes às 129 colunas SQL Server `money`.
- Total: 261.

As 527 restrições PostgreSQL NOT NULL correspondem às 527 colunas SQL Server com `is_nullable = 0`.

Para as quatro tabelas prioritárias no Neon:

| Tabela | CHECK | NOT NULL | PK | FK | UNIQUE |
|---|---:|---:|---:|---:|---:|
| `BolasRodada` | 2 | 5 | 0 | 0 | 0 |
| `Rodadas` | 13 | 22 | 0 | 0 | 0 |
| `JOGADOR` | 8 | 21 | 0 | 0 | 0 |
| `TransFinan` | 3 | 9 | 0 | 0 | 0 |

**Conclusão da reconciliação:** o Neon preserva exatamente o inventário de tabelas e colunas do catálogo SQL Server fornecido, e os CHECKs encontrados correspondem à preservação das faixas dos tipos `tinyint` e `money`. Nem o catálogo SQL Server nem o Neon fornecem PK, FK, UNIQUE ou índices para declarar relações formais. Nenhuma alteração foi feita no Neon.

## 5. Resultado do arquivo CHECKDB

O arquivo `CHECKDB_dbBingo_AUDIT.rpt` contém somente:

`Comando(s) concluído(s) com êxito.`

Isso registra que o comando terminou sem erro reportado no arquivo recebido. Como o script executado utilizou `WITH NO_INFOMSGS`, o relatório não contém as linhas-resumo com os totais de erros de alocação e consistência. Para a certificação documental, repetir `DBCC CHECKDB` sem `NO_INFOMSGS`, preservando a saída completa de Messages.

## 6. Ressalva de proveniência — datas dos objetos

O catálogo informa:
- `sys.databases.create_date` de `dbBingo_AUDIT`: `2026-12-14 23:45:27.843`.
- As 177 tabelas apresentam `create_date` e `modify_date` entre `2026-12-14 22:00:00.257` e `2026-12-14 22:00:01.490`.

Essas datas são metadados efetivamente observados no banco anexado. São compatíveis com criação/recriação em lote dos objetos em 14/12/2026. Isso não prova, isoladamente, que os arquivos não vieram do banco legado, mas é uma ressalva de proveniência: antes de chamar este catálogo de estrutura histórica original, comparar essas datas com outras evidências históricas (backups, MDF anterior, DDL, histórico Git e código da aplicação).

## 7. Decisão técnica e próximos gates

1. **Neon permanece intocado.** Não criar PK, FK, UNIQUE ou índices artificiais.
2. **Não converter nomes de colunas em chaves formais.** `BolasRodada.ID_Rodada`, `Rodadas.ID_Rodada`, `JOGADOR.CD_JOGADOR` e `TransFinan.Cd_Jogador` são candidatos de investigação, não relações certificadas.
3. **Reconstituir relações lógicas a partir de evidências independentes:** SQL original, consultas ASP, procedures presentes em outros backups, código VB/COM/OCX e chamadas do executável.
4. **Profiling READ-ONLY de dados**, somente em cópia de trabalho: verificar unicidade, nulos, órfãos e cardinalidade dos candidatos. Os resultados serão classificados como observação de dados, nunca como prova automática de constraint histórica.
5. **Revalidar DBCC** com saída completa e sem `NO_INFOMSGS`.
6. Só produzir DDL de PK/FK/índices quando houver evidência suficiente e origem identificada.

## 8. Preservação

- Nenhuma instrução DDL/DML foi executada no SQL Server nesta etapa.
- A análise do Neon ocorreu em transação READ ONLY.
- Nenhuma alteração foi feita nos arquivos MDF/LDF originais.
- Nenhuma alteração foi feita no Neon PostgreSQL 18.

## 9. Evidência complementar de relações lógicas no Gerencial

O código VB6 descompilado em `alexoaraujo/loto`, branch `loto`, arquivo `Gerencial/Gerencial.bas` (blob SHA `f99358d5a888170a9496b21c73d8aff05ab415a6`) apresenta joins explícitos para:
- `Rodadas.ID_Rodada = GanhadoresRodada.ID_Rodada` (linhas 4591–4593);
- `GanhadoresRodada.Cd_Jogador = Jogador.Cd_Jogador` (linhas 4591–4593);
- `TransFinan.Cd_Jogador = Jogador.Cd_Jogador` (linhas 24427 e 70212);
- `TransFinan.Cd_Pagador = CadConta.Cd_Conta` (linha 24442);
- `TransFinan.Cd_Franquia = CadFranquia.Cd_Franquia` (linha 26762);
- `TransFinan.Cd_UsuLiberacao = Usuarios.Cd_Usuario` (linha 31976).

A consulta de `BolasRodada` filtra por `ID_Rodada`, `Fl_Cancelada = 0` e ordena por `BolaNum` (linhas 57138–57141), sem um JOIN direto para `Rodadas` nesse trecho.

Esses são vínculos lógicos usados pelo código, não constraints históricas. O catálogo SQL Server continua sem PK/FK/índices formais. A unicidade e a integridade dos dados ainda precisam ser verificadas com o script de profiling READ-ONLY. Ver [MATRIZ_RELACIONAMENTOS_LOGICOS_GERENCIAL_SORTEIO_20261215.md](MATRIZ_RELACIONAMENTOS_LOGICOS_GERENCIAL_SORTEIO_20261215.md).
