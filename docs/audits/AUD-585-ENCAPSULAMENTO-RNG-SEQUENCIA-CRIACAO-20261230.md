# AUD-585 — Encapsulamento do RNG e captura do estado ao criar a sequência

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: ab08473a4e1d26c75c2f10528a8b38e7762e0ae3

## Objetivo

Revisar a mutabilidade do estado RNG e a fronteira entre LegacyVb6Random e LegacyBallSequence em C#/Python. Verificar se uma sequência já criada pode ser alterada por chamadas posteriores ao RNG.

## Fontes examinadas

- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyVb6Random.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyBallSequence.cs
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/vb6_random.py
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py
- testes de RNG e sequência C#/Python;
- AUD-376/377/378/379.

## 1. Estado RNG encapsulado

C#:
- _state é privado;
- State é propriedade somente leitura;
- construtor aceita DWORD explícito e construtor padrão usa 0x00050000;
- NextSingle e RandomizeFromTimerSingle são as únicas operações públicas observadas que modificam o estado.

Python:
- _state é privado por convenção;
- state é property sem setter;
- construtor valida DWORD 0..0xFFFFFFFF;
- next_single e randomize_from_timer_single modificam o estado;
- não há setter público de estado.

Os dois modelos permitem inspeção e injeção inicial controlada, sem setter de estado durante operação normal.

## 2. Momento de consumo do RNG

CreateShuffledBallSequence chama LegacyBallSequence.Create com um seletor que invoca NextSingle para cada índice. LegacyBallSequence.Create executa imediatamente o loop descendente de 90 a 1 e devolve um vetor materializado.

Assim:
- o RNG é consumido durante a criação da sequência;
- a sequência resultante guarda os 90 textos já embaralhados;
- chamadas posteriores a NextSingle ou Randomize no objeto RNG não modificam a sequência existente;
- uma nova chamada CreateShuffledBallSequence cria outro vetor a partir do estado RNG então vigente.

Python segue o mesmo fluxo: a lambda é consumida sincronamente dentro de LegacyBallSequence.create, que materializa a lista antes de retornar.

## 3. Randomize não é automático

Os métodos CreateShuffledBallSequence não chamam Randomize. A documentação AUD-379 separa:
- vetor-base sem Randomize;
- vetor após Randomize/Timer controlado.

Isso é importante para preservar a chamada explícita observada em SortearTodasBolas: o chamador deve aplicar Randomize com o Timer antes de criar a sequência. Não inserir Randomize automático dentro do método sem mudar o contrato e sem evidência de que todos os callers o fazem.

## 4. Decisão

O RNG está suficientemente encapsulado e a sequência captura as escolhas durante a criação. Não há referência mutável ao RNG guardada dentro do objeto LegacyBallSequence. Não é necessário alterar código.

A sequência existente não muda se o RNG for reutilizado ou randomizado depois; uma nova sequência depende do estado corrente. Isso deve permanecer explícito na API e na documentação.

## Segurança e integridade

Nenhum executável ou DLL foi iniciado/carregado. Nenhum ActiveX foi registrado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum build/teste foi executado. Nenhum código foi alterado.

## Próxima etapa — AUD-586

Fazer revisão cruzada dos vetores determinísticos e da documentação para confirmar que o vetor sem Randomize e o vetor após Timer controlado não são confundidos, e que a chamada Randomize não é inferida como automaticamente executada em todo caller. Atualizar somente documentação se houver ambiguidade; não alterar a recorrência.
