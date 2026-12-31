# AUD-819 — Rastreamento inicial de writes diretos nos slots VARIANT

Data: 2026-12-31  
Branch: `reconstruction/vb6-source-parser-20261230`  
Fonte: `PE_MAP_A_3.txt`, blob SHA-1 `9ba3bf684baa6ad6703d36af49556887785a3179`  
Inventário: `DE_FREEVARLIST_VARIANT_SLOTS.csv`, blob SHA-1 `ddd5a08e8985dd307b6ec8d4f8eadc6292704f02`  
Escopo: análise estática dos bytes de instruções; nenhum binário executado ou carregado.

## Método

Foi implementado um decodificador restrito para instruções x86 `C7 /0` com operando de memória baseado em EBP (`mod=01/10, r/m=101`), incluindo prefixo `66` para imediato de 16 bits. Foram reconhecidos 890 stores diretos desse formato no dump. Para cada um dos 253 argumentos de `__vbaFreeVarList`, foi procurado o store direto mais próximo, anterior ao callsite, que escreva no mesmo deslocamento EBP-relative e dentro do procedimento identificado em AUD-818.

## Resultado quantitativo

- Argumentos examinados: **253/253**.
- Argumentos com store direto anterior encontrado: **151**.
- Sem store direto desse padrão no intervalo pesquisado: **102**.
- Deslocamentos procedimento/slot representados: **89**.

| Imediato DWORD observado | Ocorrências de argumento |
|---|---:|
| `0x8` | 12 |
| `0x9` | 2 |
| `0xA` | 133 |
| `0xB` | 4 |
| `unresolved` | 102 |

## Interpretação cautelosa

Os immediatos `0x8`, `0x9`, `0xA` e `0xB` coincidem com valores usuais de VARTYPE (`VT_BSTR`, `VT_DISPATCH`, `VT_ERROR`, `VT_BOOL`). Também surgem `0x8003` e `0x4007`, cujos bits são compatíveis com flags de ARRAY/BYREF combinadas a tipos Variant. Isso é uma correspondência de codificação, não uma prova de que cada store seja a definição que alcança o call: o algoritmo escolhe o store mais próximo por endereço, sem resolver CFG, dominância, saltos, exceções ou aliases. A tabela mantém os immediatos como evidência bruta e não promove automaticamente esses candidatos a tipo confirmado.

A ausência de store C7 não significa ausência de inicialização: o slot pode ser escrito por MOV de registrador, helper runtime, cópia de Variant, inicialização de bloco, ou outro padrão ainda não decodificado.

## Artefato complementar

`DE_FREEVARLIST_SLOT_NEAREST_DIRECT_STORES.csv` — uma linha por argumento, preservando callsite, índice, deslocamento, endereço do store mais próximo, imediato e bytes crus. O status de todas as linhas é `nearest_prior_store_not_path_proven`.

## Próxima etapa

Expandir o decodificador para stores MOV de registrador/memória, LEA e chamadas de helpers Variant; construir CFG por procedimento e resolver reaching definitions por bloco básico. Só então promover VARTYPE candidato a confirmado. Não atribuir nomes de variáveis VB6 a offsets de frame.
