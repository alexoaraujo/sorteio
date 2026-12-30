# AUD-604 — Validação estática do mapeamento rtcRandomNext para índice do vetor

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 451e531c972f3b62248f02b2a9f267a732c95210

## Objetivo

Revisar a transformação do Single retornado por rtcRandomNext para o índice de troca 1..i, confrontando a constante do executável, as instruções Fix/FPFix e as implementações C#/Python. Não alterar fórmula nem executar testes.

## Evidência binária — AUD-372

- Constante em VA 004090DC: bytes 00 00 80 3F, IEEE-754 binary32 = 1.0.
- rtcRandomNext retorna Single r.
- Índice corrente i percorre 90 até 1 e é convertido para ponto flutuante.
- A rotina multiplica i*r.
- __vbaFPFix aplica Fix/truncamento em direção a zero.
- A rotina soma o float32 1.0.
- __vbaFpI2 converte o valor integral para Integer de 16 bits.

Fórmula fechada:
j = Fix(Single(i) * r) + 1

Sob 0 <= r < 1 e 1 <= i <= 90, o produto é não negativo e menor que i. Portanto Fix coincide com truncamento/floor neste domínio e 1 <= j <= i. A soma 1.0 é exata e o valor enviado à conversão de 16 bits já é integral.

## Precisão do intermediário

O índice inteiro 1..90 é exatamente representável como Single. O valor r já é binary32. O produto de dois operandos binary32, sendo um deles um inteiro de até 7 bits significativos, cabe exatamente em binary64 e também no intermediário estendido x87. Assim, promover ambos para binary64 antes de multiplicar preserva o produto exato observado, sem introduzir arredondamento adicional relevante para Fix.

## Implementação C#

LegacyBallSequence.MapRandomSingleToOneBasedIndex:
- recebe float;
- valida finitude e intervalo [0,1);
- converte i para float (exato no domínio 1..90);
- promove os operandos binary32 para double;
- multiplica, trunca e soma 1;
- valida j em [1,i].

Blob SHA: 43e3ac49b0b967b4118bad601097595a114a3bf9.

## Implementação Python

map_random_single_to_one_based_index:
- valida o tipo e o domínio de i;
- converte a entrada para binary32 via struct.pack/unpack;
- promove o valor Single e i a binary64;
- multiplica, usa math.trunc e soma 1;
- valida j em [1,i].

Blob SHA: a3e9b1858cad613b879f16b0e3d7a5fde61a3878.

## Vetores e fronteiras existentes

AUD-373 documenta testes para:
- r=0 → j=1;
- maior Single abaixo de 1 com i=90 → j=90;
- i=1 → j=1;
- rejeição de r=1;
- valores não finitos e índices fora do domínio.

AUD-379 documenta vetor determinístico de RNG sem Randomize e vetor controlado após Timer 12:00:00.125. Esses vetores abrangem a cadeia LCG → Single → mapeamento → trocas, mas a equivalência dinâmica com o runtime original não foi testada.

## Decisão

Não foi identificada divergência na fórmula nem na precisão intermediária das implementações C#/Python em relação à evidência AUD-372. A transformação de índice está fechada estaticamente. Isso não prova uniformidade estatística nem substitui validação dinâmica com o runtime original, que permanece proibida nesta linha.

Nenhuma alteração de código é necessária.

## Segurança e integridade

Somente leitura de relatórios e fontes versionados. Nenhum build/teste foi executado. Nenhum EXE/DLL/OCX/ActiveX foi iniciado/carregado. Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure/DML foi executada.

## Próxima etapa — AUD-605

Fazer revisão de coerência entre os vetores RNG sem Randomize e com Timer controlado, incluindo seed padrão 0x00050000, estado após Randomize e prefixo das dez primeiras bolas. Confirmar que os testes C#/Python e READMEs distinguem corretamente os dois cenários. Não executar testes nem modificar vetores sem divergência demonstrada.
