# AUD-401 — Validação isolada do contrato IniciaRodada (C#/Python)

Data: 2026-12-29  
Branch: docs/aud-242-form-descriptor-20261228  
Escopo: validação dos artefatos de reconstrução em staging; nenhuma execução do legado.

## Resultado Python

No staging remoto `D:\\PROJETO-AUDITORIA\\_staging_sorteio_python`:

```powershell
$env:PYTHONPATH='src'
python -m unittest discover -s tests -v
```

Resultado observado: **44 testes executados, 44 aprovados**. A suíte inclui os testes de `inicia_round_contract.py`, com os casos do argumento WORD ByRef, semântica bitwise de `Not`, gate de chamada projetado para `sp_NovaRodada`, rejeição de tipos inválidos e valores de saída observados.

## Resultado C#

No staging remoto, projeto `D:\\PROJETO-AUDITORIA\\_staging_sorteio_csharp\\Sorteio.Frame4D0750`:

- `dotnet build --configuration Release`: compilação concluída com êxito, **0 avisos e 0 erros**.
- `DOTNET_ROLL_FORWARD=Major dotnet run --configuration Release --no-build -- --self-test`: terminou sem exceção e emitiu a linha de sucesso do self-test.

O self-test abrange a validação adicionada de `IniciaRoundContract`, além dos contratos anteriores. O host de staging tem runtime/SDK .NET 10; o projeto tem target `net8.0`. O roll-forward permitiu executar o assembly, mas isto **não equivale a validação em runtime .NET 8 nativo**.

## Escopo e limitações

- Os testes Python são unitários e não abrem conexão de banco.
- O self-test C# é local e não chama os adaptadores SQL.
- Não foi executado SQL Server, procedure ou DML; não houve conexão ao banco.
- Não foram executados ou carregados `Sorteio.exe`, `MSVBVM60.DLL` ou componentes OCX/ActiveX.
- Os resultados validam os artefatos presentes nos diretórios de staging no momento da execução. Não constituem prova de equivalência funcional integral com o VB6.
- Permanecem em aberto a semântica Variant/Null completa, os caminhos de erro/Resume ainda não modelados e o significado do slot COM `+0x7C0`.

## Conclusão

A suíte Python de 44 testes passou integralmente. O projeto C# compilou sem avisos/erros e o self-test terminou com sucesso sob roll-forward do runtime .NET 10. O contrato de `IniciaRodada` permanece uma reconstrução parcial e conservadora; não deve ser tratado como implementação completa.

Nenhuma alteração foi feita em `main`, e não houve merge ou promoção de branch.
