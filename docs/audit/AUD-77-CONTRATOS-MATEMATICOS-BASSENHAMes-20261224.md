# AUD-77 — CONTRATOS MATEMÁTICOS RECUPERADOS DE BAS SENHA MÊS — 2026-12-24

## Fontes comparadas
Foram lidas duas representações independentes do mesmo módulo:
- `decompiler\\vb decompiler\\basSenhaMes.bas` — 1.617 linhas, pseudocódigo com referências de endereço.
- `_build_validation_20261224\\project\\basSenhaMes.bas` — 625 linhas, representação compacta decompilada.
- A variante `02_CODIGO_RECUPERADO\\basSenhaMes.bas` — 6.277 linhas de instruções x86 anotadas, usada para confirmar operações e chamadas.

As rotinas coincidem nos endereços de entrada e nos blocos principais. São representações derivadas do mesmo binário, não três fontes independentes nem prova de equivalência do VB6 original.

## 1. CRIPTO — transformação XOR

Rotina `Proc_8_1_48D1E0`, entrada `0x0048D1E0`.

Comportamento recuperado:
- Se a chave opcional não é fornecida, usa a string `CCLSW`.
- Percorre a entrada caractere por caractere.
- Obtém o caractere correspondente da chave, em ciclo.
- Aplica XOR aos códigos de caractere e converte o resultado de volta em caractere.
- Concatena os caracteres transformados na saída.

A variante em assembly mostra `Mid`, `Asc`, operação XOR e `Chr`, confirmando a transformação. O pseudocódigo também confirma o padrão de chave opcional.

**Contrato que pode ser implementado em teste offline:** transformação reversível de bytes/caracteres com chave cíclica, desde que a mesma codificação e a semântica VB6 de caracteres sejam preservadas. Ainda é necessário confirmar comportamento com caracteres fora do ASCII e comprimento/normalização da chave.

## 2. Modulo11 — dígito verificador

Rotina `Proc_8_5_48F850`, entrada `0x0048F850`.

Comportamento recuperado:
1. Define o índice inicial de processamento no comprimento da entrada.
2. Percorre a string da direita para a esquerda.
3. Converte cada caractere em número e multiplica pelo peso atual.
4. Soma os produtos.
5. Decrementa o peso, reiniciando em 2 após alcançar 9.
6. Calcula o resto da soma por 11 e subtrai esse resto de 11.
7. Se o resultado for maior que 9, igual a 0 ou igual a 1, retorna o caractere especial armazenado no global `0x004185A8`; nos demais casos, formata o resultado como dígito.

A sequência observável confirma pesos cíclicos de 2 a 9 e a exceção para 0, 1 e valores acima de 9. O caractere especial está em uma referência global; não deve ser substituído por '0', 'X' ou outro valor presumido.

**Limite:** a rotina usa conversões VB6 `Val/CStr/CInt`; comportamento de entrada inválida, espaços, sinal, decimais e overflow precisa ser caracterizado por testes de compatibilidade antes de codificar a versão nova.

## 3. GetIdentKey — chave constante

Rotina `Proc_8_6_48FEA0`, entrada `0x0048FEA0`.

- Constante recuperada: `766578846583`.
- Percorre a constante em pares de dois dígitos.
- Converte cada par para inteiro e depois para caractere.
- Resultado literal dos pares decimais: `76, 65, 78, 84, 65, 83`, que correspondem a `LANTAS` em ASCII.

O texto resultante é confirmado pela operação `Chr(CLng(Mid(...)))`. Isso documenta a transformação, mas não estabelece por si só a função de segurança ou o uso posterior da chave. O valor deve permanecer restrito à documentação técnica do projeto e não ser tratado como segredo criptográfico forte.

## 4. StrZero

Rotina `Proc_8_4_48F4B0`, entrada `0x0048F4B0`.

A operação central é `Format$(arg_C, String$(arg_10, global_0041CCE8))`. Portanto, o preenchimento é conduzido por uma máscara formada pela repetição do caractere global `0x0041CCE8`, e não por uma constante presumida. Para valores numéricos inteiros, o comportamento é compatível com formatação de largura fixa; a máscara exata e os casos negativos/decimais dependem do caractere global e da semântica VB6.

## 5. GeraSenhaMetaNEW — partes confirmadas, algoritmo ainda incompleto

Rotina `Proc_8_3_48DDD0`, entrada `0x0048DDD0`.

A leitura das duas representações confirma:
- Extrai segmentos da entrada em posições fixas, incluindo posições 1–4, 9–10 e 11–12.
- Converte partes em inteiros e realiza operações de soma/diferença.
- Aplica normalizações com `IIf`, limites e preenchimento via `StrZero`.
- Chama `Modulo11` em uma etapa intermediária.
- Constrói uma string intermediária `var_78` por processamento em blocos e transforma pares de dígitos em dígitos de saída.
- A montagem final concatena somas de dígitos de posições específicas com segmentos intermediários repetidos.

A saída reconstruída no bloco final tem composição explícita: primeiro dígito = soma das posições 1 e 2 reduzida ao último dígito; segundo = soma das posições 3 e 4 reduzida ao último dígito; em seguida inclui posições 5–8, soma das posições 9 e 10, repete os segmentos intermediários e termina com a soma das posições 11 e 12 reduzida ao último dígito.

**Não aprovada para implementação definitiva:** há operações com arrays locais, índices e variáveis que o descompilador degradou; algumas expressões de comparação e aritmética não são confiáveis no pseudocódigo. A rotina ainda exige validação com o fluxo x86 completo e vetores de saída conhecidos, sem tentar adivinhar os valores ausentes.

## 6. Testes de compatibilidade propostos

Criar projeto de teste sem conexão a banco e com vetores sintéticos:
- CRIPTO: chave padrão, chave explícita, entrada vazia, chave vazia, comprimento maior que a chave, ida e volta XOR.
- Modulo11: comprimentos variados, pesos 2–9, resultados de resto 0/1/2/10, entrada não numérica, overflow e strings com espaços.
- GetIdentKey: validar os seis pares e o texto ASCII.
- StrZero: zero, valores menores/maiores que a largura, negativos, decimais e máscara.
- GeraSenhaMetaNEW: entradas de 12 caracteres, datas de virada de mês/ano, limites numéricos, dígitos não numéricos e comparação com vetores observados do binário.

Não consultar nem atualizar `_TabCod` em banco real. A integração com `SenhaMes` exige banco descartável com dados sintéticos e confirmação do contrato ADO.

## 7. Resultado

**Confirmado por leitura de instruções e pseudocódigo:** XOR cíclico em CRIPTO, pesos 2–9 e módulo 11 em Modulo11, decodificação decimal em GetIdentKey, formatação por máscara em StrZero.

**Parcial:** estrutura de GeraSenhaMetaNEW e composição final da string.

**Ainda pendente:** significado e conteúdo de globals, vetores de referência, semântica completa de entrada inválida, chamadas COM/ADO e validação dinâmica em ambiente isolado.

Nenhum executável, DLL, banco de dados, Registro ou instalação original foi modificado.
