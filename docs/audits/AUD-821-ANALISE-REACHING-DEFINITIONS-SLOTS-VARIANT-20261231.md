# AUD-821 — Análise estática de reaching definitions dos slots VARIANT

Data: 2026-12-31  
Branch: `reconstruction/vb6-source-parser-20261230`  
Fonte: `PE_MAP_A_3.txt`, blob SHA-1 `9ba3bf684baa6ad6703d36af49556887785a3179`.  
Entradas: AUD-817 slots blob `ddd5a08e8985dd307b6ec8d4f8eadc6292704f02`; AUD-818 associação procedimento blob `a54d5efbcd848d8ff5e11018ab7f0db3e2415294`.

## Escopo e método

Foi construída uma aproximação de CFG para os 14 intervalos rotulados do dump, usando limites de instrução presentes no próprio dump, alvos relativos reconhecidos para `EB`, `70–7F`, `E9` e `0F 80–8F`, e fallthrough condicional. A análise de reaching definitions é intraprocedural, por slot EBP-relative, com gen/kill para stores diretos reconhecidos: `C7 /0` imediato, `89 /r` registrador 32-bit e `88 /r` registrador 8-bit. Para cada callsite, as definições são as que chegam por qualquer predecessor no CFG, mais as escritas anteriores dentro do bloco.

O CSV apresenta cada um dos 253 argumentos, o slot e as definições diretas que alcançam o callsite sob esse CFG. Os endereços das definições são VAs. Imediatos são bytes little-endian, sem interpretação automática como VARTYPE.

## Resultado

- Procedimentos rotulados analisados: **14**.
- Call sites: **51**.
- Blocos básicos construídos: **721**.
- Alvos relativos de salto reconhecidos: **488**; **4** alvos não coincidiram com um endereço de instrução disponível no dump.
- Slots/argumentos: **253**.
- Um store direto alcança: **80**.
- Múltiplos stores diretos alcançam: **0**.
- Nenhum store direto reconhecido alcança: **173**.
- Imediatos entre casos com exatamente uma definição: `0a000000`: 69; `08000000`: 8; `09000000`: 3.
- Definição única por registrador: 0.

| Resultado | Argumentos |
|---|---:|
| Uma definição direta | 80 |
| Múltiplas definições possíveis | 0 |
| Sem definição direta reconhecida | 173 |
| **Total** | **253** |

## Limitações e interpretação

1. O resultado não é prova de tipo Variant. Mesmo um store imediato único só confirma a escrita direta no slot e sua alcançabilidade no CFG aproximado; o valor pode representar VARTYPE, flags ou outro campo, e a posição/semântica do Variant deve ser correlacionada com o layout e os demais writes.
2. Definições de registrador são identificadas como stores, mas o valor do registrador não é propagado; portanto não se infere conteúdo.
3. Stores por ponteiro, aliases, cópias de blocos, inicialização por helpers/runtime, efeitos de chamadas com endereços BYREF e efeitos interprocedurais não são modelados. Isso é especialmente importante porque os slots são passados a `__vbaFreeVarList` e outros helpers podem alterá-los.
4. O CFG cobre somente saltos relativos reconhecidos e alvos que coincidem com um endereço de instrução do dump. Saltos indiretos e destinos fora do intervalo rotulado não são resolvidos. Os intervalos usam os próximos rótulos nomeados como limite superior; não provam, isoladamente, a ausência de código sem rótulo.
5. O dump declara que spans entre labels não são decodificação independente. A análise usa as linhas existentes como fronteiras de instrução, sem redecodificar integralmente o PE; resultados devem ser tratados como evidência estática parcial, não como CFG binário certificado.
6. “Nenhuma definição direta” significa somente que nenhum store das três formas reconhecidas alcança o ponto. Não significa slot não inicializado.

## Conclusão

AUD-821 reduz a confiança indevida do critério “store anterior mais próximo”: para 253 argumentos, apenas 80 têm uma única definição direta alcançando o callsite sob o modelo estático adotado, 0 têm mais de uma, e 173 não têm definição direta reconhecida. Nenhum dos grupos autoriza, isoladamente, declarar um VARTYPE confirmado. A próxima etapa deve ampliar a análise para stores indiretos, cópias e efeitos de helpers, e validar os limites do CFG contra bytes PE/redecodificação independente.
