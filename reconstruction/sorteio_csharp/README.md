# Sorteio em C# — reconstrução incremental

Projeto .NET 8 com:
- classificador parcial do despacho DWORD do frame VA 0x004D0750;
- adaptador tipado Microsoft.Data.SqlClient para a procedure real dbo.sp_SORTEIO;
- modelo estrutural `LegacyBallSequence` para vetor textual 1..90, trocas descendentes e avanço de `QtBolaSorteada` com seletor de índice injetado;
- CLI que exige confirmação explícita para a operação de escrita.

## Classificador

    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --self-test

O modo --self-test cobre o classificador DWORD, conversões VB6 e invariantes estruturais do vetor de 90 bolas. A parte de vetor/embaralhamento usa seletor de índice injetado; não emula `rtcRandomNext`. O build/self-test anteriores do classificador passaram; a nova unidade de sequência ainda aguarda execução no staging. O dispositivo tem SDK/runtime .NET 10, mas não runtime .NET 8; as validações anteriores usaram `DOTNET_ROLL_FORWARD=Major`. O target permanece net8.0.

## Integração SQL protegida

Configure SORTEIO_SQLSERVER_CONNECTION_STRING com uma connection string ADO.NET válida.

    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --sorteio 123 45 0 --confirm-write

A operação chama dbo.sp_SORTEIO, que executa dbo.sp_SORTEIO_Ganhadores internamente. Ela pode atualizar cartelas, bolas, ganhadores e estado da rodada. --confirm-write é obrigatório.

O adaptador preserva as regras no SQL Server, usa parâmetros tipados conforme a assinatura observada e não executa DML direto. Consulte README-DB.md para detalhes.

## Limites

Nenhuma conexão nem execução SQL foi realizada. O adaptador é uma primeira fatia operacional, não equivalência integral ao VB6. O significado dos slots COM do frame 004D0750 e a reprodução bit a bit de `Rnd`/`Randomize` permanecem em aberto. A sequência foi reconstruída estruturalmente a partir da AUD-370, mas o mapeamento numérico do RNG legado ainda não está fechado. Validar em clone isolado com dados sintéticos.
