namespace Sorteio.Frame4D0750;

/// <summary>
/// Reconstrói a estrutura do vetor legado (1..90), o embaralhamento por trocas
/// e o avanço sequencial observado. O algoritmo interno/estado do RNG VB6
/// permanece externo; o mapeamento do Single retornado foi reconstruído.
/// </summary>
public sealed class LegacyBallSequence
{
    public const int BallCount = 90;
    private readonly string[] _balls;
    private short _drawCount;

    private LegacyBallSequence(string[] balls) => _balls = balls;

    public short DrawCount => _drawCount;
    public string? CurrentBall { get; private set; }

    /// <summary>
    /// Mapeia o Single de rtcRandomNext para o índice VB6 de base 1:
    /// Fix(Single(i) * r) + 1. A multiplicação usa double para preservar
    /// o produto exato dos dois operandos binary32, como o intermediário x87.
    /// </summary>
    public static int MapRandomSingleToOneBasedIndex(int currentIndex, float randomValue)
    {
        if (currentIndex is < 1 or > BallCount)
            throw new ArgumentOutOfRangeException(nameof(currentIndex));
        if (!float.IsFinite(randomValue) || randomValue < 0f || randomValue >= 1f)
            throw new ArgumentOutOfRangeException(nameof(randomValue), "O valor deve estar no intervalo [0, 1).");

        var product = (double)(float)currentIndex * (double)randomValue;
        var selected = checked((int)Math.Truncate(product) + 1);
        if (selected < 1 || selected > currentIndex)
            throw new InvalidOperationException("O mapeamento RNG produziu índice fora do intervalo VB6.");
        return selected;
    }

    /// <summary>
    /// Inicializa "1".."90" e executa as trocas em ordem decrescente.
    /// O seletor recebe i e retorna um índice VB6 em [1, i].
    /// </summary>
    public static LegacyBallSequence Create(Func<int, int> chooseOneBasedIndex)
    {
        ArgumentNullException.ThrowIfNull(chooseOneBasedIndex);
        var balls = Enumerable.Range(1, BallCount)
            .Select(value => value.ToString(System.Globalization.CultureInfo.InvariantCulture))
            .ToArray();

        for (var i = BallCount; i >= 1; i--)
        {
            var selected = chooseOneBasedIndex(i);
            if (selected < 1 || selected > i)
                throw new ArgumentOutOfRangeException(nameof(chooseOneBasedIndex),
                    $"O índice selecionado deve estar entre 1 e {i}.");
            (balls[i - 1], balls[selected - 1]) = (balls[selected - 1], balls[i - 1]);
        }
        return new LegacyBallSequence(balls);
    }

    /// <summary>Incrementa antes de consultar o slot, como em 0x004D082D–0x004D089E.</summary>
    public string NextBall()
    {
        _drawCount = checked((short)(_drawCount + 1));
        if (_drawCount < 1 || _drawCount > BallCount)
            throw new IndexOutOfRangeException("QtBolaSorteada ultrapassou o limite de 90 elementos.");
        CurrentBall = _balls[_drawCount - 1];
        return CurrentBall;
    }
}
