# AUD-391 — Validação isolada dos adaptadores de ciclo de vida

**Data:** 2026-12-29  
**Base:** AUD-390.  
**Escopo:** validar compilação C# e testes Python dos novos adaptadores, em staging remoto isolado, sem conexão com banco.

## C# — build

Arquivo incluído no staging:
`Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs`

Comando executado no diretório do projeto:
`dotnet build --configuration Release`

Resultado observado:
- compilação concluída com êxito;
- 0 avisos;
- 0 erros;
- assembly gerado em `bin/Release/net8.0/Sorteio.Frame4D0750.dll`.

O staging tinha SDK/runtime .NET 10 e o projeto tem TargetFramework net8.0. Este resultado confirma compilação com o SDK instalado; não é uma validação em runtime nativo .NET 8.

## Python — suíte completa

O adaptador e os testes de contrato foram copiados para o staging isolado:
`D:\PROJETO-AUDITORIA\_staging_sorteio_python`

Comando:
`$env:PYTHONPATH='src'; python -m unittest discover -s tests -v`

Resultado observado:
- **38 testes executados**;
- **38 aprovados**;
- 0 falhas;
- 0 erros.

Os seis testes novos do adaptador cobrem allowlist, connection string, validação de tipo e faixa SQL INT, rejeição de operação desconhecida e dispatch mockado das três procedures. O teste mockado confirma os nomes exatos e os parâmetros, sem importar driver real nem abrir conexão.

## Limites

- Build C# comprova compilação, não execução contra SQL Server.
- Testes Python usam driver simulado e não executam SQL.
- Não houve teste diferencial com SQL Server isolado.
- Não se comprovou ainda a origem de `arg_C` no callsite de reinício.
- Não foram implementados gates de interface para interromper/reiniciar/finalizar além do contrato já evidenciado.

## Segurança

Nenhuma conexão com banco foi aberta. Nenhuma procedure, query ou DML foi executada. Nenhum dado foi alterado. `Sorteio.exe` e `MSVBVM60.DLL` não foram executados/carregados. O trabalho permanece na branch de auditoria; nenhuma promoção/merge para `main`.
