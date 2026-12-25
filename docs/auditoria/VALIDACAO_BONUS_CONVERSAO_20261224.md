# Validação de bônus na conversão de prêmio — 24/12/2026

## Escopo

Teste sintético em `Sorteio_Validation_20261224`, SQL Server 2008 R2 SP3 10.50.6220.0. A trigger `tr_SacaPremiacao` foi instalada temporariamente apenas nessa base descartável. Nenhuma base preexistente foi alterada.

## Fixture e execução

- `TipoOperacao=1` (conversão em cartelas).
- Prêmio e saldo líquido iniciais: 100.
- Valor solicitado/conversão: 50.
- Preço de cartela: 0,50.
- Regra sintética ativa: bonificação de 10% para conversão.
- A operação foi executada dentro de transação revertida.

## Resultado funcional — PASS

- `LogContaPremiacao.Status=2`.
- `Jogador.Creditos=110`.
- `Jogador.Premios=50`.
- Ledger tipo 3: 100 cartelas, valor 50, descrição “Conversão de Prêmio”.
- Ledger tipo 9: 10 cartelas, valor NULL, descrição “Bonificação por Conversão em Cartelas”.
- Ocorrência criada com código 9016.

A conversão principal e o bônus adicional de 10 cartelas foram exercitados.

## Defeito adicional confirmado

A procedure `dbo.sp_BonusCompraConversao` declara:

```sql
DECLARE @Bonus int, @Txt varchar, @Cd_TipoMovimento tinyint
```

O texto montado para descrever o bônus é truncado antes de chegar a `sp_Creditos`. O teste observou `Ocorrencias.Descricao='B'`, em vez da descrição completa.

**Classificação:** comportamento legado FAIL para a descrição da ocorrência; fluxo financeiro principal e bônus PASS. Nenhuma correção foi aplicada, preservando a lógica original até aprovação do contrato e da alteração.

## Limpeza e integridade

- Transação revertida.
- Trigger temporária removida.
- Linhas residuais: Jogador=0, Rodada_Config=0, Bonificacao=0, LogContaPremiacao=0, ContaCorrente=0, Ocorrencias=0.
- Nenhum comando de escrita foi enviado a `dbBingo`, `dbBingo_Origem_2004` ou `dbVideoBingo`.

Evidência local: `D:\Ghidra_Loto\_build_validation_20261224\SQL_BONUS_VALIDATION_20261224.json`.
