using System.Globalization;

namespace Sorteio.Frame4D0750.Database;

/// <summary>Conversions observed in the VB6 ADO binder copyback.</summary>
public static class Vb6Compat
{
    public static short ToInt16(object value) => Convert.ToInt16(value, CultureInfo.InvariantCulture);
    public static bool ToBoolean(object value) => Convert.ToBoolean(value, CultureInfo.InvariantCulture);
}
