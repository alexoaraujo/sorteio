# Auditoria do catálogo dbBingo_Origem_2004 — 2026-12-15

**Branch:** audit/dbbingo-origem-2004-20261215  
**Servidor:** DESKTOP-C84FVAL  
**Banco:** dbBingo_Origem_2004 (DBID 8)  
**Collation:** SQL_Latin1_General_CP1_CI_AI  
**Estado:** ONLINE  
**Mecanismo:** SQL Server 2008 R2 SP3 — 10.50.6220.0 (X64)  
**Escopo:** metadados, parâmetros, dependências e definições de módulos; sem leitura de linhas operacionais.

## 1. Proveniência e separação de fontes

Os cinco exports identificam consistentemente dbBingo_Origem_2004. Esta identidade é distinta do snapshot dbBingo_AUDIT já documentado em EVIDENCIA_MDF_LDF_DBBINGO_PAR_20261215.md. Não fundir os catálogos nem substituir um pelo outro antes da reconciliação de proveniência e schema.

PARAMETERS, TRIGGERS, DEPENDENCIES e MANIFEST são tabelas de largura fixa do sqlcmd, não CSV delimitado convencional. PAYLOAD é pipe-delimited e contém Base64 de texto UTF-16LE. Os derivados normalizados preservam os SHA-256 dos cinco uploads originais.

## 2. Inventário

| Tipo | Quantidade |
|---|---:|
| DEFAULT_CONSTRAINT | 142 |
| SQL_STORED_PROCEDURE | 41 |
| SQL_TRIGGER | 31 |
| VIEW | 8 |
| SQL_SCALAR_FUNCTION | 3 |
| SQL_INLINE_TABLE_VALUED_FUNCTION | 2 |
| RULE | 2 |
| **Total** | **229** |

O manifesto informa DefinitionStatus=AVAILABLE e IsEncrypted=0 para os 229 objetos. AVAILABLE não certifica a integridade do conteúdo Base64 exportado.

### Parâmetros

- 126 linhas de parâmetros.
- 42 objetos com parâmetros: 37 stored procedures, 3 funções escalares e 2 funções inline table-valued.
- Quatro stored procedures sem parâmetros: sp_AtuConfigRodadaEmVenda, sp_CompraMeta, sp_InfoRodada e sp_IniciaVenda.
- sp_AtuInfoRodada_Config declara três parâmetros OUTPUT: @Dt (smalldatetime), @ID_Programacao (int) e @Cd_RodadaProgramacao (int).

Arquivo: DBBINGO_ORIGEM_2004_PARAMETERS_20261215.csv.

### Triggers

As 31 triggers estão habilitadas (is_disabled=0); nenhuma é INSTEAD OF, nenhuma usa NOT FOR REPLICATION e todas são objetos de usuário. Nomes, object_id e tabela-pai: DBBINGO_ORIGEM_2004_TRIGGERS_20261215.csv. Os corpos ainda não estão recuperados.

### Dependências

Foram extraídas 199 linhas, correspondendo a 195 pares distintos: 177 referências internas e 22 entre bancos — 8 para dbBingo e 14 para dbVideoBingo. A matriz externa está em DBBINGO_ORIGEM_2004_DEPENDENCIAS_EXTRABANCO_20261215.csv. Procedures, triggers e views dependem dessas bases; elas integram o contrato de execução.

## 3. Integridade do PAYLOAD — bloqueio dos corpos SQL

O manifesto declara 229 objetos e 253 chunks. PAYLOAD contém os mesmos 229 IDs e 253 linhas; a contagem de chunks confere.

Validação Base64/SHA-1:
- 146 chunks decodificáveis com SHA-1 correspondente.
- 107 chunks truncados ou não verificáveis.
- Comprimento máximo observado de linha: 256 caracteres, consistente com a saída variável do sqlcmd limitada por -y 256.

Somente 143 definições estão integralmente recuperáveis: 142 DEFAULT constraints e uma RULE. Permanecem parciais 86: os 85 módulos SQL (41 procedures, 31 triggers, 8 views, 3 funções escalares e 2 funções inline) e uma RULE. **Nenhum dos 85 corpos de módulos SQL está integralmente recuperado neste export.**

Lista acionável: DBBINGO_ORIGEM_2004_MODULOS_REEXPORT_PENDENTES_20261215.csv. AVAILABLE no manifesto não é critério suficiente para marcar corpo recuperado.

## 4. Cruzamento DSX × stored procedures

Os oito destinos SP do DataEnvironment foram encontrados no manifesto. Seis assinaturas são compatíveis e duas divergem:

| Destino | Resultado |
|---|---|
| dbo.sp_NovaRodada | Divergência: DSX espera Dt_IniRodada (type_raw 135); catálogo declara @Cd_Rodada int. A segunda entrada coincide. |
| dbo.sp_BolaSorteada | Compatível: três parâmetros e tipos correspondentes. |
| dbo.sp_IniciaVenda | Compatível: sem parâmetros. |
| dbo.sp_Provaveis | Compatível: StatusRodada tinyint e Cd_Jogador int. |
| dbo.sp_CompraCartelas | Compatível: Cd_Jogador int e Qt int. |
| dbo.sp_Chat | Compatível: Cd_Sala int. |
| dbo.sp_AtuInfoRodada_Config | Divergência: DSX contém apenas Dt; catálogo declara três parâmetros OUTPUT, faltam ID_Programacao e Cd_RodadaProgramacao no DSX. |
| dbo.sp_AtuConfigRodadaEmVenda | Compatível quanto a argumentos: DSX contém apenas RETURN_VALUE e catálogo não declara parâmetros de entrada/saída. |

Matriz completa com DISPIDs e parâmetros: DBBINGO_ORIGEM_2004_DSX_SP_CROSSWALK_20261215.csv.

Isso prova existência de destinos e compatibilidade/divergência de assinaturas. Não prova chamada em runtime, receptor COM ou conclusão de comando DSX.

## 5. Reexportação obrigatória

O PAYLOAD atual não pode reconstruir os corpos. Executar EXPORTAR_MODULOS_DBBINGO_ORIGEM_2004_SQLSERVER2008R2.sql com saída sem truncamento:

`sqlcmd -S <instancia> -d dbBingo_Origem_2004 -E -i EXPORTAR_MODULOS_DBBINGO_ORIGEM_2004_SQLSERVER2008R2.sql -o PAYLOAD_FULL.txt -h -1 -s "|" -W -y 0 -w 65535 -b`

-y 0 evita o limite de exibição de tipos variáveis; -w 65535 evita quebra de linha. O script é somente leitura e calcula SHA-1 por chunk de 2.000 caracteres, mantendo cada entrada abaixo do limite de 8.000 bytes do HASHBYTES no SQL Server 2008 R2.

## 6. Continuidade e promoção

1. Reexportar os 85 corpos SQL e a RULE pendente; validar todos os chunks, comprimentos e SHA-1.
2. Resolver a divergência de sp_NovaRodada pela definição integral e versão do contrato cliente.
3. Resolver os dois parâmetros OUTPUT ausentes em sp_AtuInfoRodada_Config.
4. Expandir as 22 dependências externas e reconciliar dbBingo/dbVideoBingo.
5. Reexecutar o cruzamento SQL/DSX com corpos completos e, separadamente, comprovar callsites/receptores.

**Estado preservado:** 23 DSX pendentes; 0 novas chamadas DSX confirmadas; 0 novos receptores COM confirmados; MethodLinks base não confirmada; equivalência funcional não certificada. Nenhum dado operacional, banco ou binário original foi alterado.

## 7. SHA-256 dos uploads

| Arquivo | SHA-256 |
|---|---|
| PARAMETERS.csv | a658eb51d3eb656d2de86bca497c031e1b0c2b303317e746b3055bb9192fdb02 |
| PAYLOAD.csv | 2571784791370906ff17ce277a409323c087f215a4f90102e3cbfa24ba0560fc |
| TRIGGERS.csv | 0e729f44e6ae0e3affad99ee6f1b3fd08ba65beb4e63cd2166e854e22a0fb04d |
| DEPENDENCIES.csv | d6d3f815ad9c9ee7b05330c621577c6fc5b7437cfb3a32184e18b215b0052c6e |
| MANIFEST.csv | 63f63138465e4c12e8b38756d4b142500b59324a31de24cf950ea4920ee9b60e |
