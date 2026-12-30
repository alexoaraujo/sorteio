using System.Data;
using Microsoft.Data.SqlClient;

namespace Sorteio.Frame4D0750.Database;

/// <summary>
/// Thin adapters for lifecycle procedures recovered from the legacy dbBingo
/// schema. All business rules remain inside SQL Server stored procedures.
/// </summary>
public sealed class RoundLifecycleRepository
{
    private readonly Func<string, string, int, CancellationToken, Task<int>> execute;

    public RoundLifecycleRepository(string connectionString)
        : this((procedure, parameterName, idRodada, cancellationToken) =>
            ExecuteSqlAsync(connectionString, procedure, parameterName, idRodada, cancellationToken))
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(connectionString);
    }

    /// <summary>Injectable execution seam for offline contract tests.</summary>
    public RoundLifecycleRepository(
        Func<string, string, int, CancellationToken, Task<int>> execute)
    {
        ArgumentNullException.ThrowIfNull(execute);
        this.execute = execute;
    }

    public Task<int> FinalizeRoundAsync(int idRodada, CancellationToken cancellationToken = default) =>
        execute("dbo.sp_FinalizaRodada", "@ID_Rodada", idRodada, cancellationToken);

    public Task<int> RestartSaleAsync(int idRodada, CancellationToken cancellationToken = default) =>
        execute("dbo.sp_RestartaVendaRodada", "@ID_Rodada", idRodada, cancellationToken);

    public Task<int> InterruptRoundAsync(int idRodada, CancellationToken cancellationToken = default) =>
        execute("dbo.sp_InterrompeRodada", "@ID_Rodada", idRodada, cancellationToken);

    private static async Task<int> ExecuteSqlAsync(
        string connectionString,
        string procedure,
        string parameterName,
        int idRodada,
        CancellationToken cancellationToken)
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(connectionString);
        await using var connection = new SqlConnection(connectionString);
        await connection.OpenAsync(cancellationToken);
        await using var command = new SqlCommand(procedure, connection)
        {
            CommandType = CommandType.StoredProcedure
        };
        command.Parameters.Add(parameterName, SqlDbType.Int).Value = idRodada;
        return await command.ExecuteNonQueryAsync(cancellationToken);
    }
}
