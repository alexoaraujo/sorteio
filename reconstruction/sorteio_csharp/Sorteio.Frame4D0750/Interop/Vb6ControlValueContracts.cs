namespace Sorteio.Frame4D0750.Interop;

/// <summary>
/// Static, evidence-backed late-bound Value member contracts recovered from
/// cmdProcessar_UnknownEvent_9. This describes dispatch metadata, not a live COM binding.
/// </summary>
public sealed record Vb6ControlValueContract(
    string CallSiteVa,
    string Control,
    int VtableSlot,
    string TypeLibrary,
    string InterfaceName,
    string InterfaceIid,
    int DispId,
    string Member,
    string TypeLibKind,
    string RuntimeWFlags,\n    int ArgumentCount = 0,\n    bool ArgumentVectorPresent = false,\n    int NamedArgumentCount = 0,\n    bool NamedArgumentVectorPresent = false,\n    string LcidSource = "runtime global field +0x44; fallback 0x409");

public static class Vb6ControlValueContracts
{
    public static IReadOnlyList<Vb6ControlValueContract> All { get; } =
    [
        new("00494E79", "txtDt_Inicio", 0x39C, "TDBDate", "ITDBDate", "A49CE0E2-C0F9-11D2-B0EA-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00494EB8", "txtHr_Inicio", 0x384, "TDBTime", "ITDBTime", "66A5AC42-25A9-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00494F48", "txtDt_Fim", 0x3A0, "TDBDate", "ITDBDate", "A49CE0E2-C0F9-11D2-B0EA-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00494F87", "txtHr_Fim", 0x388, "TDBTime", "ITDBTime", "66A5AC42-25A9-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("004950B0", "cboTipoRodada", 0x36C, "DataWidgets", "_DSSDBCombo", "4A4AA698-3E6F-11D2-822F-00104B9E07A1", 0x2E, "Value", "VARIABLE/VARKIND_3", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("004950EF", "txtVl_Cartela", 0x35C, "TDBNumber", "ITDBNumber", "49CBFCC1-1337-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00495852", "txtVl_Cartela", 0x35C, "TDBNumber", "ITDBNumber", "49CBFCC1-1337-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00495954", "txtVl_Serie", 0x364, "TDBNumber", "ITDBNumber", "49CBFCC1-1337-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00495A56", "txtVl_Linha", 0x368, "TDBNumber", "ITDBNumber", "49CBFCC1-1337-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00495B58", "txtVl_Bingo", 0x374, "TDBNumber", "ITDBNumber", "49CBFCC1-1337-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00495C5A", "txtQt_BolaMaxima", 0x360, "TDBNumber", "ITDBNumber", "49CBFCC1-1337-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00495D5C", "cboTipoSerie", 0x370, "DataWidgets", "_DSSDBCombo", "4A4AA698-3E6F-11D2-822F-00104B9E07A1", 0x2E, "Value", "VARIABLE/VARKIND_3", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00495E5E", "txtQt_CartJogador", 0x378, "TDBNumber", "ITDBNumber", "49CBFCC1-1337-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00495F60", "cboTipoRodada", 0x36C, "DataWidgets", "_DSSDBCombo", "4A4AA698-3E6F-11D2-822F-00104B9E07A1", 0x2E, "Value", "VARIABLE/VARKIND_3", "DISPATCH_METHOD|DISPATCH_PROPERTYGET"),
        new("00496304", "txtIntervalo", 0x380, "TDBNumber", "ITDBNumber", "49CBFCC1-1337-11D2-9BBF-00A024695830", 0x00, "Value", "FUNCTION/PROPERTYGET", "DISPATCH_METHOD|DISPATCH_PROPERTYGET")
    ];

    public static Vb6ControlValueContract GetByCallSite(string callSiteVa) =>
        All.Single(x => string.Equals(x.CallSiteVa, callSiteVa, StringComparison.OrdinalIgnoreCase));
}
