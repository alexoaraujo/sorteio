# AUD-324 — Transições numéricas de Programacao.Situacao: interrupção (6) e início/reinício (1)

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Base:** AUD-315/316/322/323.

## 1. Wrapper comum

As duas rotinas chamam `Rotinas.Proc_14_1_4A3230`, que configura o SQL textual:

```sql
UPDATE Programacao
SET Situacao = ?
WHERE Data = ?
```

Parâmetros ADO:
- `Situacao`: `adTinyInt` (16), `adParamInput`;
- `Data`: `adDate` (7), `adParamInput`.

A inspeção do wrapper confirma que o argumento 1 é usado como `Data` e o argumento 2 como `Situacao`.

## 2. Fluxo de interrupção — status 6

Em `frmSorteioRandomico.Proc_15_18_4B0730`:
- `004B0D38`: carrega o inteiro imediato `6`;
- `004B0D43`: armazena o valor no Variant/local passado como `Situacao`;
- `004B0D68`: CALL para `Proc_14_1`, passando a data e o status;
- `004B0D9A`: CALL para `Proc_14_9`, que executa `sp_InterrompeRodada`.

A rotina também contém a confirmação `Confirma Interrupção da rodada ?`, a mensagem ` - Interrompida !!!` e `A Pré-Venda foi desabilidata.`.

**Ordem confirmada:** atualiza `Programacao.Situacao=6` para a data indicada; em seguida chama `sp_InterrompeRodada` para a rodada.

## 3. Fluxo de início/reinício de venda — status 1

Em `frmSorteioRandomico.Proc_15_19_4BA3C0`:
- `004BBF3B`: CALL para `Proc_14_10`, que executa `sp_RestartaVendaRodada`;
- `004BC34C`: carrega o inteiro imediato `1`;
- `004BC357`: armazena o valor no Variant/local passado como `Situacao`;
- `004BC36C`: CALL para `Proc_14_1`, passando a data pelo campo do objeto em `+0x44` e `Situacao=1`.

A rotina contém as mensagens `Venda de Bilhetes Iniciada !!!` e ` - Aguardando p/início do sorteio`.

**Ordem confirmada:** chama `sp_RestartaVendaRodada`; em seguida atualiza `Programacao.Situacao=1` para a data indicada.

## 4. Comparação e limites

| Fluxo | Valor de Situacao | Stored procedure | Ordem |
|---|---:|---|---|
| Interrupção | 6 | `sp_InterrompeRodada` | UPDATE Programacao → stored procedure |
| Início/reinício da venda | 1 | `sp_RestartaVendaRodada` | stored procedure → UPDATE Programacao |

Os valores numéricos são comprovados pelos immediates e pela associação de argumentos no wrapper. Este relatório não atribui rótulos de negócio adicionais aos estados 1 e 6 além das mensagens observadas.

A consulta de programação futura em `Proc_14_5` usa `Situacao <> 2`; isso demonstra apenas a exclusão do valor 2 nessa consulta, não a definição completa do enum de situação.

Não foi demonstrada transação envolvendo cada par de operações. Os corpos das stored procedures não estão no executável; portanto, a atomicidade e os efeitos colaterais no banco continuam não estabelecidos.

## 5. Próxima sequência prioritária

- Recuperar o domínio completo de `Situacao` (valores, descrições e transições) a partir das referências de esquema/consultas.
- Verificar se os pares UPDATE + stored procedure são atômicos no servidor.
- Rastrear o vínculo entre os fluxos e os handlers/event dispatch da tela.

## 6. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
