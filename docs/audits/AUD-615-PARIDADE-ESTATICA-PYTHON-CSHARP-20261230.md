# AUD-615 — Paridade estática Python/C# da sequência de bolas
Data: 2026-12-30

## Escopo
Comparação estática, somente leitura, entre as implementações Python e C# da sequência de 90 bolas, do mapeamento RNG Single, do LCG/Randomize e da formatação temporal. Não houve execução de código nesta etapa, alteração de código, acesso SQL/Neon ou uso do runtime legado.

Branch auditada: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `3f7eb33f2c1fa17f80a308834709c721e10cae97`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Arquivos e blobs conferidos
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py` — `a3e9b1858cad613b879f16b0e3d7a5fde61a3878`
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/vb6_random.py` — `13c010c216187cbaae944f5895e58f81958dd2fa`
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/time_format.py` — `5846600568dc49d3da8bdc4b2d7556c27379a815`
- `reconstruction/sorteio_python/tests/test_ball_sequence.py` — `1ffaf117ad8235df6297c5a43f2dd9a14d888fd7`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyBallSequence.cs` — `43e3ac49b0b967b4118bad601097595a114a3bf9`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyVb6Random.cs` — `112482a0b2cdff0ece8b727a2385082f5f63c62f`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyTimeFormat.cs` — `83f3d013b7b3ff823c79cd58935c1cf62402b1d7`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs` — `a4fb5d706c24d5960d3491dbff1a3b2adaed9fe3`

## Resultado comparativo

### Comportamentos alinhados por inspeção
1. **Inicialização e trocas:** ambas criam os valores textuais 1..90 e percorrem os índices em ordem decrescente, trocando o slot atual com o índice selecionado de base 1.
2. **Mapeamento RNG:** ambas implementam `Fix(Single(i) * r) + 1`, validam o domínio do índice e o intervalo Single [0,1), e promovem os operandos binary32 para precisão maior antes do produto.
3. **Avanço:** ambas incrementam o contador antes de consultar a posição. Na 91ª leitura o contador fica em 91 e ocorre erro de limite; o contador de 16 bits também tem proteção contra overflow.
4. **LCG e Randomize:** constantes, máscara de 24 bits, estado inicial padrão `0x00050000`, mistura dos bits de Timer Single e conversão do próximo valor são estruturalmente correspondentes.
5. **Formatação temporal:** ambas contam limites de segundo para simular DATEDIFF(second), tratam nulos e reproduzem a aritmética inteira e o truncamento para CHAR(5), inclusive o caso negativo coberto pelos testes C#.

### Achado AUD-615-01 — Encapsulamento/invariante do vetor diverge
**Severidade:** baixa; robustez da API de reconstrução, não divergência do caminho normal de fábrica.

- Em C#, o construtor de `LegacyBallSequence` é `private`; instâncias só são produzidas por `Create`, que constrói internamente exatamente 90 elementos.
- Em Python, `LegacyBallSequence.__init__(self, balls: list[str])` é público, guarda a mesma lista recebida sem cópia e não valida tamanho nem conteúdo.
- Consequência demonstrável pela estrutura do código: um chamador pode instanciar a classe diretamente com lista curta/arbitrária, ou alterar a lista original após a construção. Assim, a invariante 1..90 garantida pelo caminho `create` não é garantida por todas as instâncias Python, ao contrário do C#.
- Não há evidência de que o código atual use o construtor diretamente fora de `create`; portanto, não se declara defeito no fluxo normal de sorteio.
- Recomendação: em uma alteração futura e isolada, tornar a construção direta não pública por convenção/fábrica privada, ou copiar e validar o vetor no construtor. Definir se a validação exige exatamente a permutação textual 1..90 antes de alterar, para não impor regra não documentada a consumidores externos.

## Limitações e pendências
- Comparação baseada nos arquivos versionados acima; não é prova de equivalência dinâmica com VB6/MSVBVM60.
- Não foram executados testes nesta etapa. Os resultados de execução anteriores permanecem exclusivamente os registrados em AUD-613.
- A validação C# com SDK/runtime .NET 8 nativos continua pendente; AUD-613 usou .NET 10 com roll-forward Major.
- Não foram inferidas semânticas adicionais de COM, banco ou regras de negócio.

## Segurança e escopo operacional
Nenhum executável legado foi iniciado; nenhuma DLL, OCX ou ActiveX foi carregada; Registry não foi alterado; nenhum banco/SQL/Neon foi acessado; nenhum workflow foi executado. Nenhum código de produção foi modificado.

## Conclusão
A leitura estática indica correspondência estrutural nos algoritmos centrais de sequência, RNG e formatação temporal. Foi identificado um ponto de robustez na API Python: o construtor público permite instâncias que não preservam a invariante mantida pelo construtor privado C#. A correção fica recomendada, mas não foi aplicada nesta auditoria por exigir decisão explícita sobre o contrato de construção.
