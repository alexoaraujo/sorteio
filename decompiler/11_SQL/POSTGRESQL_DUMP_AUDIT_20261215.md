# dbBingo — auditoria do dump PostgreSQL recebido

**Arquivo:** dbBingo_SQLDATABASE.sql  
**SHA-256:** 2e79adfc07740eafec2e3149e0329580d0b37800ae71dbf539e348f3e61f28e3  
**Tamanho:** 113.243 bytes · 3.532 linhas  
**Formato:** pg_dump plain SQL · PostgreSQL 18.6  
**Início do dump:** 2026-12-15 02:45:27

## Resultado

| Item | Quantidade |
|---|---:|
| Tabelas no schema dbo | 177 |
| Colunas | 1.279 |
| NOT NULL | 527 |
| Nullable | 752 |
| CHECK | 261 |
| PK / FK / UNIQUE | 0 |
| Índices | 0 |
| Views / funções / procedures / triggers | 0 |
| INSERT / COPY de dados | 0 |

Os totais de tabelas, colunas e nulabilidade coincidem com o inventário estrutural previamente auditado do MDF SQL Server. O dump confirma uma representação PostgreSQL da estrutura, mas não é o DDL original do SQL Server 2008 R2.

As 261 CHECKs são compatíveis com a emulação PostgreSQL de limites de tipos de origem (tinyint e money) já registrada na reconciliação anterior. Não devem ser promovidas a regras de negócio históricas sem evidência adicional.

## Impacto no Marco 09

- Adiciona evidência estrutural e proveniência de um segundo artefato.
- Não acrescenta corpos de Stored Procedures nem chamadas DSX.
- Não prova PK/FK, índices ou relacionamentos formais.
- Não altera o status do Marco 09: permanece **PARTIAL**.
- O arquivo bruto foi inspecionado nesta sessão; este registro sincroniza hash e resultados derivados, não incorpora o dump bruto ao repositório.
