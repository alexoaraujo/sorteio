# AUD-587 — Timer local, conversão Single e limite de 86400 segundos

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 977047befe499cf74ddfd6543c5df3e8a392fc1c

## Objetivo

Revisar a conversão de SYSTEMTIME local para Timer Single, o arredondamento próximo à meia-noite e a aceitação de 86400. Distinguir APIs determinísticas de teste da obtenção real do relógio.

## Evidência de runtime

AUD-376 identifica GetLocalTime como origem do SYSTEMTIME usado por Randomize sem argumento. O helper calcula:
- horas × 3600;
- minutos × 60;
- segundos;
- milissegundos / 1000.

O resultado é armazenado como Single antes da mistura dos bits centrais no estado RNG.

A hora é local, proveniente de GetLocalTime. Não é UTC e não é um timestamp absoluto. A auditoria não altera essa origem.

## Implementações C#/Python

- RandomizeFromTimeOfDay / randomize_from_time_of_day recebem componentes inteiros explicitamente e calculam segundos desde meia-noite.
- O resultado é convertido para binary32/Single antes da mistura.
- RandomizeFromTimerSingle / randomize_from_timer_single aceitam um valor Timer já expresso como Single.
- Essas APIs não consultam o relógio do sistema; são funções determinísticas sobre argumentos fornecidos pelo chamador.

A API TimeOfDay deve ser entendida como injeção de componentes de horário para reprodução controlada/testes, não como implementação autônoma de GetLocalTime.

## Fronteira 23:59:59.999

O valor matemático 86399.999, convertido para binary32, pode arredondar para 86400.0. O runtime segue com esse Single e a mistura aceita o valor de fronteira.

A validação de ambos os projetos aceita Timer no intervalo [0, 86400], inclusive 86400.

## Atualização dos testes

C# Program.cs:
- substituída a asserção fraca de "estado diferente do inicial";
- agora compara o estado resultante de RandomizeFromTimeOfDay(23,59,59,999) com o estado obtido ao injetar diretamente 86400f em RandomizeFromTimerSingle.

Python test_vb6_random.py:
- mesma comparação entre randomize_from_time_of_day(23,59,59,999) e randomize_from_timer_single(86400.0).

Isso verifica especificamente o arredondamento Single para 86400, não apenas que o estado foi alterado.

## Identificadores de integridade

C#:
- commit 941404a4370f0b3e20a1d81cae67f9fb275b282a
- blob ad739421fca33e9c38d472670049f05164a820f5

Python:
- commit 977047befe499cf74ddfd6543c5df3e8a392fc1c
- blob acb1cbcae270998ea7bfafad53bdd4201424195c

Ambos os arquivos foram relidos e os conteúdos conferidos após cada escrita.

## Decisão

A implementação da conversão permanece inalterada. Os testes foram fortalecidos para verificar o caso-limite exato. Não se adiciona consulta ao relógio nem comportamento de produção novo.

Nenhum teste/build foi executado nesta etapa.

## Segurança e integridade

Nenhum executável ou DLL foi iniciado/carregado. Nenhum ActiveX foi registrado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum build/teste foi executado. Nenhum código de produção ou regra de negócio foi alterado; somente o self-test C# e o teste Python foram reforçados.

## Próxima etapa — AUD-588

Revisar a mistura de bits de Timer no estado RNG e a preservação dos bytes externos, comparando o cálculo C#/Python com a fórmula estática AUD-376 e os testes existentes. Acrescentar somente asserções equivalentes se houver lacuna de cobertura; não alterar a fórmula.
