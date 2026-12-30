# AUD-572 — Revisão de ciclo de vida C#/Python: autocommit, rowcount e recursos

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 9bdccea64fd7d3d4ece219cb41fa0abc85bd5d3c

## Objetivo

Comparar os adaptadores de ciclo de vida de rodadas em C# e Python com os contratos SQL e callsites VB6 já documentados. Revisar autocommit, parâmetros, retorno rowcount, cancelamento, fechamento e limites de exposição. Nenhuma conexão ou procedure será executada.

## Fontes examinadas

- AUD-387 — corpos SQL de sp_FinalizaRodada, sp_RestartaVendaRodada e sp_InterrompeRodada;
- AUD-388 — callsites e condição do reinício;
- AUD-390 — implementação dos adaptadores;
- AUD-391 — validação isolada anterior;
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs;
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/lifecycle_repository.py;
- reconstruction/sorteio_python/tests/test_lifecycle_repository.py.

## 1. Contrato de chamada

As três procedures têm um único parâmetro @ID_Rodada int, direção Input:
- dbo.sp_FinalizaRodada;
- dbo.sp_RestartaVendaRodada;
- dbo.sp_InterrompeRodada.

C# usa SqlDbType.Int. Python passa um parâmetro posicional ao comando ODBC {CALL ... (?)}, como documentado em AUD-390. O contrato nominal/tipado está alinhado à assinatura documentada.

## 2. Transação e autocommit

C#:
- cria SqlConnection;
- abre a conexão;
- executa StoredProcedure sem atribuir SqlTransaction;
- descarta connection/command por await using.

Python:
- abre conexão pyodbc com autocommit=True;
- executa o comando ODBC;
- fecha cursor e conexão em blocos finally aninhados.

Ambos evitam introduzir uma transação explícita de aplicação. Python torna autocommit explícito; C# usa o comportamento padrão do SqlClient quando não há transação local atribuída. Isso é compatível com a intenção documentada de não envolver a procedure em transação externa, mas não demonstra atomicidade interna nem equivalência exata entre providers.

## 3. Rowcount e retorno

C# retorna o inteiro de ExecuteNonQuery. Python retorna cursor.rowcount. Ambos são contagens/indicadores fornecidos pelo provider, não uma confirmação de que a transição de negócio ocorreu como esperado.

O código não interpreta rowcount como sucesso funcional nem tenta inferir estado final. Esta contenção deve ser preservada. Diferenças de rowcount entre SqlClient e ODBC são dependentes de provider, SET NOCOUNT e corpo SQL; não há comparação em SQL Server isolado nesta auditoria.

## 4. Validação de entrada

Python rejeita bool, tipos não inteiros e valores fora de SQL INT antes de importar pyodbc. C# recebe int, cujo domínio já coincide com SQL INT, e o compilador impede outros tipos sem conversão explícita.

A diferença é de fronteira da API, não de contrato SQL. Não ampliar silenciosamente os parâmetros para string ou decimal.

## 5. Fechamento e cancelamento

C#:
- usa await using para connection e command;
- propaga CancellationToken até OpenAsync e ExecuteNonQueryAsync.

Python:
- importa pyodbc lazy;
- fecha cursor se criado;
- fecha connection mesmo se cursor.close falhar;
- não oferece cancelamento explícito nesta API síncrona.

Os dois caminhos têm proteção estrutural de fechamento. Não foi executado teste de falha de rede/timeout nesta etapa.

## 6. Limites de exposição funcional

AUD-388 confirma:
- interrupção chamada diretamente no fluxo recuperado, sem teste condicional imediatamente antes;
- reinício de venda chamado apenas quando um inteiro signed 16-bit apontado por arg_C é diferente de zero;
- finalização chamada diretamente no fluxo recuperado, sem teste condicional imediatamente antes.

A semântica/origem de arg_C não foi estabelecida. Os métodos públicos do repositório representam somente o comando SQL; não devem ser ligados a UI/CLI como decisão de negócio até reconstruir a guarda e o fluxo chamador.

Além disso, AUD-387 documenta que sp_InterrompeRodada executa UPDATE em Rodada_Config sem WHERE. Essa característica material torna especialmente importante não expor o método como ação automática ou genérica sem uma decisão operacional específica.

## 7. Matriz de comparação

| Aspecto | C# | Python | Estado |
|---|---|---|---|
| Procedure allowlist | Métodos fixos | Dicionário allowlist | Alinhado |
| Parâmetro | SqlDbType.Int | ODBC posicional | Alinhado |
| Transação externa | Não criada | autocommit=True | Intenção compatível |
| Rowcount | ExecuteNonQuery | cursor.rowcount | Provider-dependent |
| Fechamento | await using | finally aninhado | Estruturalmente protegido |
| Cancelamento | CancellationToken | Não exposto | Diferença de API |
| Validação SQL INT | Tipo int | Verificação explícita | Domínio compatível |
| Guarda do reinício | Não embutida no repo | Não embutida no repo | Correto; caller decide |
| Resultado funcional | Não inferido | Não inferido | Correto |

## Decisão

Não alterar os adaptadores nesta etapa. Os contratos e a proteção de recursos são coerentes com a evidência disponível. A diferença de rowcount deve permanecer documentada e nunca ser usada como resultado funcional. O método RestartSale não pode ser acionado automaticamente sem reconstruir a origem/semântica de arg_C. Interromper requer cautela adicional devido ao UPDATE global documentado em Rodada_Config.

Nenhum arquivo de código foi alterado.

## Segurança e integridade

Nenhuma conexão SQL foi aberta. Nenhuma procedure foi executada. Nenhum dado foi lido ou alterado. Nenhum banco de produção/Neon foi acessado. Nenhum SQL/DML foi executado. Nenhum build/teste foi executado nesta etapa. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum arquivo VB6/C#/Python foi alterado.

## Próxima etapa — AUD-573

Revisar os testes Python mockados de lifecycle e a cobertura C# para garantir que chamadas só atinjam a allowlist, validem ID_Rodada e fechem recursos em sucesso/erro, sem executar SQL. Identificar se a ausência de testes C# de contrato é uma lacuna documental ou exige nova suíte. Manter HOLD para integração real.
