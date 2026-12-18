# REV32-BM — SQLSRV32.DLL: driver ODBC Microsoft SQL Server

Data: 2026-12-18  
Branch: decompiler  
Arquivo: decompiler/MDAC_TYP_extraido/internos/externo/mdacone/SQLSRV32.DLL

## 1. Custódia e identidade

- Tamanho: 520.464 bytes.
- Git blob SHA-1: f14354e4939d20d680f1b7972d4e0004b8b17e23.
- SHA-256: 9da99f3d542674caa1ce7e476bc30c329ac70f455b37b94dce539b7a0aca3a6d.
- PE32 x86; ImageBase 0x41230000; EntryPoint RVA 0x1000.
- Timestamp PE: 1999-10-22 23:50:36 UTC.
- Version resource: Microsoft SQL Server ODBC Driver, FileVersion/ProductVersion 3.70.0820, Microsoft Corporation.
- A cópia de trabalho tem o mesmo SHA-256 do original.

## 2. Execução REA/Ghidra

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50329413069
- Run: 50329413069; job: 155252809529; conclusão: success.
- Artefato: 17241408895; nome: rea-sqlsrv32-rev32-bm-50329413069-1.
- SHA-256 do ZIP: cdd7dfb34d3306456b7057023f0b8a632f56d12cb72caa7d4c7211a38cd319ea.
- REA 7.1.0; Ghidra 12.2; JDK 25.
- Inventário: 830 procedimentos; 2.841 strings.
- Decompile-all: 830 selecionados; 629 pseudocódigos gravados; 200 externos; 1 falha; 0 restantes.
- Cobertura bruta de pseudocódigo: 629/830 = 75,78%. Não representa equivalência funcional.
- A única falha de decompilação é no bloco switchD_4123b922::caseD_b, endereço 0x4123BABF; Ghidra reportou erro de ajuste de varnodes. Os demais pseudocódigos foram exportados.
- Exportações PE: 88.

## 3. Importações e exportações

Imports:
- SQLWOA.dll: 23 funções de interface/wizard;
- MSVCRT.dll: 59 funções;
- KERNEL32.dll: 77 funções;
- USER32.dll: 28 funções;
- ADVAPI32.dll: Registro;
- VERSION.dll: leitura de version resources;
- NETAPI32.dll: Netbios;
- OLEAUT32.dll: VarR8FromStr.

Exports relevantes:
- SQLDriverConnectW;
- SQLConnectW;
- SQLBrowseConnectW;
- SQLExecDirectW;
- SQLExecute;
- SQLFetch;
- SQLGetData;
- SQLGetInfoW;
- SQLGetFunctions;
- SQLSetConnectAttrW;
- SQLGetConnectAttrW;
- SQLDisconnect;
- SQLFreeStmt;
- SQLBindParameter;
- SQLGetTypeInfoW;
- SQLColumnsW;
- SQLTables;
- SQLStatisticsW;
- SQLSpecialColumnsW;
- ConfigDSNW e ConfigDriverW;
- BCP_init, BCP_bind, BCP_colfmt, BCP_sendrow, BCP_exec, BCP_done e demais BCP_*.

A DLL é o driver ODBC SQL Server, não o Driver Manager ODBC32.DLL. Ela exporta as funções que o Jet 4.0 resolve dinamicamente através de ODBC32.DLL.

## 4. Versão e época

O recurso de versão declara:
- FileDescription: Microsoft SQL Server ODBC Driver;
- ProductName: Microsoft SQL Server;
- FileVersion: 3.70.0820;
- ProductVersion: 3.70.0820;
- Copyright Microsoft Corporation 1990–1999.

O arquivo também contém a chave de Registro MSSQLServer_70 e o nome SQLServerDriver##TEMPDSN. Isso é consistente com o driver ODBC da geração SQL Server 7.0 distribuído no pacote MDAC 2.50.4403.12.

## 5. APIs de conexão e autenticação

### SQLDriverConnectW — 0x41232532

A implementação:
1. recebe HDBC, HWND, string de conexão, comprimento, buffer de saída, capacidade, comprimento retornado e modo de conclusão;
2. aloca uma estrutura de conexão;
3. chama FUN_4123271E para analisar a string;
4. inicializa o estado e os atributos com FUN_412329A5;
5. pode abrir a caixa ConnectDlgProc quando o modo/flags exigem interação;
6. encaminha para FUN_41235B66 para concluir a conexão;
7. retorna SQLRETURN e, quando solicitado, o tamanho da string de saída.

O caminho confirma que o driver recebe uma string de conexão ODBC e processa os atributos antes de iniciar a conexão.

### SQLConnectW — 0x412773C9

Recebe separadamente:
- nome do DSN/servidor;
- login ID;
- senha.

Portanto, o driver oferece tanto a interface de string SQLDriverConnectW quanto a interface SQLConnectW com usuário e senha em argumentos separados.

### SQLBrowseConnectW — 0x4127764C

Implementa conexão interativa/por etapas:
- analisa os atributos já informados;
- identifica os campos que ainda faltam;
- consulta a configuração do cliente;
- carrega a biblioteca de rede selecionada;
- pode enumerar servidores através de ConnectionServerEnumW.

## 6. Parser da string — FUN_4123271E

O parser:
- percorre a string Unicode;
- separa atributos por ponto e vírgula;
- separa chave e valor por '=' ;
- compara as chaves sem diferenciar maiúsculas/minúsculas;
- aceita valores delimitados por chaves { ... };
- usa uma tabela estática de 36 entradas;
- grava cada valor em uma estrutura de atributos com stride 0x20C;
- limita a cópia do valor a aproximadamente 0x208 caracteres;
- sinaliza erro quando encontra atributo não aceito pela máscara fornecida ou sintaxe inválida.

### Tabela estática exata — 36 entradas

A tabela foi lida diretamente do arquivo original, VA 0x4128E740, com 36 registros de 0x2C bytes. Os IDs abaixo são os gravados no campo final de cada registro.

| Índice | Chave | ID | Observação |
|---:|---|---:|---|
| 0 | SaveFile | 0 | |
| 1 | FileDSN | 1 | |
| 2 | DSN | 2 | |
| 3 | Description | 3 | |
| 4 | DRIVER | 4 | |
| 5 | SERVER | 5 | |
| 6 | UID | 6 | usuário/login |
| 7 | PWD | 7 | senha |
| 8 | APP | 8 | |
| 9 | WSID | 9 | |
| 10 | DATABASE | 10 | |
| 11 | LANGUAGE | 11 | |
| 12 | Network | 12 | |
| 13 | Address | 13 | |
| 14 | AutoTranslate | 14 | |
| 15 | QueryLog_On | 15 | |
| 16 | QueryLogFile | 16 | |
| 17 | QueryLogTime | 17 | |
| 18 | StatsLog_On | 18 | |
| 19 | StatsLogFile | 19 | |
| 20 | Trusted_Connection | 20 | autenticação integrada |
| 21 | Regional | 21 | |
| 22 | UseProcForPrepare | 22 | |
| 23 | Fallback | 23 | |
| 24 | QuotedId | 24 | |
| 25 | AnsiNPW | 25 | |
| 26 | AttachDBFileName | 26 | |
| 27 | DESC | 3 | alias de Description |
| 28 | Net | 12 | alias de Network |
| 29 | Addr | 13 | alias de Address |
| 30 | OemToAnsi | -2 | atributo especial |
| 31 | TranslationName | -2 | atributo especial |
| 32 | TranslationOption | -2 | atributo especial |
| 33 | TranslationDLL | -2 | atributo especial |
| 34 | FastConnectOption | -2 | atributo especial |
| 35 | (vazio) | 0 | sentinela |

O arquivo de readback reproduzível está em `decompiler/33_ALTERACONFIG/sqlsrv32_keyword_table.py`; artefato do workflow REV32-BM2: 17242042949, SHA-256 `968e1c6587e214b5f2b625aef35d7f8ef732f5dd232ca871e0d2669f2ac324e4`.

SQLDriverConnectW chama o parser com máscara 0x07FFFFF7. SQLBrowseConnectW usa máscaras diferentes conforme o estado da conexão. ConfigDSNW usa a mesma rotina com uma máscara restrita.

## 7. Atributos de conexão identificados

Strings UTF-16 e inicialização de defaults confirmam os seguintes nomes:

| Atributo | Uso observado |
|---|---|
| DRIVER | seleção do driver |
| SERVER / Server | servidor SQL Server |
| DATABASE / Database | banco de dados padrão |
| LANGUAGE / Language | idioma de mensagens |
| Network | biblioteca/caminho de rede |
| Address | endereço de rede |
| Trusted_Connection | autenticação integrada |
| AutoTranslate | tradução/conversão de caracteres |
| QuotedId | comportamento de identificadores entre aspas |
| AnsiNPW | opções ANSI para NULL/padding/warnings |
| Regional | comportamento regional |
| UseProcForPrepare | política de preparação de comandos |
| Fallback | servidor alternativo/fallback |
| AttachDBFileName | arquivo de banco a anexar |
| QueryLog_On / QueryLogFile / QueryLogTime | logging de consultas |
| StatsLog_On / StatsLogFile | logging de estatísticas |
| OemToAnsi | conversão OEM/ANSI |
| TranslationName / TranslationOption / TranslationDLL | tradutor ODBC |
| FastConnectOption | opção de conexão rápida |
| FileDSN / Description / LastUser | metadados DSN |
| DBNMPNTW / oDSQUERY | bibliotecas/seleção de rede e descoberta |

A tela de configuração também mostra:
- autenticação SQL Server com login ID e senha;
- opção Use Integrated Security;
- seleção de banco padrão;
- Attach Database Filename;
- servidor de failover;
- idioma de mensagens;
- configuração da biblioteca de rede;
- log de estatísticas do driver.

UID e PWD aparecem explicitamente na tabela estática do parser, com IDs 6 e 7. Além disso, SQLConnectW recebe login e senha separadamente. Assim, os dois caminhos de autenticação estão cobertos: atributos UID/PWD em SQLDriverConnectW e parâmetros separados em SQLConnectW.

## 8. Defaults, DSN e Registro

### FUN_412329A5

Carrega valores de configuração/DSN para:
- LastUser;
- Database (default "(Default)");
- Language (default "(Default)");
- Server;
- QueryLogFile;
- StatsLogFile;
- QueryLog_On;
- StatsLog_On;
- QueryLogTime (default 30000);
- Regional;
- Trusted_Connection;
- UseProcForPrepare;
- Fallback;
- QuotedId;
- AnsiNPW;
- AttachDBFileName;
- Description;
- AutoTranslate.

### FUN_41232D6B

Abre chaves sob HKEY_LOCAL_MACHINE e lê configurações do cliente SQL Server e ODBC.INI. O código usa a chave SOFTWARE\Microsoft\MSSQLServer\Client\ConnectTo para obter configurações padrão de servidor/rede.

### FUN_41232E9B

Interpreta a configuração ConnectTo, separa servidor e banco padrão e grava os valores no estado de conexão.

### ConfigDSNW — 0x41287C48

- analisa atributos do DSN com FUN_4123271E;
- carrega defaults com FUN_412329A5;
- consulta ODBC.INI e o Registro;
- configura o DSN;
- pode validar/testar a conexão e liberar os handles.

## 9. Evidências específicas de SQL Server

O driver contém mensagens e rotinas que confirmam o protocolo e o serviço:
- "Neither DSN nor SERVER keyword supplied";
- "SQL Server does not exist or access denied";
- "Access to database configured in the DSN has been denied";
- "Cannot initialize SSPI package";
- "Communication link failure";
- "Protocol error in TDS stream";
- "TDS buffer length too large";
- "Connected to backup server".

Consultas internas incluem:
- exec sp_server_info;
- select db_name();
- consultas a master..sysdatabases;
- consultas a master.dbo.syscharsets;
- consultas a master..syslanguages.

O driver também exporta a família BCP_* para operações de bulk copy.

## 10. Relação com a configuração do SORTEIO

A cadeia de contratos disponível:
1. AlteraConfig grava Nm_Server, Nm_Database, User, Password e StrConexao no Registro, no AppName selecionado LOTO/LOTOMANIA.
2. Sorteio.IniVarConexao lê essas chaves e, quando StrConexao está vazia, monta a string `driver={SQL SERVER};server=...;UID=...;PWD=...;database=...`.
3. Main configura Provider=`SQLOLEDB`, atribui StrConexao a ConnectionString e chama ADO Connection.Open.
4. Separadamente, o MDAC contém um caminho ODBC: MSJET40 carrega ODBC32; ODBC32 resolve DRIVER/DSN; o driver ODBC SQL Server registrado é SQLSRV32.DLL.

Os itens 1–3 são a cadeia do aplicativo. O item 4 é uma capacidade ODBC do MDAC e não deve ser confundido com o caminho ADO do Main.

Formato candidato compatível com os componentes encontrados:
`ODBC;DRIVER=SQL Server;SERVER=<Nm_Server>;DATABASE=<Nm_Database>;UID=<User>;PWD=<Password>`

Alternativa com DSN:
`ODBC;DSN=<DSN_SQLSERVER>;UID=<User>;PWD=<Password>`

Alternativa com autenticação integrada:
`ODBC;DRIVER=SQL Server;SERVER=<Nm_Server>;DATABASE=<Nm_Database>;Trusted_Connection=Yes`

São modelos de estrutura compatíveis com o driver, não reprodução certificada da string gerada pelo executável. O valor real ainda precisa ser recuperado de AlteraConfig/StrConexao e dos campos do contexto DAO. Não assumir que o sistema usa autenticação integrada só porque o driver oferece essa opção.

## 11. Testes e limites

**PASS**
- hash de origem/cópia coincidentes;
- versão 3.70.0820 recuperada do recurso PE;
- inventário de imports/exports;
- SQLDriverConnectW, SQLConnectW e SQLBrowseConnectW decompilados;
- parser de atributos e leitura de DSN/Registro recuperados;
- atributos de conexão, autenticação integrada, rede e banco padrão documentados;
- operações de metadados e BCP identificadas.

**PENDENTE**
- uma função não decompilada (0x4123BABF);
- confirmar os valores exatos de UID/PWD na string gerada pelo aplicativo;
- provar que a instância do SORTEIO usa SQLSRV32.DLL, e não apenas que o pacote/Jet oferece esse driver;
- analisar ODBCJT32.DLL para separar a rota Access/Jet.

**Não executado**
- LoadLibrary da DLL;
- ConfigDSNW/ConfigDriverW;
- SQLDriverConnectW/SQLConnectW;
- autenticação;
- conexão ao servidor;
- execução de SQL ou BCP;
- gravação no Registro/ODBC.INI.

Estado REV32-BM: CONCLUÍDO para a identidade/contrato estático do driver SQL Server; PARCIAL para a confirmação da configuração concreta do SORTEIO.

## 12. Próximo marco — REV32-BN (ODBCJT32.DLL)

1. analisar ODBCJT32.DLL e sua versão;
2. distinguir o driver Jet/Access da rota SQLSRV32;
3. mapear os drivers instalados e as strings que cada um aceita;
4. retornar ao fluxo AlteraConfig → StrConexao → Jet → SQLDriverConnectW;
5. documentar qual caminho é efetivamente escolhido para dbBINGO.


## 13. Estado da string concreta do aplicativo

A busca recursiva na branch decompiler não encontrou arquivo `meta.ini` nem outro `.ini` versionado. A busca textual também não encontrou um literal `DRIVER=SQL Server`, `StrConexao` ou `[Nm_Server]` em arquivos de texto do repositório. Os nomes de campos e marcadores foram recuperados da lógica de AlteraConfig, mas o valor real de StrConexao não está preservado como arquivo nesta branch.

Consequência: a forma `ODBC;DRIVER=SQL Server;SERVER=...;DATABASE=...;UID=...;PWD=...` é compatível com todos os contratos recuperados, mas permanece uma reconstrução candidata até que a meta.ini original ou o valor armazenado de StrConexao seja disponibilizado/recuperado. Não fixar esse modelo como configuração efetiva da instalação.
