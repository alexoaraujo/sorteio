# Análise incremental — GeraSenhaMetaNEW (REV33)

Data: 2026-12-21

## Escopo
Análise estática do executável `Sorteio/Sorteio.exe` (PE32, image base 0x400000), correlacionada com `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`. Esta nota complementa o BAS; não substitui nem altera pseudocódigo cuja reconstrução ainda contém variáveis/expressões corrompidas.

## Confirmações adicionadas

### Vetores
- Em 0048DE20 e 0048DE31 são declarados dois arrays locais de 20 inteiros: `var_40(19)` e `var_5C(19)`.
- O laço 0048E0A4–0048E20D extrai segmentos de dois caracteres da entrada, converte-os para inteiro e alimenta uma estrutura indexada. Há um ramo especial quando o valor do segmento é zero e uma condição de limite envolvendo 9.
- O laço 0048E725–0048E867 grava inteiros em estrutura indexada e incrementa o valor de peso. O valor inicial visível é 2 e o teste de limite é 9.
- Ainda não foi provado qual dos dois descritores corresponde a cada endereço-base nativo; por isso, a associação nominal entre `var_40`/`var_5C` e os ponteiros em [ebp-50h]/[ebp-34h] permanece provisória.

### Multiplicação
Em 0048E94B–0048E96F, os índices são carregados de [ebp-20h] e [ebp-1E4h], os ponteiros-base de [ebp-50h] e [ebp-34h], e os elementos de 16 bits são multiplicados:
`imul cx,[esi+eax*2]`.
O produto é salvo em [ebp-0ACh]. Isso comprova multiplicação de elementos dos dois vetores, mas não determina sozinho a regra completa de indexação nem a fórmula final.

### Acumulação numérica
Os blocos 0048EA31–0048EB5B, 0048EB5F–0048ED0C, 0048ED10–0048EEA9 e 0048EEF0–0048F0EF repetem o padrão:
1. extração de fragmentos por `rtcMidCharVar`;
2. conversão de BSTR para valor numérico por `rtcR8ValFromBstr`;
3. carregamento dos dois valores em registradores x87;
4. soma em ponto flutuante (`dc 85 ...`, instrução x87 FADD);
5. armazenamento do resultado intermediário em [ebp-14h].

A leitura estática mostra grupos de extração nas posições 1–2, 3–4, 5 e 9–10, e 11–12 da string/variável de origem conforme os argumentos preparados para Mid$. A atribuição exata de cada argumento a `arg_C` ou ao buffer temporário deve ser conferida com os VARIANTs da chamada, pois o BAS REV32 tem expressões de pilha mal reconstruídas. Não assumir ainda uma fórmula fechada baseada apenas nesses offsets.

## Estado de confiança
- Dois arrays de 20 inteiros: confirmado pela declaração BAS.
- Extração em blocos de dois caracteres e conversões: confirmado.
- Pesos iniciando em 2 e limite 9: confirmado no fluxo nativo.
- Multiplicação entre elementos dos arrays: confirmado.
- Soma x87 de pares numéricos e armazenamento em acumulador intermediário: confirmado pelo padrão de instruções.
- Identidade exata dos arrays, indexação completa, significado do acumulador e resultado final: pendentes.

## Próximas verificações
1. Mapear SAFEARRAY/VARIANT descriptors para identificar definitivamente os dois vetores e seus índices.
2. Resolver a origem dos argumentos de Mid$ nos quatro grupos x87.
3. Rastrear [ebp-14h] até a validação Modulo11 e a saída da rotina.
4. Encontrar os call sites de GeraSenhaMetaNEW e provar se recebem diretamente o campo `Ultimo` de `_TabCod`.
5. Só então implementar uma reprodução e testar contra valores conhecidos; nenhum valor de senha deve ser considerado recuperado sem comparação independente.
