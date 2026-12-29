# AUD-367 — Conversões de copyback VB6 implementadas em C# e Python

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Base técnica:** AUD-365 e AUD-366.

## 1. Alterações

### C#
- `SorteioResult.CdJogada` e `QtJogadoresParaBater` passaram a `short`.
- `SorteioResult.FimRodada` passou a `bool`.
- Novo `Database/Vb6Compat.cs`: `ToInt16` e `ToBoolean`.
- `SorteioRepository` aplica conversões explícitas nos outputs.
- `--self-test` cobre limites signed 16-bit, Boolean false/true e overflow.

### Python
- Novo `vb6_compat.py`: `to_vb6_i2` com faixa -32768..32767 e `to_vb6_boolean`.
- `SorteioResult.fim_rodada` agora é bool; outputs numéricos passam por conversão de 16 bits.
- Testes para limites, overflow e valores Boolean.

## 2. Validação remota

**Python**
- `python -m unittest discover -s tests -v`: 9/9 testes aprovados.
- `py_compile` executado para `repository.py` e `vb6_compat.py`.

**C#**
- `dotnet build --configuration Release`: build bem-sucedido, 0 warnings, 0 errors.
- `--self-test`: `OK: 6 casos de classificação + conversões VB6.`
- O ambiente de staging tem runtime .NET 10, não .NET 8; o teste foi executado com `DOTNET_ROLL_FORWARD=Major`. O build tem target `net8.0`, mas execução em runtime .NET 8 nativo ainda precisa ser verificada.

## 3. Limites

- Testes são unitários/estáticos; não houve conexão SQL nem execução de `dbo.sp_SORTEIO`.
- A conversão Boolean foi implementada conforme o helper VB6 observado `__vbaBoolVar`; confirmar valores NULL e valores fora de 0/1 em ambiente isolado.
- ADO declarou `FimRodada` como `adInteger`, SQL como `smallint`, e o cliente VB6 converteu Variant para Boolean. A reconstrução mantém SQL `smallint` e expõe a semântica de copyback como Boolean, sem afirmar equivalência end-to-end ainda.

## 4. Próximas etapas

1. Obter runtime .NET 8 no staging para teste nativo.
2. Construir testes com provider SQL simulado para NULL, overflow e outputs.
3. Identificar por metadados os campos do formulário nos offsets `+0x70` e `+0xA0`.
4. Montar SQL Server isolado com schema dbBingo e dados sintéticos antes de qualquer teste integrado.
