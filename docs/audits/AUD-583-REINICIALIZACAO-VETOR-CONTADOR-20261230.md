# AUD-583 — Reinicialização do vetor e do contador de sorteio

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 4691f933b8103040a3bf7e37eb51ac882f550ed5

## Objetivo

Revisar a evidência de inicialização/embaralhamento do vetor e de reset do contador QtBolaSorteada, comparando com o ciclo de vida dos objetos C#/Python. Não inferir o evento de negócio que dispara cada operação sem callgraph comprovado.

## Evidências

AUD-369:
- QtBolaSorteada é membro +0x9C;
- contador é incrementado antes da leitura do slot;
- a rotina de metadados identifica o membro;
- em 0x004BC247 há gravação imediata de zero em [ecx+0x9C].

AUD-370:
- SortearTodasBolas é identificada nominalmente em Proc_15_20_4BC830;
- inicializa 90 strings "1".."90";
- embaralha in-place por trocas descendentes;
- o ponteiro de dados do vetor é lido em +0x90, enquanto o membro nominal matBolasSorteadas é +0x84.

## Limite de correlação

A evidência prova uma rotina que inicializa/embaralha o vetor e uma instrução que zera o contador. Os artefatos examinados nesta etapa não estabelecem, com callgraph completo, que o reset em 0x004BC247 e a execução de SortearTodasBolas ocorram sempre juntos, na mesma ordem ou em todos os caminhos de reinício.

Não atribuir o reset a cmdPlay, cmdPause, cmdCancelar, início de rodada ou reinício de venda sem identificar o caller. A palavra "reinicialização" descreve o efeito local de gravação zero, não uma transição de negócio completa.

## C# e Python

LegacyBallSequence.Create:
- cria um vetor novo 1..90;
- aplica as trocas descendentes;
- cria o contador associado à nova instância com valor zero.

Não existe método Reset que reutilize uma sequência já consumida. A criação de uma nova instância é explícita e evita reset parcial do contador sem reconstrução do vetor.

LegacyVb6Random.CreateShuffledBallSequence:
- usa o estado atual do RNG;
- cria uma nova sequência e a embaralha;
- não reinicializa o RNG nem executa Randomize automaticamente.

Para reproduzir SortearTodasBolas, o chamador deve controlar a chamada Randomize/Timer antes de criar a sequência, como documentado em AUD-379. Não gerar uma nova sequência em cada NextBall.

## Decisão

A implementação atual oferece um caminho explícito de nova sequência/contador zero e não implementa reset parcial. Isso é compatível com os efeitos locais documentados, mas não prova o ciclo de vida completo do formulário. Nenhuma alteração de código necessária.

Não adicionar um método Reset ou associar a sequência a eventos de UI até recuperar o callgraph de 0x004BC830 e 0x004BC247.

## Segurança e integridade

Nenhum executável foi iniciado. Nenhuma DLL/OCX/ActiveX foi carregada. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum build/teste foi executado. Nenhum código foi alterado.

## Próxima etapa — AUD-584

Revisar se o vetor embaralhado e o contador são mantidos em instâncias separadas e se as APIs públicas permitem estados inconsistentes (contador sem vetor, RNG substituído no meio da sequência, reutilização após consumo). Propor somente melhorias de encapsulamento que não mudem o algoritmo nem a semântica observada.
