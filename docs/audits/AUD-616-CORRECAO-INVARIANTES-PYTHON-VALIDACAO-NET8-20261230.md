# AUD-616 — Correção de invariantes Python e validação nativa .NET 8
Data: 2026-12-30

## Escopo
Correção isolada da fragilidade do construtor Python identificada em AUD-615, ampliação dos testes, validação Python e fechamento da pendência de validação C# em SDK/runtime .NET 8 nativos.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes deste relatório: `3832af44e9db7f4a7685f07899224cc045c5b572`
`main` antes do relatório: `3486c9400db51205f512681472efee71cd3ae342`

## Alterações Python

### `reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py`
Commit: `1a2e2fa7b7c963c61b3e50a317141bbd5514c048`
Blob: `58572bb062538ee5bf54918010856e5f2df75a46`
94 linhas.

O construtor agora:
- exige uma lista;
- exige exatamente 90 elementos;
- exige que todos os elementos sejam strings;
- exige a permutação textual exata de `"1"` a `"90"`;
- copia a lista de entrada, impedindo que mutações posteriores do chamador alterem a sequência.

A fábrica `create` e o algoritmo de trocas descendentes permanecem inalterados. Nenhuma lógica RNG ou regra de sorteio foi modificada.

### `reconstruction/sorteio_python/tests/test_ball_sequence.py`
Commit: `3832af44e9db7f4a7685f07899224cc045c5b572`
Blob: `166eb763242f0e112417f8d4b5daef95771062f3`
99 linhas.

Adicionados cinco testes:
1. rejeição de vetor com tamanho incorreto;
2. rejeição de valores que não formam a permutação;
3. rejeição de elementos não string;
4. cópia defensiva contra mutação externa;
5. rejeição de entrada que não seja lista.

## Validação Python
Ambiente remoto: Python 3.14.7.
Commit efetivamente testado: `3832af44e9db7f4a7685f07899224cc045c5b572`.

- `python -m compileall -q src tests`: sucesso.
- `python -m unittest discover -s tests -v`: 56 testes, 56 aprovados, 0 falhas/erros; duração reportada 0.036 s.
- `SORTEIO_SQLSERVER_CONNECTION_STRING` ausente.
- Uma primeira invocação do discovery foi feita a partir do diretório incorreto e resultou em erros de importação; corrigido o diretório de trabalho/PYTHONPATH, a suíte completa foi executada com sucesso.
- `git status --short` vazio após remover os diretórios `__pycache__` gerados.

## Validação C# nativa .NET 8
Máquina: `DESKTOP-C84FVAL`.

Instalações verificadas:
- SDK .NET `8.0.428`;
- `Microsoft.NETCore.App 8.0.34`;
- `Microsoft.AspNetCore.App 8.0.34`;
- `Microsoft.WindowsDesktop.App 8.0.34`.

Projeto: `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj`.
TargetFramework: `net8.0`.
Pacote: `Microsoft.Data.SqlClient 6.1.3`.

Execução bem-sucedida:
- `dotnet build ... --configuration Release --verbosity minimal`: compilação com êxito, 0 avisos, 0 erros; 17.46 s após restore.
- `dotnet run ... --configuration Release --no-build -- --self-test`: saída `OK: 6 casos de classificação + conversões VB6 + mapeamento RNG Single + LCG MSVBVM60 + sequência 90 bolas.`; exit code 0.
- `DOTNET_ROLL_FORWARD` removido do ambiente do processo, sem roll-forward Major.
- `SORTEIO_SQLSERVER_CONNECTION_STRING` ausente.
- A validação foi feita em worktree de origem AUD-612 (`ad47f70be0a1b6e46b94289d0fb1aac087d0f865`). O código C# validado corresponde ao blob `a4fb5d706c24d5960d3491dbff1a3b2adaed9fe3`, ainda inalterado na branch auditada.

## Integridade e segurança
- A worktree Python foi criada separadamente no commit `3832af44e9db7f4a7685f07899224cc045c5b572`; terminou sem alterações rastreadas.
- A worktree C# foi limpa após a validação, removendo apenas os diretórios de build `bin` e `obj`.
- Nenhum SQL, DML, banco de produção ou Neon foi acessado.
- Nenhum executável legado, DLL, OCX ou ActiveX foi carregado.
- Nenhuma alteração de Registry ou workflow.
- Nenhum arquivo VB6 foi alterado.

## Conclusão
A fragilidade de encapsulamento/invariante Python registrada em AUD-615 foi corrigida com validação e cópia defensiva, coberta por cinco testes novos e confirmada na suíte integral de 56 testes. A pendência de validação C# em .NET 8 nativo foi fechada: build Release e self-test passaram com SDK/runtime .NET 8, sem roll-forward.

A reconstrução VB6 permanece documental/estática e não foi compilada nem executada nesta etapa.
