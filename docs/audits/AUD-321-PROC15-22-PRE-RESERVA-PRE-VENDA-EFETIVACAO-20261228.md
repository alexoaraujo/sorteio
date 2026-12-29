# AUD-321 — Proc_15_22: processamento de PreReserva e PreVenda via sp_EfetivaCompraCartelas

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Procedimento:** `frmSorteioRandomico.Proc_15_22_4BE0F0`.

## 1. Consultas recuperadas

A rotina contém duas consultas de leitura:

### Pré-reservas

```sql
SELECT Cd_Jogador, Qt_Cartela
FROM PreReserva
WHERE Dt_Sorteio = <data>
ORDER BY Chave
```

- Fragmento principal: `00421078`;
- `Order By Chave`: `00421100`;
- referência do fragmento principal no procedimento: `004BE3DF`.

### Pré-vendas

```sql
SELECT Cd_Jogador, Qt_Cartela
FROM PreVenda
WHERE Cd_PreVenda = 0
```

- Fragmentos: `00421178` e `004211BC`;
- referências no procedimento: `004BEB25` e `004BEBDA`.

A rotina recupera os campos `Cd_Jogador` e `Qt_Cartela` nos dois fluxos.

## 2. Chamadas ao wrapper de efetivação

Após recuperar os dados de cada fluxo, a rotina chama `Rotinas.Proc_14_4_4A5D70`:

- `004BE95A`: chamada no fluxo que consulta `PreReserva`;
- `004BF158`: chamada no fluxo que consulta `PreVenda`.

O wrapper configura `CommandType=adCmdStoredProc`, `CommandText=sp_EfetivaCompraCartelas` e recebe quatro parâmetros de entrada (AUD-317/AUD-320):
- `Cd_Jogador`;
- `Qt`;
- `Fl_VendaAntecipada`;
- `Fl_ProcessandoPreReserva`.

Os valores concretos dos dois flags ainda não foram estabelecidos; não se atribui aqui qual combinação é usada em cada fluxo.



## 2.1. Iteração confirmada por Recordset

Os dois fluxos possuem ciclos independentes:
- consulta de `PreReserva`: `Recordset15.get_EOF` em `004BE637`, leitura dos campos e chamada ao wrapper, seguida de `Recordset15.MoveNext` (HRESULT check `004BE9D6`) e back-edge para o teste do ciclo;
- consulta de `PreVenda`: `Recordset15.get_EOF` em `004BEE35`, leitura dos campos e chamada ao wrapper, seguida de `Recordset15.MoveNext` (HRESULT check `004BF1D4`) e back-edge para o teste do ciclo.

Portanto, os CALLs `004BE95A` e `004BF158` estão dentro dos respectivos ciclos de registros: a chamada ao wrapper ocorre por linha do Recordset, não apenas uma vez por consulta.

## 3. Limpeza de PreVenda

Após o fluxo de consulta/efetivação, o procedimento referencia:

```sql
DELETE FROM PreVenda
WHERE Cd_PreVenda = 0
```

- String: `00421208`;
- referência: `004BF257`;
- CALL virtual `Connection15.Execute`: `004BF26A`;
- HRESULT check: `004BF293`.

Não foi recuperado neste procedimento um DELETE equivalente sobre `PreReserva`.

## 4. Interpretação limitada

O código implementa dois caminhos de processamento:
1. leitura de registros de `PreReserva` por data e ordenação por `Chave`, seguida de chamada ao wrapper de efetivação;
2. leitura de registros de `PreVenda` com `Cd_PreVenda=0`, seguida de chamada ao mesmo wrapper e limpeza desses registros por DELETE.

A nomenclatura sugere conversão/efetivação de pré-reservas e pré-vendas em compras de cartelas. A lógica real de negócio está na stored procedure `sp_EfetivaCompraCartelas`, cujo corpo não está no executável.

A string `sp_CompraCartelas` aparece como contexto/guarda de erro no wrapper e não foi confirmada como CommandText executado (AUD-317).

## 5. Integridade transacional

Não foi identificada chamada explícita `BeginTrans`, `CommitTrans` ou `RollbackTrans` neste fluxo. A rotina executa chamadas à stored procedure e depois um DELETE direto em `PreVenda`. A atomicidade entre efetivação e limpeza não está demonstrada; uma falha parcial pode deixar registros pendentes ou já efetivados sem limpeza correspondente. Isso é um risco potencial a validar, não um resultado observado.

## 6. Próxima sequência prioritária

- Rastrear os valores exatos de `Fl_VendaAntecipada` e `Fl_ProcessandoPreReserva` em cada chamada.
- Mapear a origem de `Dt_Sorteio` e a condição de inclusão de registros de `PreVenda`.
- Obter o corpo SQL de `sp_EfetivaCompraCartelas` e validar se há controle transacional/idempotência no servidor.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DELETE foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
