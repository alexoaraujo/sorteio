# AUD-605 — Coerência dos vetores RNG sem Randomize e com Timer controlado

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 18eb282a480a3b4798f0711b038f127422ab92c9

## Objetivo

Conferir que C#, Python e READMEs distinguem corretamente o vetor-base com seed padrão do vetor de embaralhamento após Randomize com Timer controlado. Nenhum teste foi executado.

## Dois cenários distintos

### A. Seed padrão sem Randomize

- Seed do contexto: 0x00050000, confirmada pela cadeia construtor → objeto de estado +0x2C → accessor TLS (AUD-378/AUD-379).
- Dez estados LCG e valores Single: AUD-379, seção 3.
- Prefixo do vetor embaralhado sem Randomize: 30, 16, 11, 78, 3, 47, 85, 8, 71, 76.

Esse é um vetor determinístico de base para validar seed, LCG, mapeamento e trocas. Não representa o fluxo real completo de SortearTodasBolas, que chama rtcRandomize antes do embaralhamento.

### B. Seed padrão seguida de Randomize com Timer controlado

- Timer injetado: 12:00:00.125 (43200.125 segundos).
- Estado após mistura: 0x00870800.
- Prefixo das dez primeiras bolas: 48, 64, 74, 51, 30, 60, 39, 49, 29, 8.

Esse é o vetor reprodutível que percorre seed padrão → conversão Timer para Single → mistura de bits → LCG → Fix(i*r)+1 → trocas descendentes. O valor de Timer é injetado, não lido do relógio durante o teste.

## Testes Python

Arquivo: reconstruction/sorteio_python/tests/test_vb6_random.py  
Blob SHA: acb1cbcae270998ea7bfafad53bdd4201424195c  
66 linhas.

Contém métodos distintos:
- test_runtime_default_seed_and_known_lcg_vector;
- test_default_seed_randomize_timer_and_shuffle_vector;
- test_generated_ball_sequence_matches_deterministic_prefix;
- test_randomize_timer_single_mixes_middle_word_and_preserves_outer_bytes;
- test_timer_rounding_to_midnight_is_accepted.

O vetor-base sem Randomize e o vetor com Timer fixo são verificados separadamente. O caso 12:00:00.125 confere 0x00870800 e o prefixo [48,64,74,51,30,60,39,49,29,8].

## Testes C#

Arquivo: reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs  
Blob SHA: ad739421fca33e9c38d472670049f05164a820f5  
182 linhas.

O --self-test contém:
- seed padrão 0x00050000 e dez transições LCG;
- vetor-base sem Randomize, prefixo [30,16,11,78,3,47,85,8,71,76];
- Timer controlado 12:00:00.125, estado 0x00870800 e prefixo [48,64,74,51,30,60,39,49,29,8];
- caso de mistura em estado arbitrário 0x12345678;
- fronteira 23:59:59.999 → Single 86400.

Os dois cenários não estão confundidos no código C#.

## Documentação

README Python, blob 5d946efe7bdcec462f56b736c690f977ade707a9, declara expressamente que o vetor sem Randomize não representa a execução completa de SortearTodasBolas e diferencia o vetor controlado com Timer.

README C#, blob 86ff163947d4f5ba7fdfee2f8ce01363b5c109f0, declara que o self-test cobre vetor-base e vetor após Randomize/Timer controlado e informa que a equivalência é estática/autorreferente, sem comparação dinâmica com runtime legado.

AUD-379 também distingue os dois vetores e registra a validação histórica de 26 testes Python e build/self-test C# no snapshot daquela auditoria. Essa evidência histórica não prova aprovação do snapshot atual.

## Decisão

A nomenclatura e a cobertura dos dois cenários estão coerentes entre C#, Python, testes e documentação. Nenhuma alteração é necessária.

O fluxo de produção legado chama Randomize sem argumento, cuja origem de Timer é GetLocalTime (AUD-376). O Timer fixo 12:00:00.125 é somente fixture determinística. Não inferir que o prefixo do vetor-base sem Randomize seja a sequência de produção.

## Estado de execução

Nenhum teste/build atual foi executado. Os resultados 26/26 Python e C# aprovados são históricos e pertencem ao snapshot AUD-379, anterior aos reforços AUD-584/AUD-587. A contagem atual de 51 métodos Python é estática (AUD-591), não execução.

## Segurança e integridade

Somente leitura de relatórios, fontes, testes e READMEs. Nenhum processo foi iniciado. Nenhum EXE/DLL/OCX/ActiveX foi carregado. Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure/DML foi executada. Nenhum código foi alterado.

## Próxima etapa — AUD-606

Revisar os testes de sequência para confirmar que os limites 90/91, permutação e preservação textual são verificados nos dois projetos, e distinguir essas propriedades estruturais do vetor RNG. Não executar build/teste nem modificar o algoritmo.
