namespace Sorteio.Frame4D0750;

/// <summary>
/// Destinos observados no despacho do frame VA 0x004D0750.
/// Os identificadores são endereços, não nomes de estados de negócio.
/// </summary>
public enum Frame40750Branch
{
    Target004D1872,
    Target004D19D6,
    Target004D19E7,
    Target004D19F6
}

public static class Frame40750Dispatch
{
    /// <summary>
    /// Reproduz exclusivamente as comparações DWORD em 0x004D1845–0x004D1868.
    /// Não modela os efeitos dos blocos de destino nem chamadas COM.
    /// </summary>
    public static Frame40750Branch ClassifyControlValue(uint value) =>
        value switch
        {
            3u => Frame40750Branch.Target004D1872,
            4u => Frame40750Branch.Target004D19D6,
            5u => Frame40750Branch.Target004D19E7,
            _  => Frame40750Branch.Target004D19F6
        };
}
