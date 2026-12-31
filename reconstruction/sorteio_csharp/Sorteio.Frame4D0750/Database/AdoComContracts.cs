namespace Sorteio.Frame4D0750.Database;

/// <summary>
/// Static ADO COM member metadata recovered from receiver/IID/vtable/typelib
/// evidence. This catalog is descriptive only and never invokes COM.
/// </summary>
public sealed record AdoMemberContract(
    string InterfaceName,
    Guid InterfaceId,
    string MemberName,
    int VtableSlot,
    int DispId,
    string Invocation,
    int ArgumentCount,
    string Evidence);

public static class AdoComContracts
{
    private const string Evidence =
        "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL";

    public static IReadOnlyList<AdoMemberContract> Members { get; } =
    [
        new("Connection15", Guid.Parse("00000515-0000-0010-8000-00AA006D2EA4"),
            "Execute", 0x40, 0x0006, "method", 4, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Source", 0x70, 0x03F3, "property_put", 1, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Open", 0xA0, 0x03FE, "method", 5, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Filter", 0xC0, 0x0406, "property_put", 1, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "EOF", 0x50, 0x03EE, "property_get", 1, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "RecordCount", 0x68, 0x03F2, "property_get", 1, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "AddNew", 0x78, 0x03F4, "method", 2, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Collect", 0xFC, -8, "property_get", 2, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Collect", 0x100, -8, "property_put", 2, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Update", 0xAC, 0x0401, "method", 2, Evidence),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Sort", 0xD4, 0x0407, "property_put", 1, Evidence)
    ];

    public static AdoMemberContract Get(
        string interfaceName,
        string memberName,
        int? vtableSlot = null,
        string? invocation = null)
    {
        var matches = Members.Where(item =>
            item.InterfaceName == interfaceName &&
            item.MemberName == memberName &&
            (vtableSlot is null || item.VtableSlot == vtableSlot) &&
            (invocation is null || item.Invocation == invocation)).ToArray();

        return matches.Length switch
        {
            0 => throw new KeyNotFoundException(
                $"Membro ADO não catalogado: {interfaceName}.{memberName}"),
            1 => matches[0],
            _ => throw new InvalidOperationException(
                $"Membro ADO ambíguo; informe slot/invocation: {interfaceName}.{memberName}")
        };
    }

    public static void Validate()
    {
        var keys = Members.Select(item =>
            (item.InterfaceName, item.MemberName, item.VtableSlot)).ToArray();
        if (keys.Distinct().Count() != keys.Length)
            throw new InvalidOperationException("Contrato ADO duplicado.");

        foreach (var item in Members)
        {
            if (item.InterfaceId == Guid.Empty || item.VtableSlot < 0 ||
                item.ArgumentCount < 0)
                throw new InvalidOperationException(
                    $"Contrato ADO inválido: {item.InterfaceName}.{item.MemberName}");

            if (item.Invocation is not ("method" or "property_get" or "property_put"))
                throw new InvalidOperationException(
                    $"Invocação ADO inválida: {item.InterfaceName}.{item.MemberName}");
        }
    }
}
