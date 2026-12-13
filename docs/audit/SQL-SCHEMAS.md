# Auditoria dos esquemas SQL históricos

## Fontes e limites

Foram examinados os anexos dbBingo.sql e dvVideoBingo.sql e o relatório AUDITORIA_DATABASE_COMPLETA.txt.rpt. Os dois primeiros são scripts DDL; o terceiro é um inventário de metadados do banco lógico dbBingo, sem registros de negócio. Nenhum MDF/BAK foi fornecido nesta etapa.

## Contagem de objetos

| Métrica | dbBingo.sql | dvVideoBingo.sql |
|---|---:|---:|
| Linhas | 3.148 | 1.924 |
| Tabelas | 177 | 105 |
| Colunas | 1.279 | 779 |
| CREATE PROCEDURE / CREATE PROC | 0 | 0 |
| CREATE VIEW | 0 | 0 |
| CREATE TRIGGER | 0 | 0 |
| CREATE FUNCTION | 0 | 0 |
| CREATE INDEX | 0 | 0 |
| PRIMARY KEY | 0 | 0 |
| FOREIGN KEY | 0 | 0 |
| IDENTITY | 0 | 0 |
| INSERT INTO no DDL | 0 | 0 |
| UPDATE no DDL | 0 | 0 |
| DELETE FROM no DDL | 0 | 0 |
| EXEC / EXECUTE | 1 | 1 |

A única ocorrência EXEC em cada script não corresponde à definição de um corpo de stored procedure. A busca de CREATE TABLE confirma que objetos com prefixo view_ foram declarados como tabelas; não são views SQL.

## Comparação entre os esquemas

- 60 nomes de tabela são compartilhados.
- 117 tabelas aparecem somente em dbBingo.sql.
- 45 tabelas aparecem somente em dvVideoBingo.sql.
- Nove tabelas compartilhadas apresentam diferenças de coluna, tipo, tamanho ou nulidade.

### Diferenças de esquema identificadas

| Tabela | dbBingo | dvVideoBingo |
|---|---|---|
| TransFinan | Qt_Cartelas int NULL | Qt_Credito int NULL |
| Saldo | Cd_Jogador, Premios money, PremioLiquido money | cd_jogador, saldoatual int |
| Param | contém Dt_Ingresso datetime NULL | não contém Dt_Ingresso |
| JOGADOR | NOME, APELIDO, SENHA, EMAIL e Dt_Cadastro NOT NULL | mesmos campos NULL |
| IndicacaoItem | Qt_Cartela int NOT NULL | Qt_Credito int NOT NULL |
| ContaPremiacaoSaque | Correntista varchar(50) NOT NULL | Correntista varchar(50) NULL |
| ContaCorrenteSaldo | CD_Jogador | Cd_Jogador |
| ContaCorrente | Qt_Cartela, ID_Rodada, Qt_CartelaMinRodada | Qt_Credito, Cd_SessaoJogo |
| CadFranquia | ID_Site varchar(50), Dt_Inicio | ID_Site varchar(25), Dt_Ingresso |

Essas divergências impedem tratar os dois scripts como o mesmo esquema ou substituir um pelo outro sem uma reconciliação de versão e finalidade.

## SQL inline recuperado do descompilado

A varredura de Sorteio.bas encontrou 75 linhas com tokens SQL ou fragmentos SELECT/UPDATE/INSERT/DELETE/FROM/WHERE. São linhas de código-fonte descompilado, não 75 statements completos: muitas expressões são concatenadas, contêm parâmetros/valores em runtime ou dependem de continuação em linhas adjacentes.

O inventário preserva a linha, o procedimento e o fragmento em SQL-STATEMENTS.csv. Três consultas completas adicionais de BolasRodada (Sorteio.exe e Gerencial.bas) também estão registradas.

Duas atualizações relevantes para o scheduler foram recuperadas:
- tmrIniSorteio_Timer: UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada = ... quando o horário programado não é realizado.
- Proc_15_45_4D64C0: UPDATE Rodada_Config SET Dt_ProxTurno = ... para atualizar o próximo horário.

Essas operações alteram estado/agenda da rodada, não provam gravação de bolas em BolasRodada.

## Consulta de relógio do servidor

basSORTEIO.Proc_13_0_4A1DE0 configura qryBINGO com SELECT getDate() as Dt_Atual e lê o campo Dt_Atual. A consulta é texto completo recuperado e está em SQL-STATEMENTS.csv. Não foi encontrado call site estático; não presumir que essa data seja a semente do gerador.

## Consultas e comandos SQL embutidos em Sorteio.exe

A análise de strings UTF-16LE do executável recuperou um comando de leitura associado a rsAcompanhaRodada:

    SELECT TOP 1 *
    FROM BolasRodada
    WHERE ID_Rodada = ?
      AND Fl_Cancelada = 0
      AND BolaNum > ?
    ORDER BY BolaNum DESC;

Offsets no arquivo Sorteio.exe: rsAcompanhaRodada em 121.624; texto SQL em 121.664. A consulta comprova leitura de BolasRodada, com parâmetros ID_Rodada e limite de BolaNum, filtrando Fl_Cancelada = 0 e selecionando o maior BolaNum acima do limite informado.

O DDL dbBingo.sql define exatamente: Chave int NOT NULL; ID_Rodada int NOT NULL; BolaNum tinyint NOT NULL; BolaSorteada tinyint NOT NULL; Fl_Cancelada int NOT NULL. Não declara PK, FK ou índice para essa tabela. Os tipos ID_Rodada/adInteger e BolaSorteada/adUnsignedTinyInt do binder qryBINGO/sp_SORTEIO são compatíveis com as colunas ID_Rodada int e BolaSorteada tinyint. Essa compatibilidade valida tipos caller-side, não a implementação da procedure.

O executável também contém 24 nomes com prefixo sp_, incluindo sp_SORTEIO, sp_BolaSorteada, sp_NovaRodada, sp_ProvaveisCartelas, sp_PausaRodada, sp_FinalizaRodada, sp_CompraCartelas, sp_EfetivaCompraCartelas, sp_AtuStatusRodada e sp_InterrompeRodada. A lista integral está em SQL-DEPENDENCIES.csv. O inventário ampliado de 62 objetos de consulta, recordset e procedure está em SQL-OBJECTS.csv.

Esses nomes não são definições de procedure. Nenhum corpo CREATE/ALTER PROCEDURE, VIEW, TRIGGER ou FUNCTION foi localizado nos dois DDLs examinados. Também não foram localizadas declarações de PK, FK ou CREATE INDEX em dbBingo.sql. sp_BolaSorteada é candidata a writer de BolasRodada, mas seu contrato e corpo continuam ausentes. A consulta recuperada é somente SELECT; não prova INSERT/UPDATE.

A ordem por BolaNum sugere, mas não prova, que BolaNum seja ordinal da sequência e BolaSorteada o valor extraído. Essa interpretação deve ser confirmada pela assinatura de sp_BolaSorteada e pelos consumidores da tabela.

## Mapa de binders ADO e procedures

A varredura de strings e métodos descompilados encontrou 24 nomes sp_* no executável. Onze aparecem no BAS como referências de código/propriedade: dez binders de procedures e sp_Creditos como propriedade/objeto no mapa do formulário. Os outros treze nomes permanecem apenas como referências binárias, sem binder de origem recuperado.

O objeto ADO qryBINGO é reutilizado por diferentes rotinas: binder de sp_SORTEIO, consulta SELECT getDate() as Dt_Atual e binders de atualização de programação/rodada. O nome qryBINGO não significa que todo CommandText seja um SELECT de bingo.

O mapa método→procedure e os estados de recuperação está em SQL-BINDERS.csv. Os parâmetros e códigos de tipo recuperados estão em SQL-PARAMETERS.csv. Entre os binders com parâmetros mapeados:
- sp_NovaRodada: Cd_Rodada/adSmallInt; Dt_IniSorteio/adDate.
- sp_FinalizaRodada: ID_Rodada/adInteger.
- sp_AtualizaSituacaoProgramacao: Data/adDate; Situacao/adSmallInt.
- sp_AtuInfoRodada_Config: Data/adDate; Id_Programacao/adInteger; Cd_Rodada/adSmallInt.
- sp_AtuStatusRodada: StatusRodada/adSmallInt; Fl_Interrompida/adBoolean; ID_Rodada/adInteger.
- sp_InterrompeRodada, sp_RestartaVendaRodada e sp_AtuTempoRodada: ID_Rodada/adInteger.

Os nomes/tipos são reconstruções do binder ADO, não definições dos corpos T-SQL. sp_BolaSorteada continua como referência binária sem binder BAS recuperado.

## Parâmetros ADO reconstruídos para qryBINGO / sp_SORTEIO

A rotina Proc_11_0_49EF10 configura o objeto ADO Command e executa sp_SORTEIO. A desmontagem dos sete calls CreateParameter recupera o contrato:

| Ordem | Parâmetro | DataTypeEnum | Direção | Size | VARTYPE inicial |
|---:|---|---|---|---:|---|
| 1 | ID_Rodada | 3 / adInteger | 1 / adParamInput | 0 | 3 / VT_I4 |
| 2 | BolaSorteada | 17 / adUnsignedTinyInt | 1 / adParamInput | 0 | 17 / VT_UI1 |
| 3 | Fl_Cancelar | 3 / adInteger | 1 / adParamInput | 0 | 11 / VT_BOOL |
| 4 | Cd_Jogada | 3 / adInteger | 2 / adParamOutput | 0 | 2 / VT_I2 |
| 5 | Qt_JogadoresParaBater | 3 / adInteger | 2 / adParamOutput | 0 | 2 / VT_I2 |
| 6 | Cartela | 200 / adVarChar | 2 / adParamOutput | 255 | 8 / VT_BSTR |
| 7 | FimRodada | 3 / adInteger | 2 / adParamOutput | 0 | 11 / VT_BOOL |

Os códigos ADO foram recuperados dos argumentos nativos de CreateParameter(Name, Type, Direction, Size, Value); os VARTYPEs são os tipos dos Variants de valor inicial e não substituem DataTypeEnum. Há três parâmetros Input e quatro Output. O binder lê os quatro Outputs depois de Execute via Parameters.Item e Parameter.get_Value. A matriz integral está em SP-SORTEIO-ADO-PARAMETERS.csv; os outros binders permanecem no SQL-PARAMETERS.csv.

Fl_Cancelar é adInteger com valor inicial VT_BOOL; FimRodada é adInteger Output consumido como flag booleana. Cartela é adVarChar(255) com valor inicial VT_BSTR. Essas conversões precisam ser preservadas e testadas na modernização.

A execução usa CommandType=adCmdStoredProc(4), CommandText=sp_SORTEIO, Prepared=True e Command.Execute em VA 0x0049FC95 (inicialização) e 0x004A08EB (reutilização). O binder omite os argumentos opcionais RecordsAffected e Parameters com VT_ERROR/DISP_E_PARAMNOTFOUND e usa Options=-1.

Não há corpo CREATE/ALTER PROCEDURE correspondente nos DDLs examinados. O export dbBingo.sql tem 3.148 linhas e não contém definição de sp_SORTEIO; portanto, a assinatura do lado cliente está reconstruída, mas o contrato T-SQL e a persistência continuam pendentes.

## Consultas adicionais no módulo Gerencial

O repositório histórico alexoaraujo/loto@loto contém Gerencial/Gerencial.bas. Duas rotinas descompiladas consultam BolasRodada:

    SELECT *
    FROM BolasRodada
    WHERE ID_Rodada = <ID_Rodada>
      AND Fl_Cancelada = 0
    ORDER BY BolaNum;

- Proc_52_3_6F4CF0, linhas 57.138–57.142.
- Proc_56_3_70E2E0, linhas 63.551–63.555.

Ambas usam GetSaveFileName no mesmo fluxo, compatível com exportação/relatório. O arquivo Gerencial.bas contém somente essas duas ocorrências de BolasRodada, ambas SELECT. Não foi encontrado write literal nessa tabela no arquivo.

A ordenação ascendente padrão por BolaNum, combinada com a consulta de acompanhamento de Sorteio.exe em ordem DESC, reforça a hipótese de que BolaNum é a posição na sequência. As duas rotinas Gerencial também configuram o campo BolaSorteada e o relatório rptResumoRodada (linhas 57.206, 57.271 e 63.619), apoiando a interpretação de BolaSorteada como valor extraído. Isso ainda não substitui a recuperação do writer sp_BolaSorteada.

## Modelo correlato separado: Projeto_VideoBingo.dbo.JogoSorteio

O DDL dvVideoBingo.sql define JogoSorteio com Cd_Sorteio int, Cd_Jogo int, Ordem tinyint e BolaSorteada char(2), todos NOT NULL. O dicionário semântico v10 de lotogames-next classifica Ordem como posição do registro no sorteio e BolaSorteada como número em representação textual.

Esse modelo não é dbBingo.dbo.BolasRodada: o primeiro usa Cd_Sorteio/Cd_Jogo/Ordem e BolaSorteada char(2); o segundo usa ID_Rodada/BolaNum e BolaSorteada tinyint. O mapa de tabelas v10 mantém BolasRodada BLOQUEADO e JogoSorteio como candidato também BLOQUEADO. A analogia ajuda a formular hipóteses, mas não comprova equivalência nem autoriza migração.

## Estruturas do bingo convencional

### BolasRodada

| Campo | Tipo | Nulidade |
|---|---|---|
| Chave | int | NOT NULL |
| ID_Rodada | int | NOT NULL |
| BolaNum | tinyint | NOT NULL |
| BolaSorteada | tinyint | NOT NULL |
| Fl_Cancelada | int | NOT NULL |

Não há PK, FK ou índice declarado no bloco DDL dessa tabela.

### Rodadas

38 colunas. Campos relevantes: ID_Rodada, Qt_BolaMaxima, Qt_BolaSuperBingo, Qt_BolasLinha, Qt_BolasBingo, StatusRodada, Dt_IniSorteio, Fl_Interrompida e ID_Programacao.

### Programacao

18 colunas. Campos relevantes: ID_Programacao, Cd_Rodada, Qt_BolaMaxima, Qt_BolaSupoerBingo, TipoRodada, Situacao e flags de pré-venda. A grafia Qt_BolaSupoerBingo é preservada como aparece no DDL.

### Rodada_Jogadas

Quatro campos: ID_Rodada, Cd_Jogada, Ordem e Fl_Jogou.

### PremiosGanhos

Cinco campos: Cd_PremiosGanhos, ID_Rodada, Cd_Jogador, Cd_Jogada e Vl_Premio.

### Estruturas financeiras

O esquema dbBingo inclui:
- TransFinan: 20 colunas.
- JOGADOR: 46 colunas.
- SaldoLiquido: 3 colunas.
- Saldo: 3 colunas.
- ContaPremiacao: 14 colunas.
- ContaPremiacaoSaque: 16 colunas.
- ContaPremiacaoSaldo: 4 colunas.
- ContaCorrente: 11 colunas.
- ContaCorrenteSaldo: 4 colunas.
- PremiosGanhos: 5 colunas.

Essas definições documentam estruturas, não as fórmulas nem a ordem transacional de crédito, imposto, prêmio ou saque.

## Estruturas de vídeo-bingo

dvVideoBingo.sql contém, entre outras:
- Bolas: uma coluna.
- JogoSorteio: Cd_Sorteio, Cd_Jogo, Ordem e BolaSorteada.
- JogoSorteio_DadosDuplicados: estrutura semelhante de quatro campos.
- Jogo e SessaoJogo.
- ContaPremiacao, ContaPremiacaoSaque e ContaPremiacaoSaldo.
- recup_JogoSorteio, recup_Jogo, recup_JOGADOR e estruturas recup_*.

Não se deve confundir JogoSorteio do vídeo-bingo com BolasRodada do bingo convencional.

## Snapshot de metadados dbBingo — Evidência DB-001

O relatório `AUDITORIA_DATABASE_COMPLETA.txt.rpt` foi extraído em 2026-12-13 00:53:29.970. Seu SHA-256 é `62e8bd3414d5e0c6339d89552c16162e0b723e3b72b435f747cda4face474da3` (3.675.866 bytes; 1.688 linhas). O nome lógico reportado é `dbBingo`; a solicitação menciona o arquivo físico `vbBingo.mdf`, mas o relatório não fornece o caminho de `sys.database_files`, portanto a associação ainda não está comprovada.

O inventário contém 177 objetos listados no schema dbo e 1.279 colunas associadas a esses objetos. A consulta de colunas também retorna sete colunas de `dtproperties`, fora da lista dos 177 objetos, totalizando 1.286 linhas. Assim, as contagens agregadas do DDL `dbBingo.sql` (177 tabelas/1.279 colunas) coincidem com as do snapshot. A igualdade de contagens não substitui a comparação coluna a coluna. Os oito nomes com prefixo `view_` são declarados como `CREATE TABLE` no DDL; não devem ser tratados como views apenas pelo nome.

O cabeçalho registra compatibility level 80, collation `Latin1_General_CI_AS`, recovery SIMPLE, estado ONLINE, MULTI_USER e `is_read_only=0`. O status `READ-ONLY INVENTORY COMPLETED` descreve o método de extração, não a propriedade read-only do banco.

O relatório retorna uma PK clustered/unique e um default, ambos em `dtproperties`; zero FK, zero check constraints, zero rules, zero triggers, zero parâmetros de objetos, zero dependências e zero synonyms. As duas linhas de índice correspondem às colunas `id` e `property` do mesmo índice `pk_dtproperties`. Não há PK/FK/índice/default nas tabelas de negócio examinadas. A seção de definições contém somente o default constraint de `dtproperties`; nenhum corpo de `sp_SORTEIO` foi recuperado. O relatório é de metadados e não contém linhas de dados.

A estrutura de `BolasRodada` confirma cinco colunas NOT NULL; `Chave` não é IDENTITY e não possui DEFAULT, e `BolaNum` não é identity, calculada ou default. `GanhadoresRodada.Fl_Cancelada` é `char(10) NULL`, ao contrário de `BolasRodada.Fl_Cancelada int NOT NULL`. `Rodadas` tem 38 colunas, incluindo `Dt_FimRodada datetime NULL` e `Fl_Interrompida smallint NOT NULL`; `JOGADOR` tem 46 colunas, incluindo `PREMIOS money NOT NULL` e `PremioLiquido money NOT NULL`.

A análise detalhada, os limites e as pendências estão em [DBBINGO-SNAPSHOT-20261213.md](DBBINGO-SNAPSHOT-20261213.md). O parser reproduzível está em `tools/audit/parse_db_bingo_report.py`.

## Conclusões e pendências

1. Os DDLs não fornecem corpos T-SQL; o snapshot também não recupera o corpo de sp_SORTEIO (a seção de definições retorna apenas o default constraint de dtproperties).
2. Não há PK/FK/índices declarados nas tabelas de negócio examinadas; o único índice/PK inventariado pertence a dtproperties. A integridade pode depender de lógica externa, mas isso precisa de evidência.
3. A relação entre BolasRodada, Rodadas, Programacao e Rodada_Jogadas ainda não está formalmente garantida por constraints.
4. A persistência de bolas deve ser rastreada em consultas ADO, componentes COM, DLLs e fontes adicionais.
5. Cálculos financeiros exigem implementação original e fluxos de atualização, não apenas nomes e tipos das colunas.
