namespace Sorteio.Frame4D0750;

/// <summary>
/// Reproduces the statically recovered WORD ByRef predicate in IniciaRodada.
/// The caller's dialog paths pass -1 (continue interrupted sale) or 0 (start).
/// </summary>
public static class IniciaRoundContract
{
    /// <summary>
    /// Mirrors (Not arg_C) And (latestRoundId = formRoundId).
    /// Bitwise operators are intentional: the legacy routine evaluates both
    /// Variant operands before applying VB's And/coercion behavior.
    /// </summary>
    public static bool ShouldEnterExistingRoundPath(short argC, int latestRoundId, int formRoundId)
    {
        var notArgC = unchecked((short)~argC);
        var notArgCBoolean = notArgC != 0;
        var sameRound = latestRoundId == formRoundId;
        return notArgCBoolean & sameRound;
    }

    /// <summary>
    /// Mirrors the observed gate at 004BABAE..004BABF2. The slot's meaning
    /// remains unidentified; this method models only its Boolean result.
    /// </summary>
    public static bool ShouldCallSpNovaRodada(short argC, bool slot7C0Result) =>
        (argC == 0) & slot7C0Result;

    public static short ContinueInterruptedSaleArgument => -1;
    public static short StartNewRoundArgument => 0;
}