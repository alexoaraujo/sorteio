# REV32-BL — MSJET40.DLL: Jet 4.0 e caminho ODBC

Data: 2026-12-18  
Branch: decompiler  
Arquivo: decompiler/MDAC_TYP_extraido/internos/externo/mdacone/MSJET40.DLL

## 1. Custódia e identidade

- Tamanho: 1.495.312 bytes.
- Git blob SHA-1: 43976737b27549dca0d35da6936628c863859814.
- SHA-256: 35b753fc7fd07db2337dc2e2f4e8e2e29d647e1d172a533358b2395aff580d07.
- PE32 x86; ImageBase 0x1B000000; EntryPoint RVA 0x4A4C.
- Timestamp PE: 1999-07-14 22:11:33 UTC.
- Seções: .text (1.150.154 bytes virtuais), .data (298.836), .rsrc (912), .reloc (32.252).
- O hash da cópia de trabalho coincide com o original. O arquivo do repositório não foi modificado.

## 2. Execução REA/Ghidra

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50327141885
- Run: 50327141885; job: 155244950624; conclusão: success.
- Artefato: 17240663431; nome: rea-msjet40-rev32-bl-50327141885-1.
- SHA-256 do ZIP: 9b2d9d406140c6d87424690b86c56369feb3f941075b14681ca2253e29fab712.
- REA 7.1.0; Ghidra 12.2; JDK 25.
- Inventário: 3.828 procedimentos; 1.304 strings.
- Decompile-all: 3.828 selecionados; 3.677 pseudocódigos gravados; 151 externos; 0 falhas; 0 restantes.
- Cobertura bruta de pseudocódigo: 3.677/3.828 = 96,05%. É cobertura de exportação de pseudocódigo, não equivalência funcional nem recuperação do código-fonte original.
- Exportações PE: 155; duas nomeadas (DllRegisterServer e DllUnregisterServer), as demais por ordinal.
- Recursos PE: um RT_VERSION, idioma 1033, payload 816 bytes; sem anomalias no diretório de recursos.

## 3. PE imports e carregamento dinâmico

Imports estáticos: seis DLLs:
- ADVAPI32.dll: APIs de Registro e identidade;
- KERNEL32.dll: LoadLibraryA, GetProcAddress, memória, arquivos, sincronização e demais serviços;
- ole32.dll: CoCreateInstance, CoCreateGuid;
- OLEAUT32.dll: funções BSTR;
- USER32.dll: mensagens e interface;
- mswstr10.dll: três imports por ordinal.

ODBC32.DLL não aparece como import estático. O código carrega o gerenciador ODBC dinamicamente:

### FUN_1B0DC0CD — carregamento de ODBC32.DLL

- Chama FUN_1B029569 com L"ODBC32.DLL" e o slot de módulo DAT_1B160C90.
- Se o carregamento falha, limpa o handle e registra o erro de carregamento.
- Percorre duas tabelas de pares ponteiro/nome iniciadas em PTR_DAT_1B072B80 e PTR_DAT_1B072C20.
- Para cada par, chama FUN_1B044E55 com o handle do módulo e o nome da função; grava o endereço resolvido no slot global correspondente.
- A segunda tabela termina junto ao literal "odbcapi.txt".
- Depois chama rotinas de inicialização do ambiente ODBC.

Isso comprova que o Jet resolve as APIs ODBC em tempo de execução, razão pela qual ODBC32.DLL não aparece na tabela de imports PE.

## 4. APIs ODBC identificadas em strings

O binário contém nomes de funções usados pelo resolvedor dinâmico:
- SQLAllocConnect
- SQLDisconnect
- SQLDriverConnectW
- SQLExecDirectW
- SQLExecute
- SQLFreeConnect
- SQLPrepareW
- SQLSetConnectOption
- SQLSetConnectAttrW

A presença desses nomes, em conjunto com a rotina de resolução dinâmica, comprova a integração ODBC do Jet. O mapeamento individual entre cada nome, slot global e callsite é o alvo do próximo marco REV32-BL2.

## 5. Reconhecimento de SQL Server e Jet/ISAM

### FUN_1B0E8DCA — detecção do driver SQL Server

- Consulta atributo ODBC 0x11 no objeto/handle de conexão.
- Compara o nome do driver com "Microsoft SQL Server" e "SQL Server".
- Se houver correspondência, retorna verdadeiro e, quando solicitado, consulta atributo 0x12 e separa componentes do valor retornado.

É evidência direta de que o Jet 4.0 contém um caminho específico para o driver ODBC Microsoft SQL Server.

### FUN_1B0DB133 — rota Jet/ISAM

- Obtém atributos do objeto/handle ODBC.
- Procura nomes de drivers odbcjt16.dll, odbcjt32.dll e simba.dll.
- Usa a identificação "Microsoft Jet" no caminho de configuração.
- Consulta atributos adicionais antes de prosseguir com a operação.

Esse ramo é distinto da comparação explícita de SQL Server feita por FUN_1B0E8DCA.

## 6. Prefixo ODBC e parâmetros de conexão

### FUN_1B0E370C

- Se recebe uma string, exige o prefixo ODBC;.
- Garante que ODBC32.DLL esteja carregada via FUN_1B0DC0CD.
- Remove o prefixo ODBC; antes de encaminhar o restante da string.
- Chama FUN_1B0DBBF9 para interpretar credenciais e dados de conexão.
- Segue para as rotinas que mantêm o estado da conexão.

### FUN_1B0DBBF9

- Procura UID= e PWD=.
- Quando os dois marcadores estão presentes, segue a rota FUN_1B0DB133.
- Sem ambos, usa a rota alternativa FUN_1B0DBC91.
- Normaliza a string antes de encaminhar.

### FUN_1B0DB36F

- Procura DSN=.
- Se não houver DSN, chama FUN_1B0DAF45 para extrair DRIVER= e SERVER=.
- Procura DATABASE=.
- Guarda DSN/driver/server/database em campos de estado.
- Consulta timeout/atributos e inicia a sequência de conexão.

### FUN_1B0DAF45

Extrai DRIVER= e SERVER= de uma string ODBC e monta a representação interna desses dois campos.

### FUN_1B0DABB1

Compara DSN e DATABASE com os valores armazenados no estado da conexão.

### FUN_1B0D6675

Quando uma string não contém DATABASE= e não é o caso ODBC; direto, obtém o banco padrão e acrescenta ;DATABASE=... à string. Assim, o Jet pode normalizar a seleção do banco antes da abertura.

## 7. Tabelas e metadados Jet

- Strings de Registro: SOFTWARE\Microsoft\Jet\4.0\Engines, Jet 4.0, Standard Jet DB, Temp Jet DB e Jet System DB.
- Strings ODBC: ODBC;, SERVER=, DATABASE=, ODBC32.DLL, ODBCJT32.DLL, Microsoft SQL Server e SQL Server.
- FUN_1B0DB6D3 consulta a tabela de sistema MSysConf com SELECT Config, nValue FROM MSysConf e mantém estado/atributos associados à conexão.
- FUN_1B0E8867 manipula propriedades Connect e ForeignName e grava Type=4/Flags no objeto de tabela; o fluxo é compatível com a criação/atualização de tabela vinculada ODBC.

## 8. Relação com o projeto SORTEIO

Evidências agora alinhadas:
1. AlteraConfig manipula Nm_Server, Nm_Database, User, Password e StrConexao.
2. MSVBVM60.DLL carrega VB5DB.DLL ordinal 1 e usa DAO.DBEngine.35/36.
3. O MDAC 2.50.4403.12 contém SQLSRV32.DLL e ODBCJT32.DLL.
4. MSJET40.DLL carrega ODBC32.DLL dinamicamente, resolve SQLDriverConnectW e outras APIs ODBC.
5. MSJET40.DLL reconhece explicitamente os nomes de driver Microsoft SQL Server e SQL Server.
6. MSJET40.DLL também possui um caminho separado para o driver Jet/ISAM ODBC.

Conclusão: o conjunto de componentes oferece uma rota tecnicamente consistente para SQL Server via ODBC. Ainda não está provado que a configuração concreta do SORTEIO seleciona SQLSRV32.DLL ou que o destino seja dbBINGO. Para isso, é necessário seguir a string efetiva produzida por AlteraConfig até a chamada ODBC e confrontá-la com o driver/servidor/banco efetivamente escolhidos.

## 9. Testes e limites

**PASS**
- hash de origem e cópia coincidentes;
- inventário PE/sections/imports/exports/resources;
- 3.828 procedimentos catalogados;
- 3.677 pseudocódigos exportados, 151 externos, zero falhas;
- carregamento dinâmico de ODBC32.DLL identificado;
- APIs ODBC nomeadas;
- reconhecimento de SQL Server e Jet/ISAM documentado;
- parsing de DSN/DRIVER/SERVER/DATABASE e prefixo ODBC; recuperado.

**Não executado**
- LoadLibrary/ODBC em Windows;
- SQLDriverConnectW;
- ativação COM/DAO;
- conexão ao driver SQL Server;
- conexão ao dbBINGO;
- execução de consultas ou alterações em banco.

Estado REV32-BL: CONCLUÍDO para inventário e recuperação estática ampla; PARCIAL para mapeamento exato da tabela de ponteiros ODBC e seleção concreta do driver pelo SORTEIO.

## 10. Próximo marco — REV32-BL2

1. ler a tabela de pares em 0x1B072B80 e 0x1B072C20;
2. mapear cada nome SQL* para o slot global de função resolvida;
3. mapear os callsites de SQLDriverConnectW, SQLExecDirectW, SQLPrepareW e SQLExecute;
4. distinguir a rota SQL Server da rota Jet/ISAM;
5. em seguida, analisar SQLSRV32.DLL e ODBCJT32.DLL para confirmar os contratos do driver.
