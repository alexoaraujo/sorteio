# RECOVERY R47 — dimensões, indexação e trilha das duas matrizes de GeraSenhaMetaNEW

Data: 2026-12-21  
Alvo: `Sorteio.exe`, PE32 x86, `GeraSenhaMetaNEW` em `0048DDD0`  
Fontes primárias: `decompiler/vb decompiler/REFERENCIAS/02_CODIGO_RECUPERADO/basSenhaMes.bas` e `decompiler/vb decompiler/REFERENCIAS/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_2.txt`, trechos 0048E2C9–0048F116.

## 1. Primeira matriz: vetor de dígitos transformados

Em `0048E2C9–0048E3F6`:

- `Len(arg_C)` é convertido para inteiro de 16 bits e guardado em `var_1FC`.
- O índice `var_68) inicia em 1 e percorre até `var_1FC), incrementando de 1.
- `rtcMidCharVar(arg_C, var_68, 1)` extrai cada caractere.
- O caractere passa por `__vbaStrVarVal`, `rtcR8ValFromBstr` e `__vbaFpI2`.
- O inteiro de 16 bits resultante é gravado em `[var_50 + (var_68 - 1) * 2]`.

Conclusão demonstrada: `var_50` é um vetor zero-based com exatamente `Len(arg_C)` elementos; para a entrada de 12 caracteres são 12 elementos, índices 0 a 11. Cada elemento é o valor numérico de um caractere da cadeia após a primeira transformação da rotina. Como a entrada normal é composta por dígitos, a conversão de texto para número não introduz ambiguidade de separador decimal nesse ponto.

## 2. Construção da segunda matriz

Em `0048E407–0048E862`:

- `var_7C` recebe inicialmente `var_6C`, que é o dígito de controle retornado por `Modulo11` (com a correção 1→2 feita em `0048E2AE–0048E2BC`).
- `var_28` é um booleano calculado antes do preenchimento, por uma comparação envolvendo `var_74` e divisão por 11. A expressão numérica completa ainda exige fixar a semântica de `__vbaFPInt`/comparação e a ordem dos argumentos de `rtcImmediateIf`.
- `var_200` é selecionado condicionalmente entre -1 e +1.
- `var_204` é selecionado condicionalmente entre 2 e 3 (o fluxo de argumentos do helper ainda está sendo normalizado; não atribuir qual ramo corresponde a cada valor sem a ABI validada).
- `var_68` recebe um valor condicional de 1 ou 2.
- O laço `0048E725–0048E862` avança `var_68 = var_68 + var_200`; a comparação com `var_204` determina o término.
- Em cada iteração, grava `var_7C` em `[var_34 + (var_68 - 1) * 2]`.
- Depois incrementa `var_7C`; se `var_7C < 9`, mantém o incremento, senão reinicia em 2. A condição e o IIf estão em `0048E7B1–0048E830`.

O vetor `var_34` usa os mesmos slots de índice zero-based e o mesmo limite de segurança de 20 elementos que o primeiro vetor. O número de slots efetivamente escritos depende do ramo selecionado por `var_28`; a listagem atual não autoriza reduzir isso a uma matriz fixa constante sem resolver o IIf.

## 3. Produto elemento a elemento e cadeia intermediária

Em `0048E867–0048E9EC`:

- `var_78` começa como cadeia vazia.
- O laço percorre `Len(arg_C)` posições, com índice de 1 a 12 para a entrada usual.
- Para cada posição, carrega `var_50[i-1]` e `var_34[i-1]`, multiplica como inteiro de 16 bits (`imul cx, [esi+eax*2]`).
- O produto passa por `rtcRightCharVar(..., 1)`: só o último caractere decimal do produto é concatenado em `var_78`.
- A concatenação usa `__vbaVarCat`, seguida de `__vbaStrVarMove` e `__vbaStrMove`.

A multiplicação é posicional, não uma soma matricial: `var_78[i]` recebe o último dígito decimal de `var_50[i-1] * var_34[i-1]`. O código também contém desvio de overflow para o handler VB6.

## 4. Redução final por pares

Em `0048EA07–0048F0F0`, a rotina consome `var_78` em pares adjacentes. Para cada par, converte os dois caracteres em números, soma-os, extrai o último dígito decimal da soma e concatena esse dígito ao acumulador `var_24`. A cadeia acumulada é transferida para o Variant de retorno em `0048F0F7–0048F116`.

Portanto, a forma estrutural demonstrada é:

1. cadeia inicial de 12 dígitos;
2. transformação sequencial por contador dependente do mês;
3. dígito Modulo11 (com substituição 1→2);
4. vetor numérico `var_50`;
5. vetor posicional `var_34`, dependente de parâmetros derivados do mês e do dígito de controle;
6. produto posição a posição, mantendo apenas o último dígito decimal;
7. soma de dígitos em pares, mantendo apenas o último dígito decimal;
8. BSTR final retornada.

## 5. O que esta etapa fecha e o que permanece aberto

**Fechado nesta revisão:** dimensões observáveis do primeiro vetor; indexação zero-based de ambos; padrão de escrita do segundo vetor; multiplicação posicional; regra de redução dos produtos; regra de redução final por pares.

**Ainda não fechado:** (a) ramo exato de `var_28` e a correspondência de cada braço dos três `rtcImmediateIf`; (b) o valor numérico concreto do mês da execução histórica (a origem de `var_74` no argumento já está identificada); (c) arredondamento/conversão exata do caminho de ponto flutuante usado no teste de `var_28`; (d) os valores de entrada concretos `arg_C` e data SQL da execução que gerou o registro histórico. Não há base suficiente nesta etapa para publicar uma senha final calculada.

## 6. Próxima verificação

A próxima análise deve resolver a ABI/ordem dos argumentos de `rtcImmediateIf` nos call sites 0048E509, 0048E5D8, 0048E649, 0048E6C2 e 0048E81D, e rastrear a origem de `var_74` até o valor numérico do mês. Em paralelo, deve-se validar a conversão de ponto flutuante sem presumir arredondamento. Só então é correto implementar o gerador e comparar vetores de teste.

## 7. Correção de proveniência de `var_74`

A leitura direta do prólogo de `GeraSenhaMetaNEW` fecha a origem de `var_74`: em `0048DE61–0048DE9E`, a rotina executa `Mid$(arg_C, 9, 2)`, converte o resultado com `__vbaI2ErrVar` e grava o inteiro em `var_74`. Logo, `var_74` é o mês numérico codificado nas posições 9–10 de `arg_C`, e não um mês lido de outra fonte. As posições 11–12 são convertidas separadamente para `var_64` (ano de dois dígitos) em `0048DEC2–0048DF1A`.

Isso elimina a pendência sobre a origem do mês; continua pendente apenas o valor efetivo usado na execução histórica e a normalização exata dos ramos de `rtcImmediateIf`.

## 8. Predicado exato que escolhe o ramo da segunda matriz

A análise das instruções FPU em `0048E425–0048E4F8` permite fechar a condição que alimenta `var_28`:

1. O mês `var_74` é convertido para real.
2. É dividido pela constante double em `00403A10/00403A14`; o valor dessa constante no mapa de dados é 11.0.
3. O resultado original é preservado em `var_23C`.
4. O mesmo quociente passa por `__vbaFPInt`, depois por `__vbaFpR8`.
5. O resultado integral é comparado com o quociente original por `fcomp`; o flag de igualdade define `var_24C`.
6. O booleano é entregue a `rtcImmediateIf` em `0048E509–0048E525` e convertido para Boolean em `0048E532`, ficando em `var_28`.

Assim, `var_28` testa se `mês / 11` já é inteiro, isto é, se o mês é divisível por 11. Para meses válidos 1–12, isso só ocorre no mês 11. O arredondamento de `__vbaFPInt` não afeta essa conclusão para o teste de integralidade: qualquer quociente não inteiro difere do resultado integral, e 11/11 é exatamente 1.

## 9. Limite da resolução de `rtcImmediateIf`

Os cinco call sites foram isolados e os quatro argumentos em cada chamada foram rastreados até os Variants locais. Entretanto, a listagem recuperada não contém a implementação de `rtcImmediateIf` (é função da runtime VB6), e a convenção de empilhamento isolada não basta para distinguir com segurança qual dos dois Variants de valor é o ramo verdadeiro e qual é o falso. Em particular, não se deve publicar como fato a correspondência entre `var_28` e os valores de início, passo e limite de `var_68`, `var_200` e `var_204` até validar a assinatura/ordem da runtime.

O que está comprovado é:
- `var_28 = True` somente para mês 11, no domínio de meses 1–12;
- `var_204` é escolhido entre 2 e 3;
- `var_200` é escolhido entre -1 e +1;
- `var_68` é escolhido entre 1 e 3;
- o laço escreve `var_34[var_68-1]`, avança pelo passo `var_200` e termina ao cruzar o limite `var_204`;
- para meses diferentes de 11, `var_28=False`; para mês 11, `var_28=True`.

Portanto, o predicado de seleção do ramo está resolvido, mas a direção/limites efetivos ainda não estão certificados. A implementação fiel requer a ordem semântica dos argumentos de `rtcImmediateIf`, não apenas uma suposição baseada nos valores empilhados.

## 10. R49 — resolução da ABI e dos braços de rtcImmediateIf

A revisão dos call sites no disassembly simbólico fecha a ordem dos argumentos e os valores efetivamente selecionados. rtcImmediateIf implementa a forma VB6 IIf(expressão, parte_verdadeira, parte_falsa). No ABI observado, a rotina recebe o Variant de destino, o Variant da expressão, o Variant da parte verdadeira e o Variant da parte falsa; o compilador empilha esses argumentos em ordem inversa, razão pela qual o destino aparece como último push antes da chamada.

### 10.1 Evidência da ordem

Em cada chamada, os quatro endereços empilhados estão visíveis imediatamente antes de call [004012C0h]. O primeiro argumento lógico é o destino (ex.: var_D4, var_104, var_134); o segundo é a condição; os dois restantes são os braços verdadeiro e falso. A condição de seleção do preenchimento é o Variant var_28, passado por referência com tipo VT_BOOL | VT_BYREF (0000400Bh) nos call sites 0048E5D8, 0048E649, 0048E6C2 e 0048E81D.

No primeiro call site (0048E509), a condição é construída diretamente em var_13C com tipo Boolean VT_BOOL (11), após o teste de integralidade mês/11.

### 10.2 Valores efetivos

| Call site | Destino | Condição | Parte verdadeira | Parte falsa | Resultado |
|---|---|---|---:|---:|---|
| 0048E509 | var_D4 → var_28 | mês divisível por 11 | Boolean True | Boolean False | var_28 |
| 0048E5D8 | var_104 → var_204 | var_28 | 3 | 2 | limite = 3 em novembro; 2 nos demais meses |
| 0048E649 | var_134 → var_200 | var_28 | +1 | -1 | passo = +1 em novembro; -1 nos demais meses |
| 0048E6C2 | var_D4 → var_68 | var_28 | 1 | 3 | início = 1 em novembro; 3 nos demais meses |
| 0048E81D | var_D4 → var_7C | var_7C < 9 | 2 | 2 | incrementa e conserva o valor quando menor que 9; caso contrário reinicia em 2 |

Os braços numéricos são identificáveis diretamente pela disposição dos Variants locais:
- 0048E5D8: var_E4=3 e var_F4=2, ambos VT_I2.
- 0048E649: var_10C=+1 e var_11C=-1, ambos VT_I2.
- 0048E6C2: var_AC=1 e var_C4=3, ambos VT_I2.
- 0048E81D: ambos os braços são 2; a escolha não altera o valor.

### 10.3 Parâmetros agora fechados por mês

Como var_28 só é verdadeiro quando o mês é 11, os parâmetros que entram no laço da segunda matriz são:

| Mês | var_28 | var_68 inicial | var_200 passo | var_204 limite |
|---|---:|---:|---:|---:|
| 1–10 e 12 | False | 3 | -1 | 2 |
| 11 | True | 1 | +1 | 3 |

Isso elimina a pendência da correspondência entre os braços de rtcImmediateIf: os valores condicionais não são mais hipóteses. A ordem de escrita efetiva dos índices ainda deve ser lida em conjunto com o teste e o incremento do laço em 0048E725–0048E862; esta seção não presume que o valor inicial seja o primeiro índice gravado, pois o fluxo incrementa var_68 antes da gravação.

### 10.4 Próximo ponto de prova

A etapa seguinte deve normalizar o laço completo (comparação com sinal, incremento antes/depois da gravação e limites inclusivos) e então produzir a lista exata de índices preenchidos em var_34 para meses ordinários e para novembro. Depois disso, a implementação aritmética poderá usar os parâmetros mensais já demonstrados, sem simular a ordem de IIf.
## 11. R50 — normalização do laço e índices realmente escritos

O trecho 0048E723–0048E862 fecha a ordem do laço. O primeiro teste ocorre sem incrementar var_68: o salto em 0048E723 vai diretamente para 0048E73A. Se o teste permitir, o código grava o valor atual de var_7C no índice var_68-1. Só depois atualiza var_7C e retorna a 0048E725, onde var_68 recebe var_68 + var_200.

### 11.1 Comparação direcional

Em 0048E73A–0048E75E, o código calcula:

- cx = var_68 XOR (var_200 >> 15)
- dx = var_204 XOR (var_200 >> 15)
- encerra quando cx > dx (salto para 0048E867).

Como var_200 só pode ser +1 ou -1, o deslocamento aritmético de 15 bits produz 0 para +1 e -1 (0xFFFF) para -1. Portanto:

- passo +1: compara var_68 > var_204 e continua enquanto var_68 <= var_204;
- passo -1: comparar os valores complementados inverte a direção, encerrando quando var_68 < var_204 e continuando enquanto var_68 >= var_204.

O teste é inclusivo e acontece antes da gravação. O incremento é executado somente depois da gravação e da atualização de var_7C.

### 11.2 Índices preenchidos

| Caso | Inicial | Passo | Limite inclusivo | Valores de var_68 gravados | Índices físicos (var_68-1) |
|---|---:|---:|---:|---|---|
| Meses 1–10 e 12 | 3 | -1 | 2 | 3, 2 | 2, 1 |
| Novembro | 1 | +1 | 3 | 1, 2, 3 | 0, 1, 2 |

Assim, para meses comuns, var_34 recebe dois valores nos índices físicos 2 e 1, nessa ordem; em novembro, recebe três valores nos índices físicos 0, 1 e 2. O laço não grava outros índices.

### 11.3 Sequência dos valores gravados

var_7C começa com o dígito de controle var_6C. Em cada iteração, grava primeiro o valor atual e depois calcula o próximo: se o valor atual for menor que 9, o próximo é atual+1; caso contrário, o próximo é 2. Como o teste usa o valor anterior à atualização, a sequência gravada é consecutiva com retorno de 9 para 2.

Consequência direta para os vetores:
- Meses comuns: os dois valores gravados são var_6C e o sucessor cíclico de var_6C, nos índices 2 e 1.
- Novembro: os três valores gravados são var_6C, o sucessor cíclico e o sucessor seguinte, nos índices 0, 1 e 2.

### 11.4 Efeito no cálculo posicional

A multiplicação posterior percorre as 12 posições da entrada e lê var_34[i-1] para cada posição. O laço acima só escreve duas ou três posições; as demais dependem do estado inicial do vetor/array. Não se deve substituir essas posições por zero, nem por um valor padrão presumido, sem confirmar a inicialização do descritor e dos elementos antes de 0048E407. Essa inicialização passa a ser a pendência específica seguinte para fechar a matriz completa.

### 11.5 Provas de endereço

- 0048E723 salta para 0048E73A, fazendo o teste inicial antes do primeiro incremento.
- 0048E725–0048E736 incrementa var_68 pelo passo var_200.
- 0048E73A–0048E75E faz a comparação direcional e salta para o bloco de multiplicação em 0048E867 quando o limite foi cruzado.
- 0048E764–0048E7A6 converte var_68 em índice zero-based e grava var_7C em var_34[index].
- 0048E7C5–0048E830 calcula o próximo valor de var_7C, com ciclo 2..9.
- 0048E862 retorna ao incremento do índice.
## 12. R51 — inicialização dos vetores e conteúdo das posições não escritas

O prólogo de GeraSenhaMetaNEW resolve a pendência sobre o estado inicial dos vetores. Em 0048DE15–0048DE37, antes de qualquer leitura/escrita de elemento, a rotina chama duas vezes __vbaAryConstruct2, com dois descritores locais distintos (baseados em var_40 e var_5C), ambos usando o mesmo descritor de tipo 0041CCB8. Os ponteiros de dados usados mais adiante são var_50 para o primeiro vetor e var_34 para o segundo.

A indexação dos dois vetores é zero-based, com checagem de limite contra 0x14 (20 elementos). Os acessos de elementos são de 16 bits: o primeiro vetor recebe cada dígito convertido por mov [ecx+edx*2], ax em 0048E3B8–0048E3C1; o segundo recebe var_7C por mov [edx+ecx*2], ax em 0048E799–0048E7A6. O mesmo tamanho/stride e o mesmo descritor de tipo sustentam que são vetores locais do mesmo tipo elementar de 16 bits.

Como a construção ocorre antes dos loops de preenchimento, os elementos inteiros começam com o valor padrão zero. O primeiro vetor é então preenchido nas posições 0 a Len(arg_C)-1 (normalmente 0–11). O segundo vetor só substitui as posições descritas em R50; as demais permanecem zero.

### 12.1 Matriz secundária completa para entrada de 12 dígitos

| Mês | Índice 0 | Índice 1 | Índice 2 | Índices 3–11 |
|---|---|---|---|---|
| 1–10 e 12 | 0 | segundo valor cíclico | var_6C | 0 |
| 11 | var_6C | primeiro sucessor cíclico | segundo sucessor cíclico | 0 |

Para meses comuns, o laço grava primeiro no índice físico 2 e depois no índice 1; o índice 0 permanece zero. Para novembro, grava índices 0, 1 e 2. Em todos os meses, os índices 3–11 permanecem zero após a construção do array.

### 12.2 Consequência para o produto

Na multiplicação em 0048E95A–0048E961, cada elemento de var_50 é multiplicado pelo elemento correspondente de var_34. Portanto, em meses comuns, a posição 0 do produto é zero, as posições 1 e 2 usam os dois valores do ciclo em ordem inversa à gravação (índice 1 recebe o primeiro valor gravado no laço descendente? Não: a sequência gravada é índice 2 = var_6C e índice 1 = sucessor; assim, índice 1 recebe o sucessor e índice 2 recebe var_6C), e as posições 3–11 são zero. Em novembro, só as posições 0–2 podem ser não nulas; as posições 3–11 são zero.

Essa conclusão fecha o vetor secundário sem presumir valores residuais: o array é construído antes do preenchimento, e os slots que o laço não toca conservam zero.