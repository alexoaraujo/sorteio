# REV32-BN — ODBCJT32.DLL: driver ODBC Jet/Access e ISAM

Data: 2026-12-18  
Branch: decompiler  
Arquivo: decompiler/MDAC_TYP_extraido/internos/externo/mdacone/ODBCJT32.DLL

## 1. Custódia e identidade

- Tamanho: 270.608 bytes.
- Git blob SHA-1: 4c74d290f0a722eb16dbdcd533191d091cdeeeba.
- SHA-256: 20a44954150559ef0ed89fd05a148c26d3ff395c3c3e8e84192350f409b04ae8.
- PE32 x86; ImageBase 0x1F8F0000; EntryPoint RVA 0xB5B2.
- Timestamp PE: 1999-08-08 10:15:39 UTC.
- FileDescription: Microsoft ODBC Desktop Driver Pack 3.5.
- FileVersion: 4.0.4403.2; ProductVersion: 4.00.4403.2.
- A cópia de trabalho coincide com o original.

## 2. Execução REA/Ghidra

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50330524577
- Run: 50330524577; job: 155256653606; conclusão: success.
- Artefato: 17242586287; nome: rea-odbcjt32-rev32-bn-50330524577-1.
- SHA-256 do ZIP: 2914ad27c31999579bd6c1ee7b1978fbc64dd0948e5e2fb6198d30f65bbcb6b4.
- REA 7.1.0; Ghidra 12.2; JDK 25.
- Inventário: 790 procedimentos; 3.715 strings.
- Decompile-all: 790 selecionados; 570 pseudocódigos gravados; 220 externos; zero falhas; zero restantes.
- Cobertura bruta de pseudocódigo: 570/790 = 72,15%. Não equivale a recuperação funcional completa.
- Exports PE: 76.

## 3. Imports e exports

Imports:
- MSVCRT.dll;
- KERNEL32.dll;
- ADVAPI32.dll;
- USER32.dll;
- GDI32.dll;
- msjet40.dll: 42 funções importadas por ordinal;
- mswstr10.dll: ordinal 3;
- comdlg32.dll.

A dependência direta de MSJET40.DLL por 42 ordinais comprova que ODBCJT32 é um provider/driver de desktop que usa o mecanismo Jet.

Exports relevantes:
- SQLDriverConnectW;
- SQLConnectW;
- SQLDisconnect;
- SQLAllocConnect/SQLAllocEnv/SQLAllocStmt;
- SQLExecDirectW/SQLExecute/SQLFetch/SQLGetData;
- SQLGetInfoW/SQLSetConnectAttrW/SQLGetConnectAttrW;
- ConfigDSN, ConfigDSNW, ConfigDSNExW, ConfigDriverW;
- funções de configuração e diálogos do driver.

## 4. Formatos atendidos

Strings e recursos identificam os drivers instaláveis:
- Microsoft Access Driver (*.mdb);
- Microsoft FoxPro Driver (*.dbf);
- Microsoft Paradox Driver (*.db);
- Microsoft dBase Driver (*.dbf);
- Microsoft Excel Driver (*.xls);
- Microsoft Text Driver (*.txt; *.csv).

O arquivo declara Microsoft ODBC Desktop Driver Pack 3.5. Isso identifica a família de providers de dados desktop/ISAM, não o driver SQL Server.

## 5. DSN, credenciais e Registro

Strings encontradas:
- `DSN=%s;`
- `UID=%s;`
- `PWD=%s;`
- `DSN=%*.*s;UID=%*.*s;PWD=%*.*s;`
- `PWD=%s;`
- `FILEDSN`
- `ODBC.INI`
- `ODBCINST.INI`
- `SOFTWARE\\ODBC\\ODBC.INI\\%s`
- `SOFTWARE\\ODBC\\ODBC.INI\\%s\\Engines\\%s`
- `SOFTWARE\\Microsoft\\Jet\\3.5\\Engines`

O driver mantém contador de DSNs voláteis em:
`SOFTWARE\\ODBC\\Brazos volatile counter`

O literal "Temporary (volatile) Jet DSN for process ... Thread ... DBC ..." indica criação de DSN temporário associada a processo, thread e handle de conexão. Isso é mecanismo interno do provider; não é o DSN dbBINGO.

## 6. SQLDriverConnectW e SQLConnectW

### SQLDriverConnectW — 0x1F8F8C1C

É um wrapper curto que chama FUN_1F8F72A7, passando HDBC, janela, string de conexão e buffers de saída. A rotina de dispatcher lida com opções específicas do Jet e operações de administração de banco.

### SQLConnectW — 0x1F8F7116 → FUN_1F8F7137

A rotina:
- usa DSN "Default" quando o nome recebido está vazio;
- copia DSN, UID e PWD para buffers internos;
- limpa dados de conexão anteriores;
- grava as opções no contexto;
- chama o dispatcher FUN_1F8F72A7.

Isso confirma que o provider Jet recebe DSN, usuário e senha, mas não o torna o provider de SQL Server.

### FUN_1F8F72A7 — dispatcher de operações Jet

O dispatcher reconhece operações:
- CREATE_DB;
- CREATE_DBV2/V3/V4;
- CREATE_SYSDB;
- REPAIR_DB;
- COMPACT_DB.

Esses comandos são operações específicas de criação, reparo e compactação de arquivos Jet/Access. O código também usa o usuário Jet "admin" como default em um dos caminhos de segurança de workgroup.

## 7. Relação com MSJET40 e SQLSRV32

A arquitetura fica separada em três componentes:

1. **MSJET40.DLL** — motor Jet 4.0 e cliente ODBC. Carrega ODBC32.DLL, resolve SQLDriverConnectW/SQLExecDirectW e detecta o driver "Microsoft SQL Server"/"SQL Server".
2. **SQLSRV32.DLL** — driver ODBC específico do SQL Server, versão 3.70.0820. Recebe DRIVER/SERVER/DATABASE/UID/PWD e fala com SQL Server.
3. **ODBCJT32.DLL** — driver ODBC para Access/Jet e outros formatos desktop/ISAM. Importa 42 ordinais de MSJET40.DLL e oferece DSN/credenciais para esses arquivos.

Portanto, ODBCJT32.DLL não é o driver a selecionar para conectar dbBINGO no SQL Server. A presença dela no pacote MDAC não significa que o SORTEIO use Access como banco principal. A rota SQL Server passa pelo Jet como cliente ODBC e pelo driver SQLSRV32.DLL.

## 8. Conclusão

REV32-BN confirma que ODBCJT32 é um provider desktop/ISAM separado. Ele atende Access, FoxPro, Paradox, dBase, Excel e Text e usa MSJET40.DLL. A rota SQL Server foi identificada separadamente em SQLSRV32.DLL.

O pacote MDAC 2.50.4403.12 contém ambos, mas a configuração concreta do SORTEIO deve selecionar "SQL Server" para a rota dbBINGO, não "Microsoft Access Driver (*.mdb)".

A string candidata compatível com a rota SQL Server permanece:
`ODBC;DRIVER=SQL Server;SERVER=<Nm_Server>;DATABASE=<Nm_Database>;UID=<User>;PWD=<Password>`

O valor efetivo de StrConexao não foi encontrado na branch; não existe meta.ini versionado. O modelo acima é compatibilidade de contrato, não valor extraído da instalação original.

## 9. Testes e limites

**PASS**
- hash de origem/cópia;
- versão 4.0.4403.2;
- 790 procedimentos catalogados;
- 570 pseudocódigos, 220 externos, zero falhas;
- importação de 42 ordinais de MSJET40.DLL;
- drivers Access/FoxPro/Paradox/dBase/Excel/Text identificados;
- DSN, UID, PWD, FILEDSN e DSN volátil identificados;
- SQLDriverConnectW e SQLConnectW decompilados.

**Não executado**
- ativação de ODBCJT32.DLL;
- SQLDriverConnectW/SQLConnectW;
- leitura/escrita de arquivos Access;
- acesso ao Registro;
- conexão com banco;
- execução SQL.

Estado REV32-BN: CONCLUÍDO para inventário e separação de provider Jet/ISAM versus SQL Server.

## 10. Próximo marco — REV32-BO (ODBC32.DLL Driver Manager)

1. analisar ODBC32.DLL para confirmar seleção/carregamento de SQLSRV32.DLL versus ODBCJT32.DLL;
2. rastrear como o Driver Manager normaliza DSN/DRIVER/UID/PWD;
3. fechar a cadeia MSJET40 → ODBC32 → SQLSRV32;
4. voltar ao fluxo de AlteraConfig e recuperar a string efetiva, se existir em outro artefato/checkpoint;
5. manter pendente a validação de dbBINGO até obter o valor original de StrConexao.
