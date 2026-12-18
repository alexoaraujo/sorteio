# AUD-26 — SQLOLEDB: reconstrução dos cinco grupos de descritores e tabela de tokens

**Data:** 2026-12-18  
**Marco:** REV32-BQ-R22  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Método:** análise estática do pseudocódigo Ghidra 12.2 e leitura direta de bytes do PE em `.rdata`.  
**Escopo:** engenharia reversa e auditoria de software legado. Nenhuma execução do binário, ativação COM, alteração do Registro ou conexão a banco.

## 1. Correção explícita da contagem anterior

A primeira leitura de `DAT_753d9400` confundiu o segundo DWORD (quantidade) com o terceiro DWORD (flags). A contagem correta não é 269 entradas.

A estrutura tem cinco registros de 12 bytes, cada um no formato:

- DWORD +0x00: ponteiro para a lista de descritores;
- DWORD +0x04: quantidade de descritores;
- DWORD +0x08: flags do grupo.

A leitura dos cinco registros resulta em:

| Grupo | Lista | Quantidade | Flags |
|---|---:|---:|---:|
| 0 | `0x753d9198` | 21 (`0x15`) | `0x101` |
| 1 | `0x753d9248` | 21 (`0x15`) | `0x23` |
| 2 | `0x753d91f0` | 21 (`0x15`) | `0x11` |
| 3 | `0x753d92f8` | 22 (`0x16`) | `0x81` |
| 4 | `0x753d92a0` | 22 (`0x16`) | `0x43` |

**Total correto: 107 entradas de descritores em cinco grupos.** A contagem de 269 apresentada durante a exploração foi um erro de interpretação e fica formalmente substituída por esta matriz.

## 2. Como FUN_75376ae9 seleciona os grupos

`FUN_75376ae9(this, group)` calcula `group * 0x0c` e obtém:
- o ponteiro da lista em `(&PTR_DAT_753d9400)[group * 3]`;
- a quantidade em `(&DAT_753d9404)[group * 3]`.

Antes de processar os descritores, percorre os 36 registros da tabela interna, stride `0x28` (`36 * 0x28 = 0x5a0`), aplica `record+0x04 &= 0x7ff9` e zera `record+0x0c`.

Para cada descritor de 32 bits:
- `descriptor >> 20` seleciona o índice do registro (multiplicador de stride `0x28`);
- `descriptor & 0x30` é encaminhado como parâmetro de opções a `FUN_75387424` em determinados caminhos;
- os bits baixos `0x01`, `0x02`, `0x04` e `0x08` controlam ramos distintos do processamento;
- os bits intermediários restantes ainda não recebem nomes semânticos definitivos.

A rotina atualiza flags em `record+0x04`, o estado em `record+0x0c` e contadores de resultado no objeto em deslocamentos `+0x38..` relativos ao grupo selecionado.

## 3. Relação com a máscara +0x28 e os 36 índices

A tabela `DAT_753d9108` continua contendo 36 índices de bits. Ela é consumida por `FUN_75376bef`, que percorre os 36 registros de stride `0x28`. Quando `record+0x04 & 0x04` é verdadeiro, liga na linha zero do bloco `this+0x28` o bit correspondente ao índice da tabela e valida `record+0x0c == 7`.

Portanto, as duas dimensões ficam separadas:
- cinco grupos / 107 descritores de entrada: dirigem a atualização dos 36 registros por `FUN_75376ae9`;
- 36 índices: mapeiam os registros selecionados para bits da máscara de reconciliação `+0x28`.

A lista de 36 índices não é a lista de descritores de entrada e não deve ser somada às 107 entradas.

## 4. Reconstrução da tabela DAT_753d7660

A rotina `FUN_75371ab0` percorre `DAT_753d7660` até `0x753d7720`, com stride `0x10`: são **12 entradas de 16 bytes**, não uma tabela de triplas.

Cada entrada contém quatro DWORDs. A leitura direta do PE confirmou:

| # | DWORD 0 | Token (DWORD 1) | DWORD 2 | DWORD 3 |
|---:|---:|---:|---:|---:|
| 0 | `0x07` | `0x75cd` | `0x08` | `0x0610` |
| 1 | `0x09` | `0x75cf` | `0x08` | `0x0610` |
| 2 | `0x0b` | `0x75d1` | `0x0b` | `0x0610` |
| 3 | `0x0c` | `0x75d2` | `0x08` | `0x0610` |
| 4 | `0xe9` | `0x7617` | `0x08` | `0x0610` |
| 5 | `0x3b` | `0x75d4` | `0x08` | `0x0610` |
| 6 | `0x3c` | `0x75d5` | `0x03` | `0x0610` |
| 7 | `0xba` | `0x75dc` | `0x03` | `0x0610` |
| 8 | `0x40` | `0x75d9` | `0x02` | `0x0610` |
| 9 | `0xa0` | `0x75dd` | `0x08` | `0x0610` |
| 10 | `0x42` | `0x75db` | `0x03` | `0x0610` |
| 11 | `0x11c` | `0x75d3` | `0x03` | `0x0610` |

Os valores da coluna DWORD 0 são os identificadores testados pela lógica de exclusão. O DWORD 1 contém os tokens de propriedade. O DWORD 2 varia e permanece como metadado/código de tipo ainda não nomeado. O DWORD 3 é constante `0x610` nas 12 entradas.

## 5. Contrato de FUN_75371ab0

A função primeiro compara o GUID recebido com `DAT_753d8408`, usando `memcmp(..., 0x10)`. Somente se houver igualdade percorre as 12 entradas de `DAT_753d7660`.

Para cada entrada, verifica o bit `0x04` do byte no deslocamento `entry+0x0d`. Quando habilitado, usa o DWORD 0 como chave e limpa, no bitmap recebido em `param_2`, o bit de posição do índice corrente da tabela. A lógica preserva exceções explícitas, incluindo os valores `7`, `9`, `0x0b`-`0x0c`, `0x3b`, `0x3c`, `0x3e`, `0x40`, `0x42`, `0xa0`, `0xba` e `0xe9`, conforme os ramos da função.

A conclusão é que `DAT_753d7660` é uma tabela de 12 regras de filtro associadas a tokens de propriedade; não é a tabela dos 36 índices do bloco `+0x28), nem os cinco grupos de descritores.

## 6. Pendências

1. Resolver o significado semântico dos DWORDs intermediários dos descritores de grupo e o significado individual dos flags dos cinco grupos.
2. Associar os tokens `0x75cd`, `0x75cf`, `0x75d1`, `0x75d2`, `0x7617`, `0x75d4`, `0x75d5`, `0x75dc`, `0x75d9`, `0x75dd`, `0x75db` e `0x75d3` a nomes de propriedades/IDs, se houver metadados recuperáveis.
3. Identificar leitores finais da máscara `+0x28) após a sincronização.
4. Confirmar inicialização da região de `+0x24` além dos primeiros 16 bytes.
5. Completar a matriz de wrappers e GUIDs que chamam `FUN_75371ab0`.

## 7. Integridade e limites

SHA-256 do binário: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. O pseudocódigo é saída do Ghidra 12.2, não fonte original. Análise estática somente; binário, checkpoints e configurações originais permanecem intocados.
