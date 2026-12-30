# AUD-580 — Fronteira entre sequência/RNG, NBolaAtual e adaptadores ADO

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 522155fea3d4ec2dcd8d7e4a457fb63e74300049

## Objetivo

Verificar se os projetos C#/Python conectam implicitamente o RNG à chamada SQL e se o valor passado como BolaSorteada é derivado automaticamente da sequência de 90 bolas. Confirmar a separação entre algoritmo reconstruído e adaptador de persistência.

## Arquivos examinados

- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyBallSequence.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyVb6Random.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/vb6_random.py
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/__main__.py
- reconstruction/sorteio_vb6/cSorteioRandomicoState.cls
- reconstruction/frmSorteioRandomico-state-map.md

## 1. Origem do valor no VB6

AUD-369/370 documentam:
- SortearTodasBolas inicializa e embaralha vetor textual de 90 valores;
- QtBolaSorteada é incrementado antes da consulta do próximo slot;
- o valor do slot é copiado para NBolaAtual;
- NBolaAtual passa por conversões VB6 e chega ao binder ADO como BolaSorteada.

A cadeia é estática e não foi ampliada nesta etapa.

## 2. Fronteira atual em C#

- LegacyVb6Random cria LegacyBallSequence e permite gerar o vetor embaralhado.
- Program.cs usa a sequência/RNG somente no ramo --self-test para validar vetores.
- A operação --sorteio recebe a bola por argumento CLI, converte para byte e chama SorteioRepository.
- SorteioRepository recebe bolaSorteada explicitamente; não cria RNG nem seleciona bola.

## 3. Fronteira atual em Python

- LegacyVb6Random cria LegacyBallSequence para vetores determinísticos/testes.
- __main__.py recebe --ball explicitamente.
- SorteioRepository.register_ball recebe bola_sorteada explicitamente e a envia como parâmetro SQL.
- O repositório não importa LegacyVb6Random nem LegacyBallSequence.

## 4. Estado VB6

cSorteioRandomicoState contém somente ID_Rodada, QtBolaSorteada e NBolaAtual como DTO parcial. Não contém vetor, RNG, evento, timer ou método de persistência. Isso evita simular a integração incompleta do formulário.

## 5. Conclusão da revisão

Não há geração de nova amostra RNG dentro dos adaptadores de persistência. O CLI atual opera com bola informada pelo operador; não afirma ser uma implementação completa do fluxo de sorteio automático VB6. A sequência/RNG é um componente independente com vetores de teste.

Essa separação é coerente com a evidência: impede que uma chamada SQL isolada consuma acidentalmente o RNG ou gere uma bola nova em cada retry/chamada. Não há integração automática de NBolaAtual com a UI, pois o formulário e seus slots COM ainda não foram reconstruídos.

## 6. Decisão

Nenhuma alteração de código necessária. Manter:
- RNG/sequence como componentes puros e injetáveis;
- repositórios SQL recebendo a bola explicitamente;
- CLI com parâmetro explícito de bola e confirmação de escrita;
- DTO VB6 parcial sem eventos ou controles inventados.

Não declarar que o CLI atual reproduz o sorteio automático integral. A integração futura deve ser implementada somente quando os eventos/callers e o contrato de estado do formulário estiverem comprovados.

## Segurança e integridade

Nenhum código foi executado. Nenhum build/teste foi executado. Nenhum executável ou DLL foi iniciado/carregado. Nenhum ActiveX foi registrado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum arquivo de código foi alterado.

## Próxima etapa — AUD-581

Revisar o contrato do contador QtBolaSorteada entre VB6 Integer, C# short e Python int, incluindo incremento, limite 90/91, comportamento após exceção e reinicialização. Confirmar que as três representações preservam o estado observável sem inventar wraparound. Manter VB6 parcial.
