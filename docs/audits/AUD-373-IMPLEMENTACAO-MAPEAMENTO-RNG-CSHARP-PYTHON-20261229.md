# AUD-373 — Implementação do mapeamento de índice RNG VB6 em C# e Python

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Dependência:** AUD-372 — constante 004090DC = float32 1.0 e fórmula Fix(i*r)+1  
**Escopo:** separar o mapeamento aritmético do índice do gerador interno/estado de rtcRandomNext.

## 1. Alterações C#

Arquivo: reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyBallSequence.cs

Foi adicionada MapRandomSingleToOneBasedIndex(currentIndex, randomValue):
- restringe currentIndex a 1..90;
- exige float finito no intervalo [0,1);
- calcula o produto dos operandos Single promovidos a double, preservando o produto exato de dois valores binary32 no intermediário;
- aplica truncamento em direção a zero e soma 1;
- valida o resultado em [1,currentIndex].

O self-test de Program.cs agora cobre:
- r=0 → índice 1;
- o maior Single representável abaixo de 1, para i=90 → índice 90;
- i=1 → índice 1;
- rejeição de r=1.

## 2. Alterações Python

Arquivo: reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py

Foi adicionada map_random_single_to_one_based_index(current_index, random_value):
- valida o índice inteiro de base 1 no intervalo 1..90;
- converte a entrada para IEEE-754 binary32, reproduzindo o tipo Single de origem;
- calcula o produto em binary64, exato para o produto de dois operandos binary32 com significandos de até 24 bits;
- aplica math.trunc e soma 1;
- rejeita NaN, infinito, valores fora de [0,1) e índice inválido.

Arquivo: reconstruction/sorteio_python/tests/test_ball_sequence.py

Foram adicionados cinco testes de fronteira: zero, valor Single imediatamente abaixo de 1, índice corrente 1, rejeição de valores inválidos/não finitos e índice corrente fora do domínio.

## 3. Limite de equivalência

A implementação cobre somente a transformação do Single retornado para o índice do vetor. Ela **não** implementa nem declara equivalência do algoritmo interno, estado, seed ou sequência do RNG VB6/MSVBVM60. A chamada rtcRandomNext permanece uma fronteira externa/injetável. Não substituir por geradores .NET/Python modernos nem por shuffle de biblioteca.

## 4. Validação pendente

As alterações foram gravadas na branch de auditoria por commits separados. **Build e testes após estas alterações ainda não foram executados**. A validação requer sincronizar os arquivos ao staging e confirmar a presença por readback antes de executar:
- C#: dotnet build --configuration Release e dotnet run --no-build -- --self-test (com roll-forward somente se o staging continuar sem runtime .NET 8);
- Python: py_compile e python -m unittest discover -s tests -v.

Até a execução bem-sucedida, os novos testes são implementados, mas não aprovados. A tentativa anterior de sincronização remota AUD-371 terminou em timeout; não interpretar ausência de módulo no staging como falha da lógica.

## 5. Segurança

Nenhum EXE foi executado, nenhum ActiveX foi carregado/registrado, nenhum banco foi conectado e nenhuma stored procedure/DML foi executada. Nenhum commit foi promovido a main.
