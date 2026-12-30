# AUD-579 — Paridade estática do vetor de 90 bolas e RNG legado C#/Python

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 909d800c4cf9d623004f4d9817c627bba4da3d25

## Objetivo

Comparar a implementação C# e Python do vetor textual 1..90, embaralhamento descendente, contador e RNG MSVBVM60 6.00.9782 com as evidências AUD-369/370/372/376/377/378/379. Identificar divergências sem executar código ou runtime legado.

## Fontes de evidência

- AUD-369 — QtBolaSorteada e NBolaAtual;
- AUD-370 — inicialização e embaralhamento;
- AUD-372 — constante 1.0 e fórmula Fix(i*r)+1;
- AUD-376 — LCG 24-bit, Timer e TlsGetValue;
- AUD-377 — implementação inicial C#/Python;
- AUD-378 — seed 0x00050000;
- AUD-379 — vetores determinísticos.

## Arquivos examinados

C#:
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyBallSequence.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyVb6Random.cs
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs

Python:
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/vb6_random.py
- reconstruction/sorteio_python/tests/test_ball_sequence.py
- reconstruction/sorteio_python/tests/test_vb6_random.py

## 1. Estrutura do vetor e ordem de embaralhamento

Ambas as implementações:
- inicializam strings "1" a "90";
- percorrem i de 90 até 1;
- pedem ao seletor um índice de base 1 em [1, i];
- trocam o elemento i pelo elemento selecionado;
- incrementam o contador antes de consultar o próximo slot;
- mantêm a bola atual como string.

Isso corresponde ao fluxo estático documentado em AUD-369/370. A distinção entre o membro nominal matBolasSorteadas (+0x84) e o ponteiro de dados lido em +0x90 continua preservada na documentação; o código reconstrói somente o vetor lógico, não a estrutura interna COM/VB6.

## 2. Mapeamento do Single para índice

C#:
- recebe float;
- converte i e r para double antes de multiplicar;
- aplica Math.Truncate e soma 1.

Python:
- arredonda/normaliza o valor de entrada para binary32 com struct;
- converte o índice e o Single para float binary64;
- aplica math.trunc e soma 1.

Para o domínio de i até 90 e r binary32, o produto de operandos binary32 é representável exatamente em binary64, pois a precisão combinada necessária é inferior a 53 bits. As duas implementações preservam o produto exato e reproduzem Fix(i*r)+1 no domínio 0 ≤ r < 1.

Ambas validam o índice corrente e o índice selecionado. Python também rejeita bool e valores não numéricos explicitamente; C# usa os tipos estáticos int/float.

## 3. LCG e Randomize

As implementações compartilham:
- máscara 0x00FFFFFF;
- estado inicial padrão 0x00050000;
- recorrência (0xFFC39EC3 - state*0x2BC03) & 0xFFFFFF;
- saída Single state/2^24;
- conversão do Timer para binary32 antes da mistura;
- mistura dos 16 bits centrais, preservando bytes externo/superior e inferior;
- conversão de hora/minuto/segundo/milissegundo para Timer.

C# usa uint com aritmética unchecked de 32 bits; Python usa inteiros arbitrários e aplica a máscara de 24 bits após a operação. No domínio documentado, as fórmulas são equivalentes.

## 4. Vetores de referência

Os vetores de AUD-379 estão refletidos:
- seed padrão sem Randomize: dez estados e valores Single;
- seed padrão com Timer fixo 12:00:00.125: estado 0x00870800 e prefixo [48, 64, 74, 51, 30, 60, 39, 49, 29, 8];
- vetor-base sem Randomize: prefixo [30, 16, 11, 78, 3, 47, 85, 8, 71, 76].

Os testes Python test_vb6_random e test_ball_sequence incluem os vetores, permutação de 90 valores, índices de fronteira e validação de seletor. O self-test C# contém os vetores principais, a permutação e o limite da 91ª leitura.

Os testes foram examinados estaticamente e não executados nesta auditoria.

## 5. Diferenças de API que não alteram o algoritmo observado

- Python expõe draw_count como atributo e valida tipos em runtime; C# usa short encapsulado e propriedades.
- C# lança IndexOutOfRangeException na 91ª leitura; Python lança IndexError.
- Python rejeita explicitamente bool como inteiro em argumentos; C# usa tipos estáticos.
- C# RandomizeFromTimeOfDay recebe inteiros com validação de faixa; Python faz a mesma validação e rejeita bool.

Essas diferenças são convenções de API/erro, não divergências na ordem do vetor ou na fórmula RNG para entradas válidas.

## 6. Limites

- Não houve comparação dinâmica com MSVBVM60.DLL ou Sorteio.exe.
- O estado padrão e a recorrência são sustentados por desmontagem estática da DLL.
- O vetor de Randomize depende do Timer observado no instante de chamada; os testes usam Timer fixo.
- Não há prova de equivalência de toda a aplicação, UI, timers, controles ou slots COM.
- A estrutura interna do SAFEARRAY/objeto VB6 em +0x84/+0x90 não foi reconstruída.

## Decisão

Não foi encontrada divergência algorítmica estática entre C# e Python para o vetor, trocas, contador, mapeamento Single e RNG documentado. Nenhuma alteração de código é necessária. Manter as implementações isoladas e os limites explícitos; não declarar equivalência dinâmica ao runtime legado.

## Segurança e integridade

Nenhum executável ou DLL foi iniciado/carregado. Nenhum ActiveX foi registrado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum build/teste foi executado. Nenhum código foi alterado.

## Próxima etapa — AUD-580

Revisar a fronteira de integração entre LegacyVb6Random, LegacyBallSequence e os adaptadores ADO para confirmar que o valor enviado como BolaSorteada deriva de NBolaAtual/contador, e que nenhuma nova amostra RNG é gerada por jogada. Identificar eventuais duplicações ou divergências de responsabilidade sem alterar a lógica observada.
