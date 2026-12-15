# SORTEIO — Evidência de pareamento MDF/LDF dbBingo

**Data da análise:** 2026-12-15  
**Branch:** `decompiler`  
**Modo:** inspeção binária READ-ONLY; arquivos originais não foram alterados.  
**Estado:** PAR MDF/LDF COM FORTE CORRESPONDÊNCIA; extração do catálogo SQL Server ainda pendente.

## 1. Arquivos recebidos nesta etapa

| Arquivo | Tamanho exato | SHA-256 |
|---|---:|---|
| `dbBingo(2).mdf` | 5.505.024 bytes | `cb528e299e715b4993a6c038c6b9dc891fb68c342b362541ae54b7d433717b65` |
| `dbBingo_log(1).ldf` | 2.424.832 bytes | `16bda68709687aa4b80c7078d1b21a082f15a708e8b12f5f4414b958671f723f` |

## 2. Indicadores de pareamento

A inspeção dos cabeçalhos das páginas de arquivo encontrou:

- Mesmo identificador binário de 16 bytes nos dois cabeçalhos: `13 8b 51 9f df 07 d1 40 8a 2a b9 f5 d3 ed 7c 51`.
- O MDF apresenta file ID 1 e filegroup ID 1.
- O LDF apresenta file ID 2 e filegroup ID 0.
- O MDF contém o nome interno `dbBingo`.
- O LDF contém o nome lógico `dbBingo_log` e referência ao banco `dbBingo`.
- O MDF contém referências UTF-16 a `MSSQL10_50`, compatíveis com SQL Server 2008 R2.
- Ambos têm cabeçalho de página tipo 15 (file header page).

**Conclusão:** os metadados binários são fortemente consistentes com um par de arquivos de dados/log do mesmo banco `dbBingo`. A validação operacional final exige anexar as CÓPIAS dos dois arquivos na instância SQL Server 2008 R2 e executar `DBCC CHECKDB`.

## 3. Evidência de conteúdo

- O MDF contém referências a `BolasRodada`, `Rodadas`, `JOGADOR` e `TransFinan`.
- O MDF contém outras referências a objetos e metadados SQL Server, além de strings associadas a comandos/consultas.
- O LDF contém payload de log e strings consistentes com conteúdo transacional. Dados pessoais não foram reproduzidos neste relatório.
- A simples presença de nomes ou strings em páginas MDF/LDF não comprova PK, FK, UNIQUE, índice, constraint ou definição completa de módulo.

## 4. O que ainda não foi certificado

Ainda não foi executado o mecanismo SQL Server sobre estes arquivos nesta sessão. Portanto, permanecem pendentes:

1. Anexação do par em cópia de trabalho como `dbBingo_AUDIT`.
2. `DBCC CHECKDB (N'dbBingo_AUDIT') WITH NO_INFOMSGS, ALL_ERRORMSGS`.
3. Extração do catálogo nativo: tabelas, colunas, PKs, UNIQUE, FKs, índices, CHECKs, DEFAULTs, rules, views, procedures, functions, triggers, dependências, roles e permissões.
4. Reconciliação das quatro tabelas prioritárias:
   - `BolasRodada`
   - `Rodadas`
   - `JOGADOR`
   - `TransFinan`
5. Comparação do catálogo SQL Server com o DDL PostgreSQL 18 e com o Neon.

## 5. Preservação e execução

Os originais não devem ser anexados diretamente. Copiar MDF e LDF para uma pasta `WORK`, verificar os hashes das cópias contra os hashes acima e anexar somente as cópias. A recuperação do SQL Server pode modificar os arquivos anexados.

Se `DBCC CHECKDB` apontar erros, interromper a sequência e preservar o resultado. Não executar `REPAIR_ALLOW_DATA_LOSS`, `REPAIR_REBUILD` ou `ATTACH_REBUILD_LOG`.

Nenhuma PK, FK, UNIQUE ou índice foi criado ou inferido no Neon. O Neon permanece sem alteração nesta etapa.

## 6. Próximo gate

Obter o catálogo por consultas `SELECT` às views `sys.*` do SQL Server 2008 R2 na cópia anexada. Só depois produzir DDL PostgreSQL 18 para as constraints e índices que o catálogo original comprovar.

## 7. Reenvio das cópias de trabalho — confirmação byte a byte

Em 2026-12-14, foram recebidos novamente os arquivos com nomes destinados à pasta de trabalho:

| Cópia recebida | Tamanho exato | SHA-256 | Comparação |
|---|---:|---|---|
| `dbBingo_AUDIT.mdf` | 5.505.024 bytes | `cb528e299e715b4993a6c038c6b9dc891fb68c342b362541ae54b7d433717b65` | Idêntico byte a byte ao MDF recebido anteriormente |
| `dbBingo_AUDIT.ldf` | 2.424.832 bytes | `16bda68709687aa4b80c7078d1b21a082f15a708e8b12f5f4414b958671f723f` | Idêntico byte a byte ao LDF recebido anteriormente |

A comparação dos SHA-256 e dos tamanhos confirma que os dois uploads com sufixo `_AUDIT` são cópias byte a byte dos arquivos previamente analisados. Os cabeçalhos também preservam o mesmo identificador binário de 16 bytes e os file IDs 1 (MDF) e 2 (LDF).

**Limite desta confirmação:** a identidade binária das cópias foi verificada nesta sessão; isso não demonstra que o SQL Server já as anexou nem que o banco passou pelo recovery ou pelo `DBCC CHECKDB`. A extração do catálogo nativo continua pendente.

Próxima ação operacional: colocar estas cópias em `C:\\SORTEIO_AUDIT\\WORK\\`, confirmar os hashes no Windows, anexar como `dbBingo_AUDIT` na mesma instância SQL Server 2008 R2 e executar `DBCC CHECKDB`. Só após resultado sem erros, executar o script de extração `sys.*`.

## 8. Catálogo nativo e reconciliação Neon — 2026-12-15

Foram recebidos e analisados `CHECKDB_dbBingo_AUDIT.rpt` e `catalago_dbBingo_AUDIT.rpt`.

O catálogo SQL Server 2008 R2 SP3 reportou 177 tabelas e 1.279 colunas, sem PK, FK, UNIQUE, índices convencionais, CHECK, DEFAULT, triggers ou módulos. As 177 entradas da consulta de índices são heaps (`index_id=0`).

A comparação read-only com Neon PostgreSQL 18.7 confirmou:
- exatamente os mesmos 177 nomes de tabelas no schema `dbo`;
- exatamente 1.279 colunas;
- assinatura canônica de colunas/tipos/nulabilidade idêntica: `ccdddc2dd0b975bc302b8b76c25e7aa8`;
- 527 NOT NULL no Neon, iguais às 527 colunas NOT NULL do SQL Server;
- 261 CHECKs no Neon, exatamente 132 faixas 0–255 para `tinyint` e 129 faixas de `money`;
- zero PK, FK, UNIQUE, índices, identity ou sequences no Neon.

Nenhuma alteração foi executada no Neon. Não foi criada chave artificial.

**DBCC:** o arquivo recebido contém apenas “Comando(s) concluído(s) com êxito.”, sem totais de erros. Foi preparado um script para repetir CHECKDB sem `NO_INFOMSGS` e registrar o resumo.

**Ressalva de proveniência:** o catálogo registra as 177 tabelas criadas/modificadas entre 22:00:00.257 e 22:00:01.490 de 2026-12-14; o database create_date é 23:45:27.843 do mesmo dia. Isso é uma indicação de criação/recriação em lote e precisa ser reconciliado com a proveniência histórica do MDF, sem descartar a declaração do usuário sobre a origem dos arquivos.

Relatório completo: [RECONCILIACAO_CATALOGO_SQLSERVER_NEON_DBBINGO_20261215.md](RECONCILIACAO_CATALOGO_SQLSERVER_NEON_DBBINGO_20261215.md).

Scripts:
- [VALIDAR_NEON_CATALOGO_DBBINGO_READONLY_20261215.sql](VALIDAR_NEON_CATALOGO_DBBINGO_READONLY_20261215.sql)
- [CHECKDB_DBBINGO_AUDIT_COM_RESUMO_SQLSERVER2008R2.sql](CHECKDB_DBBINGO_AUDIT_COM_RESUMO_SQLSERVER2008R2.sql)

## 9. Joins de aplicação recuperados no código Gerencial

A análise do arquivo original/descompilado `alexoaraujo/loto/Gerencial/Gerencial.bas`, branch `loto`, blob SHA `f99358d5a888170a9496b21c73d8aff05ab415a6`, recuperou joins explícitos de:
- `GanhadoresRodada.ID_Rodada` com `Rodadas.ID_Rodada`;
- `GanhadoresRodada.Cd_Jogador` com `JOGADOR.CD_JOGADOR`;
- `TransFinan.Cd_Jogador` com `JOGADOR.CD_JOGADOR`;
- `TransFinan.Cd_Pagador` com `CadConta.Cd_Conta`;
- `TransFinan.Cd_Franquia` com `CadFranquia.Cd_Franquia`;
- `TransFinan.Cd_UsuLiberacao` com `USUARIOS.CD_USUARIO`.

O código de `BolasRodada` seleciona por `ID_Rodada`, filtra canceladas e ordena por `BolaNum`. Isso é evidência de consulta, não declaração de FK ou chave composta.

A matriz detalhada, com referências de linha e tipos/nulabilidade, está em [MATRIZ_RELACIONAMENTOS_LOGICOS_GERENCIAL_SORTEIO_20261215.md](MATRIZ_RELACIONAMENTOS_LOGICOS_GERENCIAL_SORTEIO_20261215.md). O profiling de unicidade e órfãos, em SELECTs, está em [VALIDAR_RELACIONAMENTOS_DADOS_READONLY_SQLSERVER2008R2.sql](VALIDAR_RELACIONAMENTOS_DADOS_READONLY_SQLSERVER2008R2.sql).

**Estado:** joins de aplicação recuperados; PK/FK/UNIQUE/índices formais não constam no catálogo; profiling dos dados pendente. Neon permanece sem alterações.
