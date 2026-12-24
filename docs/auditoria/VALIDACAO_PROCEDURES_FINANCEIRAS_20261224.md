# Validação de procedures financeiras e fluxo ADO — 24/12/2026

## Ambiente e segurança

- Todos os testes SQL ocorreram somente em `Sorteio_Validation_20261224` (SQL Server 2008 R2 SP3, 10.50.6220.0).
- Cada cenário usou dados sintéticos em transação externa revertida.
- Nenhuma escrita foi executada em `dbBingo`, `dbBingo_Origem_2004` ou `dbVideoBingo`.
- Não foram aplicados patches ao legado, schema ou produção.

## dbo.sp_Creditos — IDs 0 a 10

Todos os IDs 0–10 passaram em testes diretos com `Qt=3`, `Valor=7,50`, `Obs` não vazia. Cada operação criou um lançamento em `ContaCorrente`, uma ocorrência com o código esperado e atualizou `Jogador.Creditos`.

| ID | Tipo movimento | Qt gravada | Ocorrência | Resultado |
|---:|---|---:|---|---|
| 0 | C / tipo 0 | 3 | 9007 | PASS |
| 1 | C / tipo 1 | 3 | 9011 | PASS |
| 2 | C / tipo 2 | 3 | 9010 | PASS |
| 3 | C / tipo 3 | 3 | 9012 | PASS |
| 4 | D / tipo 4 | -3 | 9004 | PASS |
| 5 | D / tipo 5 | 3 | 9005 | PASS estrutural; semântica depende do sinal de `@Qt` |
| 6 | C / tipo 6 | 3 | 9013 | PASS |
| 7 | C / tipo 7 | 3 | 9014 | PASS |
| 8 | C / tipo 8 | 3 | 9015 | PASS |
| 9 | C / tipo 9 | 3 | 9016 | PASS |
| 10 | C / tipo 1 | 3 | 9017 | PASS |

### Casos de limite

- ID 5 com `@Qt=+3`: grava movimento de débito com quantidade positiva, mas a atualização final soma +3 ao saldo. Com `@Qt=-3`, grava débito -3 e subtrai 3 do saldo. Nenhum call site SQL recuperado usando ID 5 foi encontrado; a convenção do sinal deve ser confirmada antes de classificar como defeito.
- ID 11: não entra em nenhum ramo de lançamento/ocorrência, mas a atualização final ainda soma `@Qt=3` ao saldo. O procedimento não valida o domínio do parâmetro `@ID`; resultado reproduzido em teste descartável.
- O corpo não contém transação explícita. A atomicidade depende do contexto do chamador.

## dbo.sp_EstornaProgramacao — replay confirmado

Fixture sintética:
- Jogador A: duas linhas em `PreReserva` (2 + 3 cartelas).
- Jogador B: uma linha em `PreReserva` (4 cartelas).
- Uma programação com `Fl_Estornada=0`.

Primeira chamada:
- A recebe 5 créditos; 1 lançamento e 1 ocorrência 9017.
- B recebe 4 créditos; 1 lançamento e 1 ocorrência 9017.
- `Programacao.Fl_Estornada` passa a -1.

Segunda chamada para o mesmo `ID_Programacao`:
- A passa a 10 créditos, com 2 lançamentos e 2 ocorrências.
- B passa a 8 créditos, com 2 lançamentos e 2 ocorrências.
- A flag permanece -1, mas não é consultada como guarda.

**Conclusão:** `sp_EstornaProgramacao` não é idempotente. Ela percorre novamente as mesmas linhas de `PreReserva`, chama `sp_Creditos` ID 10 novamente e não verifica `Fl_Estornada` nem consome as reservas. O replay financeiro foi reproduzido e a transação revertida. A correção exige decidir contrato de retry e concorrência, não apenas adicionar um IF isolado.

## dbo.sp_BonusCompraConversao — limites de arredondamento

Com regras sintéticas ativas de 10%, foram testados compra (Tipo 0) e conversão (Tipo 1), nos valores 4,99; 5,00; 9,99; 10,00.

| Valor | Bônus esperado e observado |
|---:|---:|
| 4,99 | 0 cartelas |
| 5,00 | 1 cartela |
| 9,99 | 1 cartela |
| 10,00 | 2 cartelas |

Os oito cenários passaram. O cálculo `Convert(integer, @Valor * @Bonificacao / 100 / .5)` trunca a parte fracionária: o limiar para 1 cartela com bônus de 10% é 5,00. Mesmo quando o bônus calculado é zero, o procedimento ainda grava lançamento de tipo 8 ou 9 e ocorrência.

**Defeito confirmado:** `Declare @Bonus int, @Txt varchar, @Cd_TipoMovimento tinyint` declara `@Txt` sem comprimento. A mensagem enviada para `sp_Creditos` é truncada para apenas `B`, persistida em `Ocorrencias.Descricao`. Não foi aplicado patch.

## dbo.sp_EfetivaCompraCartelas — limites e estoque

Quatro cenários em transação revertida:

| Cenário | Entrada | Resultado |
|---|---|---|
| Limite por crédito | Pedido 5, saldo 2 | Efetiva 2; PASS |
| Limite por jogador | Já possui 8, limite 10, pedido 5 | Efetiva 2; PASS |
| Estoque insuficiente | Disponíveis 2, pedido 5 | Efetiva 2, persiste `Qt_Faltante=0`; esperado 3; defeito reproduzido |
| Pré-venda | Pedido 5, saldo 2 | Reserva 2; PASS |

O defeito de `Qt_Faltante` ocorre porque a variável `@Qt` é substituída por `@Qt_Disponivel` antes da subtração `@Qt - @Qt_Disponivel`. O resultado armazenado é zero. Nenhuma correção foi aplicada.

O busy-loop de `StatusRodada=0` já havia sido reproduzido separadamente: consumo de CPU praticamente contínuo durante a janela medida. Não houve teste de um minuto nem alteração de código.

## Rastreamento ADO de sp_Creditos

No export x86 `frmSorteioRandomico.frm`, o bloco entre `004B5A0E` e `004B6422` contém:
- valor 4 configurado no objeto `var_128`, compatível com `adCmdStoredProc`;
- `CommandText` configurado como `sp_Creditos`;
- seis parâmetros adicionados: `Cd_Jogador`, `Qt`, `Valor`, `ID`, `Obs`, `Cd_Usuario`;
- chamada de método no objeto após os parâmetros, com argumento `-1`, compatível com `Command.Execute` e `adCmdUnspecified`.

O call site é evidência estática forte de execução ADO configurada para `sp_Creditos`. A execução efetiva em runtime e os valores concretos dos parâmetros ainda não foram observados. O relatório de rastreamento foi atualizado com essa distinção.

## Validação transacional de patches candidatos — sem persistência

Três correções candidatas foram aplicadas somente dentro de uma transação externa na base descartável e depois revertidas:

1. `sp_BonusCompraConversao`: `@Txt varchar(255)`. PASS nos ramos de compra e conversão; descrições completas com 44 e 47 caracteres, em vez de apenas `B`.
2. `sp_EfetivaCompraCartelas`: calcular `@Qt_Faltante` antes de substituir `@Qt` por `@Qt_Disponivel`, nos dois ramos. PASS: 2 disponíveis para pedido de 5 persistiram falta 3.
3. `sp_EstornaProgramacao`: transação/savepoint, atualização condicional protegida por `UPDLOCK,HOLDLOCK` e no-op quando já estornada. PASS em replay sequencial: segunda chamada não duplicou créditos nem ledger.

Após o rollback, os hashes SHA-256 das definições originais das três procedures coincidiram exatamente com os hashes capturados antes dos testes.

**Concorrência validada:** duas sessões foram executadas simultaneamente. A sessão A (SPID 52) manteve a transação aberta após marcar a programação e creditar 5 cartelas. A sessão B (SPID 53) ficou suspensa em `LCK_M_U`, bloqueada pela sessão 52. Após o commit de A, B retornou sem novo crédito. Resultado final: saldo 5, um lançamento, uma ocorrência 9017 e `Fl_Estornada=-1`. A definição original da procedure foi restaurada e a fixture removida.

A serialização concorrente foi confirmada para esse cenário controlado; stress prolongado e falhas no meio do cursor ainda precisam de regressão. Nenhuma correção foi mantida no banco, aplicada ao legado ou enviada como patch de produção.

## Limpeza final

- Base descartável online, 161 tabelas, 41 procedures, 8 views, 4 tipos, 2 rules.
- Triggers temporárias: 0.
- Requests ativos: 0.
- Linhas residuais nas tabelas de fixture verificadas: 0.
- Bancos preexistentes não alterados.

## Próximos gates

1. Definir e testar a proteção idempotente/concorrente de `sp_EstornaProgramacao`.
2. Corrigir em branch de teste a declaração de `@Txt varchar(255)` e executar regressão de bônus.
3. Preparar teste de domínio para `sp_Creditos.@ID` e sinal de `@Qt`, confirmando callers antes de bloquear valores.
4. Corrigir em branch de teste a aritmética de `Qt_Faltante` e repetir cenários de estoque/limite/pré-venda.
5. Instrumentar uma execução real do aplicativo em ambiente de teste para confirmar o call site ADO e seus valores.
6. Manter o PR draft e sem merge até os gates de compatibilidade, regressão e revisão serem fechados.
