using System.Data;
using Microsoft.Data.SqlClient;

namespace Sorteio.Frame4D0750.Database;

/// <summary>
/// Thin adapters for lifecycle procedures recovered from the legacy dbBingo
/// schema. All business rules remain inside SQL Server stored procedures.
/// Each call opens one connection and executes without an explicit client
/// transaction; this is an adapter implementation choice, not proof of the
/// legacy VB6 transaction boundary.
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

    /// <summary>VB6 evidence: Rotinas.Proc_14_2_4A3EE0 (VA 0x004A3EE0) contains sp_FinalizaRodada; the ADO inventory records ID_Rodada/adInteger/Input (size 4). COM dispatch details remain unresolved.</summary>
    public Task<int> FinalizeRoundAsync(int idRodada, CancellationToken cancellationToken = default) =>
        execute("dbo.sp_FinalizaRodada", "@ID_Rodada", idRodada, cancellationToken);

    /// <summary>VB6 evidence: Rotinas.Proc_14_10_4AAF50 (VA 0x004AAF50) contains sp_RestartaVendaRodada; the ADO inventory records ID_Rodada/adInteger/Input (size 4). Its VB6 call site is conditional; arg_C is documented as a signed Int16 zero/nonzero guard, with business meaning unresolved. COM dispatch details remain unresolved.</summary>
    public Task<int> RestartSaleAsync(int idRodada, CancellationToken cancellationToken = default) =>
        execute("dbo.sp_RestartaVendaRodada", "@ID_Rodada", idRodada, cancellationToken);

    /// <summary>VB6 evidence: Rotinas.Proc_14_9_4AA570 (VA 0x004AA570) contains sp_InterrompeRodada; the ADO inventory records ID_Rodada/adInteger/Input (size 4). COM dispatch details remain unresolved.</summary>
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
