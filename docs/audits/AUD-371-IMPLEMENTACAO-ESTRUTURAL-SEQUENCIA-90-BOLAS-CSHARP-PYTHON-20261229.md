# AUD-371 — Implementação estrutural da sequência de 90 bolas em C# e Python

**Data:** 2026-12-29  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Dependência de evidência:** AUD-369 e AUD-370  
**Escopo:** primeira fatia de código para vetor, trocas e consumo sequencial; sem emulação do RNG VB6.

## 1. Arquivos adicionados

### C#
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyBallSequence.cs`
- `Program.cs`: self-test ampliado para verificar ordem inicial, permutação de 90 valores e limite da 91ª leitura.

### Python
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py`
- `reconstruction/sorteio_python/tests/test_ball_sequence.py`
- `TRACEABILITY.md` e README atualizados.

## 2. Comportamento modelado

- Criação dos valores textuais `"1"` até `"90"`.
- Trocas descendentes, de 90 até 1.
- Índice de troca fornecido por callback injetado e validado no intervalo `1..i`.
- Contador de sorteio separado da bola atual.
- Incremento antes da leitura do elemento, com falha de limite após a 90ª bola.
- Preservação do valor atual como string.

A interface do seletor é deliberadamente uma fronteira de teste. Não é `Random`, `Random.Shared`, `random.shuffle` nem implementação de `rtcRandomNext`. O mapeamento exato do RNG VB6 continua pendente.

## 3. Testes preparados

Python: cinco casos novos cobrem seletor identidade, ordem descendente de chamadas, preservação dos 90 valores, ausência de duplicatas, falha na 91ª leitura e rejeição de índices inválidos.

C#: o `--self-test` foi ampliado para cobrir vetor inicial, permutação, ausência de duplicatas e limite da 91ª leitura, além dos casos anteriores do classificador e conversões VB6.

## 4. Resultado real da validação nesta sequência

A sincronização dos novos arquivos para o staging remoto por Desktop Commander terminou com timeout. A execução Python foi tentada em seguida, mas falhou ao importar `sorteio_frame_4d0750.ball_sequence`, porque o arquivo novo não estava presente no staging. Portanto:

- Não há resultado aprovado dos cinco testes Python novos.
- Não há build/self-test C# após a nova unidade.
- A validação anterior do projeto (antes desta adição) não pode ser usada como evidência para os novos arquivos.

A próxima validação deve sincronizar os arquivos efetivamente publicados na branch para staging, confirmar sua presença por leitura e então executar `python -m unittest discover -s tests -v`, `py_compile` e `dotnet build --configuration Release`/ `--self-test`. Manter a ressalva do runtime disponível: staging tem .NET 10, target do projeto é .NET 8.

## 5. Segurança e limites

Nenhuma conexão SQL, chamada de stored procedure, DML ou execução do EXE original foi realizada. O código não implementa persistência nem comportamento COM desconhecido. Não houve alteração em `main`.
