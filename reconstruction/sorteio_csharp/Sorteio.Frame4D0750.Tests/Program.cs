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

Console.WriteLine("PASS: 3 procedures, @ID_Rodada, IDs, retorno, CancellationToken e propagação de exceção.");
