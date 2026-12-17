# REV17 — correlação Main, provider e cadeia ADO

Data: 2026-12-17  
Branch: decompiler  
Escopo: leitura estática dos artefatos recuperados de Sorteio e AlteraConfig. Nenhum executável foi executado, nenhum Registro foi alterado e nenhuma conexão SQL real foi aberta.

## 1. Novas evidências consolidadas

A revisão REV16 e o índice `15_SORTEIO_EXE/02_CODIGO/INICIALIZACAO/MAIN_RECONSTRUCAO.md` correlacionam o fluxo:

1. Main em VA `004ACC40`.
2. Chamada a `IniVarConexao` em `004ACCF7` (VA `00485DD0`).
3. Configuração do provider `SQLOLEDB` no fluxo de Main.
4. Caminho de falha de conexão com notificação e encerramento.
5. Chamada a `Dt_Servidor` em `004ACF65` (VA `004A1DE0`).
6. `Dt_Servidor` executa o texto SQL `SELECT getDate() as Dt_Atual`.
7. O fluxo prossegue para consulta de franquias ativas e identificação de matriz quando aplicável.

Isto liga estaticamente a preparação da conexão em IniVarConexao à inicialização principal e a uma consulta dependente do servidor.

## 2. Distinção obrigatória: driver ODBC e provider OLE DB

Em `IniVarConexao`, quando `StrConexao` está vazia, o executável monta uma string que contém o marcador `driver={SQL SERVER}`, além de server, UID, PWD e database.

Separadamente, a reconstrução de Main identifica configuração do provider `SQLOLEDB`.

Não fundir esses elementos em uma única afirmação ainda. É necessário recuperar a sequência completa de chamadas/propriedades ADO, o objeto receptor e a ordem em que Provider, ConnectionString e Open são configurados. Até essa correlação, permanece em aberto se:
- a string ODBC é transformada/adaptada antes de ser aplicada;
- a propriedade Provider é definida no objeto ADO e a string é consumida em seguida;
- ou se existem caminhos/objetos distintos.

## 3. Registro e AlteraConfig — ressalva de namespace

REV15 confirma que o Sorteio usa AppName igual ao conteúdo de `0x004DC0C4`, com fallback literal `LOTO`, na seção `Conexao`. A rotina examinada não atribui `LOTOMANIA` a esse global.

O AlteraConfig possui seleção condicional entre os nomes de produto `LOTOMANIA` e `LOTO`; a gravação de conexão deve ser tratada como dependente dessa seleção. Portanto, a gravação em `LOTOMANIA\Conexao` não está automaticamente demonstrada como consumida pelo caminho de inicialização do Sorteio que usa fallback `LOTO`.

Não confundir essas configurações de conexão com o ramo separado `META.INI\LOTO`, onde o AlteraConfig grava dados como `Cd_Cliente`, `Cliente`, `CopyRight` e `Sistema`. REV15 também documenta a divergência entre essa gravação e a leitura `META.INI\BINGO\Cliente` no Sorteio.

O arquivo físico `meta.ini` versionado continua sendo artefato auxiliar artificial, não evidência de configuração original.

## 4. Contratos SQL já recuperados (não equivalem aos corpos das procedures)

REV16 lista binders ADO para:
- `sp_SORTEIO`
- `sp_NovaRodada`
- `sp_FinalizaRodada`
- `sp_AtuInfoRodada_Config`
- `sp_EfetivaCompraCartelas`
- `sp_InterrompeRodada`
- `sp_RestartaVendaRodada`
- `sp_AtuTempoRodada`

Também há consultas e atualizações textuais, incluindo `SELECT getDate() as Dt_Atual`.

Os nomes, parâmetros, direções e call-sites são contratos recuperados do cliente. Não recuperam a implementação T-SQL no servidor. Os corpos das procedures centrais continuam pendentes.

## 5. Estado

| Alvo | Estado |
|---|---|
| Registro e montagem de StrConexao | Confirmado estaticamente |
| Main chama IniVarConexao | Confirmado estaticamente |
| Main configura SQLOLEDB | Identificado no índice de reconstrução |
| Caminho de falha de conexão | Identificado estaticamente |
| Consulta de data do servidor | SQL textual recuperado |
| Abertura ADO bem-sucedida em runtime | Não testada |
| Relação exata entre driver ODBC e provider SQLOLEDB | Pendente |
| AppName efetivamente selecionado no AlteraConfig em cada execução | Condicional; fluxo de seleção ainda precisa ser fechado |
| Consumo de LOTOMANIA\Conexao pelo Sorteio | Não demonstrado |
| Corpos T-SQL das procedures | Não recuperados |

## 6. Próxima sequência P0

1. Recuperar o bloco integral de Main entre a chamada IniVarConexao, configuração do provider, teste de conexão e chamada a Dt_Servidor; identificar cada slot COM e o objeto receptor.
2. Resolver os slots de Connection/Recordset por TypeLib/contrato ADO, sem inferir nomes de métodos apenas pelo offset.
3. Cruzar a atribuição de `ConnectionString` com `StrConexao` e a propriedade `Provider` com `SQLOLEDB`.
4. Decodificar integralmente os argumentos SaveSetting de conexão em AlteraConfig, distinguindo AppName selecionado, Section, Key e Setting.
5. Rastrear todos os escritores do global `0x004DC0C4` antes de concluir se o Sorteio pode usar outro AppName.
6. Recuperar os corpos T-SQL a partir de backup, scripts, DACPAC ou instância autorizada.

## 7. Limites

Esta revisão é estática. Não comprova servidor ativo, credenciais válidas, conexão bem-sucedida, execução de procedure ou alteração de dados. Não contém credenciais nem valores secretos.
