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
## 13. R52 — execução aritmética reproduzível para Cd_Meta = |q~e|p~c|u|w

Com a ABI de IIf e a matriz agora resolvidas, é possível executar o caminho aritmético para a cadeia já decifrada do registro fornecido.

### 13.1 Entrada usada

- ULTIMO cifrado: |q~e|p~c|u|w.
- Chave XOR: LANTAS.
- Segmentos decifrados: 0001 / 0107 / 04 / 06.
- Cadeia entregue ao gerador: 000101070406.
- Mês (posições 9–10): 04.
- Ano de dois dígitos (posições 11–12): 06.

Este cálculo é condicionado a essa cadeia ser, de fato, o arg_C passado a GeraSenhaMetaNEW na execução que se quer reproduzir. A rotina e a cadeia estão identificadas no fluxo reconstruído; a data SQL histórica que levou àquela chamada continua sendo uma variável externa da execução.

### 13.2 Primeira transformação

Em 0048DF9F–0048E01D, o contador inicial é IIf(mês < 10, mês, mês-9). Para mês 04, começa em 4. Em cada caractere, a rotina soma o contador ao dígito e conserva o último dígito decimal; depois incrementa o contador, retornando a 1 após 9.

| Posição | Entrada | Contador | Soma | Dígito conservado |
|---:|---:|---:|---:|---:|
| 1 | 0 | 4 | 4 | 4 |
| 2 | 0 | 5 | 5 | 5 |
| 3 | 0 | 6 | 6 | 6 |
| 4 | 1 | 7 | 8 | 8 |
| 5 | 0 | 8 | 8 | 8 |
| 6 | 1 | 9 | 10 | 0 |
| 7 | 0 | 1 | 1 | 1 |
| 8 | 7 | 2 | 9 | 9 |
| 9 | 0 | 3 | 3 | 3 |
| 10 | 4 | 4 | 8 | 8 |
| 11 | 0 | 5 | 5 | 5 |
| 12 | 6 | 6 | 12 | 2 |

Resultado da primeira transformação: 456880193852.

### 13.3 Modulo11

Aplicando os pesos 2 a 9 ciclicamente, da direita para a esquerda, à cadeia 456880193852:

- Soma ponderada = 273.
- 273 mod 11 = 9.
- 11 - 9 = 2.
- O resultado não aciona a correção especial 1→2; var_6C permanece 2.

### 13.4 Segunda matriz e redução

Para mês 04, var_28=False; logo, início=3, passo=-1 e limite inclusivo=2. O laço grava var_6C=2 no índice físico 2; atualiza o dígito para 3 e grava no índice físico 1. Os demais elementos permanecem zero.

- var_50 = [4,5,6,8,8,0,1,9,3,8,5,2].
- var_34 = [0,3,2,0,0,0,0,0,0,0,0,0].
- Produtos por posição = [0,15,12,0,0,0,0,0,0,0,0,0].
- Último dígito de cada produto: 052000000000.
- Soma em pares: (0+5), (2+0), (0+0), (0+0), (0+0), (0+0).

Resultado aritmético do gerador para essa entrada: 520000.

### 13.5 Status e limite de validação

O valor 520000 é agora um resultado calculado a partir do fluxo de instruções e da entrada decifrada indicada, não um brute force nem um valor inventado. Ainda não equivale a uma validação dinâmica contra o executável/runtime original ou contra uma tentativa aceita pela tela frmSenhaMes. A confirmação final exige executar o binário com a mesma cadeia/data de contexto, ou obter um registro de teste independente que confirme a senha para esse arg_C. Também permanece necessário confirmar que a instância histórica usou exatamente o valor de Cd_Franquia e a data SQL assumidos no registro analisado.
## 14. R53 — CORREÇÃO CRÍTICA: reconstrução dos VARIANTs de IIf e recálculo

A tentativa 520000 foi rejeitada. A auditoria posterior identificou erro de leitura no relatório R49: em Variants VB6, o campo de tipo e o campo de dados ficam em offsets distintos. O disassembly atribui os valores numéricos nos campos de dados (offset +8) e os tipos nos campos de tipo. A revisão anterior confundiu alguns desses campos com valores inteiros independentes. Portanto, os parâmetros de limite/início da matriz e o cálculo R50–R52 estavam incorretos e ficam formalmente SUPERSEDIDOS por esta seção.

### 14.1 Decodificação correta dos três IIf que definem o laço

Em 0048E5D8, a primeira alternativa é o Variant iniciado em var_E4: seu campo de dados var_DC recebe Len(arg_C), e seu tipo var_E4 é VT_I2. A segunda alternativa é o Variant iniciado em var_F4: seu campo de dados var_EC é 1, e seu tipo var_F4 é VT_I2. Com a convenção IIf(condição, verdadeiro, falso), o limite é Len(arg_C) quando var_28=True e 1 quando False.

Em 0048E649, o Variant iniciado em var_114 tem dado var_10C=+1; o Variant iniciado em var_124 tem dado var_11C=-1. Logo, o passo é +1 em novembro e -1 nos demais meses.

Em 0048E6C2, o Variant iniciado em var_B4 tem dado var_AC=1; o Variant iniciado em var_C4 tem dado var_BC=Len(arg_C). Logo, o índice inicial é 1 em novembro e Len(arg_C) nos demais meses.

Assim, para uma cadeia de 12 caracteres:

| Mês | var_68 inicial | var_200 passo | var_204 limite | Índices físicos gravados |
|---|---:|---:|---:|---|
| 1–10 e 12 | 12 | -1 | 1 | 11,10,9,8,7,6,5,4,3,2,1,0 |
| 11 | 1 | +1 | 12 | 0,1,2,3,4,5,6,7,8,9,10,11 |

O laço preenche as 12 posições da matriz, em ordem inversa nos meses comuns e em ordem crescente em novembro. As conclusões de R50 e R51 sobre apenas duas/três posições preenchidas e zeros nas demais estão erradas.

### 14.2 Correção da atualização cíclica de var_7C

Em 0048E7C5–0048E81D, o Variant iniciado em var_B4 tem dado var_AC=var_7C+1; o Variant iniciado em var_C4 tem dado var_BC=2. A condição é var_7C<9. Portanto IIf(var_7C<9, var_7C+1, 2): incrementa até 9 e depois retorna a 2. A linha de R49 que indicava dois braços iguais a 2 também estava incorreta.

### 14.3 Recálculo para 000101070406 (mês 04)

A primeira transformação e Modulo11 previamente calculados não mudam:
- Entrada: 000101070406.
- Primeira transformação: 456880193852.
- Soma ponderada Modulo11: 273; resto 9; dígito de controle 2.

Para mês 04, o laço começa em var_68=12 e desce até 1. var_7C começa em 2. As gravações (índice físico, valor) são: (11,2), (10,3), (9,4), (8,5), (7,6), (6,7), (5,8), (4,9), (3,2), (2,3), (1,4), (0,5).

- var_50 = [4,5,6,8,8,0,1,9,3,8,5,2].
- var_34 em ordem de índice = [5,4,3,2,9,8,7,6,5,4,3,2].
- Produtos = [20,20,18,16,72,0,7,54,15,32,15,4].
- Último dígito dos produtos = 008620745254.
- Redução em pares: 0+0→0; 8+6→4; 2+0→2; 7+4→1; 5+2→7; 5+4→9.

Resultado aritmético corrigido para essa entrada: 042179.

### 14.4 Estado de validação

042179 é o resultado do recálculo estático com os parâmetros de matriz corrigidos; ainda não foi confirmado por execução do binário nem por tentativa aceita. O resultado anterior 520000 deve ser descartado. Antes de afirmar a senha válida, é necessário comparar a implementação independente com o executável/runtime ou obter outro vetor de teste conhecido.
## 15. R54 — causa provável da rejeição: data de entrada do gerador foi presumida incorretamente

A leitura do bloco 0048A740–0048A83E mostra que o sufixo mês/ano entregue ao gerador não é copiado dos dois últimos segmentos de ULTIMO. O procedimento usa arg_10 como data corrente, extrai Month(arg_10) e Year(arg_10), aplica Right$(Year,2), formata ambos com largura 2 e concatena o resultado a arg_8 + arg_C. O BSTR final é gravado em 004DC188.

Sequência de instruções:
- 0048A740–0048A75E: rtcGetMonthOfYear(arg_10) → var_6C.
- 0048A764–0048A785: rtcGetYear(arg_10) → var_AC.
- 0048A78B–0048A79B: Right$(Year, 2) → var_BC.
- 0048A7A1–0048A7AD: concatena arg_8 + arg_C.
- 0048A7C3–0048A7FE: Proc_8_4_48F4B0 formata mês e ano com dois dígitos.
- 0048A803–0048A83E: concatena os quatro segmentos e grava a cadeia em 004DC188.
- 0048D78B–0048D794: Proc_8_2 chama GeraSenhaMetaNEW passando 004DC188.

Portanto, o ULTIMO decifrado |q~e|p~c|u|w → 0001 / 0107 / 04 / 06 fornece os segmentos de identificação e a data persistida para a comparação temporal; os bytes 04/06 não provam que o gerador foi chamado com mês 04 e ano 06. O gerador usa o mês e ano do arg_10 corrente, obtido pelo caminho SQL getDate já rastreado no chamador.

Isso explica por que tanto 520000 (calculado com mês/ano 04/06 sob a antiga matriz parcial) quanto 042179 (calculado com a matriz completa, mas ainda usando mês/ano 04/06) podem falhar: ambos dependem de uma data de entrada que não foi demonstrada. A correção de matriz R53 continua válida para a interpretação estática do laço, mas o resultado numérico 042179 é apenas condicional a arg_10 = abril/2006.

### 15.1 Regra de montagem comprovada

Para os segmentos de identificação aceitos pelo ULTIMO fornecido, a cadeia entregue ao gerador tem a forma:

00010107 + MM(arg_10) + Right$(YYYY(arg_10),2)

onde MM é Format$(Month(arg_10), "00") e o ano usa os dois últimos dígitos após Format$(..., "00"). Exemplos de forma, não de senha validada:
- Se arg_10 = 2006-04-xx, entrada = 000101070406.
- Se arg_10 = 2004-04-xx, entrada = 000101070404.
- Se arg_10 = 2026-12-xx, entrada = 000101071226.

### 15.2 Resultado condicional para o cenário de backup

O nome dbBingo_db_200404130430.bak sugere um backup em 2004-04-13 04:30, mas o nome do arquivo não comprova que SQL Server devolvia essa data em uma execução específica. Se — e somente se — arg_10 era abril/2004, a cadeia seria 000101070404. A reprodução aritmética estática dessa entrada, usando a matriz corrigida, resulta em 600115. Este valor também é condicional e não deve ser apresentado como senha confirmada.

### 15.3 Próxima prova necessária

A variável crítica que falta é o valor efetivo de arg_10 (SQL GETDATE) na execução em que a senha foi solicitada. O backup filename não substitui esse dado. Para concluir sem adivinhação, obter a data/hora do SQL Server no ambiente em que a tela foi acionada ou um log/registro de execução que contenha o valor de getDate. Com essa data, a cadeia de 12 dígitos e a saída do gerador ficam determinadas pelo caminho já reconstruído.

## 16. R55 — cálculo estático com GETDATE informado (2026-12-21 01:46:43.537)

O usuário forneceu o resultado da consulta SQL `GETDATE()`:

`2026-12-21 01:46:43.537`

Para essa execução, Month(arg_10)=12 e Right$(Year(arg_10),2)=26. Mantidos os segmentos de identificação reconstruídos do ULTIMO, a entrada montada pelo caller é:

`0001 + 0107 + 12 + 26 = 000101071226`

Reprodução aritmética de `GeraSenhaMetaNEW`:

1. Mês 12: contador inicial = 12-9 = 3.
2. Primeira transformação, somando o contador a cada dígito, conservando o último algarismo e avançando o contador com retorno após 9: `345779983561`.
3. Modulo 11, pesos 2..9 cíclicos da direita para a esquerda: soma ponderada 361; resto 9; controle = 2.
4. Mês 12 usa o laço ordinário descendente de 12 a 1. A matriz secundária em ordem de índice é `[5,4,3,2,9,8,7,6,5,4,3,2]`.
5. Produtos por posição: `[15,16,15,14,63,72,63,48,15,20,18,2]`.
6. Último algarismo de cada produto: `565432385082`.
7. Soma dos dígitos em pares, conservando o último algarismo: `195150`.

**Resultado estático para a data informada: `195150`.** Este valor ainda não foi validado por execução do `Sorteio.exe`, nem por aceitação na tela `frmSenhaMes`. Pressupõe que o SQL informado é o mesmo `arg_10` usado na tentativa, e que os segmentos `arg_8=`0001`` e `arg_C=`0107`` são os efetivos naquela execução. Não deve ser rotulado como senha confirmada sem esse teste.


## 17. R56 — auditoria de proveniência de arg_8: ressalva antes da validação

A releitura de `PE_MAP_B_2.txt` em `004AD634–004AD7B5`, confrontada com R34/R36, mostra que `arg_8` não pode ser considerado definitivamente igual a `0001` apenas porque o primeiro segmento decifrado de ULTIMO é `0001`.

No call-site:
- `004AD7A8` passa `004DC284` como `arg_10`.
- `004AD7AD–004AD7B5` passam os endereços das BSTR locais `[ebp-2Ch]` e `[ebp-28h]` como `arg_C` e `arg_8`.
- `004AD785–004AD78D` inicializa a BSTR local `[ebp-2Ch]` a partir da constante em `0041EFC0`; a extração posterior identificou o texto `0107`.
- `004AD793–004AD7A2` converte/transfere o Variant local `[ebp-44h]` para a BSTR `[ebp-28h]`. O fluxo de dados anterior associa esse Variant à leitura de `Fields("Cd_Franquia").Value`.

A representação textual exata de `arg_8` após essa conversão ainda requer confirmação do subtipo Variant efetivamente retornado pelo provider e da rotina de conversão chamada pelo thunk `00401040`. Não está demonstrado, neste call-site, um preenchimento com zeros à esquerda. Como o inventário SQL descreve `Cd_Franquia` como inteiro em tabelas relevantes, não se deve presumir que a conversão simples de seu valor numérico 1 resulte na BSTR `0001`.

**Impacto:** o cálculo `195150` reproduz corretamente a rotina para a entrada hipotética de 12 caracteres `000101071226`, mas a proveniência integral do prefixo `0001` continua pendente. O valor deve permanecer classificado como candidato condicional, não senha final. A confirmação precisa fechar o subtipo/valor do Variant e os bytes da BSTR `[ebp-28h]` imediatamente antes de `004AD7B5`, além de verificar se o registro ULTIMO analisado pertence ao mesmo fluxo de franquia.


## 18. R57 — identificação do helper de conversão de arg_8

A auditoria cruzada de `basSenhaMes.bas` confirmou a identidade do thunk usado no call-site de `qryBINGO.bas`:

- `004AD793`: `lea edx, [ebp-44h]`.
- `004AD796`: passa o endereço do Variant local.
- `004AD797`: chama `[00401040h]`.
- `00401040h` está rotulado em outras rotinas recuperadas como `__vbaStrVarMove`.
- `004AD79D`: recebe o ponteiro BSTR retornado em EAX e o move para o destino local `[ebp-28h]` via `__vbaStrMove` (`[00401358h]`).
- `004AD7A8–004AD7B5`: esse BSTR é passado como `arg_8` para `Proc_11_16_4ACC40`.

Logo, a identificação do helper deixa de ser pendência: trata-se de `__vbaStrVarMove`, seguido por `__vbaStrMove`. Essa rotina converte o conteúdo do Variant para String; ela não adiciona, por si só, uma máscara explícita de quatro dígitos nem prova padding à esquerda.

O que ainda falta é o **conteúdo do Variant**, não o nome do helper. O call-site não revela apenas pelo opcode se o Variant contém `VT_I2`, `VT_I4`, `VT_DECIMAL`, `VT_BSTR` ou outro subtipo, nem qual valor textual exato o provider fornece nesse registro. A conversão para BSTR depende desse conteúdo. A existência de `Cd_Franquia` como coluna SQL inteira é evidência contra assumir automaticamente `"0001"`, mas não substitui a inspeção do Variant efetivamente produzido pelo ADO/provider.

A faixa `004AD722–004AD7B5` também mostra a sequência de preparação dos parâmetros: o campo/valor de franquia é mantido em local Variant, a constante `"0107"` é copiada para a BSTR local `[ebp-2Ch]`, e ambos são encaminhados ao procedimento. Não foi localizada nessa faixa uma operação de `Format$`, `Right$`, concatenação de zeros ou outra normalização aplicada a `arg_8`.

**Conclusão R57:** helper resolvido; valor e subtipo do Variant ainda não resolvidos. O prefixo `"0001"` e, consequentemente, o candidato `195150` continuam condicionais. Próxima análise estática deve seguir a origem do Variant `[ebp-44h]` até a chamada ADO `Fields(...).Value`, identificando o membro de campo e a operação que preenche esse Variant. Se o assembly não codificar o subtipo retornado pelo provider, a prova definitiva exige observação do Variant/BSTR em runtime ou um registro ADO equivalente com o mesmo provider e esquema.
