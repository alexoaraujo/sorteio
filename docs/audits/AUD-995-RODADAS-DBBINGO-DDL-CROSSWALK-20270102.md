# AUD-995 - cruzamento dos oito UPDATEs Rodadas com DDL dbBingo

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Entradas: manifesto dbBingo, extrato DDL AUD-995 e SQL simbolico AUD-991.

## 1. Resultado

AUD-995 reconcilia as 40 atribuicoes de campos nos oito builders SQL simbolicos com a definicao de dbo.Rodadas no snapshot schema-only dbBingo. Todos os campos de UPDATE existem no DDL e sao do tipo money. A chave usada no WHERE tambem esta confirmada como ID_Rodada int IDENTITY, chave primaria clustered.

O manifesto dbBingo declara snapshot_date 2026-12-24, SQL Server 2008 R2 SP3 (10.50.6220.0), 161 tabelas e 1199 colunas de tabela. O SHA-256 do arquivo local schema_Tables_dbBingo.sql coincide com o source_schema_sql_sha256 do manifesto. O arquivo de tipos TP_FLAG tambem foi verificado por SHA-256.

## 2. Proveniencia e integridade

Fonte DDL local, lida offline:
D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tables_dbBingo.sql
- SHA-256: f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50.
- Coincide com reconstruction/dbBingo-schema-manifest.json.
- O extrato AUD-995 preserva o CREATE TABLE dbo.Rodadas e todos os 22 DEFAULTs associados a essa tabela.

Fonte de tipo:
D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tipos_dbBingo.sql
- SHA-256: e0c316dd6c478363d5685daaa19022fb120186dd810f5038eb0c4b8d67f5954a.
- Define dbo.TP_FLAG FROM smallint NOT NULL.

O fixture SQL versionado e um extrato de evidencia; nao e migration nem schema completo e nao deve ser executado.

## 3. Chave e identificador dinamico

| Evidencia | Resultado |
|---|---|
| DDL ID_Rodada | int IDENTITY(1,1) NOT NULL |
| Restricao | PK_Rodadas PRIMARY KEY CLUSTERED (ID_Rodada ASC) |
| AUD-960 | Me+0x70 = ID_Rodada |
| AUD-983/AUD-991 | sufixo simbolico Where Id_Rodada = __vbaStrI4(Me+0x70) |
| AUD-995 | 8/8 builders usam o identificador que corresponde a PK |

A atribuicao dos campos financeiros nao inclui ID_Rodada no SET; o identificador aparece no predicado WHERE. A combinacao do def-use nativo com a PK do DDL fecha a identidade do campo de filtro.

## 4. Tipos, nulabilidade e defaults dos campos atualizados

| Campo | Tipo DDL | Nulavel | Default DDL | Builders |
|---|---|---:|---:|---:|
| Vl_Linha | money | nao | 0 | 8 |
| Vl_Bingo | money | nao | 0 | 8 |
| Vl_Acumulado | money | nao | 0 | 8 |
| Vl_IR | money | sim | nenhum declarado | 4 |
| Vl_Meta | money | sim | nenhum declarado | 4 |
| Vl_Clube | money | sim | nenhum declarado | 4 |
| Vl_ReceitaBruta | money | sim | nenhum declarado | 4 |

Os quatro builders padrao escrevem sete campos; os quatro builders de premio garantido escrevem os tres campos NOT NULL. Total: 40 atribuicoes Currency-to-money reconciliadas.

Para os quatro campos nullable sem DEFAULT declarado, o DDL nao fornece valor de fallback. Ainda assim, os oito comandos reconstruidos atribuem explicitamente os campos aplicaveis; o default do banco nao substitui os operandos dos builders.

## 5. Distincao entre coluna fisica e alias de consulta

A coluna fisica Rodadas.Vl_Acumulado existe e e money NOT NULL, mas nao e o operando A/AL dos builders. AUD-996 demonstra que Vl_ArrecRodada e alias calculado de Qt_Cartelas * Vl_Cartela em Rodadas, enquanto Vl_Acumulado, Vl_Linha e Vl_Bingo de entrada vem de Rodada_Config. A existencia da coluna Rodadas.Vl_Acumulado nao deve ser confundida com a origem da formula.

## 6. Campos de controle relacionados

| Campo | Tipo DDL | Nulavel | Default |
|---|---|---:|---:|
| TipoRodada | tinyint | nao | 0 |
| Fl_ValorPremioFixo | dbo.TP_FLAG (base smallint) | sim | 0 |
| Fl_Interrompida | dbo.TP_FLAG (base smallint) | nao | 0 |

A coluna TipoRodada suporta os valores observados no dispatch nativo (2, 3 e 4), mas o tipo tinyint por si so nao declara um dominio enumerado nem CHECK constraint. Os ramos do dispatcher permanecem evidencia do executavel (AUD-989), nao uma restricao de schema.

## 7. Contagens verificadas

- 38 colunas no extrato de dbo.Rodadas.
- 22 constraints DEFAULT da tabela.
- 8 builders SQL reconciliados.
- 4 builders com sete campos e 4 com tres campos.
- 40 atribuicoes de campo.
- 3 campos money NOT NULL com default 0.
- 4 campos money nullable sem default declarado.
- 8/8 identificadores dinamicos reconciliados com a PK ID_Rodada.

## 8. Limites

1. O manifesto descreve um snapshot schema-only dbBingo de 2026-12-24; nao prova que o banco atualmente em producao tenha exatamente o mesmo schema.
2. O arquivo de esquema original foi mantido fora deste repositorio; o commit contem apenas o extrato de dbo.Rodadas, seus 22 defaults e o tipo TP_FLAG, com hashes de origem fixados.
3. O DDL confirma tipo, nulabilidade, identidade, PK e defaults; nao confirma regras de negocio, arredondamento, autorizacao, transacoes ou consistencia entre campos.
4. Nao foi inferido dominio permitido para TipoRodada alem do tipo tinyint.
5. Nenhuma conexao de banco foi aberta, nenhum dado foi lido e nenhum SQL foi executado.

## 9. Artefatos

- Fixture: decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-995-RODADAS-DBBINGO-DDL-REFERENCE-20270102.sql.
- Script: tools/vb6_rodadas_ddl_sql_crosswalk_audit.py.
- Testes: tools/tests/test_vb6_rodadas_ddl_sql_crosswalk_audit.py.
- Saidas: AUD-995-RODADAS-DBBINGO-DDL-CROSSWALK-20270102.json/.csv.
