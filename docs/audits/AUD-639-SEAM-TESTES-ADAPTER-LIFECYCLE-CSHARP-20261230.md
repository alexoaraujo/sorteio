# AUD-639 — Seam de testes para adapters de ciclo de vida C#
Data: 2026-12-30

## Identidade e escopo
Repositório: `alexoaraujo/sorteio`
Branch autorizada: `docs/aud-242-form-descriptor-20261228`
HEAD verificado antes do relatório: `aeedc26581f358ce1425a8b7958a60f22c762905`
`main` preservada: `3486c9400db51205f512681472efee71cd3ae342`

Foi introduzida uma seam de execução injetável em `RoundLifecycleRepository`, mantendo o construtor de produção baseado em connection string e a implementação Microsoft.Data.SqlClient. A seam recebe nome da procedure, nome do parâmetro, ID da rodada e CancellationToken. Os métodos públicos continuam despachando as mesmas três procedures observadas e o parâmetro `@ID_Rodada`.

## Arquivos alterados/adicionados
- Atualizado `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs`.
- Adicionado `reconstruction/sorteio_csharp/Sorteio.Frame4D0750.Tests/Sorteio.Frame4D0750.Tests.csproj`.
- Adicionado `reconstruction/sorteio_csharp/Sorteio.Frame4D0750.Tests/Program.cs`.

O harness de testes é executável, sem dependências externas de teste, e referencia o projeto de produção.

## Validação executada em DESKTOP-C84FVAL
- `dotnet run --project Sorteio.Frame4D0750.Tests.csproj --configuration Release`: PASS, exit code 0.
- Foram verificados os três nomes de procedure, `@ID_Rodada`, valores de ID, preservação do retorno do executor, propagação do CancellationToken (incluindo token cancelado) e propagação de exceção.
- `dotnet build Sorteio.Frame4D0750.csproj --configuration Release --no-restore`: sucesso, 0 warnings, 0 errors.
- `dotnet run --project Sorteio.Frame4D0750.csproj --configuration Release --no-build -- --self-test`: PASS, exit code 0.

## Limites da evidência
Os testes usam executor fake e não abrem conexão SQL. Eles verificam o despacho do adapter, não a existência/assinatura efetiva das procedures no servidor. Não foram testados conexão, execução SQL, comportamento real de cancelamento do SqlClient, metadados efetivos do SqlParameter ou descarte de recursos com provider real. Não foi executado SQL nem consultado banco. O resultado de build/self-test foi executado na cópia de staging local; não é uma execução do workflow CI da branch remota.

## Segurança e preservação
Nenhum binário legado, DLL, OCX ou ActiveX foi carregado. Nenhum banco foi acessado. Nenhum Registry ou workflow foi alterado. Escritas restritas à branch autorizada; `main` não foi alterada.

## Próximas etapas
1. Adicionar testes isolados equivalentes para `SorteioRepository`, incluindo os quatro parâmetros de saída, sem SQL real.
2. Avaliar testes de descarte/cancelamento do provider com uma abstração ADO.NET controlada, sem confundir fake com integração real.
3. Reexecutar regressão Python headless, Python Qt e C# em staging sincronizado com os blobs da branch.
4. Continuar o bloqueio de conclusão VB6 até obter VBP/designer/FRX originais verificáveis.
