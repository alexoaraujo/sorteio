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