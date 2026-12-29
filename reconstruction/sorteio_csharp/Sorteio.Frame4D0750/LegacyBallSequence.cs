namespace Sorteio.Frame4D0750;

/// <summary>
/// Reconstrói a estrutura do vetor legado (1..90), o embaralhamento por trocas
/// e o avanço sequencial observado. A escolha aleatória do índice é injetada:
/// o mapeamento exato de rtcRandomNext ainda não foi validado.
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
    /// Inicializa "1".."90" e executa as trocas em ordem decrescente.
    /// O seletor recebe o índice corrente (1..i) e deve retornar um índice
    /// VB6 de base 1 dentro de [1, i]. Não é um gerador aleatório.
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
