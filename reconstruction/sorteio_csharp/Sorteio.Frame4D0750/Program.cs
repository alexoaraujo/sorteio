using System.Globalization;
using Sorteio.Frame4D0750;
using Sorteio.Frame4D0750.Database;

if (args.Length == 1 && args[0] == "--self-test")
{
    var cases = new (uint Value, Frame40750Branch Expected)[]
    {
        (3u, Frame40750Branch.Target004D1872),
        (4u, Frame40750Branch.Target004D19D6),
        (5u, Frame40750Branch.Target004D19E7),
        (0u, Frame40750Branch.Target004D19F6),
        (6u, Frame40750Branch.Target004D19F6),
        (uint.MaxValue, Frame40750Branch.Target004D19F6)
    };

    foreach (var item in cases)
    {
        var actual = Frame40750Dispatch.ClassifyControlValue(item.Value);
        if (actual != item.Expected)
            throw new InvalidOperationException(
                $"DWORD {item.Value}: esperado {item.Expected}, obtido {actual}");
    }

    if (Vb6Compat.ToInt16(32767) != short.MaxValue ||
        Vb6Compat.ToInt16(-32768) != short.MinValue ||
        Vb6Compat.ToBoolean(0) ||
        !Vb6Compat.ToBoolean(-1))
        throw new InvalidOperationException("Falha na compatibilidade de conversão VB6.");

    try
    {
        _ = Vb6Compat.ToInt16(32768);
        throw new InvalidOperationException("Overflow VB6 deveria ser rejeitado.");
    }
    catch (OverflowException)
    {
    }

    Console.WriteLine($"OK: {cases.Length} casos de classificação + conversões VB6.");
    return;
}

if (args.Length == 5 && args[0] == "--sorteio" && args[4] == "--confirm-write")
{
    var connectionString = Environment.GetEnvironmentVariable("SORTEIO_SQLSERVER_CONNECTION_STRING");
    if (string.IsNullOrWhiteSpace(connectionString))
        throw new InvalidOperationException("Defina SORTEIO_SQLSERVER_CONNECTION_STRING.");

    var idRodada = int.Parse(args[1], CultureInfo.InvariantCulture);
    var bola = byte.Parse(args[2], CultureInfo.InvariantCulture);
    var cancelar = int.Parse(args[3], CultureInfo.InvariantCulture);

    var repository = new SorteioRepository(connectionString);
    var result = await repository.RegisterBallAsync(idRodada, bola, cancelar);
    Console.WriteLine($"Cd_Jogada={result.CdJogada}; Qt_JogadoresParaBater={result.QtJogadoresParaBater}; FimRodada={result.FimRodada}; Cartela={result.Cartela}");
    return;
}

Console.WriteLine("Sorteio — reconstrução incremental com adaptador dbBingo.");
Console.WriteLine("Classificador: --self-test");
Console.WriteLine("Operação SQL (grava): --sorteio <id-rodada> <bola-0-255> <cancelar-0-ou-1> --confirm-write");
Console.WriteLine("A operação SQL exige SORTEIO_SQLSERVER_CONNECTION_STRING e confirmação explícita.");
