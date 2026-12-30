# AUD-588 — Revisão da mistura de bits Timer no estado RNG MSVBVM60

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 021bf94c419821c67b11d544f32ccfafd5189b49

## Objetivo

Comparar a mistura do Timer Single no estado RNG em C#/Python com a fórmula binária documentada em AUD-376. Verificar preservação dos bytes externos e cobertura de teste sem executar código.

## Fórmula de referência (AUD-376)

Se b é o DWORD IEEE-754 binary32 do Timer:
- mixed16 = ((b >> 16) XOR (b AND 0xFFFF)) AND 0xFFFF;
- state' = (state AND 0xFF0000FF) OR (mixed16 << 8).

A fórmula substitui somente os 16 bits centrais do estado e preserva:
- byte superior: bits 24..31;
- byte inferior: bits 0..7.

O Timer é convertido para Single antes da extração dos bits.

## Implementação C#

LegacyVb6Random.RandomizeFromTimerSingle:
- recebe float, portanto a entrada já é binary32;
- extrai bits por BitConverter.SingleToUInt32Bits;
- calcula mixed16 com XOR dos words alto/baixo;
- aplica máscara 0xFF00_00FF;
- grava mixed16 deslocado em 8 bits.

## Implementação Python

LegacyVb6Random.randomize_from_timer_single:
- converte a entrada para binary32 por struct.pack/unpack;
- extrai o DWORD IEEE-754;
- calcula a mesma mistura de 16 bits;
- aplica máscara 0xFF0000FF;
- grava mixed16 deslocado em 8 bits.

As máscaras e operações são equivalentes. Python explicita a conversão para Single porque float Python é binary64; C# recebe float diretamente.

## Cobertura de testes

- Python test_randomize_timer_single_mixes_middle_word_and_preserves_outer_bytes usa estado 0x12345678 e Timer 12:00:00.125, esperando 0x12870878. O resultado confirma substituição do word central e preservação dos bytes externos.
- C# Program.cs contém a mesma expectativa 0x12870878.
- Python test_timer_input_is_rounded_to_single_before_bit_mixing verifica que dois valores binary64 que arredondam para o mesmo Single geram estado idêntico.
- AUD-587 reforçou a fronteira 23:59:59.999 → Single 86400.

A cobertura estática é suficiente para a fórmula e os principais limites identificados. Nenhum novo teste é necessário nesta etapa.

## Decisão

Não alterar a fórmula nem os helpers. A implementação C#/Python coincide com a transformação binária documentada em AUD-376, incluindo preservação dos bytes externos. O resultado permanece uma reprodução algorítmica estática; não foi comparado por execução dinâmica com o runtime legado.

## Segurança e integridade

Nenhum executável ou DLL foi iniciado/carregado. Nenhum ActiveX foi registrado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum build/teste foi executado. Nenhum código foi alterado.

## Próxima etapa — AUD-589

Revisar a recorrência LCG e a conversão do estado de 24 bits para Single, incluindo máscara, multiplicação, precisão e arredondamento. Comparar os vetores AUD-379 com as operações C#/Python; não alterar a fórmula sem divergência demonstrada.
