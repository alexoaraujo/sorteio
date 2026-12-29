using Sorteio.Frame4D0750;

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

    Console.WriteLine($"OK: {cases.Length} casos de classificação.");
    return;
}

Console.WriteLine("Sorteio — reconstrução parcial do frame 004D0750");
Console.WriteLine("Execute com --self-test para validar a tabela de despacho.");
