using System.Data;
using Microsoft.Data.SqlClient;
using Sorteio.Frame4D0750.Database;

var calls = new List<(string Procedure, string Parameter, int Id, CancellationToken Token)>();
var repository = new RoundLifecycleRepository((procedure, parameter, id, token) =>
{
    calls.Add((procedure, parameter, id, token));
    return Task.FromResult(17);
});

using var cts = new CancellationTokenSource();
var operations = new (Func<int, CancellationToken, Task<int>> Invoke, string Procedure)[]
{
    (repository.FinalizeRoundAsync, "dbo.sp_FinalizaRodada"),
    (repository.RestartSaleAsync, "dbo.sp_RestartaVendaRodada"),
    (repository.InterruptRoundAsync, "dbo.sp_InterrompeRodada")
};

for (var index = 0; index < operations.Length; index++)
{
    var id = 4100 + index;
    var result = await operations[index].Invoke(id, cts.Token);
    if (result != 17)
        throw new InvalidOperationException("O retorno do executor não foi preservado.");
    var call = calls[index];
    if (call.Procedure != operations[index].Procedure ||
        call.Parameter != "@ID_Rodada" ||
        call.Id != id ||
        call.Token != cts.Token)
        throw new InvalidOperationException($"Contrato incorreto no adapter {operations[index].Procedure}.");
}

var cancelled = new CancellationToken(canceled: true);
await repository.InterruptRoundAsync(999, cancelled);
if (calls[^1].Token != cancelled)
    throw new InvalidOperationException("O CancellationToken não foi propagado.");

var expected = new InvalidOperationException("sentinel");
var throwingRepository = new RoundLifecycleRepository((_, _, _, _) => Task.FromException<int>(expected));
try
{
    await throwingRepository.FinalizeRoundAsync(1);
    throw new InvalidOperationException("A exceção do executor deveria ser propagada.");
}
catch (InvalidOperationException ex) when (ReferenceEquals(ex, expected))
{
}

using (var connection = new SqlConnection("Server=localhost;Database=offline_test;Integrated Security=true;TrustServerCertificate=true"))
using (var command = SorteioRepository.CreateCommand(connection, 123456, 255, -1))
{
    if (command.CommandText != "dbo.sp_SORTEIO" || command.CommandType != CommandType.StoredProcedure)
        throw new InvalidOperationException("Nome/tipo de comando incorreto.");
    AssertParameter(command, "@Id_Rodada", SqlDbType.Int, ParameterDirection.Input, 123456);
    AssertParameter(command, "@BolaSorteada", SqlDbType.TinyInt, ParameterDirection.Input, (byte)255);
    AssertParameter(command, "@Cancelar", SqlDbType.Int, ParameterDirection.Input, -1);
    AssertParameter(command, "@Cd_Jogada", SqlDbType.Int, ParameterDirection.Output, null);
    AssertParameter(command, "@Qt_JogadoresParaBater", SqlDbType.Int, ParameterDirection.Output, null);
    AssertParameter(command, "@Cartela", SqlDbType.VarChar, ParameterDirection.Output, null);
    if (command.Parameters["@Cartela"].Size != 255)
        throw new InvalidOperationException("Tamanho de @Cartela deve permanecer 255.");
    AssertParameter(command, "@FimRodada", SqlDbType.SmallInt, ParameterDirection.Output, null);

    command.Parameters["@Cd_Jogada"].Value = 32767;
    command.Parameters["@Qt_JogadoresParaBater"].Value = 12;
    command.Parameters["@Cartela"].Value = "CARTELA";
    command.Parameters["@FimRodada"].Value = -1;
    var result = SorteioRepository.ReadResult(command.Parameters);
    if (result != new SorteioResult(32767, 12, "CARTELA", true))
        throw new InvalidOperationException("Mapeamento dos parâmetros de saída incorreto.");

    command.Parameters["@Cartela"].Value = DBNull.Value;
    var nullCartela = SorteioRepository.ReadResult(command.Parameters);
    if (nullCartela.Cartela != string.Empty)
        throw new InvalidOperationException("DBNull de @Cartela deve mapear para string vazia.");

    command.Parameters["@Cd_Jogada"].Value = 11;
    command.Parameters["@Qt_JogadoresParaBater"].Value = -1;
    command.Parameters["@Cartela"].Value = string.Empty;
    command.Parameters["@FimRodada"].Value = 0;
    var pendingPrize = SorteioRepository.ReadResult(command.Parameters);
    if (pendingPrize != new SorteioResult(11, -1, string.Empty, false))
        throw new InvalidOperationException("Sentinels de saída para rodada ainda em andamento divergiram.");

    command.Parameters["@FimRodada"].Value = -1;
    var finished = SorteioRepository.ReadResult(command.Parameters);
    if (!finished.FimRodada)
        throw new InvalidOperationException("FimRodada=-1 deve mapear para Boolean true.");
}

static void AssertParameter(SqlCommand command, string name, SqlDbType type, ParameterDirection direction, object? value)
{
    var parameter = command.Parameters[name];
    if (parameter.SqlDbType != type || parameter.Direction != direction ||
        (direction == ParameterDirection.Input && !Equals(parameter.Value, value)))
        throw new InvalidOperationException($"Parâmetro {name} divergiu do contrato esperado.");
}

Console.WriteLine("PASS: lifecycle dispatch; sp_SORTEIO command, 7 parâmetros, tipos/direções/tamanho e outputs.");
