# AUD-637 — Avaliação de testabilidade dos adapters C# sem SQL Server
Data: 2026-12-30

## Identidade
Repositório: `alexoaraujo/sorteio`
Branch autorizada: `docs/aud-242-form-descriptor-20261228`
HEAD verificado antes da escrita: `0c3144ae6958d972de8a3911155859ecd7768fa4`
`main` esperada: `3486c9400db51205f512681472efee71cd3ae342`

## Escopo
Inspeção estática dos arquivos C# disponíveis na branch. Não foram executados build ou testes nesta etapa e não foi alterado código de produção.

## Evidências
- `Sorteio.Frame4D0750.csproj`, blob `f3a52a06fb0d4a1051834db32b4882fc62cfee70`: projeto console .NET 8, referência Microsoft.Data.SqlClient 6.1.3; não declara projeto de testes nem framework de testes.
- `Database/RoundLifecycleRepository.cs`, blob `19fdecd1c8222286b33e8cef5a15811e2f0d46aa`: instancia diretamente `SqlConnection` e `SqlCommand`; não recebe fábrica ou abstração de conexão. Define três procedures e parâmetro `@ID_Rodada` como `SqlDbType.Int`.
- `Database/SorteioRepository.cs`, blob `3592307e7cc4a4b0a33cd25d7938ffba348921bf`: também instancia diretamente os tipos concretos SqlClient e declara parâmetros/output parameters tipados.
- `Program.cs`, blob `a0c9d58c9c901353c5bb808e396cbacdc48ba902`: o ramo `--self-test` executa testes de domínio e retorna antes do ramo SQL; não instancia os repositories no self-test.
- Árvore do projeto não contém diretório/projeto C# de testes dedicado.

## Conclusões
1. O self-test atual não cobre os adapters SQL; sua aprovação não deve ser descrita como teste dos repositories.
2. Os adapters concretos não são facilmente substituíveis por mocks sem introduzir uma seam de testabilidade (fábrica/abstração para conexão e comando) ou extrair a construção/execução de comandos para uma camada testável.
3. Não é necessário nem correto adicionar um banco falso que alegue validar semântica de procedures. Testes unitários podem verificar o contrato de construção dos comandos e o tratamento de cancelamento/recursos, mas não o comportamento do servidor.
4. Uma seam de abstração deve ser mínima, manter os métodos públicos existentes e preservar o comportamento de produção. A escolha entre abstração própria e DbConnection/DbCommand precisa ser avaliada com o provider e o target net8.0.
5. Antes de alterar o código, deve ser criado um projeto de testes separado, fixadas as versões dos pacotes, e especificados testes para as três procedures, tipo e valor do parâmetro, cancelamento durante abertura/execução e descarte de conexão/comando. A validação posterior deve ocorrer em ambiente isolado sem connection string.

## Plano de validação proposto
- Compilar o projeto principal em .NET 8.
- Executar os testes do novo projeto com doubles determinísticos.
- Executar o self-test existente separadamente.
- Confirmar que `SORTEIO_SQLSERVER_CONNECTION_STRING` está ausente e que nenhum teste chama o provider real.
- Não inferir rowcount equivalente a `cursor.rowcount` sem integração controlada.

## Segurança
Nenhuma connection string foi lida ou utilizada. Nenhuma conexão SQL, procedure, transação ou DML foi executado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Nenhuma alteração em `main`, `decompiler`, Registry ou workflow.

## Conclusão
A cobertura isolada dos adapters C# ainda não existe. A mudança segura seguinte é introduzir testabilidade explícita e mínima, seguida de testes automatizados; esta auditoria não altera código por não haver ainda uma seam comprovada nem validação executável nesta etapa.
