namespace Sorteio.Frame4D0750.Database;

public sealed record SorteioResult(
    short CdJogada,
    short QtJogadoresParaBater,
    string Cartela,
    bool FimRodada);
