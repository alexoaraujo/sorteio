# AUD-640 — Testes offline do contrato de dbo.sp_SORTEIO em C#
Data: 2026-12-30

## Identidade
Repositório: `alexoaraujo/sorteio`
Branch: `docs/aud-242-form-descriptor-20261228`
HEAD verificado antes da escrita: `7478cd70454970a9dea8eb3aab64a0e9294519ca`

## Alterações
- `SorteioRepository` extraiu a criação do comando SQL para `CreateCommand` interno e a conversão de saídas para `ReadResult` interno.
- Adicionado `Properties/AssemblyInfo.cs` com acesso interno restrito ao assembly de testes.
- Expandido o harness offline `Sorteio.Frame4D0750.Tests`.

A implementação de produção continua abrindo conexão SqlClient somente em `RegisterBallAsync`; os testes não chamam esse método e não abrem conexão.

## Cobertura adicionada
- Nome `dbo.sp_SORTEIO` e `CommandType.StoredProcedure`.
- Três parâmetros de entrada: `@Id_Rodada` Int, `@BolaSorteada` TinyInt, `@Cancelar` Int; nomes, valores e tipos.
- Quatro saídas: `@Cd_Jogada` Int, `@Qt_JogadoresParaBater` Int, `@Cartela` VarChar(255), `@FimRodada` SmallInt; direções e tipos.
- Conversão de saídas para `SorteioResult`, incluindo `FimRodada=-1` e `DBNull` de `@Cartela` convertido para string vazia.
- Os testes de ciclo de vida da AUD-639 continuam no mesmo harness.

## Validação remota observada
Dispositivo: `DESKTOP-C84FVAL`, Windows x64, SDK .NET 8.0.428 disponível.
- `dotnet build` Release, sem restore: sucesso, 0 warnings e 0 errors.
- `--self-test` da aplicação: PASS, exit code 0.
- Harness `Sorteio.Frame4D0750.Tests`: PASS, exit code 0.
- Saída final: `PASS: lifecycle dispatch; sp_SORTEIO command, 7 parâmetros, tipos/direções/tamanho e outputs.`

## Limites
Os testes inspecionam `SqlCommand` desconectado e definem valores de saída manualmente. Não executam procedures, não confirmam schema no servidor e não testam conexão real, provider real, cancelamento durante I/O nem descarte após execução SQL. São testes de contrato local, não integração. O self-test executa apenas o caminho `--self-test`; nenhum fluxo SQL foi iniciado.

## Segurança e preservação
Nenhum banco foi acessado, nenhum SQL foi executado, e nenhum binário legado/DLL/OCX/ActiveX foi carregado. Nenhum Registry ou workflow foi alterado. A escrita Git é restrita à branch autorizada; `main` não foi alterada.

## Próximas etapas
1. Regressão Python headless e Qt, sincronizada aos blobs da branch.
2. Rever o seam de ciclo de vida para não deixar construtores ambíguos (string versus delegate) e considerar interface nomeada.
3. Cobertura adicional de falhas de abertura/conexão e descarte usando abstração ADO.NET controlada, sem SQL real.
4. Manter integração SQL e reconstrução VB6 original como pendências separadas.
