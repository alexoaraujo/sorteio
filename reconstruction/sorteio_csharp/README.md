# Sorteio em C# — reconstrução incremental

Projeto .NET 8 com:
- classificador parcial do despacho DWORD do frame VA 0x004D0750;
- adaptador tipado Microsoft.Data.SqlClient para a procedure real dbo.sp_SORTEIO;
- modelo `LegacyBallSequence` para vetor textual 1..90 e trocas descendentes;
- `LegacyVb6Random`, com recorrência LCG de 24 bits, mistura de Timer e seed padrão 0x00050000 reconstruídas de MSVBVM60 6.00.9782 (AUD-376/AUD-378/AUD-379).
- CLI que exige confirmação explícita para a operação de escrita.

## Classificador

    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --self-test

O modo --self-test cobre o classificador DWORD, conversões VB6, mapeamento `Fix(i*r)+1`, recorrência LCG, vetor-base e vetor após Randomize/Timer controlado, além da permutação de 90 bolas. Build Release e self-test passaram no staging com 0 avisos/erros. O dispositivo tem runtime .NET 10, sem runtime .NET 8; o self-test foi executado com `DOTNET_ROLL_FORWARD=Major`. O target permanece net8.0.

## Integração SQL protegida

Configure SORTEIO_SQLSERVER_CONNECTION_STRING com uma connection string ADO.NET válida.

    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --sorteio 123 45 0 --confirm-write

A operação chama dbo.sp_SORTEIO, que executa dbo.sp_SORTEIO_Ganhadores internamente. Ela pode atualizar cartelas, bolas, ganhadores e estado da rodada. --confirm-write é obrigatório.

O adaptador preserva as regras no SQL Server, usa parâmetros tipados conforme a assinatura observada e não executa DML direto. Consulte README-DB.md para detalhes.

## Limites

Nenhuma conexão nem execução SQL foi realizada. O adaptador é uma primeira fatia operacional, não equivalência integral ao VB6. A recorrência e a mistura de Timer do runtime 6.00.9782 estão implementadas, mas o estado inicial do contexto/thread ainda é explícito; não declarar equivalência de sequência completa até fechar a inicialização do objeto de estado. Os slots COM do frame 004D0750 continuam sem contrato independente. A seed padrão e o vetor RNG determinístico foram confirmados por análise estática e testes de autorreferência, não por execução dinâmica do runtime legado. Validar integração SQL apenas em clone isolado com dados sintéticos.
