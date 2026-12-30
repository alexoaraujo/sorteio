using System.Data;
using Microsoft.Data.SqlClient;

namespace Sorteio.Frame4D0750.Database;

/// <summary>
/// Thin adapter over the observed dbo.sp_SORTEIO contract.
/// Business rules remain in SQL Server; this adapter does not duplicate them.
/// </summary>
public sealed class SorteioRepository(string connectionString)
{
    public async Task<SorteioResult> RegisterBallAsync(
        int idRodada,
        byte bolaSorteada,
        int cancelar,
        CancellationToken cancellationToken = default)
    {
        ArgumentException.ThrowIfNullOrWhiteSpace(connectionString);
        await using var connection = new SqlConnection(connectionString);
        await connection.OpenAsync(cancellationToken);

        await using var command = CreateCommand(connection, idRodada, bolaSorteada, cancelar);
        await command.ExecuteNonQueryAsync(cancellationToken);
        return ReadResult(command.Parameters);
    }

    internal static SqlCommand CreateCommand(
        SqlConnection connection,
        int idRodada,
        byte bolaSorteada,
        int cancelar)
    {
        ArgumentNullException.ThrowIfNull(connection);
        var command = new SqlCommand("dbo.sp_SORTEIO", connection)
        {
            CommandType = CommandType.StoredProcedure
        };

        command.Parameters.Add("@Id_Rodada", SqlDbType.Int).Value = idRodada;
        command.Parameters.Add("@BolaSorteada", SqlDbType.TinyInt).Value = bolaSorteada;
        command.Parameters.Add("@Cancelar", SqlDbType.Int).Value = cancelar;

        var cdJogada = command.Parameters.Add("@Cd_Jogada", SqlDbType.Int);
        cdJogada.Direction = ParameterDirection.Output;
        var qtJogadores = command.Parameters.Add("@Qt_JogadoresParaBater", SqlDbType.Int);
        qtJogadores.Direction = ParameterDirection.Output;
        var cartela = command.Parameters.Add("@Cartela", SqlDbType.VarChar, 255);
        cartela.Direction = ParameterDirection.Output;
        var fimRodada = command.Parameters.Add("@FimRodada", SqlDbType.SmallInt);
        fimRodada.Direction = ParameterDirection.Output;
        return command;
    }

    internal static SorteioResult ReadResult(SqlParameterCollection parameters) =>
        new(
            Vb6Compat.ToInt16(parameters["@Cd_Jogada"].Value),
            Vb6Compat.ToInt16(parameters["@Qt_JogadoresParaBater"].Value),
            parameters["@Cartela"].Value is DBNull
                ? string.Empty
                : Convert.ToString(parameters["@Cartela"].Value) ?? string.Empty,
            Vb6Compat.ToBoolean(parameters["@FimRodada"].Value));
}
