# MDAC_TYP — inventário estático de drivers ODBC e Jet

Data: 2026-12-18  
Branch: decompiler  
Origem: decompiler/MDAC_TYP_extraido/internos/externo/mdacone/

## 1. Versão do pacote

O arquivo MDACONE.INF declara:
- REGMDACVERSION "2.50.4403.12";
- inclusão de MSJET40.DLL, MSJTES40.DLL, MSJINT40.DLL, MSJTER40.DLL;
- inclusão de ODBC32.DLL, ODBCCP32.DLL, ODBCINST/ODBCINT e ODBCJT32.DLL;
- inclusão de SQLSRV32.DLL e bibliotecas DBMS associadas.

Isso identifica o conjunto como um pacote MDAC 2.50.4403.12. O valor é o da configuração de instalação, não necessariamente a versão exata de cada DLL.

## 2. Drivers registrados por REDIST.RSP

| Nome do driver | DLL indicada | Interpretação |
|---|---|---|
| SQL Server | SQLSRV32.DLL | Driver ODBC para SQL Server |
| Microsoft Access Driver (*.mdb) | ODBCJT32.DLL | Driver ODBC Jet/Access |
| Microsoft Text Driver | ODBCJT32.DLL + ODTEXT32.DLL | Driver ISAM de texto |
| Microsoft Excel Driver | ODBCJT32.DLL + ODEXL32.DLL | Driver ISAM Excel |
| Microsoft dBase Driver | ODBCJT32.DLL + ODDBSE32.DLL | Driver ISAM dBase |
| Microsoft Paradox Driver | ODBCJT32.DLL + ODPDX32.DLL | Driver ISAM Paradox |
| Microsoft ODBC for Oracle | MSORCL32.DLL | Driver ODBC Oracle |

O pacote contém, portanto, rotas ODBC separadas para SQL Server e Access/Jet. A existência das duas não prova qual delas o SORTEIO seleciona.

## 3. DSN de exemplo no instalador

REDIST.RSP inclui:
`CONFIGDSN "SQL Server" "DSN=MQIS|Server=(Local)|Description=SQL Server|Database=MQIS||"`

Esse DSN é um exemplo/default de instalação do MDAC. Não deve ser confundido com dbBINGO nem tratado como a configuração real do sistema.

## 4. Arquivos relevantes preservados

| Arquivo | Tamanho | Git blob |
|---|---:|---|
| MSJET40.DLL | 1.495.312 | 43976737b27549dca0d35da6936628c863859814 |
| SQLSRV32.DLL | 520.464 | f14354e4939d20d680f1b7972d4e0004b8b17e23 |
| ODBC32.DLL | 217.360 | f6b9d0bdfd9d68716d9a8533b8d3b6fc1bcf7281 |
| ODBCJT32.DLL | 270.608 | 4c74d290f0a722eb16dbdcd533191d091cdeeeba |
| MSDART32.DLL | 24.848 | 891ec3c83498ebe4d57a7a17ee08124daa6714c0 |
| MSJTES40.DLL | 237.840 | 0044f8e51db040c42a83727c96bc910f7bf7c5e5 |
| MSJINT40.DLL | 151.824 | a0a64101054eb66f37fc536eac34c9170859ba7b |
| MSJTER40.DLL | 53.520 | 56b413ea6e55cd577a71f35eba6552f1ebeda180 |

## 5. Relação com a engenharia reversa do runtime

- MSVBVM60.DLL carrega VB5DB.DLL por LoadLibraryA/GetProcAddress ordinal 1.
- O runtime usa DAO.DBEngine.35/36 e interfaces Recordset/Field.
- O runtime reconhece strings com prefixo ODBC.
- O MDAC extraído contém SQLSRV32.DLL e ODBCJT32.DLL.

Essa combinação prova que o pacote de distribuição fornece componentes para Jet/Access e SQL Server/ODBC. Não prova que o fluxo de abertura de dados do SORTEIO use SQLSRV32.DLL; isso exige rastrear a chamada de conexão e o valor Connect/StrConexao até o driver efetivamente selecionado.

## 6. Próximos passos

1. concluir REA/Ghidra de MSJET40.DLL;
2. inspecionar SQLSRV32.DLL e ODBCJT32.DLL com o mesmo procedimento estático;
3. comparar os atributos de conexão que o runtime constrói com os nomes de driver/DSN do MDAC;
4. identificar se dbBINGO é aberto por DSN, Driver=SQL Server, ODBCDirect ou Jet/ODBC;
5. manter MQIS apenas como configuração de exemplo do instalador.
