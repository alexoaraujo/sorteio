# AUD-613 — Validação isolada Python e C# (2026-12-30)

Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Commit de origem validado: `ad47f70be0a1b6e46b94289d0fb1aac087d0f865`

## Preparação e integridade do staging

O diretório de staging preexistente em `D:\PROJETO-AUDITORIA\_staging_sorteio_python` e `_staging_sorteio_csharp` continha fontes divergentes do HEAD autorizado. A comparação de Git blob SHA demonstrou divergência em `ball_sequence.py`, `test_ball_sequence.py`, `__main__.py` e `Program.cs`. Esses diretórios não foram usados para executar os testes.

Foi criado um clone de validação independente em `D:\PROJETO-AUDITORIA\_validation_AUD612`, com sparse checkout apenas de `reconstruction/sorteio_python` e `reconstruction/sorteio_csharp`.

Verificações do clone:
- branch: `docs/aud-242-form-descriptor-20261228`;
- HEAD: `ad47f70be0a1b6e46b94289d0fb1aac087d0f865`, idêntico ao HEAD consultado no GitHub;
- blob de `ball_sequence.py`: `a3e9b1858cad613b879f16b0e3d7a5fde61a3878`, idêntico ao arquivo do branch;
- blob de `Program.cs`: `a4fb5d706c24d5960d3491dbff1a3b2adaed9fe3`, idêntico ao arquivo do branch;
- diretório de trabalho inicialmente limpo.

## Python

Ambiente: Python 3.14.7.  
Diretório: `reconstruction/sorteio_python`.  
A variável `SORTEIO_SQLSERVER_CONNECTION_STRING` estava ausente nos escopos Process, User e Machine.

Comandos executados:

```powershell
$env:SORTEIO_SQLSERVER_CONNECTION_STRING=$null
$env:PYTHONPATH='src'
python -m compileall -q src tests
python -m unittest discover -s tests -v
```

Resultados:
- `compileall`: exit code 0;
- unittest: 51 testes executados, 51 aprovados, 0 falhas, 0 erros;
- duração reportada pelo unittest: 0.053 s;
- exit code final: 0.

A execução ocorreu sem connection string. Nenhuma operação de banco foi solicitada.

## C#

Projeto: `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj`.  
Target framework declarado: `net8.0`.  
Pacote declarado: `Microsoft.Data.SqlClient 6.1.3`.

Ambiente instalado:
- SDK .NET: `10.0.405`;
- runtime .NET: `10.0.16`;
- não foi encontrado SDK/runtime .NET 8 nativo.

Build executado:

```powershell
dotnet build Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj --configuration Release --verbosity minimal
```

Resultado:
- restauração concluída;
- compilação concluída com êxito;
- 0 avisos;
- 0 erros;
- tempo de build reportado: 21.38 s;
- exit code: 0.

Self-test executado:

```powershell
$env:SORTEIO_SQLSERVER_CONNECTION_STRING=$null
$env:DOTNET_ROLL_FORWARD='Major'
dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj --configuration Release --no-build -- --self-test
```

Resultado:
- mensagem: `OK: 6 casos de classificação + conversões VB6 + mapeamento RNG Single + LCG MSVBVM60 + sequência 90 bolas.`;
- exit code: 0;
- connection string ausente no processo.

**Limitação de runtime:** o executável tem target `.NET 8`, mas foi executado com roll-forward Major sobre o runtime .NET 10.0.16. O resultado comprova build e self-test nesse ambiente de compatibilidade, mas não equivale a executar sobre runtime .NET 8 nativo. Não foi instalado SDK/runtime adicional.

## Isolamento e segurança

- Nenhuma connection string SQL Server estava configurada nos escopos verificados antes da validação Python; permaneceu ausente no processo Python e no processo C#.
- Nenhuma conexão SQL/Neon foi aberta intencionalmente.
- Nenhuma instrução SQL/DML foi executada.
- Nenhum workflow GitHub Actions foi disparado.
- Nenhum executável legado foi iniciado.
- Nenhuma DLL, OCX, ActiveX ou `MSVBVM60.DLL` foi carregada intencionalmente.
- Nenhuma alteração de código foi feita no clone de validação.

Após a validação, foram removidos somente os diretórios gerados pelo build/compilação (`bin`, `obj` e `__pycache__`) dentro do clone temporário. `git status --short` ficou vazio e o HEAD do clone permaneceu `ad47f70be0a1b6e46b94289d0fb1aac087d0f865`.

## Integridade do repositório

Verificação posterior à execução:
- HEAD da branch autorizada: `ad47f70be0a1b6e46b94289d0fb1aac087d0f865`;
- HEAD de `main`: `3486c9400db51205f512681472efee71cd3ae342`;
- branch de trabalho e `main` permaneceram inalteradas durante a execução;
- nenhum arquivo de código foi commitado nesta etapa.

## Conclusão

A validação Python está aprovada no ambiente Python 3.14.7: compilação estática e 51 testes unitários passaram.

A validação C# está aprovada para build Release e self-test no ambiente SDK .NET 10.0.405/runtime 10.0.16 com roll-forward Major. A ressalva de ausência de runtime .NET 8 nativo permanece aberta.

A execução foi isolada e não utilizou banco de dados nem componentes binários do legado. A próxima validação que elevaria a confiança é repetir build e self-test C# em SDK/runtime .NET 8 nativos, sem alterar o escopo de segurança.
