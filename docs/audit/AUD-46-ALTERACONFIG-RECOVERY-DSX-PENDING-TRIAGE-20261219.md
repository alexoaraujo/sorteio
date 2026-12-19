# AUD-46 — AlteraConfig: triagem do inventário de recuperação e pendências DSX

**Data:** 2026-12-19  
**Escopo:** inventário de recuperação associado a `AlteraConfig.exe`; análise documental/estática, sem execução do binário.

## 1. Integridade e identificação do utilitário

O inventário de recuperação recuperado registra o utilitário:

- Caminho histórico: `Utilitarios/AlteraConfig.exe`
- Caminho no checkout: `decompiler/utilitários/AlteraConfig.exe`
- SHA-256: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`
- Tamanho: 65.536 bytes
- Image base: `0x00400000`
- Image size: 69.632 bytes
- Entry RVA: `0x1D68`
- Custódia: `verified`
- Estado semântico do utilitário: `partial`

O registro de custódia comprova a identidade do arquivo no inventário, mas não substitui uma análise de fluxo completa nem valida equivalência funcional.

## 2. Situação do conjunto de recuperação

O resumo do inventário registra:

| Métrica | Valor |
|---|---:|
| Binaries catalogados | 35 |
| Utilitários adicionais | 1 |
| Componentes/procedimentos indexados | 142 |
| Arquivos de evidência | 418 |
| Registros CSV indexados | 19.567 |
| Comandos DSX | 34 |
| Parâmetros DSX | 79 |
| Comandos com corroboration estática | 11 |
| Comandos inconclusivos | 23 |
| Avaliações esperadas | 1.470 |
| Sites de asserção | 1.416 |
| Equivalência certificada | 0 |
| Binários executados/compilados nesta recuperação | 0 |

O checkout de referência registrado no inventário é `b28b3433c25c94fffea736aa7d25db0f26793ee6`, sem alterações locais reportadas.

## 3. Triagem dos 52 itens pendentes

Os 52 itens pendentes são distribuídos assim:

| Prioridade/estado | Quantidade |
|---|---:|
| P0 / inconclusive | 23 |
| P1 / open | 29 |
| Total | 52 |

Razões registradas:

| Razão | Quantidade | Próxima ação |
|---|---:|---|
| receiver/call flow not corroborated | 23 | Localizar receiver real e cadeia de chamadas; não inferir equivalência por nome de comando. |
| contrato_slot | 14 | Recuperar contrato do slot/interface e validar argumentos/retorno. |
| rastreado_sem_traducao | 10 | Traduzir o caminho já rastreado em pseudocódigo/contrato legível, preservando evidência. |
| caminho_normal_sem_corpo | 5 | Encontrar corpo alcançável ou registrar limitação/implementação externa. |

Os 23 P0 inconclusivos correspondem à ausência de site de chamada corroborado na varredura atual. Isso significa ausência de prova no conjunto examinado, não prova de que o comando nunca seja chamado.

## 4. Os 11 comandos DSX com corroboration estática

A lista recuperada contém:

- `qryNRodadaAtual` — DISPID `0x3FE`
- `qryCartelasRodada` — `0x434`
- `qryJogadoresBaterLinha` — `0x448`
- `qryJogadoresBaterBingo` — `0x44E`
- `sp_IniciarVenda` — `0x458`
- `qryCadConfigGeralRodada` — `0x4AC`
- `qryBuscaJogoRodada` — `0x4D6`
- `qryBuscaCadJogada` — `0x4DC`
- `qryAtuJogoRodadaAtual` — `0x4F1`
- `qryBuscaValoresRodada` — `0x52F`
- `sp_AtuConfigRodadaEmVenda` — `0x581`

“Corroborado estaticamente” é classificação do inventário: não equivale a execução, teste de integração ou certificação de equivalência.

## 5. Prioridade paralela para a reconstrução do AlteraConfig

A frente paralela deve priorizar a cadeia de configuração e persistência, pois o inventário apresenta comandos com nomes diretamente relacionados a configuração, mas sem call sites corroborados:

1. `qryBuscaConfigRodada` — DISPID `0x45A`, 1 placeholder.
2. `qryAtuConfigRodadRES` — `0x46D`, 10 placeholders.
3. `qryCadConfigGeralPreVenda` — `0x4A8`, sem placeholders declarados.
4. `qryBuscaVlConfigRodadaGeral` — `0x4C0`, sem placeholders declarados.
5. `qryAtuConfigGeralPreVenda` — `0x4E6`, 9 placeholders.
6. `qryAtuConfigGeralRodada` — `0x4E8`, 11 placeholders.
7. `qryAtuConfigRodada` — `0x556`, 13 placeholders.
8. `sp_AtuInfoRodada_Config` — `0x57A`, 2 placeholders e divergência anterior com o binder ADO.

A ordem acima é uma priorização de pesquisa por pertinência nominal e complexidade de parâmetros; não afirma que esses comandos pertençam todos ao utilitário AlteraConfig nem que sejam executados pelo mesmo fluxo. Para atribuição, ainda é necessário provar o vínculo entre binário, designer/metadata, objeto ADO, DISPID e call site.

## 6. Divergências que devem permanecer abertas

- `sp_NovaRodada` (DISPID `0x3F3`): DSX registra retorno + dois parâmetros nomeados, enquanto o binder anteriormente encontrado registra dois parâmetros com nomes diferentes; não há call site designer corroborado.
- `sp_AtuInfoRodada_Config` (DISPID `0x57A`): DSX e binder divergem em quantidade e nomes de parâmetros; não declarar equivalência.
- Ocorrências textuais em `DSX_COMANDOS_XREF_CANDIDATOS` não bastam para classificar chamadas; manter `pending_designer_call` até prova do fluxo.
- As 11 classificações estáticas não certificam semântica de banco, transação ou efeito persistente.

## 7. Próximas tarefas paralelas

**Trilha A — DSX/call flow**
- Resolver os 23 P0 por busca de receivers, referências de DISPID e chamadas de execução.
- Tratar os 14 contratos de slot separadamente dos 10 itens já rastreados sem tradução.
- Documentar os cinco caminhos sem corpo, inclusive se forem importados/externos.

**Trilha B — AlteraConfig/configuração**
- Recuperar o binário utilitário exato pelo caminho e SHA-256 acima e gerar inventário próprio de PE, imports, recursos e strings.
- Identificar formulário/entry point e callbacks do utilitário sem executar o binário.
- Correlacionar DSX/ADO com os call sites reais antes de atribuir persistência.
- Reconstruir leitura, edição, validação e gravação de configuração em contratos separados.
- Preservar arquivos originais e checkpoints.

## 8. Limitações

Este relatório reavalia o inventário recuperado; não declara que o binário `AlteraConfig.exe` foi decompilado nesta rodada. Não houve execução, compilação, conexão ao banco, ativação COM, alteração de Registro ou escrita em arquivos originais. A equivalência permanece não certificada.
