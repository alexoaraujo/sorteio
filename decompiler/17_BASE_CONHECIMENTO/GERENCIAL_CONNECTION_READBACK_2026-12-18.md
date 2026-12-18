# REV32-BS — Gerencial: leitura de conexão, CRIPTO e defaults dbBINGO

Data: 2026-12-18  
Fonte: https://github.com/alexoaraujo/gerencial/blob/main/Gerencial/Gerencial.bas  
Repositório de origem: `alexoaraujo/gerencial`, branch `main`, commit `74e9f1f24ccdbc442fcfee000f6ee5834f8041cb`.  
Arquivo: `Gerencial/Gerencial.bas`, Git blob SHA-1 `f99358d5a888170a9496b21c73d8aff05ab415a6`, 4.689.630 bytes, 119.374 linhas.

## 1. Rotina de inicialização da conexão

No objeto `basRotinasBingo`, a rotina em VA `0x0079E850` tem o caminho de erro nomeado `IniVarConexao`. Ela:
1. inicializa o contexto de conexão;
2. recupera User e Password com GetSetting;
3. processa credenciais com `Proc_0066D240`;
4. recupera Nm_Server e Nm_Database;
5. aplica defaults se os valores estiverem vazios;
6. recupera StrConexao;
7. se StrConexao estiver vazia, monta a string SQL Server e salva;
8. se já existir, localiza os segmentos UID/PWD e os atualiza com os valores processados.

## 2. Persistência no Registro

A rotina usa GetSetting/SaveSetting do VB6, com AppName apontado pelo global `0x007EC0A0`. Quando vazio, o código atribui `LOTO`.

Seção:
- `Conexao`: User, Password, Nm_Server, Nm_Database, StrConexao;
- `EMail`: FromName, FromAddress, RemoteHost.

Raiz VB6:
`HKEY_CURRENT_USER\Software\VB and VBA Program Settings\LOTO\Conexao`

O nome de AppName pode ser alterado antes da rotina; LOTO é o fallback comprovado neste código.

## 3. Defaults do banco dbBINGO

Quando ausentes:
- `Nm_Server` = `sqlBINGO`;
- `Nm_Database` = `dbBINGO`.

A rotina grava esses defaults com SaveSetting na seção Conexao.

## 4. String de conexão efetiva

Quando StrConexao está vazia, o código monta:

`driver={SQL SERVER};server=<Nm_Server>;UID=<User-processado>;PWD=<Password-processado>;database=<Nm_Database>`

O valor é salvo em `StrConexao` com SaveSetting.

Quando StrConexao já existe, o código usa buscas sem diferenciar maiúsculas/minúsculas para localizar `UID=` e `PWD=`, separa os segmentos existentes e os reconstrói com as credenciais processadas. Isso demonstra que StrConexao pode ser uma string persistida e normalizada, não apenas um literal fixo.

## 5. CRIPTO — Proc_0066D240

- Endereço: `0x0066D240`;
- objeto/módulo: `basRotinasBingo`;
- nome simbólico registrado no caminho de erro: `Rotinas.CRIPTO`;
- chave default: `CCLSW`;
- operação: conversão hexadecimal de/para bytes e XOR com os caracteres da chave;
- a rotina é usada na leitura e atualização de User/Password.

O código contém os caminhos de decodificação hexadecimal (`&h` + pares) e de transformação XOR, além de opção de chave customizada. A chave padrão é usada quando o argumento correspondente está ausente.

## 6. Correspondência com AlteraConfig e Sorteio

Os contratos observados coincidem:
- seção Conexao;
- User/Password armazenados com transformação CRIPTO;
- Nm_Server e Nm_Database;
- StrConexao;
- template `driver={SQL SERVER};server=...;UID=...;PWD=...;database=...`;
- chave padrão CCLSW.

O default `sqlBINGO/dbBINGO` fornece a configuração inicial esperada para dbBINGO. Não prova que toda instalação esteja usando esses valores: GetSetting preserva valores já gravados.

## 7. Provider/objeto consumidor: não inferir

Na cópia textual de Gerencial.bas não aparecem os literais `SQLOLEDB`, `MSDASQL`, `ADODB.Connection`, `ODBC` ou `DBEngine`. A rotina de configuração confirma a string e a persistência, mas não identifica sozinha qual objeto COM a consome.

Há em outro ponto do arquivo um objeto com propriedades `Connect` e `DatabaseName` e a string `Access 2000;`; isso pode pertencer a uma rota Jet/Access distinta. Não associar esse objeto à conexão SQL Server sem rastreamento de referência/CLSID.

No Sorteio.exe, ao contrário, os checkpoints REV17–REV25 identificaram ADODB.Connection / Connection15 e Provider=SQLOLEDB. Essa diferença entre os executáveis deve permanecer aberta até resolver a classe/objeto usado por Gerencial.

## 8. Limites

**Comprovado no texto decompilado**
- defaults sqlBINGO/dbBINGO;
- AppName global com fallback LOTO;
- GetSetting/SaveSetting para Conexao;
- montagem e persistência de StrConexao;
- substituição dos segmentos UID/PWD;
- rotina CRIPTO em 0x0066D240, chave default CCLSW.

**Pendente**
- identificar o CLSID/IID e o objeto que recebe StrConexao em Gerencial;
- determinar se o consumidor é ADO, DAO ou outra camada;
- recuperar o AppName final caso seja alterado antes da inicialização;
- comparar o caminho efetivo de Gerencial com o Provider=SQLOLEDB do Sorteio.

Não foi executado Gerencial.exe, nem qualquer rotina de conexão, Registro ou SQL. A análise é da listagem decompilada versionada no repositório de Gerencial.
