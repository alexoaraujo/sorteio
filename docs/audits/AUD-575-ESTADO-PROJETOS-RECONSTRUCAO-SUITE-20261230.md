# AUD-575 — Estado dos projetos VB6/C#/Python e consistência documental da suíte

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: e53cbc9fd5d754da848b0b552c398fdada1b976c

## Objetivo

Revisar o estado versionado dos projetos de reconstrução e identificar trabalho seguro que possa avançar sem novos dados do runtime MSVBVM60, sem execução do binário e sem acesso a banco. A revisão é estática.

## Arquivos examinados

- reconstruction/sorteio_vb6/README.md
- reconstruction/sorteio_vb6/OBJECT_INVENTORY.md
- reconstruction/sorteio_vb6/frmMain.frm
- reconstruction/sorteio_vb6/cSorteioRandomicoState.cls
- reconstruction/sorteio_csharp/README.md
- reconstruction/sorteio_csharp/TRACEABILITY.md
- reconstruction/sorteio_python/README.md
- reconstruction/sorteio_python/TRACEABILITY.md
- reconstruction/sorteio_frame_4d0750/README.md
- reconstruction/sorteio_frame_4d0750/TRACEABILITY.md
- reconstruction/sorteio_python/tests/*.py
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs

## 1. Estado VB6

O projeto é um Standard EXE mínimo e isolado:
- frmMain é shell neutro sem controles;
- cSorteioRandomicoState contém apenas ID_Rodada, QtBolaSorteada e NBolaAtual;
- não há referências COM/OCX, timers, ADO, controles originais ou regras de negócio.

OBJECT_INVENTORY.md contém nomes de objetos do dump, mas não declarações, controles, eventos ou designer. O repositório não contém o projeto-fonte canônico original. Não criar formulários/classes vazios nem copiar módulos decompilados como fonte compilável sem revisão independente.

Decisão: nenhuma alteração VB6 segura nesta etapa.

## 2. Estado C#

O projeto .NET 8 contém:
- classificador DWORD do frame 0x004D0750;
- sequência de 90 bolas;
- RNG VB6 reconstruído;
- conversões VB6 de copyback;
- adaptadores para sp_SORTEIO e ciclo de vida;
- CLI com confirmação explícita para escrita.

A matriz de rastreabilidade separa comportamento observado de efeitos COM desconhecidos. O self-test histórico documentado em AUD-391 foi executado em staging com runtime .NET 10 e roll-forward, não em runtime nativo .NET 8. Nenhuma execução foi feita nesta revisão.

Decisão: manter código sem alteração funcional. Testes C# dedicados aos repositórios lifecycle permanecem ausentes.

## 3. Estado Python

O pacote contém classificador, sequência/RNG, contratos ADO, adaptadores SQL e testes unitários. Foram encontrados oito arquivos de teste e 50 métodos cujo nome começa com test_ (contagem estática do conteúdo versionado, não execução).

| Arquivo | Métodos test_* |
|---|---:|
| test_ball_sequence.py | 10 |
| test_cli.py | 1 |
| test_dispatch.py | 4 |
| test_inicia_round_contract.py | 9 |
| test_lifecycle_repository.py | 6 |
| test_repository_contract.py | 7 |
| test_time_format.py | 6 |
| test_vb6_random.py | 7 |
| Total | 50 |

Essa contagem não equivale ao número de casos/subtests executados. AUD-391 documentou uma execução histórica com 38 testes aprovados; README Python ainda afirma 26 testes aprovados. A divergência é documental: os números correspondem a snapshots/execuções diferentes e nenhum deles foi reexecutado nesta etapa.

Decisão: atualizar o README para separar a contagem estática atual da última execução histórica registrada, sem declarar que os 50 métodos passaram.

## 4. Frente independente segura

A frente de paridade do classificador 0x004D0750 está consistente entre C/C#/Python no nível da seleção de destinos. Os testes Python existentes cobrem casos observados e valores inválidos. A sequência/RNG tem vetores determinísticos documentados, mas a equivalência dinâmica com o runtime legado não foi testada.

Os contratos ADO e lifecycle podem continuar recebendo revisão estática e testes mockados. Não conectar a banco, não expor ações lifecycle em UI/CLI e não alterar regras SQL.

## 5. Decisões de atualização

| Projeto | Alteração nesta etapa | Motivo |
|---|---|---|
| VB6 | Nenhuma | Sem designer/declarações completas; shell e DTO parcial corretos |
| C# | Nenhuma | Contratos atuais coerentes; faltam testes de repositório e runtime nativo .NET 8 |
| Python | README somente | Corrigir divergência entre contagem atual de métodos e execução histórica |
| C/C# Python dispatch | Nenhuma | Paridade estática já confirmada; sem nova semântica |

## Segurança e integridade

Nenhum executável foi iniciado. Nenhuma DLL/OCX/ActiveX foi carregada. Nenhuma conexão SQL foi aberta. Nenhuma procedure foi executada. Nenhum banco de produção/Neon foi acessado. Nenhum SQL/DML foi executado. Nenhum build/teste foi executado nesta etapa. Nenhum código de negócio foi alterado.

## Próxima etapa — AUD-576

Atualizar apenas a documentação Python para declarar que a árvore atual contém 50 métodos test_* em oito arquivos, enquanto a última execução histórica registrada em AUD-391 foi 38 testes aprovados; não declarar os 50 aprovados. Depois, revisar o README C# para distinguir self-test histórico de validação nativa .NET 8. Manter os projetos VB6/C#/Python sem mudanças funcionais e HOLD para a origem de arg_C.
