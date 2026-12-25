# Validação SQL isolada — 24/12/2026

## Checkpoint e escopo

Checkpoint anterior: `38bc62043bd51800024af86635c8a63a09e63063`, PR #27 em draft.

Esta continuação executou verificações de leitura, criou uma base SQL descartável, instalou o schema arquivado nessa base e executou testes sintéticos com rollback/limpeza. Nenhuma instrução de escrita foi enviada às bases preexistentes `dbBingo`, `dbBingo_Origem_2004` ou `dbVideoBingo`. O executável original, fontes originais, Registro e instalação VB6 não foram alterados.

## Ambiente e provisionamento

- Instância: Microsoft SQL Server 2008 R2 SP3, build 10.50.6220.0, Express Edition with Advanced Services.
- Nova base isolada: `Sorteio_Validation_20261224`.
- Schema de origem: `schema_dbBingo_2004.sql`, 431.178 bytes, SHA-256 `58e9ad380095b5b29ccb3a1aec01b623346d472a49aed33c6ae2a2520516413d`.
- O script foi direcionado somente à base nova, substituindo a diretiva inicial `USE [dbBingo]`.
- Instalação: **988/988 batches executados, zero falhas**.
- Objetos: 161 tabelas, 41 procedures, 8 views, 4 tipos definidos pelo usuário, 2 rules.
- A criação de views com dependências em `dbVideoBingo` não constitui validação comportamental desses objetos externos.

## Comparação automatizada dos corpos T-SQL

Os corpos individuais foram extraídos até o próximo `GO`, com normalização exclusiva de finais de linha. Cada hash abaixo coincidiu com o corpo correspondente nos dois snapshots agregados:

| Procedure | SHA-256 do corpo normalizado | Resultado |
|---|---|---|
| `sp_SORTEIO` | `06a41dd186aa28f97ee4b8a1e2a7ebc636a5f9bb4d3227aa9c1e0994b5b6e077` | Igual nos dois |
| `sp_SORTEIO_Ganhadores` | `06b46874df3cdcc7ad04e9537a99239b8d9dc9956f775fa105203cae0e920ac8` | Igual nos dois |
| `sp_EfetivaCompraCartelas` | `bc54ef0da51ae8091e0cded0d4d79a74657289748ac54c61ce15fc0ae014ff00` | Igual nos dois |
| `sp_Creditos` | `e51c37458b77029c54228ad3a7a8f6accff8e57be45e407acb10fba582a5fd1f` | Igual nos dois |

Isso comprova identidade textual dos quatro corpos extraídos, não equivalência integral dos schemas.

## Testes comportamentais

### 1. Insuficiência de cartelas — PASS

Teste em transação revertida, base descartável:
- Pedido: 5; disponibilidade: 2; diferença aritmética: 3.
- A procedure persistiu `UltimaQtVendida=2` e `Qt_Faltante=0`.
- Defeito reproduzido: o ramo normal persiste falta zero quando a diferença é três.
- Não foi aplicada correção. É necessário confirmar a regra histórica e consumidores antes de alterar o cálculo.

No ramo de pré-venda, variável de falta semelhante também é calculada como zero após sobrescrever a quantidade; essa variável não é persistida na instrução de INSERT observada. A consequência funcional desse ramo permanece pendente.

### 2. Espera com StatusRodada=0 — PASS

- Uma sessão executou a procedure com rodada sintética em status zero.
- Outra sessão observou `sys.dm_exec_requests` oito vezes.
- CPU: 16 ms → 1.375 ms; tempo decorrido: 5 ms → 1.408 ms.
- Delta observado: 1.359 ms de CPU em 1.403 ms decorridos; `wait_type=NULL`, estado `running`.
- A segunda sessão alterou apenas a rodada sintética para status 1, encerrando a espera normalmente.
- A medição foi limitada a aproximadamente 1,4 segundo; não se deixou a rotina rodar por um minuto.

Evidência de polling ativo com consumo próximo de um núcleo no intervalo medido.

### 3. `tr_SacaPremiacao TipoOperacao=1` — PASS

- Instalou-se temporariamente apenas essa trigger na base descartável; SHA-256 do arquivo-fonte: `ef7e254cdeaa823ed29b0951cfadf521a7ac3a654ca361b9ef9b1313118d69cc`.
- Fixture transacional: prêmio/saldo líquido 100, valor solicitado 50, preço de cartela 0,50 e nenhuma regra de bonificação ativa.
- Resultado: status do log 2; valor 50; imposto 0; créditos do jogador +100; prêmios e prêmio líquido 50; um movimento de ledger tipo 3 com 100 cartelas e valor 50.
- A chamada a `sp_Creditos` foi exercitada. A chamada `sp_BonusCompraConversao` ocorreu, mas a ramificação de bônus adicional não foi executada porque não havia regra ativa.
- Transação revertida, trigger removida, tabelas de fixture verificadas em zero.

## Rastreabilidade de `sp_Creditos`

Foram encontradas 22 correspondências textuais em scripts, incluindo cópias repetidas nos snapshots e bundles de teste. Chamadores SQL distintos identificados:
- `sp_BonusCompraConversao`
- `sp_EstornaProgramacao`
- `tr_PromocaoCredito`
- `tr_RetornoTecBan`
- `tr_SacaPremiacao`

O corpo de `sp_EstornaProgramacao` percorre reservas com cursor, chama `sp_Creditos` e marca a programação como estornada; não há transação explícita visível nesse corpo. `sp_BonusCompraConversao` também não declara transação explícita.

O export x86 `Nova pasta/frmSorteioRandomico.frm` contém a string `sp_Creditos` nas linhas 6168 e 41944 durante configuração de CommandText. A execução do ADODB.Command em runtime não foi provada. Portanto, o comando permanece evidência de preparação ADO, não prova de chamada efetiva pelo binário.

## Cobertura de triggers e bloqueios

Inventário estático de 31 arquivos:
- 7 triggers distintos tinham algum teste comportamental histórico; a nova execução ampliou a cobertura de `tr_SacaPremiacao` para TipoOperacao=1.
- 24 triggers permanecem sem cobertura comportamental completa.
- 6 triggers referenciam objetos externos de `dbVideoBingo`: `tr_AtualizaAssociado`, `tr_NovoAssociado`, `tr_NovoAssociadoCadAcesso`, `tr_VideoBingo`, `tr_VideoBingo_NovoJogador`, `tr_VideoBingoTransf`.
- Não foram instaladas todas as triggers em bloco. As seis dependências externas exigem cópia descartável compatível; as demais exigem fixtures específicas.

## Evidências locais

- `D:\Ghidra_Loto\_build_validation_20261224\SQL_VALIDATION_RESULTS_20261224.json`
- `D:\Ghidra_Loto\_build_validation_20261224\schema_install_20261224.json`
- `D:\Ghidra_Loto\_build_validation_20261224\trigger_dependency_inventory_20261224.json`
- `D:\Ghidra_Loto\_build_validation_20261224\DESCOBERTA_CORPOS_SQL_SP_SORTEIO_20261224.md`

A base `Sorteio_Validation_20261224` permanece disponível para novos testes, com schema instalado, sem triggers de teste e sem linhas residuais nas tabelas de fixture verificadas.

## Estado de release

Nenhum patch foi aplicado às procedures ou triggers legadas. Nenhuma alteração foi feita em bancos preexistentes ou no executável. O PR #27 permanece draft e não foi mesclado. Release continua bloqueado até concluir a cobertura restante, rastrear o Execute ADO e validar os contratos externos.
