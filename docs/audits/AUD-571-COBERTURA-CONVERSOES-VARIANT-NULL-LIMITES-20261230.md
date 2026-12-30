# AUD-571 — Cobertura estática de conversões Variant, NULL e limites dos adaptadores

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 06e80968482b8c8f70d8f76c306f34e628936b19

## Objetivo

Revisar os helpers de compatibilidade VB6 e os testes existentes para identificar cobertura de valores nulos, limites Int16 e conversões Boolean nos adaptadores C#/Python. Não executar código, build, teste ou SQL.

## Arquivos examinados

- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/Vb6Compat.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/vb6_compat.py
- reconstruction/sorteio_python/tests/test_repository_contract.py
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs

## Achado 1 — Conversão Int16

C#:
- Vb6Compat.ToInt16 usa Convert.ToInt16 com CultureInfo.InvariantCulture.
- A API lança OverflowException fora do intervalo representável.
- DBNull não é convertido em número e resulta em exceção.
- O self-test cobre 32767, -32768 e overflow em 32768.

Python:
- to_vb6_i2 converte por int(value), valida -32768..32767 e lança OverflowError fora da faixa.
- None não pode ser convertido por int() e resulta em TypeError.
- test_repository_contract cobre os dois limites e overflow positivo/negativo.

Ambos implementam faixa signed 16-bit, mas as rotinas de coerção de tipos não são idênticas para todos os objetos possíveis. O contrato SQL retorna valores numéricos; não generalizar equivalência para strings, floats ou tipos arbitrários.

## Achado 2 — Conversão Boolean

C#:
- Vb6Compat.ToBoolean usa Convert.ToBoolean com CultureInfo.InvariantCulture.
- O self-test cobre zero e -1.
- DBNull causa exceção de conversão.

Python:
- to_vb6_boolean rejeita None e retorna bool(value) para demais valores.
- O teste cobre 0, -1 e 1, mas não cobre None.

Para valores numéricos SQL smallint, ambos produzem False para zero e True para valor não zero. Isso é compatível com a interpretação de copyback descrita em AUD-366. Não há prova de que valores NULL sejam válidos na assinatura/execução real; ambos os helpers atualmente falham em vez de inventar valor padrão.

## Achado 3 — Cartela e outputs NULL

O C# normaliza DBNull de Cartela para string vazia. Python normaliza None para string vazia. A equivalência estática é clara.

Os testes Python revisados não verificam explicitamente Cartela None, FimRodada None ou outputs numéricos None. O self-test C# também não testa DBNull. Os helpers rejeitam os nulos numéricos/Boolean por exceção de conversão, mas isso não está coberto por vetores dedicados.

## Achado 4 — Proteções anteriores à conexão

Python valida tipo e faixa de ID_Rodada e BolaSorteada antes de importar pyodbc/conectar. O teste confirma rejeição de IDs fora do intervalo e bola inválida antes do import do provider.

C# verifica connection string, parseia os argumentos e exige --confirm-write antes de chamar o repositório. O modo --self-test não abre conexão. Nenhuma dessas rotas foi executada nesta auditoria.

## Matriz de cobertura

| Caso | Helper/implementação | Teste existente |
|---|---|---|
| Int16 máximo 32767 | C# / Python | Sim |
| Int16 mínimo -32768 | C# / Python | Sim |
| Int16 overflow positivo | C# / Python | Sim |
| Int16 overflow negativo | Python | Sim; C# self-test atual cobre apenas positivo |
| Boolean zero | C# / Python | Sim |
| Boolean não-zero negativo | C# / Python | Sim |
| Boolean não-zero positivo | Python | Sim |
| Boolean NULL | C# / Python | Não |
| Int16 NULL | C# / Python | Não |
| Cartela NULL | C# / Python | Não |
| Cartela vazia e 255 chars | C# / Python | Não identificado nos testes consultados |
| DBNull/None numérico no repository | C# / Python | Não |
| Integração real SQL | C# / Python | Não realizada; permanece bloqueada |

## Decisão de atualização

Não alterar os helpers de produção: as conversões atuais estão alinhadas com os tipos SQL e o copyback observado para valores numéricos. A diferença de coerção para tipos genéricos não é relevante para os tipos SQL documentados e não justifica refatoração.

Há lacunas de cobertura unitária para NULL e limites negativos no self-test C#. Uma futura alteração deve limitar-se a testes de contrato que demonstrem explicitamente:
- DBNull/None numérico e Boolean devem falhar, sem valor default silencioso;
- Cartela DBNull/None deve normalizar para string vazia;
- Int16 overflow positivo e negativo deve ser rejeitado;
- Cartela vazia e comprimento máximo devem preservar conteúdo.

Nenhum teste foi adicionado nesta etapa porque o objetivo foi somente auditar o contrato; nenhuma execução ou alteração de código foi autorizada por esta revisão.

## Segurança e integridade

Nenhum código foi executado. Nenhum build ou teste foi executado. Nenhuma conexão SQL foi aberta. Nenhuma procedure foi executada. Nenhum dado foi lido ou alterado. Nenhum banco de produção/Neon foi acessado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum arquivo VB6/C#/Python foi alterado.

## Próxima etapa — AUD-572

Revisar o tratamento de cancelamento e retorno do repositório lifecycle C#/Python, comparando tipos de parâmetro, uso de autocommit, rowcount e garantias de fechamento. Distinguir os contratos documentados das diferenças específicas de provider; não conectar ao banco nem executar SQL. Manter HOLD.
