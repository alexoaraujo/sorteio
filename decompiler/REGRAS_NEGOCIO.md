# Regras de negócio — evidências e limites

## Regras e validações observadas em strings/SQL

- Há campos de configuração como `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `TipoSerie`, `Qt_CartJogador` e `TipoRodada`.
- O executável contém validação textual de `Qt_BolaMaxima` entre 15 e 90.
- Há SQL que calcula quantidade de cartelas e jogadores, bem como contagens relacionadas a linha e bingo.
- Há comando que insere registros em `GanhadoresRodada` e atualiza `Jogador.Premios`.

## Regras não recuperadas

- Fórmulas completas de premiação.
- Arredondamentos, limites e rateios.
- Condições de elegibilidade.
- Regras de acumulação e super bingo.
- Regras de cancelamento, estorno e crédito.
- Transações e idempotência.
- Critérios de empate e apuração.

## Classificação

O texto de uma consulta ou o nome de um campo não é suficiente para provar a regra completa de negócio. As regras acima devem ser tratadas como evidências de operações referenciadas, não como especificação funcional integral.
