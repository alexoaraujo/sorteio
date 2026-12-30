# AUD-586 — Distinção dos vetores RNG sem Randomize e com Timer controlado

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 568eb36dd74111786ca1bc6319225c8f6ce79e7b

## Objetivo

Revisar se os vetores de AUD-379 e os READMEs C#/Python distinguem o estado inicial puro do RNG da sequência efetiva após Randomize/Timer. Evitar que o vetor-base seja interpretado como resultado da rotina SortearTodasBolas.

## Evidência

AUD-370 mostra que SortearTodasBolas chama rtcRandomize antes do loop descendente de trocas.

AUD-376/378 estabelecem a recorrência, a mistura Timer e a seed padrão 0x00050000.

AUD-379 documenta dois vetores distintos:
1. estado padrão 0x00050000 sem Randomize, usado para verificar transições LCG isoladas; prefixo do vetor de bolas: 30, 16, 11, 78, 3, 47, 85, 8, 71, 76;
2. estado padrão seguido de Randomize com Timer fixo 12:00:00.125, estado após mistura 0x00870800 e prefixo: 48, 64, 74, 51, 30, 60, 39, 49, 29, 8.

O segundo vetor representa um fluxo de Randomize/Timer controlado, não uma reprodução do horário real da execução histórica.

## Revisão dos projetos

C# Program.cs contém explicitamente:
- um vetor-base sem Randomize, criado por LegacyVb6Random().CreateShuffledBallSequence();
- um vetor separado com RandomizeFromTimeOfDay(12, 0, 0, 125) antes de criar a sequência.

Python test_vb6_random.py contém:
- teste do vetor de seed padrão sem Randomize;
- teste separado com randomize_from_time_of_day e prefixo esperado.

A separação algorítmica está correta. O README C# já menciona vetor-base e vetor após Randomize/Timer. O README Python foi atualizado para declarar expressamente os dois vetores e advertir que o vetor sem Randomize não representa a execução completa de SortearTodasBolas.

## Alteração documental

Arquivo:
- reconstruction/sorteio_python/README.md

Commit:
- 568eb36dd74111786ca1bc6319225c8f6ce79e7b

Blob:
- 4074c94fcb2eaba8d2fc3a1c94b0bd0909b00b24

Readback:
- 78 linhas;
- SHA confirmado;
- conteúdo integral corresponde à versão enviada.

## Decisão

A implementação e os testes mantêm os vetores separados. A atualização documental elimina a ambiguidade do README Python. Nenhuma alteração de algoritmo ou código-fonte foi necessária.

## Segurança e integridade

Somente README Python foi atualizado. Nenhum teste/build foi executado. Nenhum executável ou DLL foi iniciado/carregado. Nenhum ActiveX foi registrado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada.

## Próxima etapa — AUD-587

Revisar a documentação e as implementações de RandomizeFromTimeOfDay quanto a arredondamento Single, Timer no limite 86400 e diferença entre hora local SYSTEMTIME e Timer. Confirmar se a API nomeada "TimeOfDay" representa apenas um vetor controlado de teste e não uma origem de relógio de produção. Não alterar a mistura de bits sem nova evidência.
