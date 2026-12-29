namespace Sorteio.Frame4D0750;

/// <summary>
/// Reproduz a recorrência e o estado inicial observados em MSVBVM60 6.00.9782.
/// O construtor padrão usa 0x00050000, confirmado no caminho do construtor
/// do contexto; um DWORD explícito continua disponível para testes controlados.
/// </summary>
public sealed class LegacyVb6Random
{
    public const uint StateMask = 0x00FF_FFFF;
    public const uint DefaultInitialState = 0x0005_0000;
    private uint _state;

    /// <summary>Usa a seed instalada pelo inicializador de contexto MSVBVM60 6.00.9782.</summary>
    public LegacyVb6Random() : this(DefaultInitialState) { }

    /// <summary>Permite injetar um DWORD explícito para vetores e testes controlados.</summary>
    public LegacyVb6Random(uint initialState = DefaultInitialState) => _state = initialState;

    /// <summary>DWORD bruto observado em [state+4].</summary>
    public uint State => _state;

    /// <summary>
    /// Reproduz Randomize sem argumento: converte Timer para Single e mistura
    /// os 16 bits centrais no DWORD, preservando os bytes externos.
    /// </summary>
    public void RandomizeFromTimerSingle(float timerSeconds)
    {
        if (!float.IsFinite(timerSeconds) || timerSeconds < 0f || timerSeconds > 86400f)
            throw new ArgumentOutOfRangeException(nameof(timerSeconds));

        var bits = BitConverter.SingleToUInt32Bits(timerSeconds);
        var mixed16 = ((bits >> 16) ^ (bits & 0xFFFFu)) & 0xFFFFu;
        _state = (_state & 0xFF00_00FFu) | (mixed16 << 8);
    }

    /// <summary>
    /// Calcula Timer em segundos desde meia-noite, incluindo milissegundos,
    /// e arredonda para Single como o helper nativo antes da mistura.
    /// </summary>
    public void RandomizeFromTimeOfDay(int hour, int minute, int second, int millisecond)
    {
        if (hour is < 0 or > 23 || minute is < 0 or > 59 ||
            second is < 0 or > 59 || millisecond is < 0 or > 999)
            throw new ArgumentOutOfRangeException(nameof(hour), "Horário fora do domínio SYSTEMTIME.");
        var timer = hour * 3600d + minute * 60d + second + millisecond / 1000d;
        RandomizeFromTimerSingle((float)timer);
    }

    /// <summary>
    /// rtcRandomNext sem argumento avança o estado:
    /// (0xFFC39EC3 - state*0x2BC03) & 0xFFFFFF; retorna state / 2^24.
    /// </summary>
    public float NextSingle()
    {
        _state = unchecked(0xFFC3_9EC3u - _state * 0x0002_BC03u) & StateMask;
        return (float)(_state / 16_777_216d);
    }

    /// <summary>
    /// Aplica o RNG legado ao embaralhamento descendente de 90 bolas.
    /// Para reproduzir SortearTodasBolas, chame RandomizeFromTimeOfDay com
    /// o Timer capturado antes de criar a sequência.
    /// </summary>
    public LegacyBallSequence CreateShuffledBallSequence() =>
        LegacyBallSequence.Create(i => LegacyBallSequence.MapRandomSingleToOneBasedIndex(i, NextSingle()));
}
