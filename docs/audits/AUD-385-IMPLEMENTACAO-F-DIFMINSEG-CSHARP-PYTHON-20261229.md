# AUD-385 — Implementação compatível de f_DifMinSeg em C# e Python

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Base de evidência:** AUD-384 e os exports SQL originais de dbBingo.

## Implementação

Foram adicionados:
- C#: `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyTimeFormat.cs`
- Python: `reconstruction/sorteio_python/src/sorteio_frame_4d0750/time_format.py`
- Testes Python: `reconstruction/sorteio_python/tests/test_time_format.py`
- Self-test C#: `Program.cs` atualizado.

A API pura recebe os dois instantes e devolve string compatível ou `null` quando um argumento é nulo. Também expõe um helper que recebe diretamente o inteiro de segundos para vetores de compatibilidade.

## Semântica preservada

A implementação reproduz:
1. Contagem de limites de segundo de `DATEDIFF(second, start, end)`, não divisão de duração por 60 após arredondamento.
2. Divisão inteira SQL com truncamento em direção a zero.
3. `ABS(FLOOR(@Seg / 60))` sobre o quociente inteiro.
4. O cálculo literal `ABS(@Seg - (60 * @Min))`, inclusive o comportamento peculiar para diferenças negativas.
5. Montagem textual e truncamento para exatamente cinco caracteres em `@AuxHora char(5)`.
6. Propagação de NULL para entrada nula.

Exemplos confirmados pelo algoritmo fonte:
- 0 → `00:00`
- 59 → `00:59`
- 60 → `01:00`
- 61 → `01:01`
- -60 → a concatenação excede cinco caracteres e é truncada para `01:12`
- -61 → também é truncada para `01:12`
- 6000 → `100:0` por truncamento de `char(5)`.

Os exemplos negativos não são uma normalização convencional de duração; são a reprodução literal da função SQL recuperada. Não substituir por uma implementação mais intuitiva.

## Validação em staging isolado

Python:
- `compileall`: sucesso.
- `unittest discover`: **32 testes aprovados**.
- Inclui fronteira de segundo atravessada, limites 59/60/61, negativos, truncamento `char(5)`, NULL e overflow.

C#:
- `dotnet build --configuration Release`: sucesso, **0 warnings / 0 errors**.
- `--self-test`: sucesso, incluindo cálculo temporal, fronteira de segundo, truncamento e demais vetores existentes.
- Runtime disponível no staging é .NET 10; o projeto tem target `net8.0`, portanto o self-test foi executado com `DOTNET_ROLL_FORWARD=Major`. Isso não equivale a validação no runtime nativo .NET 8.

## Limites

- Nenhuma procedure SQL foi executada.
- Nenhuma conexão ao SQL Server ou banco de produção foi aberta.
- A função é usada como cálculo puro para compatibilidade/testes; a persistência continua sob responsabilidade de `dbo.sp_AtuTempoRodada`, não de DML direto nos clientes.
- Os testes Python são vetores derivados da expressão SQL recuperada, não comparação diferencial com execução do SQL Server. Antes de declarar equivalência operacional total, validar os mesmos vetores em instância SQL Server descartável/isolada e confirmar as regras de arredondamento do tipo `datetime` no transporte do provider.

## Próximas prioridades

1. Recuperar os callsites VB6 que determinam quando `sp_AtuTempoRodada` é chamada e quais estados da rodada controlam o timer.
2. Integrar os cálculos temporais na camada de apresentação C#/Python sem persistência duplicada.
3. Continuar a reconciliação das procedures de início, interrupção, reinício e finalização com os fluxos observados no VB6.
