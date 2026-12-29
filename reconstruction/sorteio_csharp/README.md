# Sorteio em C# — reconstrução incremental

Projeto .NET 8 com:
- classificador parcial do despacho DWORD do frame VA 0x004D0750;
- adaptador tipado Microsoft.Data.SqlClient para a procedure real dbo.sp_SORTEIO;
- CLI que exige confirmação explícita para a operação de escrita.

## Classificador

    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --self-test

O modo --self-test cobre os valores 3, 4, 5 e casos padrão, inclusive uint.MaxValue. Verificação em staging: build Release concluído com 0 avisos/0 erros; self-test aprovado em 6 casos. O dispositivo tem SDK/runtime .NET 10, mas não runtime .NET 8; o self-test foi executado com DOTNET_ROLL_FORWARD=Major. O target permanece net8.0.

## Integração SQL protegida

Configure SORTEIO_SQLSERVER_CONNECTION_STRING com uma connection string ADO.NET válida.

    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --sorteio 123 45 0 --confirm-write

A operação chama dbo.sp_SORTEIO, que executa dbo.sp_SORTEIO_Ganhadores internamente. Ela pode atualizar cartelas, bolas, ganhadores e estado da rodada. --confirm-write é obrigatório.

O adaptador preserva as regras no SQL Server, usa parâmetros tipados conforme a assinatura observada e não executa DML direto. Consulte README-DB.md para detalhes.

## Limites

Nenhuma conexão nem execução SQL foi realizada. O adaptador é uma primeira fatia operacional, não equivalência integral ao VB6. O significado dos slots COM do frame 004D0750 e a reprodução bit a bit de Rnd/Randomize permanecem em aberto. Validar em clone isolado com dados sintéticos.
