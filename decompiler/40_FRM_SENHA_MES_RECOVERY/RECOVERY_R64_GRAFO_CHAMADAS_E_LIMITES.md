# RECOVERY R64 — grafo de chamadas estáticas de basSenhaMes

Data: 2026-12-23  
Base: `decompiler`  
Fonte: `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas`  
Blob SHA: `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c`  
Método: inventário textual de instruções `call VA` que apontam diretamente para uma das sete entradas catalogadas em R63.

## 1. Escopo e segurança

Este relatório registra somente fronteiras, endereços de chamadas diretas e relações entre procedimentos. Não descreve a transformação de autorização, não reproduz valores ou fórmulas, não gera nem valida credenciais e não automatiza tentativas.

O arquivo é um export desassemblado, não fonte VB6 original. As contagens abaixo incluem somente chamadas diretas cujo destino aparece literalmente como VA no listing. Chamadas COM/vtable, IAT, dispatch indireto e outros fluxos não são contados como arestas internas diretas.

## 2. Fronteiras confirmadas no inventário

| Procedimento | Entrada | Retorno |
|---|---:|---:|
| `Proc_8_0_489B40` | `00489B40` | `0048D1D4` |
| `Proc_8_1_48D1E0` | `0048D1E0` | `0048D720` |
| `Proc_8_2_48D730` | `0048D730` | `0048DDC3` |
| `Proc_8_3_48DDD0` | `0048DDD0` | `0048F495` |
| `Proc_8_4_48F4B0` | `0048F4B0` | `0048F840` |
| `Proc_8_5_48F850` | `0048F850` | `0048FE8E` |
| `Proc_8_6_48FEA0` | `0048FEA0` | `004902B5` |

## 3. Arestas de chamada direta

| Chamador | Destino | Quantidade | Sites de chamada |
|---|---|---:|---|
| `Proc_8_0_489B40` | `Proc_8_6_48FEA0` | 1 | `00489BA8` |
| `Proc_8_0_489B40` | `Proc_8_1_48D1E0` | 16 | `0048A65F`, `0048A6A4`, `0048AA0D`, `0048AC58`, `0048AF36`, `0048B239`, `0048B73B`, `0048B76D`, `0048B83A`, `0048BA85`, `0048BD63`, `0048C066`, `0048C46B`, `0048C6B6`, `0048C994`, `0048CC97` |
| `Proc_8_0_489B40` | `Proc_8_4_48F4B0` | 8 | `0048A7DB`, `0048A7FE`, `0048ADA9`, `0048B0AC`, `0048BBD6`, `0048BED9`, `0048C807`, `0048CB0A` |
| `Proc_8_0_489B40` | `Proc_8_2_48D730` | 3 | `0048A9D9`, `0048B806`, `0048C437` |
| `Proc_8_2_48D730` | `Proc_8_3_48DDD0` | 1 | `0048D794` |
| `Proc_8_3_48DDD0` | `Proc_8_5_48F850` | 1 | `0048E278` |

**Total:** 30 chamadas diretas reconhecidas pelo padrão do listing. A contagem foi reconciliada com os sites: 16 chamadas para `Proc_8_1`, 8 para `Proc_8_4`, 3 para `Proc_8_2`, uma para `Proc_8_6`, uma para `Proc_8_3` e uma para `Proc_8_5`.

## 4. Leitura estrutural permitida

- `Proc_8_0` é o principal concentrador de chamadas diretas para os helpers catalogados.
- `Proc_8_2` possui uma chamada direta para `Proc_8_3`.
- `Proc_8_3` possui uma chamada direta para `Proc_8_5`.
- `Proc_8_6` e `Proc_8_4` não apresentaram chamadas diretas de saída para as outras seis entradas no padrão pesquisado.
- O grafo é parcial: não inclui chamadas indiretas, chamadas pela IAT, vtable, callbacks ou entradas acionadas externamente.

Essas relações não estabelecem por si só assinaturas VB6 de alto nível, tipos de parâmetros, ByRef/ByVal, subtipo Variant, retorno semântico ou equivalência de comportamento.

## 5. Pendências e próximo gate

1. Recontar automaticamente sites e destinos por parsing de instruções, mantendo o texto original e os endereços de origem.
2. Recuperar, para cada aresta, o contexto de preparação da pilha e a limpeza no retorno; não inferir tipos sem call-frame e uso do retorno.
3. Separar chamadas diretas internas das chamadas COM/IAT/vtable e das chamadas externas.
4. Vincular cada procedimento a seus callers fora do módulo antes de afirmar que o grafo está completo.
5. Manter qualquer rotina de autorização fora de uma implementação operacional; avançar somente com documentação estrutural, UI e testes sintéticos não sensíveis.

## 6. Resultado

O grafo direto parcial entre as sete entradas foi extraído do export com endereços de call sites. A revisão não fecha assinaturas de alto nível nem equivalência funcional. A lista de sites foi reconciliada com a contagem por destino; a extração permanece limitada a chamadas diretas explícitas.

## 7. Continuação estrutural

O inventário de sites de chamada e cleanup da pilha foi aprofundado em [RECOVERY_R65_CALLFRAME_INVENTORY.md](RECOVERY_R65_CALLFRAME_INVENTORY.md). R65 registra 30 chamadas diretas entre as sete entradas, sem inferir tipos VB6 nem lógica de autorização.
