# AUD-570 — Reconciliação ADO, assinatura SQL e copyback C#/Python de sp_SORTEIO

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: b5c5b2f484832a5152da32efb6573516a8540a2e

## Objetivo

Revisar estaticamente o contrato de sp_SORTEIO nas três camadas: binder ADO do VB6, assinatura SQL exportada e adaptadores C#/Python. Identificar divergências reais e confirmar se os tipos/copybacks implementados preservam as evidências sem conectar ao banco.

## Fontes examinadas

Relatórios:
- AUD-363 — assinatura SQL e adaptadores;
- AUD-365 — binder ADO, ordem e nomes dos parâmetros;
- AUD-366 — copyback e conversões VB6;
- AUD-367 — conversões implementadas.

Código:
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioResult.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/Vb6Compat.cs
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/vb6_compat.py
- python_qt/ado_contracts.py
- python_qt/ado_inventory.py

Leitura estática apenas. Nenhuma conexão foi aberta.

## 1. Três contratos distintos

### Binder ADO VB6 (AUD-365)

| Ordem | Nome ADO | Tipo ADO | Direção | Tamanho |
|---:|---|---|---|---:|
| 1 | ID_Rodada | adInteger | Input | — |
| 2 | BolaSorteada | adUnsignedTinyInt | Input | — |
| 3 | Fl_Cancelar | adInteger | Input | — |
| 4 | Cd_Jogada | adInteger | Output | — |
| 5 | Qt_JogadoresParaBater | adInteger | Output | — |
| 6 | Cartela | adVarChar | Output | 255 |
| 7 | FimRodada | adInteger | Output | — |

### Assinatura SQL exportada (AUD-363)

- @Id_Rodada int;
- @BolaSorteada tinyint;
- @Cancelar int;
- @Cd_Jogada int OUTPUT;
- @Qt_JogadoresParaBater int OUTPUT;
- @Cartela varchar(255) OUTPUT;
- @FimRodada smallint OUTPUT.

### Copyback VB6 (AUD-366)

- Cd_Jogada: Variant → __vbaI2Var → escrita de 16 bits;
- Qt_JogadoresParaBater: Variant → __vbaI2Var → escrita de 16 bits;
- Cartela: Variant/string → helpers de movimentação de string VB;
- FimRodada: Variant → __vbaBoolVar → escrita de 16 bits.

Essas três camadas não devem ser confundidas. O tipo ADO descreve o parâmetro criado pelo cliente, a assinatura SQL descreve o parâmetro da procedure e o copyback descreve como o VB6 converte o resultado ao armazená-lo no chamador.

## 2. Divergências e correspondências

### Nome do parâmetro de cancelamento

O binder ADO usa o nome Fl_Cancelar; a assinatura SQL usa @Cancelar. A ordem e o tipo adInteger/int correspondem, mas os nomes não são idênticos.

O C# e o Python usam @Cancelar, nome da assinatura SQL. Isso é correto para as chamadas novas por nome/ordem SQL, mas não prova como o provider ADO legado reconciliava o nome Fl_Cancelar com @Cancelar. Não renomear o parâmetro histórico nem afirmar equivalência nominal.

### FimRodada

- ADO VB6: adInteger (32 bits).
- SQL: smallint (16 bits).
- Copyback: __vbaBoolVar e escrita de 16 bits.
- C#: SqlDbType.SmallInt e Vb6Compat.ToBoolean.
- Python: variável T-SQL smallint e to_vb6_boolean.

Os adaptadores novos usam o tipo SQL observado (smallint) e aplicam conversão Boolean compatível com o copyback descrito. Não reproduzem literalmente a declaração ADO adInteger, que pertence à camada antiga.

### Cd_Jogada e Qt_JogadoresParaBater

- SQL declara int OUTPUT.
- ADO declara adInteger OUTPUT.
- VB6 converte para Integer de 16 bits via __vbaI2Var.
- C# recebe int do provider e converte com Convert.ToInt16.
- Python recebe valor numérico e aplica to_vb6_i2 com faixa -32768..32767.

A implementação rejeita overflow em vez de truncar silenciosamente. Essa política é explícita e deve permanecer documentada como proteção/compatibilidade, não como prova de comportamento do provider em overflow.

### Cartela

- SQL: varchar(255) OUTPUT.
- ADO: adVarChar(200), tamanho 255.
- C#: SqlDbType.VarChar, size 255.
- Python: variável varchar(255) e resultado textual.
- Ambos normalizam NULL/DBNull para string vazia.

A correspondência de tipo/tamanho está alinhada com o contrato SQL e o tamanho ADO documentado.

## 3. Comparação dos adaptadores atuais

| Aspecto | C# | Python | Resultado estático |
|---|---|---|---|
| Nome procedure | dbo.sp_SORTEIO | dbo.sp_SORTEIO | Igual |
| @Id_Rodada | SqlDbType.Int | parâmetro posicional da variável/EXEC int | Compatível |
| @BolaSorteada | SqlDbType.TinyInt | parâmetro posicional da variável/EXEC tinyint | Compatível |
| @Cancelar | SqlDbType.Int | parâmetro posicional da variável/EXEC int | Compatível |
| Outputs numéricos | SqlDbType.Int | T-SQL int OUTPUT | Compatível com assinatura |
| Cartela | VarChar(255) | varchar(255) | Compatível |
| FimRodada | SmallInt | smallint | Compatível com assinatura SQL |
| Copyback Int16 | Convert.ToInt16 | to_vb6_i2 | Mesma faixa pretendida |
| Copyback Boolean | Convert.ToBoolean | bool(value) | Não-zero → True para valores numéricos; NULL rejeitado |
| Cartela NULL | DBNull → string vazia | None → string vazia | Igual |

C# usa parâmetros OUTPUT do SqlClient e ExecuteNonQuery. Python usa batch T-SQL com variáveis OUTPUT e SELECT da linha de retorno. São estratégias diferentes para obter os mesmos valores SQL; a paridade só foi avaliada estaticamente.

## 4. Pontos que ainda exigem teste isolado

1. Compatibilidade efetiva do nome ADO Fl_Cancelar com @Cancelar no provider/servidor histórico.
2. Valores NULL e valores fora de 0/1 em @FimRodada.
3. Overflow dos outputs int quando convertidos para VB6 Integer.
4. Comportamento de Cartela NULL, strings vazias e tamanho máximo 255.
5. Diferenças de rowcount/resultado entre ExecuteNonQuery C# e cursor.rowcount Python.
6. Compatibilidade do batch Python com SQL Server 2008 R2 e o driver ODBC utilizado.

Esses testes exigem SQL Server isolado, schema exato e dados sintéticos. Não devem ser realizados em produção.

## Decisão

A implementação atual usa os tipos SQL documentados e aplica os copybacks VB6 observados. Não foi identificada divergência que justifique alteração imediata de código. As diferenças ADO vs SQL permanecem explícitas na documentação.

Nenhum arquivo de código foi alterado nesta etapa. Nenhuma conexão, procedure ou transação foi executada.

## Segurança e integridade

Nenhuma conexão SQL foi aberta. Nenhuma procedure foi executada. Nenhum dado foi lido ou alterado. Nenhum banco de produção/Neon foi acessado. Nenhum SQL/DML foi executado. Nenhum build/teste foi executado. Nenhuma DLL/OCX/ActiveX foi carregada. Nenhum código VB6/C#/Python foi alterado.

## Próxima etapa — AUD-571

Auditar estaticamente a conversão de valores Boolean/Integer de Variant e a compatibilidade com os tipos SQL dos três adaptadores, incluindo validação de NULL, overflow e rowcount. Limitar a revisão a helpers e testes existentes; não abrir conexão ou executar SQL. Se os testes de contrato não cobrem casos essenciais, propor testes unitários isolados sem executar código.
