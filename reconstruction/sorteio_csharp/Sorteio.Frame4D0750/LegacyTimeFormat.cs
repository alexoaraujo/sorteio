namespace Sorteio.Frame4D0750;

/// <summary>
/// Reproduces dbo.f_DifMinSeg from the recovered dbBingo SQL definition.
/// This is a pure compatibility helper; persistence remains in the stored procedure.
/// </summary>
public static class LegacyTimeFormat
{
    /// <summary>
    /// Models DATEDIFF(second, start, end) by counting second boundaries.
    /// Null inputs propagate to SQL NULL.
    /// </summary>
    public static string? Difference(DateTime? start, DateTime? end)
    {
        if (start is null || end is null)
            return null;

        var seconds = checked(
            (long)Math.Floor(end.Value.Ticks / (double)TimeSpan.TicksPerSecond) -
            (long)Math.Floor(start.Value.Ticks / (double)TimeSpan.TicksPerSecond));
        if (seconds is < int.MinValue or > int.MaxValue)
            throw new OverflowException("DATEDIFF(second) excedeu o intervalo int do SQL Server.");

        return FromDateDiffSeconds((int)seconds);
    }

    /// <summary>
    /// Mirrors the function's integer arithmetic, including its observed
    /// negative-interval behavior and assignment to CHAR(5).
    /// </summary>
    public static string FromDateDiffSeconds(int seconds)
    {
        if (seconds == int.MinValue)
            throw new OverflowException("ABS(int.MinValue) excede o intervalo int do SQL Server.");

        // SQL Server integer division truncates toward zero; FLOOR(int/60)
        // therefore preserves that integer quotient.
        var quotient = seconds / 60;
        var minutes = Math.Abs(quotient);
        var remainder = Math.Abs(checked(seconds - (60 * minutes)));
        var text = $"{(minutes < 10 ? "0" : string.Empty)}{minutes}:{(remainder < 10 ? "0" : string.Empty)}{remainder}";
        return text.Length > 5 ? text[..5] : text.PadRight(5);
    }
}
