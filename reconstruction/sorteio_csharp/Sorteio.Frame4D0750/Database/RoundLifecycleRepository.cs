using System.Data;
using Microsoft.Data.SqlClient;

namespace Sorteio.Frame4D0750.Database;

/// <summary>
/// Thin adapters for lifecycle procedures recovered from the legacy dbBingo
/// schema. All business rules remain inside SQL Server stored procedures.
/// </summary>
public sealed class RoundLifecycleRepository(string connectionString)
{
    public Task<int> FinalizeRoundAsync(int idRodada, CancellationToken cancellationToken = default) =>
        ExecuteAsync("dbo.sp_FinalizaRodada", idRodada, cancellationToken);

    public Task<int> RestartSaleAsync(int idRodada, CancellationToken cancellationToken = default) =>
        ExecuteAsync("dbo.sp_RestartaVendaRodada", idRodada, cancellationToken);

    public Task<int> InterruptRoundAsync(int idRodada, CancellationToken cancellationToken = default) =>
        ExecuteAsync("dbo.sp_InterrompeRodada", idRodada, cancellationToken);

    private async Task<int> ExecuteAsync(string procedure, int idRodada, CancellationToken cancellationToken)
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(connectionString);
        await using var connection = new SqlConnection(connectionString);
        await connection.OpenAsync(cancellationToken);
        await using var command = new SqlCommand(procedure, connection)
        {
            CommandType = CommandType.StoredProcedure
        };
        command.Parameters.Add("@ID_Rodada", SqlDbType.Int).Value = idRodada;
        return await command.ExecuteNonQueryAsync(cancellationToken);
    }
}
