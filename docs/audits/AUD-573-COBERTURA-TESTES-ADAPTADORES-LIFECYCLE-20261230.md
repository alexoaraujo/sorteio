# AUD-573 — Cobertura de testes dos adaptadores lifecycle e lacunas C#/Python

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: ac3dc0373de3d1b63e62c7b7e82fb2b378e530c0

## Objetivo

Avaliar estaticamente a cobertura dos testes de RoundLifecycleRepository em Python e C#, verificando allowlist, validação, parâmetros, autocommit e fechamento de recursos. Não executar testes ou SQL.

## Arquivos examinados

- reconstruction/sorteio_python/tests/test_lifecycle_repository.py
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/lifecycle_repository.py
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj
- AUD-390 e AUD-391.

## 1. Cobertura Python existente

O teste test_lifecycle_repository.py cobre:
- allowlist exata das três procedures;
- rejeição de connection string vazia;
- rejeição de bool/string/float como ID;
- limites de SQL INT;
- rejeição de operação não permitida;
- chamada mockada de cada procedure com ID correspondente;
- autocommit=True;
- fechamento de cursor e conexão no caminho de sucesso.

A chamada mockada confirma os nomes das procedures e a forma do comando ODBC. Não executa o provider nem o SQL Server.

## 2. Lacunas Python

Não foram encontrados testes explícitos para:
- exceção em pyodbc.connect;
- exceção em connection.cursor;
- exceção em cursor.execute;
- exceção em cursor.close;
- garantir connection.close mesmo quando cursor.close falha;
- rowcount -1/0/mais de 1 e sua interpretação;
- comportamento quando o provider retorna None para rowcount.

O código atual usa finally aninhado, o que estruturalmente tenta fechar a conexão mesmo se cursor.close lançar exceção. Isso não foi exercitado por teste dedicado.

## 3. Cobertura C# existente

O projeto tem Program.cs com --self-test, que cobre classificador, RNG, sequência, conversões VB6 e contratos temporais. O self-test não instancia RoundLifecycleRepository nem testa:
- nomes de procedure;
- SqlDbType.Int;
- cancelamento;
- exceção durante OpenAsync/ExecuteNonQueryAsync;
- descarte dos objetos connection/command em falha.

AUD-391 registra build Release bem-sucedido anterior do projeto, mas não registra testes unitários C# dedicados ao adaptador lifecycle.

O projeto é um executável .NET 8 com Microsoft.Data.SqlClient 6.1.3. Não há projeto de testes C# correspondente na árvore consultada.

## 4. Avaliação de risco

Os adaptadores são pequenos e os métodos públicos apontam para procedures constantes. O risco principal não é injeção de nome de procedure, mas a falta de teste automatizado de falhas de provider e de encerramento de recursos.

O retorno rowcount não deve ser usado como confirmação da transição. A chamada de reinício permanece sujeita à guarda externa documentada em AUD-388. A procedure de interrupção contém UPDATE sem WHERE em Rodada_Config; nenhum teste de mock altera esse limite de segurança.

## 5. Melhorias de teste propostas

### Python
- simular falha de execute e confirmar cursor/connection fechados;
- simular falha de cursor.close e confirmar tentativa de connection.close;
- simular falha de cursor creation e confirmar connection.close;
- testar rowcount 0 e -1 sem classificá-los como sucesso funcional.

### C#
- adicionar projeto de testes separado ou uma abstração mínima de factory/provider para injetar connection/command mockados;
- verificar procedure allowlist e SqlDbType.Int;
- verificar propagação de CancellationToken;
- verificar DisposeAsync em sucesso e exceção;
- verificar que rowcount não é convertido em sucesso de domínio.

Não introduzir abstração de produção desnecessária apenas para testes. A solução deve manter os comandos SQL fixos e não expor strings de procedure a usuários.

## Decisão

A cobertura Python comprova o caminho de sucesso e allowlist, mas não os caminhos de falha/fechamento. C# não possui teste dedicado ao lifecycle adapter. A lacuna é real, porém não justifica alterar os adaptadores de produção sem teste e revisão separados.

Nenhum código foi alterado. Nenhum teste/build foi executado nesta etapa.

## Segurança e integridade

Nenhuma conexão SQL foi aberta. Nenhuma procedure foi executada. Nenhum dado foi lido ou alterado. Nenhum banco de produção/Neon foi acessado. Nenhum SQL/DML foi executado. Nenhum build/teste foi executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum arquivo VB6/C#/Python foi alterado.

## Próxima etapa — AUD-574

Revisar a rastreabilidade da guarda arg_C que condiciona sp_RestartaVendaRodada. Localizar a origem do argumento no frame chamador, sem inferir semântica por nome ou contexto e sem executar o binário. Se a proveniência não puder ser fechada com os arquivos estáticos preservados, manter o método de repositório sem gate interno e registrar a limitação.
