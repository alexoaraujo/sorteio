# AUD-442 — Reconciliação fina dos contratos Python/C# dos adapters

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
Método: inspeção estática de blobs GitHub; sem build, execução, teste ou conexão.

## Escopo

- C# `Database/SorteioRepository.cs`, `Database/RoundLifecycleRepository.cs`, `Database/Vb6Compat.cs`, `Program.cs`.
- Python `repository.py`, `lifecycle_repository.py`, `vb6_compat.py`, `__main__.py`.
- Contratos ADO e conclusões AUD-437–441 consultadas como contexto.

## Achados

### 1. Limite SQL INT ausente no adapter Python de sorteio

`SorteioRepository.register_ball` rejeita bool/não-int em `id_rodada`, mas não limita o valor a -2^31..2^31-1. O parâmetro correspondente é SQL INT e o C# usa `int`, cujo intervalo é Int32. O adapter Python de ciclo de vida já valida esse intervalo.

**Impacto:** entradas Python fora de Int32 podem chegar ao driver e falhar em estágio diferente do C#, produzindo comportamento/erro não alinhado.

**Recomendação:** adicionar validação explícita do intervalo SQL INT no adapter Python de sorteio e teste unitário de ambos os limites e dos valores imediatamente externos.

### 2. Conversões de outputs: compatibilidade limitada ao domínio esperado

C# usa `Convert.ToInt16(value, InvariantCulture)`; Python usa `int(value)` e depois verifica intervalo I2. Para valores SQL inteiros dentro do contrato, ambos produzem o mesmo valor ou rejeitam overflow. Para valores de tipos diferentes (por exemplo, float fracionário, string numérica ou booleano), as regras de coerção podem divergir: `Convert.ToInt16` pode arredondar valor fracionário, enquanto `int()` trunca; as conversões booleanas também dependem do tipo recebido.

O contrato SQL consultado declara outputs inteiros, de modo que esses tipos atípicos não devem ser tratados como inputs esperados. Não há evidência de que tais valores sejam retornados pelo servidor.

**Recomendação:** documentar que os helpers modelam o domínio dos outputs SQL observados, não toda a coerção de Variant. Se desejado, restringir helpers dos adapters a valores inteiros/booleanos/NULL explicitamente suportados e testar isso com doubles de provider, sem mudar a semântica sem evidência.

### 3. NULL/DBNull

- `Cartela`: Python mapeia `None` para string vazia; C# mapeia `DBNull` para string vazia. Equivalente para NULL SQL.
- Outputs numéricos: Python passa `row.Cd_Jogada` e `row.Qt_JogadoresParaBater` diretamente a `int()`; C# passa valores de parâmetros diretamente a `Convert.ToInt16`. NULL/DBNull nesses outputs causa exceção em ambos, mas tipos e mensagens de exceção diferem.
- `FimRodada`: NULL resulta em exceção nas duas implementações; não há política de default silencioso.

**Conclusão:** tratamento de NULL é coerente quanto a falhar nos outputs numéricos/booleanos e a normalizar apenas Cartela. A forma exata da exceção não é equivalente.

### 4. Conversão de FimRodada e assinatura histórica

O adapter Python declara variável local SQL `smallint`; o C# declara parâmetro de saída `SqlDbType.SmallInt`. Ambos então convertem o valor numérico para booleano por não-zero. Isso está alinhado à assinatura SQL recuperada no contrato de procedure. A divergência histórica ADO `adInteger` versus SQL `smallint` está documentada nas auditorias de inventário ADO e não é resolvida por esta revisão.

Não inferir que o tipo de saída histórico do binder possa ser alterado: manter rastreabilidade da diferença entre metadado ADO observado e tipo SQL recuperado.

### 5. Validação de connection string

Python valida no construtor que a connection string seja string não vazia nos dois repositories. C# `RoundLifecycleRepository` valida no método privado antes de abrir a conexão; `SorteioRepository` não tem validação explícita equivalente no adapter. A CLI C# verifica variável vazia antes de instanciar o repository.

**Impacto:** uso direto da classe C# SorteioRepository fora da CLI pode falhar tardiamente ou com exceção menos clara. Não é evidência de vazamento de segredo.

**Recomendação:** aplicar validação consistente no construtor de ambos os repositories C#; nunca incluir o conteúdo da connection string em mensagens.

### 6. Cancelamento

C# propaga `CancellationToken` para `SqlConnection.OpenAsync` e `SqlCommand.ExecuteNonQueryAsync`. A CLI invoca `RegisterBallAsync` sem token explícito, usando o token default. Não há handler explícito para Ctrl+C que cancele essa operação. Os adapters Python são síncronos e não oferecem cancelamento cooperativo.

**Conclusão:** API C# tem capacidade de cancelamento injetável, mas a CLI não a expõe; Python não oferece equivalente. Nenhuma afirmação de cancelamento efetivo foi testada nesta auditoria.

### 7. Diferenças de execução ODBC/ADO.NET

Python usa `pyodbc.connect(..., autocommit=True)`, executa batch parametrizado com `EXEC` e `SELECT` dos outputs. C# usa `Microsoft.Data.SqlClient`, `CommandType.StoredProcedure`, parâmetros tipados Input/Output e `ExecuteNonQueryAsync`.

Os dois preservam o processamento no servidor e não duplicam DML no cliente. Contudo, são protocolos de chamada e mecanismos de coleta de outputs diferentes. A leitura estática não prova equivalência em rowcount, tratamento de erros do provider, timeout, cancelamento, transações implícitas ou comportamento de procedure com múltiplos result sets.

**Recomendação:** qualquer validação futura deve usar clone isolado, esquema compatível e dados sintéticos, com testes de provider simulado antes de integração. Não conectar a produção/Neon.

### 8. Saída operacional

As duas CLIs imprimem `Cartela`. Reiterado de AUD-439/440: remover da saída padrão ou aplicar redaction, sem alegar que o campo seja segredo de autenticação.

## Ações recomendadas

1. Corrigir validação Int32 em `SorteioRepository.register_ball` Python.
2. Padronizar validação de connection string nos construtores C#.
3. Decidir/documentar se a CLI C# deve tratar Ctrl+C com `CancellationTokenSource` e propagação explícita.
4. Criar testes C# com provider falso para outputs, DBNull, exceções e cancelamento.
5. Criar testes Python com pyodbc falso para o caminho bem-sucedido do repository de sorteio.
6. Omitir `Cartela` da saída padrão em ambas as CLIs.
7. Preservar a diferença ADO adInteger/SQL smallint como divergência documental até evidência adicional.

## Limites

- Nenhum arquivo de código foi alterado nesta execução; este relatório registra achados e recomendações.
- Nenhum build, teste, self-test ou CLI foi executado.
- Nenhum executável VB6, DLL, OCX ou ActiveX foi iniciado/carregado.
- Nenhuma connection string ou credencial foi lida; nenhum banco SQL Server ou Neon foi acessado.
- Nenhum SQL/DML foi executado; nenhum dado foi alterado.
- Nenhuma regra de negócio ou semântica COM foi inferida.
- `main` permanece intocada; sem merge, promoção, reset ou force-push.
