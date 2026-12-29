# Adaptador SQL Server — C#

Este adaptador chama exclusivamente `dbo.sp_SORTEIO`, cujo contrato foi recuperado do catálogo SQL de `dbBingo`.

## Execução protegida

Configure `SORTEIO_SQLSERVER_CONNECTION_STRING` com uma connection string ADO.NET válida. Não grave credenciais no repositório.

O comando de escrita da aplicação deve exigir confirmação explícita (`--confirm-write`). A procedure altera `Cartelas`, `BolasRodada`, `GanhadoresRodada`, `Rodadas` e `Rodada_Config`, conforme o fluxo observado em sua definição. O adaptador não cria tabelas, não executa DML direto e não abre uma transação externa que altere o comportamento da procedure.

Provider: `Microsoft.Data.SqlClient`. O contrato VB6 observado usa uma string ODBC legada `driver={SQL SERVER}`; a connection string ADO.NET é configuração nova do adaptador, não uma alegação de equivalência da configuração histórica.

## Contrato observado

Entradas:
- `@Id_Rodada int`
- `@BolaSorteada tinyint`
- `@Cancelar int`

Saídas:
- `@Cd_Jogada int OUTPUT`
- `@Qt_JogadoresParaBater int OUTPUT`
- `@Cartela varchar(255) OUTPUT`
- `@FimRodada smallint OUTPUT`

`sp_SORTEIO` invoca `sp_SORTEIO_Ganhadores` internamente. O cliente não invoca a segunda procedure separadamente.

## Limites de validação

Nenhuma conexão, gravação ou execução de procedure foi realizada nesta auditoria. Validar somente em banco isolado com esquema compatível e dados sintéticos antes de qualquer uso operacional.
