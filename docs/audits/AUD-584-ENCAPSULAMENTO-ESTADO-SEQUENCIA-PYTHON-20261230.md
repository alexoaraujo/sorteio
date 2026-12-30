# AUD-584 — Encapsulamento do estado da sequência Python

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: fc6082bc8f8859ad6af9496dd74263438a6b3946

## Objetivo

Revisar a possibilidade de estados inconsistentes na API LegacyBallSequence e alinhar o encapsulamento Python ao modelo C#, sem alterar algoritmo, ordem de sorteio ou valores retornados.

## Achado

C# já mantinha:
- contador short privado, exposto por propriedade somente leitura;
- bola atual com setter privado;
- vetor privado.

Python mantinha draw_count e current_ball como atributos públicos graváveis. Um consumidor poderia alterar o contador ou a bola atual sem executar NextBall, produzindo estado diferente do caminho observado.

## Alterações realizadas

### Código Python

Arquivo: reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py

- draw_count agora usa _draw_count privado e propriedade somente leitura;
- current_ball agora usa _current_ball privado e propriedade somente leitura;
- NextBall incrementa e valida usando os campos privados;
- o valor selecionado é armazenado em _current_ball e retornado;
- criação continua inicializando contador em zero;
- algoritmo de trocas, mapeamento Single, limites e exceções permanecem inalterados.

### Testes Python

Arquivo: reconstruction/sorteio_python/tests/test_ball_sequence.py

Adicionado test_state_properties_are_read_only, que verifica:
- current_ball começa None;
- atribuição externa a draw_count lança AttributeError;
- atribuição externa a current_ball lança AttributeError;
- NextBall continua atualizando contador e bola atual;
- propriedades continuam legíveis.

O teste existente que lê draw_count permanece compatível.

## Identificadores de integridade

Commit do código:
- 2e30b915049e864e2acab17b3d33e46522263b0a
- blob: a3e9b1858cad613b879f16b0e3d7a5fde61a3878

Commit do teste:
- fc6082bc8f8859ad6af9496dd74263438a6b3946
- blob: 1ffaf117ad8235df6297c5a43f2dd9a14d888fd7

Ambos os arquivos foram relidos após escrita e os conteúdos conferem integralmente.

## Decisão

A alteração é de encapsulamento/API, não de algoritmo. Aproxima Python do contrato de estado já exposto por C# e reduz risco de mutação externa acidental. Não altera semântica VB6 observada.

Não foi executado teste, build ou compileall nesta etapa; a adição do teste é uma mudança pendente de execução em staging isolado.

## Segurança e integridade

Somente dois arquivos Python foram alterados na branch autorizada. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum executável, DLL, OCX ou ActiveX foi iniciado/carregado. Nenhum build/teste foi executado. main permanece em 3486c9400db51205f512681472efee71cd3ae342.

## Próxima etapa — AUD-585

Revisar a API Python e C# de LegacyVb6Random para verificar se estado RNG pode ser alterado de forma inesperada durante uma sequência em andamento e se as instâncias de sequência capturam o RNG somente durante a criação. Não mudar a recorrência nem restringir a injeção de estado usada por testes sem evidência/necessidade.
