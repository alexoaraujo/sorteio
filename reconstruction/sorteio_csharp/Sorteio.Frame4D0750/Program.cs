using System.Globalization;
using Sorteio.Frame4D0750;
using Sorteio.Frame4D0750.Database;

if (args.Length == 1 && args[0] == "--self-test")
{
    AdoComContracts.Validate();
    if (AdoComContracts.Members.Count != 11 ||
        AdoComContracts.Get("Connection15", "Execute") is not
            { VtableSlot: 0x40, DispId: 0x0006, ArgumentCount: 4 } ||
        AdoComContracts.Get("Recordset15", "Source") is not
            { VtableSlot: 0x70, Invocation: "property_put" } ||
        AdoComContracts.Get("Recordset15", "Open") is not
            { VtableSlot: 0xA0, ArgumentCount: 5 } ||
        AdoComContracts.Get("Recordset15", "Filter") is not
            { VtableSlot: 0xC0, DispId: 0x0406, Invocation: "property_put" } ||
        AdoComContracts.Get("Recordset15", "EOF") is not
            { VtableSlot: 0x50, DispId: 0x03EE, ArgumentCount: 1 } ||
        AdoComContracts.Get("Recordset15", "AddNew") is not
            { VtableSlot: 0x78, DispId: 0x03F4, ArgumentCount: 2 } ||
        AdoComContracts.Get("Recordset15", "Collect", 0xFC, "property_get") is not
            { DispId: -8, ArgumentCount: 2 } ||
        AdoComContracts.Get("Recordset15", "Collect", 0x100, "property_put") is not
            { DispId: -8, ArgumentCount: 2 } ||
        AdoComContracts.Get("Recordset15", "Update") is not
            { VtableSlot: 0xAC, DispId: 0x0401, ArgumentCount: 2 } ||
        AdoComContracts.Get("Recordset15", "Sort") is not
            { VtableSlot: 0xD4, DispId: 0x0407, Invocation: "property_put" })
        throw new InvalidOperationException("Falha no catálogo estático de membros ADO.");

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

    if (LegacyBallSequence.MapRandomSingleToOneBasedIndex(90, 0f) != 1 ||
        LegacyBallSequence.MapRandomSingleToOneBasedIndex(90, MathF.BitDecrement(1f)) != 90 ||
        LegacyBallSequence.MapRandomSingleToOneBasedIndex(1, 0.75f) != 1)
        throw new InvalidOperationException("Falha no mapeamento Single RNG VB6.");

    try
    {
        _ = LegacyBallSequence.MapRandomSingleToOneBasedIndex(90, 1f);
        throw new InvalidOperationException("Valor RNG igual a 1 deveria ser rejeitado.");
    }
    catch (ArgumentOutOfRangeException)
    {
    }

    var vb6Rng = new LegacyVb6Random();
    if (vb6Rng.State != LegacyVb6Random.DefaultInitialState || vb6Rng.State != 0x00050000)
        throw new InvalidOperationException("Seed padrão do contexto VB6 incorreta.");
    uint[] expectedStates = { 0x00B49EC3, 0x00888E7A, 0x00945B55, 0x004A20C4, 0x004D4C77,
        0x00C6555E, 0x000396A9, 0x00C2BEC8, 0x00D0826B, 0x00B58382 };
    float[] expectedValues = { 0.7055475f, 0.5334240f, 0.5795186f, 0.2895625f, 0.3019480f,
        0.7747401f, 0.01401764f, 0.7607236f, 0.8144900f, 0.7090379f };
    for (var i = 0; i < expectedStates.Length; i++)
        if (Math.Abs(vb6Rng.NextSingle() - expectedValues[i]) > 0.0000001f || vb6Rng.State != expectedStates[i])
            throw new InvalidOperationException($"Falha no vetor LCG MSVBVM60, passo {i + 1}.");

    var midnightRounded = new LegacyVb6Random(0x12345678);
    midnightRounded.RandomizeFromTimeOfDay(23, 59, 59, 999);
    var midnightSingle = new LegacyVb6Random(0x12345678);
    midnightSingle.RandomizeFromTimerSingle(86400f);
    if (midnightRounded.State != midnightSingle.State)
        throw new InvalidOperationException("23:59:59.999 deve arredondar para Timer Single 86400.");

    var seededRng = new LegacyVb6Random(0x12345678);
    seededRng.RandomizeFromTimeOfDay(12, 0, 0, 125);
    if (seededRng.State != 0x12870878 ||
        Math.Abs(seededRng.NextSingle() - 0.024984062f) > 0.0000001f)
        throw new InvalidOperationException("Falha na mistura de Timer/Single do Randomize legado.");

    var rngSequence = new LegacyVb6Random().CreateShuffledBallSequence();
    var rngBalls = Enumerable.Range(0, 90).Select(_ => rngSequence.NextBall()).ToArray();
    string[] expectedPrefix = { "30", "16", "11", "78", "3", "47", "85", "8", "71", "76" };
    if (!rngBalls.Take(expectedPrefix.Length).SequenceEqual(expectedPrefix) || rngBalls.Distinct().Count() != 90)
        throw new InvalidOperationException("Falha no vetor determinístico ou permutação de 90 bolas.");

    var timerSeededRng = new LegacyVb6Random();
    timerSeededRng.RandomizeFromTimeOfDay(12, 0, 0, 125);
    if (timerSeededRng.State != 0x00870800)
        throw new InvalidOperationException("Falha na seed Timer controlada a partir do estado padrão.");
    var timerSeededSequence = timerSeededRng.CreateShuffledBallSequence();
    var timerSeededPrefix = Enumerable.Range(0, 10).Select(_ => timerSeededSequence.NextBall()).ToArray();
    string[] expectedTimerPrefix = { "48", "64", "74", "51", "30", "60", "39", "49", "29", "8" };
    if (!timerSeededPrefix.SequenceEqual(expectedTimerPrefix))
        throw new InvalidOperationException("Falha no vetor Randomize/Timer + embaralhamento VB6.");

    var identity = LegacyBallSequence.Create(i => i);
    if (identity.NextBall() != "1" || identity.NextBall() != "2")
        throw new InvalidOperationException("Falha na sequência inicial 1..90.");

    var swapped = LegacyBallSequence.Create(_ => 1);
    var seen = new HashSet<string>();
    for (var i = 0; i < LegacyBallSequence.BallCount; i++)
        if (!seen.Add(swapped.NextBall()))
            throw new InvalidOperationException("Bola duplicada no vetor embaralhado.");
    if (seen.Count != 90 || !seen.SetEquals(Enumerable.Range(1, 90).Select(x => x.ToString(CultureInfo.InvariantCulture))))
        throw new InvalidOperationException("O vetor não preservou exatamente 1..90.");
    try
    {
        _ = swapped.NextBall();
        throw new InvalidOperationException("A 91ª bola deveria exceder o limite.");
    }
    catch (IndexOutOfRangeException)
    {
    }
    if (swapped.DrawCount != 91)
        throw new InvalidOperationException("A 91ª leitura deve preservar o contador incrementado em 91.");

    if (LegacyTimeFormat.FromDateDiffSeconds(0) != "00:00" ||
        LegacyTimeFormat.FromDateDiffSeconds(59) != "00:59" ||
        LegacyTimeFormat.FromDateDiffSeconds(60) != "01:00" ||
        LegacyTimeFormat.FromDateDiffSeconds(61) != "01:01" ||
        LegacyTimeFormat.FromDateDiffSeconds(-61) != "01:12" ||
        LegacyTimeFormat.FromDateDiffSeconds(6000) != "100:0" ||
        LegacyTimeFormat.Difference(null, DateTime.Now) is not null)
        throw new InvalidOperationException("Falha na compatibilidade temporal dbo.f_DifMinSeg.");

    var boundaryStart = new DateTime(2026, 1, 1, 12, 0, 0, 900);
    if (LegacyTimeFormat.Difference(boundaryStart, boundaryStart.AddMilliseconds(200)) != "00:01")
        throw new InvalidOperationException("DATEDIFF(second) deve contar limites atravessados.");

    if (IniciaRoundContract.InitialByRefOutput != -1 ||
        IniciaRoundContract.ExplicitFailureByRefOutput != 0 ||
        IniciaRoundContract.Slot7C0FalseEarlyExitOutput != -1 ||
        IniciaRoundContract.ContinueInterruptedSaleArgument != -1 ||
        IniciaRoundContract.StartNewRoundArgument != 0 ||
        !IniciaRoundContract.ShouldEnterExistingRoundPath(0, 42, 42) ||
        IniciaRoundContract.ShouldEnterExistingRoundPath(-1, 42, 42) ||
        IniciaRoundContract.ShouldEnterExistingRoundPath(0, 42, 43) ||
        !IniciaRoundContract.ShouldEnterExistingRoundPath(1, 42, 42) ||
        !IniciaRoundContract.ShouldEnterExistingRoundPath(short.MinValue, 42, 42) ||
        !IniciaRoundContract.ShouldEnterExistingRoundPath(short.MaxValue, 42, 42) ||
        !IniciaRoundContract.ShouldCallSpNovaRodada(0, true) ||
        IniciaRoundContract.ShouldCallSpNovaRodada(0, false) ||
        IniciaRoundContract.ShouldCallSpNovaRodada(-1, true) ||
        IniciaRoundContract.ShouldCallSpNovaRodada(1, true) ||
        !IniciaRoundContract.ShouldEnterExistingRoundPath(0, int.MinValue, int.MinValue) ||
        !IniciaRoundContract.ShouldEnterExistingRoundPath(0, int.MaxValue, int.MaxValue) ||
        IniciaRoundContract.ShouldEnterExistingRoundPath(0, int.MinValue, int.MaxValue))
        throw new InvalidOperationException("Falha no contrato WORD ByRef de IniciaRodada ou nos limites Int32.");

    Console.WriteLine($"OK: {cases.Length} casos de classificação + conversões VB6 + mapeamento RNG Single + LCG MSVBVM60 + sequência 90 bolas.");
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
    using var cancellationTokenSource = new CancellationTokenSource();
    ConsoleCancelEventHandler cancelHandler = (_, eventArgs) =>
    {
        eventArgs.Cancel = true;
        cancellationTokenSource.Cancel();
    };
    Console.CancelKeyPress += cancelHandler;
    try
    {
        var result = await repository.RegisterBallAsync(
            idRodada, bola, cancelar, cancellationTokenSource.Token);
        Console.WriteLine($"Cd_Jogada={result.CdJogada}; Qt_JogadoresParaBater={result.QtJogadoresParaBater}; FimRodada={result.FimRodada}");
    }
    finally
    {
        Console.CancelKeyPress -= cancelHandler;
    }
    return;
}

Console.WriteLine("Sorteio — reconstrução incremental com adaptador dbBingo.");
Console.WriteLine("Classificador: --self-test");
Console.WriteLine("Operação SQL (grava): --sorteio <id-rodada> <bola-0-255> <cancelar-int> --confirm-write");
Console.WriteLine("A operação SQL exige SORTEIO_SQLSERVER_CONNECTION_STRING e confirmação explícita.");
