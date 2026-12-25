# AUD-51 — Revisão estática dos quatro gatilhos internos remanescentes (2026-12-24)

## Escopo e método

Leitura somente dos arquivos SQL originais extraídos em `triggers_original` e da matriz `trigger_test_matrix_20261224.json`. Nenhuma trigger foi instalada, nenhum SQL foi executado e nenhum banco foi alterado nesta etapa. Este relatório é análise estática; não substitui teste comportamental.

## Achados

| Trigger | Comportamento ativo no corpo | Risco multirow estático | Disposição |
|---|---|---|---|
| `tr_Jogador` | Lê valores escalares de `deleted`/`inserted`, calcula aumento de crédito; o INSERT em `ContaCorrente` está comentado. | Scalar reads existem, mas não há efeito DML ativo no corpo atual. | Sem defeito multirow funcional ativo demonstrado; manter como legado parcialmente testado. |
| `tr_JogadorPremioLiquido` | A constante local `@Fl_AcrescentaSaldoLiquido` é definida como 0; o ramo que atualizaria `PremioLiquido` só executa se for -1. | O ramo multirow potencial está permanentemente inativo na definição extraída. | Feature desabilitada; não classificar como PASS de multirow. |
| `tr_JogIndicacao` | A constante local `@PromocaoValida` é definida como 0; toda a lógica de indicação fica dentro do ramo -1. | O ramo multirow potencial está permanentemente inativo na definição extraída. | Promoção de indicação desabilitada; não classificar como PASS de multirow. |
| `tr_Qt_BolasTotal` | Usa `UPDATE Cartelas SET Qt_BolasTotal = Qt_BolasLinha1 + Qt_BolasLinha2 + Qt_BolasLinha3 WHERE Cd_Jogador IS NOT NULL`. | A expressão é set-based, mas o UPDATE não restringe às linhas de `inserted`; uma alteração em uma ou mais cartelas recalcula todas as cartelas atribuídas. | Sem scalar read; revisar escopo/impacto global e custo. A semântica pode ser intencional, não alterar sem contrato funcional. |

## Proveniência das definições

- `tr_Jogador`: SHA-256 `716159CBB92E16A7FAA692F48A1A17B2407A8628DE84D991A0DCF1E3232AB85C`.
- `tr_JogadorPremioLiquido`: SHA-256 `07FC152EF787ABF81B44BC25132FD7CD18A2CAF54CE4984304A684C5CD1CBF2D`.
- `tr_JogIndicacao`: SHA-256 `9FB2711B5889AA009BBE2E1126ED1ABFC63E7AD7DAA60E48AC45DFD45BA2273B`.
- `tr_Qt_BolasTotal`: SHA-256 `A1B99ED6D76B4334A751045E1B8FC65DBDC3E548C7046A155D9E0EE9A080295D`.

As quatro definições indicam origem no snapshot `dbBingo_Origem_2004`, extraído em 23/12/2026; os hashes acima são os identificadores de conteúdo preservados nos cabeçalhos dos arquivos.

## Resultado para a matriz

Esta revisão não aumenta o número de triggers com testes comportamentais completos. Mantém-se o inventário de 31 triggers: 24 com ao menos um caminho comportamental parcial, seis dependentes de `dbVideoBingo` ainda sem teste e `tr_RetornoTecBan` bloqueada por incompatibilidade de schema. Vinte triggers únicas já têm falha multirow reproduzida em testes controlados (AUD-49/AUD-50).

## Próximas verificações

1. Se houver contrato funcional para o lançamento de crédito de `tr_Jogador`, reavaliar a linha comentada separadamente; não reativá-la por inferência.
2. Obter decisão funcional sobre as duas features explicitamente desabilitadas; não mudar as constantes para habilitar teste.
3. Avaliar com fixture descartável se o UPDATE global de `tr_Qt_BolasTotal` é necessário e qual o custo, sem executar em banco original.
4. Prosseguir com os seis gatilhos externos somente após clone verificável de `dbVideoBingo`.

Nenhuma alteração foi aplicada ao código legado, ao Registro, aos bancos originais ou à produção.
