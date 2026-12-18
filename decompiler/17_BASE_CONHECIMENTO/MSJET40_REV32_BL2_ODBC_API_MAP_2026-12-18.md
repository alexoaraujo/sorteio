# REV32-BL2 — tabela dinâmica de APIs ODBC do MSJET40.DLL

Data: 2026-12-18  
Branch: decompiler  
Arquivo: MSJET40.DLL  
SHA-256 da origem: 35b753fc7fd07db2337dc2e2f4e8e2e29d647e1d172a533358b2395aff580d07

## 1. Execução e custódia

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50328812598
- Run: 50328812598; job: 155250732023; conclusão: success.
- Artefato: 17240498070; nome: msjet40-rev32-bl2-odbc-table-50328812598-1.
- SHA-256 do ZIP: c1608a2a58d4c488175b851e3f430930a3bb6683a8ad2dba636bea1b0caf0d8b.
- Parser estático Python/pefile; nenhum DLL foi carregado.
- As duas tabelas foram decodificadas: 20 + 17 = 37 entradas.
- Todos os 37 slots globais têm valor inicial zero no arquivo; são preenchidos por GetProcAddress durante a inicialização.

## 2. Estrutura do resolvedor

FUN_1B0DC0CD carrega ODBC32.DLL e percorre:
- tabela A: VA 0x1B072B80 até 0x1B072C20, 20 pares;
- tabela B: VA 0x1B072C20 até o literal "odbcapi.txt" em 0x1B072CA8, 17 pares.

Cada par contém:
1. endereço do slot global que receberá o ponteiro da API;
2. endereço do nome exportado a resolver.

O loader chama GetProcAddress para cada nome e grava o resultado no slot global. Isso fecha a relação entre strings de API, variáveis DAT_1B162xxx e callsites no pseudocódigo.

## 3. Tabela A — 20 APIs

| API | Slot global |
|---|---|
| SQLAllocConnect | 0x1B162F0C |
| SQLAllocEnv | 0x1B162F28 |
| SQLAllocStmt | 0x1B162F30 |
| SQLCancel | 0x1B162EC4 |
| SQLDescribeColW | 0x1B162F08 |
| SQLDisconnect | 0x1B162EF8 |
| SQLErrorA | 0x1B162EDC |
| SQLErrorW | 0x1B162ED8 |
| SQLExecDirectW | 0x1B162EBC |
| SQLExecute | 0x1B162EFC |
| SQLFetch | 0x1B162F2C |
| SQLFreeConnect | 0x1B162F04 |
| SQLFreeEnv | 0x1B162EC8 |
| SQLFreeStmt | 0x1B162F20 |
| SQLNumResultCols | 0x1B162ED0 |
| SQLPrepareW | 0x1B162F38 |
| SQLRowCount | 0x1B162ED4 |
| SQLSetParam | 0x1B162EE4 |
| SQLTransact | 0x1B162EB4 |
| SQLBindParameter | 0x1B162F34 |

## 4. Tabela B — 17 APIs

| API | Slot global |
|---|---|
| SQLColumnsW | 0x1B162F40 |
| SQLDriverConnectW | 0x1B162F1C |
| SQLGetData | 0x1B162F14 |
| SQLGetFunctions | 0x1B162ECC |
| SQLGetInfoW | 0x1B162EB8 |
| SQLGetStmtOption | 0x1B162F3C |
| SQLGetTypeInfo | 0x1B162EE8 |
| SQLMoreResults | 0x1B162F00 |
| SQLParamData | 0x1B162F10 |
| SQLPutData | 0x1B162F24 |
| SQLSetConnectOption | 0x1B162F44 |
| SQLSetStmtOption | 0x1B162EEC |
| SQLSpecialColumnsW | 0x1B162EC0 |
| SQLStatisticsW | 0x1B162F18 |
| SQLTables | 0x1B162EF0 |
| SQLColAttributes | 0x1B162EF4 |
| SQLSetConnectAttrW | 0x1B162EE0 |

## 5. Callers confirmem as operações ODBC

A busca dos slots globais nos 3.677 pseudocódigos exportados localizou:

| API | Funções/callsites recuperados |
|---|---|
| SQLAllocEnv | FUN_1B0DC02D |
| SQLAllocConnect | FUN_1B0DDD06 |
| SQLAllocStmt | FUN_1B0DDDAF |
| SQLDriverConnectW | FUN_1B0DAFCA, FUN_1B0DB133 |
| SQLDisconnect | FUN_1B0DAD3B |
| SQLFreeConnect | FUN_1B0DAD3B |
| SQLExecDirectW | FUN_1B0DDE21 |
| SQLPrepareW | FUN_1B0DDF8D |
| SQLExecute | FUN_1B0DE074 |
| SQLFetch | FUN_1B0DE2E4, FUN_1B0DE3CE |
| SQLGetData | FUN_1B0DE4F7 |
| SQLBindParameter | FUN_1B0DE49D |
| SQLNumResultCols | FUN_1B0DE212 |
| SQLRowCount | FUN_1B0EF810 |
| SQLTransact | FUN_1B0DA654 |
| SQLGetInfoW | FUN_1B0DC1C2, FUN_1B0DE65C |
| SQLGetFunctions | FUN_1B0E35BA |
| SQLGetTypeInfo | FUN_1B0DE736, FUN_1B0E8EAA |
| SQLDescribeColW | FUN_1B0DDF56 |
| SQLColumnsW | FUN_1B0DE970 |
| SQLTables | FUN_1B0DE7E6 |
| SQLStatisticsW | FUN_1B0DEAD7 |
| SQLSpecialColumnsW | FUN_1B0DE8A7 |
| SQLColAttributes | FUN_1B0E37D9 |
| SQLCancel | múltiplas rotinas de operação assíncrona/cancelamento |
| SQLFreeStmt | múltiplas rotinas de execução, fetch e limpeza |
| SQLSetConnectOption | FUN_1B0DC0CD, FUN_1B0DB36F, FUN_1B0DB8D0, FUN_1B0DA630, FUN_1B0DDD06 |
| SQLSetConnectAttrW | FUN_1B0DB133 |
| SQLErrorW | FUN_1B0DC1C2, FUN_1B0E45C6 |
| SQLGetStmtOption / SQLSetStmtOption | FUN_1B0DDD59 |

SQLErrorA e SQLSetParam estão na tabela de resolução, mas não apareceu callsite direto no pseudocódigo exportado. Isso não significa que nunca sejam usados: podem ser caminhos alternativos, indiretos ou não alcançados pela cobertura de pseudocódigo.

## 6. Conexão, consulta, leitura e encerramento

### Abertura de conexão
- FUN_1B0DDD06 aloca o handle com SQLAllocConnect e configura o timeout.
- FUN_1B0DAFCA chama SQLDriverConnectW no caminho geral.
- FUN_1B0DB133 chama SQLDriverConnectW no caminho específico do driver Jet/ISAM e configura atributos adicionais.
- FUN_1B0E8DCA consulta SQLGetInfoW e reconhece "Microsoft SQL Server" e "SQL Server".

### SQL e execução
- FUN_1B0DDE21 usa SQLExecDirectW.
- FUN_1B0DDF8D usa SQLPrepareW.
- FUN_1B0DE074 usa SQLExecute.
- FUN_1B0DE49D usa SQLBindParameter.
- FUN_1B0DE686 usa SQLParamData.
- FUN_1B0EE079 usa SQLPutData.

### Leitura de resultados
- FUN_1B0DE2E4/FUN_1B0DE3CE usam SQLFetch.
- FUN_1B0DE4F7 usa SQLGetData.
- FUN_1B0DE212 usa SQLNumResultCols.
- FUN_1B0EF810 usa SQLRowCount.
- FUN_1B0DDF56 usa SQLDescribeColW.

### Encerramento
- FUN_1B0DAD3B chama SQLDisconnect e SQLFreeConnect.
- SQLFreeStmt/SQLFreeEnv aparecem em outras rotinas de limpeza.

## 7. Opções ODBC identificadas por valor

Os argumentos numéricos passados a SQLSetConnectOption correspondem aos valores ODBC 2.x:

| Hex | Decimal | Constante | Uso observado |
|---:|---:|---|---|
| 0x65 | 101 | SQL_ACCESS_MODE | FUN_1B0DB36F/FUN_1B0DB8D0 passam param&1 |
| 0x67 | 103 | SQL_LOGIN_TIMEOUT | FUN_1B0DDD06 passa DAT_1B11DF9C |
| 0x68 | 104 | SQL_OPT_TRACE | FUN_1B0DC0CD passa 1 |
| 0x69 | 105 | SQL_OPT_TRACEFILE | FUN_1B0DC0CD passa "odbcapi.txt" |

Os valores 101–105 correspondem aos nomes definidos no cabeçalho ODBC (SQL_ACCESS_MODE, SQL_AUTOCOMMIT, SQL_LOGIN_TIMEOUT, SQL_OPT_TRACE e SQL_OPT_TRACEFILE). <Cite refs={["turn455267search0","turn455267search1","turn455267search9"]}/>

A rotina FUN_1B0DC0CD configura o tracefile "odbcapi.txt" e ativa SQL_OPT_TRACE depois de resolver as APIs ODBC. A chamada está no caminho de inicialização do ODBC; o arquivo de trace é uma saída potencial do Driver Manager, não foi criado nesta auditoria.

## 8. Relação com AlteraConfig e dbBINGO

A compatibilidade entre campos é direta em nível de nome:
- AlteraConfig Nm_Server ↔ Jet/ODBC SERVER=;
- Nm_Database ↔ DATABASE=;
- User ↔ UID=;
- Password ↔ PWD=;
- StrConexao ↔ string ODBC; que é analisada por MSJET40.

Isso demonstra que o Jet 4.0 consegue receber uma string com os campos que AlteraConfig armazena e passá-la ao Driver Manager. Ainda é necessário recuperar o texto exato montado por AlteraConfig e comprovar que o driver selecionado é SQL Server para a instalação concreta.

Formato candidato, apenas como hipótese de estrutura e não como string validada:
`ODBC;DRIVER=SQL Server;SERVER=<Nm_Server>;DATABASE=<Nm_Database>;UID=<User>;PWD=<Password>`

O nome do driver deve corresponder ao driver registrado no ambiente MDAC. O DSN pode ser usado em vez de DRIVER/SERVER, e as opções adicionais dependem do provider.

## 9. Conclusão

REV32-BL2 fecha a tabela de APIs: MSJET40.DLL carrega ODBC32.DLL, resolve 37 funções por nome, aloca handles, chama SQLDriverConnectW, executa comandos SQL, lê resultados, consulta metadados e desconecta. O código reconhece o driver SQL Server e tem uma rota separada para Jet/ISAM.

Isso confirma suporte real a SQL Server via ODBC dentro do Jet 4.0. Não confirma, por si só, que o executável SORTEIO use o driver SQL Server para dbBINGO em toda instalação; a confirmação final depende da string StrConexao e dos valores concretos passados ao caminho geral.

Nenhuma conexão real, SQLDriverConnectW, consulta, alteração de dados ou execução do DLL foi realizada.

Estado REV32-BL2: CONCLUÍDO para a tabela de ponteiros ODBC e callsites estáticos.

## 10. Próximo marco — REV32-BM

1. analisar SQLSRV32.DLL e identificar versão, imports/exports e strings de conexão aceitas;
2. analisar ODBCJT32.DLL para separar a rota Jet/ISAM da rota SQL Server;
3. rastrear o valor efetivo de StrConexao produzido por AlteraConfig;
4. ligar o valor efetivo aos campos SERVER, DATABASE, UID e PWD lidos pelo Jet;
5. confirmar se o destino do executável é dbBINGO sem abrir uma conexão nem alterar dados.
