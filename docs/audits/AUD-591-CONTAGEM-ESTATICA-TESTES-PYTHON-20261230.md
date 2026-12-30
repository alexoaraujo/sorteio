# AUD-591 — Contagem estática atualizada da suíte Python e reconciliação documental

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 849f0c3fedbb3df8a598353c3a187651c0955fa2

## Objetivo

Recontar os métodos test_* após as alterações AUD-584/587, corrigir o README Python e eliminar a ressalva provisória registrada em AUD-590.

## Método

Foram enumerados os arquivos Python em reconstruction/sorteio_python/tests e contadas estaticamente as definições de método cujo nome começa com test_. Nenhum teste foi importado ou executado.

## Resultado

| Arquivo | Métodos test_* |
|---|---:|
| test_ball_sequence.py | 11 |
| test_cli.py | 1 |
| test_dispatch.py | 4 |
| test_inicia_round_contract.py | 9 |
| test_lifecycle_repository.py | 6 |
| test_repository_contract.py | 7 |
| test_time_format.py | 6 |
| test_vb6_random.py | 7 |
| **Total** | **51** |

A alteração AUD-584 adicionou um método test_state_properties_are_read_only. AUD-587 reforçou um método existente de fronteira Timer, sem adicionar novo método. Assim, a contagem anterior de 50 passou a 51.

## Atualizações documentais

### README Python

Arquivo: reconstruction/sorteio_python/README.md  
Commit: e39de75aff9ba5b60fe704d1204cd3a281819b12  
Blob: 5d946efe7bdcec462f56b736c690f977ade707a9  
Linhas: 78  
Readback: conteúdo integral confirmado.

O README agora informa 51 métodos test_* em oito arquivos e explicita que se trata de contagem estática, não de execução.

Histórico preservado:
- AUD-379: 26 testes aprovados em snapshot anterior;
- AUD-391: 38/38 testes aprovados em staging em snapshot posterior;
- AUD-575: 50 métodos estáticos antes da inclusão do teste de encapsulamento;
- AUD-591: 51 métodos estáticos no HEAD atual.

### AUD-590

O checkpoint foi corrigido no commit 849f0c3fedbb3df8a598353c3a187651c0955fa2, blob 856392a777adbe4a564ce0df4c25709bed459d97, mantendo readback integral.

## Decisão

A documentação agora distingue contagem atual e resultados históricos. Não se declara que os 51 métodos foram executados ou aprovados. A execução da suíte permanece pendente de staging isolado e autorização operacional.

## Segurança e integridade

Somente README Python e AUD-590 foram atualizados. Nenhum teste/build foi executado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum executável, DLL, OCX ou ActiveX foi iniciado/carregado.

## Próxima etapa — AUD-592

Revisar a configuração de teste/staging e os comandos documentados para executar Python e C# sem connection string, sem acessar banco e sem iniciar executáveis legados. Identificar pré-requisitos e confirmar que o modo self-test/pytest/unittest é isolado; não executar nada nesta etapa.
