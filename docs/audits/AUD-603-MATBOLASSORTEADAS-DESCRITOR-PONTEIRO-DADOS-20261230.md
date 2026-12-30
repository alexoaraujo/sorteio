# AUD-603 — Separação de matBolasSorteadas (+0x84) e ponteiro de dados (+0x90)

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 35d8ef1971fc6ba882ec778b51a25b8780067ea8

## Objetivo

Confrontar AUD-369/AUD-370 e o mapa de estado com as implementações C#/Python atuais, distinguindo o membro nomeado VB6, o ponteiro interno de dados e o modelo lógico de 90 strings. Não modificar código.

## Evidência estática de origem

AUD-370 identifica:
- metadado nominal matBolasSorteadas no índice 0x24;
- descriptor de membro em +0x84 no índice 0x25;
- ponteiro de dados efetivamente lido em [arg_8+0x90];
- inicialização textual de 1 a 90 no buffer de dados;
- slots acessados por base + índice*4;
- trocas descendentes entre índice corrente e índice selecionado.

O mesmo relatório alerta que +0x84 e +0x90 não podem ser colapsados em um único campo sem tipar o descriptor/runtime VB6.

AUD-369 confirma o uso do contador +0x9C como índice, e a cópia do elemento resultante para NBolaAtual em +0xA0.

## Implementação C#

Arquivo: reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyBallSequence.cs  
Blob SHA: 43e3ac49b0b967b4118bad601097595a114a3bf9

- Mantém private readonly string[] _balls.
- Inicializa strings "1".."90".
- Executa trocas descendentes com seletor injetado.
- Mantém short _drawCount e string? CurrentBall.
- Incrementa o contador antes de ler _balls[_drawCount - 1].
- Não tenta reproduzir o layout COM/VB6 em memória.

## Implementação Python

Arquivo: reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py  
Blob SHA: a3e9b1858cad613b879f16b0e3d7a5fde61a3878

- Mantém self._balls como lista de strings.
- Inicializa strings "1".."90".
- Executa trocas descendentes com seletor injetado.
- Mantém _draw_count e _current_ball como estado separado.
- Incrementa antes de consultar a posição correspondente.
- Não declara equivalência binária com o descriptor/runtime VB6.

## Comparação com o DTO VB6

cSorteioRandomicoState.cls contém somente:
- ID_Rodada;
- QtBolaSorteada;
- NBolaAtual.

Não contém matBolasSorteadas nem o ponteiro +0x90. Essa omissão é intencional: o DTO representa apenas os três membros com contrato parcial suficientemente correlacionado. O modelo lógico do vetor vive em LegacyBallSequence C#/Python, não na classe VB6.

## Decisão

A separação arquitetural está correta:
- +0x84 é o membro nomeado/descriptor de VB6;
- +0x90 é o ponteiro de dados observado pela rotina;
- _balls em C#/Python é uma abstração lógica de 90 strings, não uma reconstrução de layout COM;
- o DTO VB6 permanece limitado aos três membros confirmados.

Não adicionar array ou campo ponteiro ao DTO VB6, nem tentar serializar o layout interno do runtime. O código C#/Python mantém a lógica estrutural observada e deixa o detalhe de armazenamento legado fora do modelo.

## Validação pendente

A análise é estática. Os testes Python/C# que cobrem o vetor e o avanço sequencial não foram executados no snapshot atual, conforme AUD-595/AUD-600. Não declarar equivalência dinâmica. A semântica do RNG e a compatibilidade binária do runtime permanecem escopos separados.

## Segurança e integridade

Nenhum código foi alterado. Nenhum build/teste foi executado. Nenhum executável, DLL, OCX ou ActiveX foi iniciado/carregado. Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure/DML foi executada.

## Próxima etapa — AUD-604

Revisar a precisão do mapeamento RNG usado em LegacyBallSequence, especialmente a conversão de rtcRandomNext para índice de 1 a i, a constante em 004090DC e o uso de Fix/FPFix. Confrontar os relatórios RNG já publicados com os dois fontes. Não alterar fórmula nem executar testes até confirmar todos os detalhes.
