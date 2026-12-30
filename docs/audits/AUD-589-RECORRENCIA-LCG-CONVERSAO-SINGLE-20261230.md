# AUD-589 — Revisão da recorrência LCG e conversão para Single

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: bdccd53c7174824825d3e0f66c433cd060b7eb3d

## Objetivo

Revisar a recorrência de 24 bits de rtcRandomNext e a conversão do estado para Single em C#/Python, comparando com a desmontagem e vetores AUD-376/379. Nenhum teste ou runtime foi executado.

## Fórmula binária de referência

Para estado x:
- x' = (0xFFC39EC3 - x * 0x2BC03) AND 0xFFFFFF;
- r = Single(x' / 2^24).

A fórmula deriva das instruções IMUL, SUB e AND em MSVBVM60 6.00.9782, conforme AUD-376. O estado novo é gravado antes da conversão/retorno.

## C#

LegacyVb6Random.NextSingle:
- executa multiplicação/subtração em uint com unchecked;
- aplica StateMask = 0x00FFFFFF;
- divide o novo estado por 16.777.216 como double;
- converte o resultado para float.

A multiplicação em uint pode descartar bits acima de 32 antes da máscara, mas isso não altera os 24 bits inferiores. Redução módulo 2^32 seguida de módulo 2^24 é equivalente a reduzir diretamente módulo 2^24.

## Python

LegacyVb6Random.next_single:
- calcula a expressão com inteiros Python de precisão arbitrária;
- aplica máscara 0x00FFFFFF;
- multiplica pelo recíproco exato 1/2^24;
- converte o resultado para binary32 por _to_single.

A diferença de largura intermediária não altera o resultado final de 24 bits porque a máscara é aplicada antes da escala.

## Conversão para Single

O estado x' é inteiro de até 24 bits. A divisão por 2^24 é uma fração binária exata; todos os 24 bits do numerador podem ser representados no significando binary32. C# e Python retornam Single com o mesmo valor para cada estado.

A escala 2^-24 é exata em binário. Não há arredondamento decimal intermediário.

## Vetores de referência

AUD-379 registra dez estados sucessivos e os valores Single aproximados:
- 0x00B49EC3 → 0.7055475;
- 0x00888E7A → 0.5334240;
- 0x00945B55 → 0.5795186;
- 0x004A20C4 → 0.2895625;
- 0x004D4C77 → 0.3019480;
- 0x00C6555E → 0.7747401;
- 0x000396A9 → 0.01401764;
- 0x00C2BEC8 → 0.7607236;
- 0x00D0826B → 0.8144900;
- 0x00B58382 → 0.7090379.

Os testes C# e Python contêm os mesmos estados/valores. A revisão confirmou estaticamente que as expressões implementadas correspondem à fórmula. Os testes não foram executados nesta etapa.

## Decisão

Não foi identificada divergência aritmética entre C# e Python ou entre as implementações e a fórmula estática de MSVBVM60 6.00.9782. Nenhuma alteração de código é necessária.

A conclusão é equivalência matemática estática para a recorrência e a conversão, não comparação dinâmica com a DLL/EXE original.

## Segurança e integridade

Nenhum executável ou DLL foi iniciado/carregado. Nenhum ActiveX foi registrado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum build/teste foi executado. Nenhum código foi alterado.

## Próxima etapa — AUD-590

Fazer checkpoint das alterações de encapsulamento e testes AUD-584/587, revisar a sequência de commits e verificar que a branch autorizada e main permanecem isoladas. Registrar quais testes permanecem pendentes de execução em staging. Não executar testes/build ou workflows sem autorização operacional separada.
