# Matriz de cobertura comportamental das triggers — 24/12/2026

Fonte: 31 definições preservadas em `decompiler/SQL/scripts/triggers_original`, extraídas somente por leitura de `dbBingo_Origem_2004`. A matriz não autoriza instalar todas as triggers em conjunto.

## Resumo

| Métrica | Quantidade |
|---|---:|
| Definições preservadas | 31 |
| Triggers com algum teste comportamental | 7 |
| Triggers sem teste comportamental | 24 |
| Triggers com referência a `dbVideoBingo` | 6 |

## Triggers com cobertura parcial

| Trigger | Eventos | Cobertura confirmada |
|---|---|---|
| `tr_NovaRodada` | INSERT | Inicialização da rodada e cópia de configuração |
| `tr_CompraMeta` | UPDATE | Saída do status 11 e geração da jogada acumulada |
| `tr_Qt_BolasTotal` | UPDATE | Recálculo do total de bolas |
| `tr_CartelasAUX` | UPDATE | Snapshot de cartões na transição para status 255 |
| `tr_AtualizaVendidas` | INSERT | Atribuição de cartões, contadores e débito |
| `tr_Premiacao` | INSERT | Arredondamento e atualização de prêmios |
| `tr_SacaPremiacao` | INSERT | TipoOperacao=4 histórico; TipoOperacao=1 testado em 24/12/2026 |

O teste novo de `tr_SacaPremiacao TipoOperacao=1` foi feito em `Sorteio_Validation_20261224`, com transação revertida, trigger removida e tabelas de fixture zeradas. Não havia regra ativa de bonificação; a ramificação de bônus adicional continua pendente.

## 24 triggers sem teste comportamental

| Trigger | Evento | Dependência externa |
|---|---|---|
| `tr_AtualizaAssociado` | UPDATE | `dbVideoBingo` |
| `tr_BonificaAmigo` | INSERT, UPDATE | — |
| `tr_BonificaCompra` | UPDATE | — |
| `tr_Chat_Usuarios_Entrada` | INSERT | — |
| `tr_Chat_Usuarios_Saida` | DELETE | — |
| `tr_ComissaoAssociado` | INSERT, UPDATE | — |
| `tr_CortesiaIndicacao` | INSERT, UPDATE | — |
| `tr_EmailAlterado` | UPDATE | — |
| `tr_Jogador` | UPDATE | — |
| `tr_JogadorPremioLiquido` | UPDATE | — |
| `tr_JogIndicacao` | INSERT | — |
| `tr_NovoAssociado` | INSERT | `dbVideoBingo` |
| `tr_NovoAssociadoCadAcesso` | INSERT | `dbVideoBingo` |
| `tr_Pagto` | UPDATE | — |
| `tr_PesqFormaPagto` | INSERT | — |
| `tr_PromocaoCredito` | UPDATE | — |
| `tr_RetornoTecBan` | INSERT | — |
| `tr_SaldoPremiacao` | INSERT | — |
| `tr_TransfBradesco` | INSERT | — |
| `tr_Transferencia` | INSERT | — |
| `tr_TransfHSBC` | INSERT | — |
| `tr_VideoBingo` | UPDATE | `dbVideoBingo` |
| `tr_VideoBingo_NovoJogador` | INSERT | `dbVideoBingo` |
| `tr_VideoBingoTransf` | INSERT, UPDATE | `dbVideoBingo` |

## Próximos gates

1. Para as seis triggers externas, provisionar uma cópia descartável compatível de `dbVideoBingo`; não disparar essas triggers apontadas para a base existente.
2. Criar fixtures isoladas para as 18 triggers sem referência externa, incluindo transições, falhas e DML multi-row.
3. Testar o ramo de bônus ativo em `sp_BonusCompraConversao` e `tr_SacaPremiacao`.
4. Testar todas as triggers de sorteio/vendas/prêmios em conjunto com o writer legado e o wrapper transacional, em base descartável.
5. Não promover alterações até fechar os testes e a revisão de compatibilidade.

## Integridade

Nenhuma trigger foi instalada em bloco nesta etapa. A nova execução instalou somente `tr_SacaPremiacao` temporariamente na base descartável e a removeu após o teste. Nenhuma trigger foi executada em `dbBingo_Origem_2004` ou em outra base preexistente.
