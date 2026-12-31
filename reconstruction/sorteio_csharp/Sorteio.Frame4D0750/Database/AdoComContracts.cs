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
    public static IReadOnlyList<AdoMemberContract> Members { get; } =
    [
        new("Connection15", Guid.Parse("00000515-0000-0010-8000-00AA006D2EA4"),
            "Execute", 0x40, 0x0006, "method", 4,
            "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL"),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Source", 0x70, 0x03F3, "property_put", 1,
            "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL"),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Open", 0xA0, 0x03FE, "method", 5,
            "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL"),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "Filter", 0xC0, 0x0406, "property_put", 1,
            "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL"),
        new("Recordset15", Guid.Parse("0000050E-0000-0010-8000-00AA006D2EA4"),
            "EOF", 0x50, 0x03EE, "property_get", 0,
            "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL")
    ];

    public static AdoMemberContract Get(string interfaceName, string memberName) =>
        Members.SingleOrDefault(item =>
            item.InterfaceName == interfaceName && item.MemberName == memberName)
        ?? throw new KeyNotFoundException($"Membro ADO não catalogado: {interfaceName}.{memberName}");

    public static void Validate()
    {
        var keys = Members.Select(item => (item.InterfaceName, item.MemberName)).ToArray();
        if (keys.Distinct().Count() != keys.Length)
            throw new InvalidOperationException("Contrato ADO duplicado.");

        foreach (var item in Members)
        {
            if (item.InterfaceId == Guid.Empty || item.VtableSlot < 0 ||
                item.DispId < 0 || item.ArgumentCount < 0)
                throw new InvalidOperationException(
                    $"Contrato ADO inválido: {item.InterfaceName}.{item.MemberName}");

            if (item.Invocation is not ("method" or "property_get" or "property_put"))
                throw new InvalidOperationException(
                    $"Invocação ADO inválida: {item.InterfaceName}.{item.MemberName}");
        }
    }
}
