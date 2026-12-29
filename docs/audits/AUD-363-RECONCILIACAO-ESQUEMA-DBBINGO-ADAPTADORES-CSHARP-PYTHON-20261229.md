# AUD-363 — Reconciliação do esquema dbBingo e primeiro adaptador SQL em C#/Python

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** leitura estática de DDL e metadados ODBC já exportados no ambiente remoto; adaptação de chamadas ao contrato observado das procedures de sorteio.

## 1. Fontes e integridade

Foi localizado no dispositivo remoto o DDL consolidado em `D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tables_dbBingo.sql`. O arquivo tem 3.638 linhas e SHA-256:

`f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50`

Também foram lidos os metadados ODBC exportados em 2026-12-24, marcados como conexão somente leitura. O resumo identifica SQL Server 2008 R2 SP3, versão 10.50.6220.0, e servidor local DESKTOP-C84FVAL. Nenhuma conexão nova foi aberta nesta etapa.

## 2. Reconciliação de contagens

| Elemento | Contagem | Origem |
|---|---:|---|
| Tabelas de usuário dbBingo | 161 | catálogo ODBC |
| Colunas em tabelas | 1.199 | parser local do DDL |
| Linhas de colunas no catálogo | 1.232 | columns_dbBingo.csv |
| Colunas de saída de views/TVFs | 33 | diferença reconciliada |
| Chaves primárias | 83 | catálogo ODBC |
| Chaves estrangeiras | 0 | catálogo ODBC |
| Linhas de índices | 91 | catálogo ODBC |
| Defaults | 141 | catálogo ODBC |
| Stored procedures | 41 | catálogo ODBC |
| Funções escalares | 3 | catálogo ODBC |
| Funções tabulares inline | 2 | catálogo ODBC |
| Views | 4 | catálogo ODBC |
| Rules | 2 | catálogo ODBC |
| Definições de módulos exportadas | 52 | inventário de módulos |

A comparação automática entre as colunas do DDL e as linhas do catálogo encontrou 1.199 colunas coincidentes, zero colunas exclusivas do DDL e 33 colunas exclusivas do catálogo. As 33 são saídas de quatro views e duas funções tabulares inline: view_ComissaoBGO, view_LogAcaoBGO, view_QuemJoga, view_UltimaRodada, f_CadastroComCompra e f_PrimeiraCompraPeriodo. Portanto, não são 33 campos de tabela ausentes.

**Correção de escopo:** a contagem 177 tabelas/1.279 colunas anteriormente citada pertence ao snapshot separado Projeto_Auditoria, não ao catálogo dbBingo consultado aqui. Não misturar os dois contratos.

A ausência de FKs no catálogo é relevante: relacionamentos não devem ser inferidos apenas por nomes parecidos de campos.

## 3. Contrato SQL do sorteio recuperado

A definição exportada de `dbo.sp_SORTEIO` declara:

- Entradas: `@Id_Rodada int`, `@BolaSorteada tinyint`, `@Cancelar int`.
- Saídas: `@Cd_Jogada int OUTPUT`, `@Qt_JogadoresParaBater int OUTPUT`, `@Cartela varchar(255) OUTPUT`, `@FimRodada smallint OUTPUT`.

O procedimento atualiza Cartelas e BolasRodada para registrar ou cancelar a bola e chama internamente `dbo.sp_SORTEIO_Ganhadores`.

A procedure de ganhadores consulta Rodadas/Cartelas, grava GanhadoresRodada, atualiza campos de Rodadas e Rodada_Config e avança a jogada ou encerra a rodada. O cliente novo, portanto, chama apenas `sp_SORTEIO`; não chama a procedure interna separadamente e não replica suas regras em C#/Python.

## 4. Implementação publicada

### C#

- Adicionado adaptador `SorteioRepository` usando Microsoft.Data.SqlClient.
- Parâmetros SQL tipados conforme a assinatura exportada.
- CLI de escrita exige `--confirm-write` e variável `SORTEIO_SQLSERVER_CONNECTION_STRING`.
- Não há DML direto nem transação externa adicional.

### Python

- Adicionado adaptador `SorteioRepository` usando pyodbc.
- Chamada parametrizada da procedure e captura dos quatro parâmetros de saída por bloco T-SQL.
- Dependência pyodbc adicionada.
- Testes de contrato não conectam ao banco.
- A CLI de escrita exige `--confirm-write` e variável `SORTEIO_SQLSERVER_CONNECTION_STRING`.

As connection strings desses adaptadores são configurações novas. A evidência VB6 recuperada anteriormente mostra leitura de `Conexao/Nm_Database` e `Conexao/StrConexao` por GetSetting/SaveSetting e um formato ODBC legado. Não foram encontrados valores efetivos de servidor, usuário ou senha; não foram extraídos segredos.

## 5. Segurança e validação

- Nenhuma procedure foi executada.
- Nenhuma conexão ao banco de produção foi tentada.
- Nenhum dado de negócio foi lido ou alterado.
- Python: 7 testes unitários/contratuais passaram em staging remoto isolado; `py_compile` dos módulos de CLI/repositório e `python -m sorteio_frame_4d0750 --help` também passaram.
- A CLI Python recusou a operação quando `--confirm-write` foi omitido; nenhuma conexão foi aberta nesse teste.
- C#: build Release concluído em staging remoto com 0 avisos/0 erros; `--self-test` passou nos 6 casos, usando `DOTNET_ROLL_FORWARD=Major` devido à ausência do runtime .NET 8 no dispositivo (SDK/runtime .NET 10 instalado).
- Python: 7 testes unitários/contratuais passaram novamente em staging remoto.
- Nenhum teste abriu conexão SQL; os testes validaram somente o classificador, o contrato e a proteção de entradas.
- A CLI pode alterar cartelas, bolas, ganhadores e estado de rodada; o sinalizador de confirmação é obrigatório.
- Próxima validação deve ocorrer somente em clone isolado com o esquema exato e dados sintéticos.

## 6. Limitações abertas

1. O catálogo atual dbBingo não é equivalente ao dbBingo_Origem_2004: matriz local registra diferenças em triggers/views e no fluxo financeiro de saque/conversão.
2. O contrato histórico de conexão do VB6 ainda não fornece host/login/senha nem comprova o banco efetivamente utilizado no ambiente atual.
3. O adaptador é uma primeira fatia operacional para o caminho de registro/cancelamento de bola, não a aplicação completa nem prova de paridade integral.
4. A ordem aleatória VB6 ainda não foi reproduzida bit a bit; o estado interno de Rnd/Randomize não foi reconstruído.
5. A contagem de tabelas e colunas não substitui a validação de defaults, índices, tipos definidos pelo usuário, permissões e dependências entre bancos.

## 7. Próxima sequência prioritária

1. Manifesto do esquema publicado em `reconstruction/dbBingo-schema-manifest.json`; reconciliação automatizada 161/1.199 vs 1.232 concluída.
2. Mapear os pontos de chamada VB6 que invocam `sp_SORTEIO` e `sp_SORTEIO_Ganhadores`, incluindo parâmetros e ordem de execução.
3. Reconciliar procedures, tabelas e triggers ausentes entre dbBingo e dbBingo_Origem_2004.
4. Construir e executar o `--self-test` C# em ambiente isolado; depois criar testes de integração com SQL Server isolado e dados sintéticos.


## 8. Rastreabilidade adicional do binder VB6

AUD-364 registrou a evidência independente de `python_qt/ado_inventory.py`: `sp_SORTEIO` é executada por ADO com `CommandType=4`, binder VA `0x0049EF10`, e copyback de quatro outputs. Essa evidência confirma a existência do caminho ADO, mas não fecha a origem dos três argumentos de entrada nem liga o binder ao frame 004D0750. A recuperação de `PARAMETROS_ADO.csv` e `ado_contracts.py` permanece pendente. Consulte [AUD-364](AUD-364-RASTREABILIDADE-CHAMADOR-ADO-SP-SORTEIO-20261229.md).
