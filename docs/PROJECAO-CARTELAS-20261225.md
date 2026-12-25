# Projeção de cartelas — contrato verificado (2026-12-25)

## Evidência de dados históricos
Consultas estritamente read-only em `dbBingo_Origem_2004`:
- 24.000 cartelas.
- 360.000 linhas em `IndiceBolas`.
- Exatamente 15 índices por cartela; mínimo e máximo de 15 linhas.
- Em todas as cartelas: 15 bolas distintas, 15 posições distintas, posições de 1 a 15; zero cartelas inválidas na validação agregada.
- `Pos` sem nulos.
- `Bola16` nula nas 24.000 cartelas.
- 587 cartelas com `Cd_Jogador` não nulo na fotografia consultada.
- `dbBingo` retornou zero linhas nas tabelas Cartelas/IndiceBolas durante esta consulta.

Esses dados descrevem a fotografia histórica disponível; não autorizam gravar registros ou assumir que a distribuição operacional atual seja idêntica.

## Mapeamento legado
- Posição 1..5 = linha 1.
- Posição 6..10 = linha 2.
- Posição 11..15 = linha 3.
- Bitmap: bit `Pos-1`, máscara `Sorteado |= 1 << (Pos-1)`.
- Contadores: soma das três linhas para total; maior linha para provável; linhas com cinco posições para fechadas.
- Linha candidata: maior linha com quatro bolas; Linha vencedora geométrica: alguma linha com cinco bolas.
- Bingo candidato: 14 posições; Bingo vencedor geométrico: 15 posições e três linhas fechadas.

## Correções no mecanismo novo
- Reconstrução a partir dos eventos ativos; sem XOR ou decrementos acumulativos no cancelamento.
- Valida 15 bolas e posições únicas, bolas em 1..90 e eventos sem duplicidade.
- Separa condição geométrica de elegibilidade de prêmio: somente cartelas atribuídas entram em `eligible_winner_indices`.
- O legado tem inconsistência: a existência de Linha/Bingo pode ser detectada sem filtro de jogador; INSERT de Linha filtra jogador não vazio e INSERT de Bingo não filtra jogador. A nova implementação não deve reproduzir isso.

## Implementação e validação
- `src/draw_engine/ticket_projection.py`
- `src/draw_engine/test_ticket_projection.py`
- `python -m py_compile ticket_projection.py test_ticket_projection.py`: exit 0.
- `python -m unittest -v test_ticket_projection`: 14/14 aprovados.
- Inclui bitmap, linhas, Linha/Bingo, proximidade, cancelamento por reconstrução, elegibilidade e rejeição de dados inválidos.

## Limitações
- Sem carregador SQL de cartelas, ledger de prêmios, divisão monetária, acumulado, transição completa de fase ou integração VB6.
- Não foi executado teste de equivalência das 24.000 cartelas: a base é histórica e não deve ser usada como fonte de produção.
- `Bola16` permanece semanticamente não comprovada além de nula na fotografia e ausente das procedures SQL examinadas.

## Segurança
Nenhuma escrita em `dbBingo`, `dbBingo_Origem_2004` ou `dbVideoBingo`; nenhuma alteração no executável legado.
