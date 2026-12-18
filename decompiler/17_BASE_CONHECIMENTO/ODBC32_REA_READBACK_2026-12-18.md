# REV32-BO — ODBC32.DLL: Driver Manager e seleção de driver

Data: 2026-12-18  
Branch: decompiler  
Arquivo: decompiler/MDAC_TYP_extraido/internos/externo/mdacone/ODBC32.DLL

## 1. Custódia e identidade

- Tamanho: 217.360 bytes.
- Git blob SHA-1: f6b9d0bdfd9d68716d9a8533b8d3b6fc1bcf7281.
- SHA-256: 3c84f3ec4f2810b8b2745702ba3440975bc84a7ff52698d7dd9b4f7d140845e2.
- PE32 x86; ImageBase 0x1F7D0000; EntryPoint RVA 0x12D4.
- Timestamp PE: 1999-08-08 10:15:38 UTC.
- FileDescription: Microsoft Data Access - ODBC Driver Manager.
- FileVersion/ProductVersion: 3.520.4403.2.
- Original e cópia de trabalho têm o mesmo SHA-256.

## 2. Execução REA/Ghidra

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50331558268
- Run: 50331558268; job: 155260263100; conclusão: success.
- Artefato: 17242670687; nome: rea-odbc32-rev32-bo-50331558268-1.
- SHA-256 do ZIP: 775bb454db4997bdeaf1a1ad9e57d17d73281eefcb48c938cca94094311e8335.
- REA 7.1.0; Ghidra 12.2; JDK 25.
- Inventário: 828 procedimentos; 705 strings.
- Decompile-all: 828 selecionados; 655 pseudocódigos; 173 externos; zero falhas; zero restantes.
- Cobertura bruta de pseudocódigo: 655/828 = 79,11%.
- Exportações PE: 181.
- Imports: MSVCRT.dll, KERNEL32.dll, ADVAPI32.dll, USER32.dll, comdlg32.dll, COMCTL32.dll e SHELL32.dll.

## 3. O que o Driver Manager faz

ODBC32.DLL é o gerenciador ODBC. Ele não é o driver SQL Server nem o driver Access/Jet. Suas funções exportadas incluem SQLDriverConnectW, SQLConnectW, SQLBrowseConnectW, SQLDriversW, SQLDataSourcesW, SQLExecDirectW, SQLExecute, SQLFetch e demais APIs ODBC.

Ele lê ODBC.INI e ODBCINST.INI, consulta o Registro, resolve o nome do driver, carrega a DLL do driver e resolve os respectivos exports com GetProcAddress.

## 4. Resolução DSN/DRIVER — FUN_1F7D3DDA

A rotina resolve o driver em duas formas:

### Quando a string informa DSN

1. lê a seção "ODBC Data Sources" de ODBC.INI para o nome do DSN;
2. recupera o nome do driver associado;
3. lê a chave "Driver" na seção do driver em ODBCINST.INI;
4. retorna o caminho da DLL do driver.

### Quando a string informa DRIVER

1. usa o nome do driver como seção em ODBCINST.INI;
2. lê a chave "Driver";
3. retorna o caminho da DLL.

Também há um caminho de driver/DSN Default quando a conexão não fornece os campos esperados. A rotina usa FUN_1F7D1C2E para ler valores de ODBC.INI/ODBCINST.INI e consultar a configuração.

## 5. Carregamento da DLL — FUN_1F7D3BA9

A rotina:
- chama FUN_1F7D3DDA para resolver caminho e nome do driver;
- carrega a DLL com LoadLibraryEx(..., LOAD_WITH_ALTERED_SEARCH_PATH);
- aloca estrutura de módulo e handle;
- chama FUN_1F7D3EC4 para resolver os exports ODBC do driver;
- lê CPTimeout da seção do driver em ODBCINST.INI;
- mantém o módulo e sua tabela de funções em uma lista/cache por processo.

Isso demonstra que o Driver Manager não precisa importar SQLSRV32.DLL estaticamente. O driver é escolhido em tempo de execução conforme DSN/DRIVER e o registro ODBC.

## 6. Resolução de exports do driver — FUN_1F7D3EC4

- Testa se o driver oferece SQLConnectW.
- Resolve a tabela de funções ODBC com GetProcAddress.
- Prefere variantes Unicode terminadas em W quando disponíveis.
- Mantém fallback para funções ANSI quando necessário.
- Resolve dezenas de APIs, incluindo conexão, consulta, fetch, metadados, opções e limpeza.

O Driver Manager então encaminha as chamadas ao endereço resolvido no módulo do driver.

## 7. SQLDriverConnectW — fluxo do Driver Manager

Export: SQLDriverConnectW, VA 0x1F7D30B4.

O fluxo recuperado:
1. valida HDBC, HWND, comprimentos e modo de conclusão;
2. chama FUN_1F7D32C4 para interpretar a string e separar os atributos;
3. trata FILEDSN e SAVEFILE quando presentes;
4. chama FUN_1F7D3BA9 para resolver/carregar o driver;
5. chama FUN_1F7D3890 para montar a string normalizada destinada ao driver;
6. encaminha para a implementação SQLDriverConnectW do driver carregado;
7. copia a string de saída, comprimento e status de retorno;
8. libera buffers temporários e atualiza o estado do handle.

A função ANSI SQLDriverConnect também encaminha para a implementação Unicode do Driver Manager após conversão.

## 8. Montagem dos atributos — FUN_1F7D3890

A rotina monta a string que será passada ao driver, acrescentando os atributos disponíveis no contexto:

- DSN;
- FILEDSN;
- SAVEFILE;
- DRIVER;
- UID;
- PWD;
- lista de atributos adicionais recebidos.

Quando não existe DSN, pode construir DRIVER={nome do driver}; quando há DSN, usa DSN=nome. UID e PWD são copiados para os atributos de conexão, e os pares adicionais são acrescentados.

Isso fecha o elo entre os campos UID/PWD encontrados em MSJET40 e SQLSRV32 e a passagem desses atributos ao driver selecionado.

## 9. Enumeração de DSNs e drivers

### SQLDataSourcesW — VA 0x1F7F5853

Enumera as fontes de dados registradas em ODBC.INI, especialmente a seção "ODBC Data Sources" e suas entradas por DSN.

### SQLDriversW — VA 0x1F7F5BC8

Enumera drivers registrados em ODBCINST.INI:
- lê "ODBC Drivers";
- percorre os atributos da seção de cada driver;
- retorna os atributos exceto Driver e SETUP, que são tratados separadamente;
- suporta listagem de todos os drivers.

## 10. Trace do Driver Manager

A rotina de inicialização entry, VA 0x1F7D12D4:
- carrega o recurso odbcint.dll;
- abre/consulta o Registro sob SOFTWARE;
- lê [ODBC] TraceFile de ODBC.INI;
- se o trace estiver configurado, inicializa a rotina de trace do Driver Manager.

Este trace é distinto do arquivo "odbcapi.txt" configurado por MSJET40.DLL via SQL_OPT_TRACEFILE/SQL_OPT_TRACE.

## 11. Confirmação da rota SQL Server no MDAC

O pacote MDAC 2.50.4403.12 declara em REDIST.RSP:
- driver "SQL Server" → SQLSRV32.DLL;
- driver "Microsoft Access Driver (*.mdb)" → ODBCJT32.DLL.

O Driver Manager resolve a seção do driver em ODBCINST.INI e carrega a DLL indicada. Portanto:

- DRIVER=SQL Server → resolve a configuração SQL Server e carrega SQLSRV32.DLL;
- DRIVER=Microsoft Access Driver (*.mdb) → resolve a configuração Access e carrega ODBCJT32.DLL;
- DSN=... → consulta ODBC.INI para obter o nome do driver e depois ODBCINST.INI para obter o caminho da DLL.

A seleção do driver é baseada no nome registrado, não no nome do arquivo escrito diretamente na string.

## 12. Cadeia completa recuperada

A cadeia ODBC do MDAC é comprovada estaticamente, mas é uma rota disponível, não a rota confirmada do Main do Sorteio. A cadeia ODBC é:

1. Um consumidor que entregue uma string ODBC ao Driver Manager chama ODBC32.DLL.
2. ODBC32.DLL interpreta DSN/DRIVER, UID/PWD e demais atributos.
3. ODBC32.DLL lê ODBC.INI/ODBCINST.INI e resolve a DLL do driver.
4. Para o driver registrado como "SQL Server", carrega SQLSRV32.DLL.
5. ODBC32.DLL resolve SQLDriverConnectW no driver e encaminha a conexão.

A cadeia do Main é distinta e já está documentada em REV17–REV25: Main configura Provider=`SQLOLEDB`, atribui o global StrConexao a ConnectionString e chama ADO Connection.Open. O literal de StrConexao montado em IniVarConexao começa por `driver={SQL SERVER};server=...`, sem prefixo `ODBC;`. A combinação ADO/SQL Server continua pendente de análise do provider SQLOLEDB.

Assim, não afirmar que o Main carrega ODBC32.DLL ou SQLSRV32.DLL apenas porque o pacote MDAC contém essa rota.

## 13. Testes e limites

**PASS**
- hash de origem/cópia;
- versão 3.520.4403.2;
- 828 procedimentos catalogados;
- 655 pseudocódigos, 173 externos, zero falhas;
- leitura de ODBC.INI e ODBCINST.INI;
- resolução de DSN para nome de driver;
- resolução de DRIVER para caminho da DLL;
- LoadLibraryEx/GetProcAddress do driver;
- normalização de DSN/FILEDSN/SAVEFILE/DRIVER/UID/PWD;
- encaminhamento de SQLDriverConnectW ao driver carregado;
- enumeração de DSNs e drivers.

**Não executado**
- LoadLibrary real de qualquer driver;
- leitura efetiva do Registro/INI no Windows;
- SQLDriverConnectW;
- autenticação;
- conexão ao servidor SQL;
- consultas ou alterações em dbBINGO.

Estado REV32-BO: CONCLUÍDO para o caminho estático de seleção e carregamento do driver. A string efetiva de AlteraConfig continua pendente de artefato externo/meta.ini.

## 14. Próximo marco — REV32-BP

1. identificar os ordinais 689/690 do MSVBVM60 importados por AlteraConfig para confirmar a API de persistência;
2. determinar se Conexao é salvo no Registro VB ou em INI;
3. recuperar o nome exato do app/section e o valor StrConexao;
4. cruzar com o fluxo de AlteraConfig e o caminho ODBC completo;
5. finalizar a reconstrução da configuração SQL Server sem executar conexão.
