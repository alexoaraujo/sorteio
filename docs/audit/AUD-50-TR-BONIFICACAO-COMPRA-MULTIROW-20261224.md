# AUD-50 — Teste multirow de tr_BonificaCompra (2026-12-24)

## Escopo
Teste executado exclusivamente em `Sorteio_Validation_20261224`, com definição extraída de `tr_BonificaCompra`. A regra sintética de bonificação foi inserida dentro da transação de teste; duas transações elegíveis foram atualizadas juntas, de situação 1 para 2.

## Resultado observado
- Duas transações e dois jogadores elegíveis.
- Apenas um jogador recebeu 10 créditos de bônus.
- Apenas um lançamento `ContaCorrente` do tipo 8 foi criado.
- Apenas uma ocorrência 9015 foi criada.
- O segundo jogador permaneceu com zero crédito de bônus.

Conclusão: `tr_BonificaCompra` também usa valores escalares de `inserted` e `deleted` e processa apenas uma das duas linhas elegíveis. O caso é reproduzível e confirma mais um defeito multirow no conjunto de triggers legadas.

O teste foi revertido integralmente; a trigger foi removida. Verificação posterior confirmou zero triggers e zero fixtures nos marcadores monitorados. Os bancos originais permaneceram ONLINE/MULTI_USER.

## Atualização do inventário
Com este caso, são **20 triggers legadas** com defeito multirow reproduzido nos testes controlados. Isso não altera os gates de idempotência de `tr_Pagto`, reconciliação de `tr_RetornoTecBan` ou obtenção de backup verificável de `dbVideoBingo`.
