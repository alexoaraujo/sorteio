# Mapeamento legado de cartelas para a reconstrução — 2026-12-25

## Escopo e proteção
Inspeção exclusivamente de leitura em `dbBingo_Origem_2004`. Nenhuma linha foi alterada ou copiada para o banco novo. O novo mecanismo permanece com fixtures sintéticas no banco `Sorteio_Validation_20261224`.

## Estrutura observada
- `dbo.Cartelas`: chave primária `Cd_Cartela`; colunas `Bola01` a `Bola16`; estado `Sorteado` (int); contadores `Qt_BolasLinha1`, `Qt_BolasLinha2`, `Qt_BolasLinha3`, `Qt_BolasLinhaProvavel`, `Qt_LinhasFechadas`, `Qt_BolasTotal`; atribuição `Cd_Jogador`.
- `dbo.IndiceBolas`: colunas `Cd_Cartela`, `Num`, `Pos`; PK composta (`Cd_Cartela`, `Num`); índice não único em `Num`.
- Inventário: 24.000 cartelas e 360.000 linhas em IndiceBolas.
- Todas as 24.000 cartelas têm exatamente 15 índices distintos, com 15 posições distintas cobrindo 1..15.
- As 360.000 linhas de IndiceBolas correspondem exatamente ao valor da coluna Bola01..Bola15 indicado por Pos; divergências = 0.
- Índices órfãos = 0.
- Distribuição: cada posição de 1 a 15 aparece 24.000 vezes.
- `Bola16` é NULL em todas as 24.000 cartelas observadas; não deve ser tratada como posição jogável.

## Semântica geométrica validada
- Posições 1..5 formam linha 1; 6..10 linha 2; 11..15 linha 3.
- Máscara observada `Sorteado` corresponde a `1 << (Pos-1)` para cada posição marcada.
- Em T-SQL SQL Server 2008 R2, a verificação foi feita com `POWER(2,Pos-1)` (não existe operador de shift `<<` nessa versão).
- Recalcular, para cada cartela:
  - contagem por linha;
  - total de posições marcadas;
  - `Qt_BolasLinhaProvavel` = máximo das três linhas;
  - `Qt_LinhasFechadas` = número de linhas com cinco posições.
- Comparação read-only entre a máscara e os seis contadores armazenados: 24.000 cartelas avaliadas; `Sorteado` fora de 0..32767 = 0; divergências de contadores = 0.

## Contrato para migração futura
- A reconstrução nova aceita exatamente 15 bolas distintas mapeadas a posições 1..15.
- `Bola16` não será importada como posição.
- `Cd_Jogador`/atribuição é dado de elegibilidade, não faz parte da geometria da cartela. Nenhum dado pessoal foi copiado para os testes.
- A migração de cartelas reais requer uma etapa de migração separada, com inventário, reconciliação de IDs, autorização e rollback. Não executar durante os testes de mecanismo.
- A geometria não determina por si só elegibilidade final, regra de premiação, encerramento de fase, códigos 91 ou 254.

## Resultado
A correspondência estrutural de Cartelas/IndiceBolas e os contadores geométricos estão comprovados para o snapshot consultado. Isso valida o modelo de 15 posições do novo repositório, não uma equivalência completa do jogo ou da apuração de prêmios.
