# AUD-21 — SQLOLEDB: RECONCILIAÇÃO DE OWNERSHIP DOS BITMAPS E CORREÇÃO DA TABELA ESTÁTICA

Data: 18/12/2026  
Branch: `decompiler`  
HEAD-base verificado: `39838c9a281f1fd5409906f0ab8a731669dce6ba`  
Artefato reanalisado: workflow `50333321646`, artifact `17243537458`  
DLL SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## 1. Objetivo e método

R17 reabre as conclusões de R16 para separar estruturas que compartilham deslocamentos numéricos, confirmar os caminhos de escrita dos bitmaps e reconciliar os descritores de `DAT_753d7660`. A análise é estática: pseudocódigo Ghidra 12.2, desassemblagem x86 e leitura direta dos bytes da seção `.rdata`. Nenhum binário foi executado ou modificado; COM, Registro e SQL não foram acionados.

O hash da DLL reextraída coincide com o registrado em R16, confirmando que a análise usa o mesmo artefato.

## 2. Correção essencial: +0x24 não identifica sozinho um bitmap

Há mais de uma estrutura com campo no deslocamento `+0x24`. O significado depende do endereço-base e da classe/objeto que o possui.

### 2.1 Bitmap do objeto gerenciado por `PTR_FUN_753d6160`

Para a estrutura analisada por `FUN_7537178d`:
- `+0x04`: número de linhas;
- `+0x20`: largura em DWORDs;
- `+0x24`: ponteiro para o bitmap consultado pelo callback `0x75371f2e`;
- `+0x28`: ponteiro para o bloco paralelo.

`FUN_7537178d` aloca ambos os blocos com tamanho `rows * width * 4`. Em inicialização sem origem, zera `+0x28` por `FUN_75371a97` e chama o método virtual no slot +0x20 da vtable principal para inicialização do outro bloco. Na cópia, zera `+0x28` e copia a origem `+0x24` para o destino `+0x24`.

A cópia explícita de `+0x28` é feita por `FUN_753a7031`; ela copia o bloco inteiro e, em seguida, transfere `record + 0x0c) somente quando o valor de origem não é zero.

### 2.2 Setter `FUN_753b6c96`: estrutura distinta

`FUN_753b6c96` faz OR de um bit em `this + 0x24`, calculando a posição por `width * row + (index >> 5)`. Seu único chamador direto no pseudocódigo exportado é `FUN_753b6baa`.

`FUN_753b241a` chama `FUN_753b6baa` passando uma estrutura auxiliar em seu caminho de preparação. O argumento recebido pelo setter é, portanto, essa estrutura auxiliar, e não há evidência de que seja o mesmo objeto cujo bitmap é consultado por `0x75371f2e`.

Consequência: a afirmação de R16 de que `FUN_753b6c96` identifica o escritor positivo do bitmap `+0x24` do objeto principal era ampla demais. O que está comprovado é que ela escreve em um bitmap de outra estrutura auxiliar. Não se deve transportar essa autoria entre estruturas apenas pela coincidência do deslocamento.

## 3. Escritas comprovadas no bitmap principal

### 3.1 Inicialização e escrita indireta

`FUN_7537178d` aloca os blocos e, na inicialização sem origem, chama o método virtual da vtable principal no slot +0x20, passando o ponteiro `+0x24`. A rotina-alvo instalada nesse slot é `0x75371d4e`, que encaminha para o slot +0x08 da vtable do objeto referenciado por `this+4` e `+0x24`. O alvo final depende do objeto delegado; o stub `0x75371d4e` não contém a escrita em si.

Na cópia com origem, `FUN_7537178d` faz cópia explícita do bitmap de origem para `+0x24) do destino.

### 3.2 Limpeza de um bit

`FUN_753cbde5` limpa um bit no bitmap `+0x24` do objeto recebido. Seu chamador direto identificado é `FUN_753cbdbf`.

`FUN_753cbdbf(this, flag)`:
1. chama `FUN_7537178d(this, NULL)` para construir/inicializar os buffers;
2. se a construção for bem-sucedida e `flag != 0`, chama `FUN_753cbde5(this, 0, 0)`;
3. retorna sucesso.

O chamador encontrado é `FUN_753cb184`, que passa `(int)param_3) como flag. Assim, quando `param_3` é não nulo, o caminho remove o bit zero da linha zero após a inicialização.

### 3.3 Leitura

O callback `0x75371f2e` procura o descritor pelo identificador, grava o índice encontrado por out-param e lê o bit no bitmap `+0x24`. Ele retorna 1 se o bit estiver ligado e 0 se estiver desligado.

### 3.4 Estado dos escritores

| Operação | Rotina/caminho | Evidência |
|---|---|---|
| Alocação de +0x24 e +0x28 | `FUN_7537178d` | Aloca dois blocos de `rows * width * 4`. |
| Inicialização de +0x24 | despacho virtual slot +0x20 | Stub `0x75371d4e` encaminha para objeto delegado; alvo final ainda precisa ser resolvido. |
| Cópia de +0x24 | `FUN_7537178d` com origem | `memcpy` origem `+0x24` para destino `+0x24`. |
| Cópia de +0x28 | `FUN_753a7031` | `memcpy` integral do bloco paralelo. |
| Limpeza de um bit de +0x24 | `FUN_753cbde5` via `FUN_753cbdbf` | Limpa `row 0, index 0` quando a flag recebida é não nula. |
| Consulta de +0x24 | `0x75371f2e` | Testa o bit pelo índice do descritor. |
| Escrita positiva individual em +0x24 principal | Não confirmada | O setter `FUN_753b6c96` pertence a outra estrutura. |
| Escrita individual em +0x28 principal | Não localizada | Evidência disponível: alocação, zeragem e cópia. |

A inicialização positiva de `+0x24` não está encerrada: o stub virtual `0x75371d4e` precisa ser seguido até o objeto delegado. Portanto, não se conclui que o bitmap principal só possa ser limpo; a operação de inicialização ainda pode preencher bits por meio do despacho virtual.

## 4. Correção da tabela `DAT_753d7660`

A leitura direta dos 13 descritores de 16 bytes, a partir de `0x753d7660`, mostra os seguintes DWORDs:

| Índice | DWORD 0 (ID) | DWORD 1 | DWORD 2 | DWORD 3 |
|---:|---:|---:|---:|---:|
| 0 | `0x07` | `0x75cd` | `0x08` | `0x610` |
| 1 | `0x09` | `0x75cf` | `0x08` | `0x610` |
| 2 | `0x0b` | `0x75d1` | `0x0b` | `0x610` |
| 3 | `0x0c` | `0x75d2` | `0x08` | `0x610` |
| 4 | `0xe9` | `0x7617` | `0x08` | `0x610` |
| 5 | `0x3b` | `0x75d4` | `0x08` | `0x610` |
| 6 | `0x3c` | `0x75d5` | `0x03` | `0x610` |
| 7 | `0xba` | `0x75dc` | `0x03` | `0x610` |
| 8 | `0x40` | `0x75d9` | `0x02` | `0x610` |
| 9 | `0xa0` | `0x75dd` | `0x08` | `0x610` |
| 10 | `0x42` | `0x75db` | `0x03` | `0x610` |
| 11 | `0x11c` | `0x75d3` | `0x03` | `0x610` |
| 12 | `0x04` | `0x75f3` | `0x08` | `0x610` |

Em todas as entradas, o byte `+0x0d` é `0x06`; portanto, o teste `flags & 0x04` é satisfeito.

### 4.1 Efeito real do filtro `FUN_75371ab0`

A rotina percorre os 13 descritores, mas não limpa todos os bits. Para o conjunto observado:
- ID `0x04` (índice 12) satisfaz a condição de limpeza;
- os demais IDs são preservados pelos filtros de exclusão;
- em particular, `0x07`, `0x09`, `0x0b`, `0x0c`, `0x3b`, `0x3c`, `0x40`, `0x42`, `0xa0`, `0xba`, `0xe9` e `0x11c` não são limpos por esse caminho.

A conclusão de R16 de que nenhum dos 13 bits era limpo estava incorreta porque o ID `0x04` foi omitido da enumeração anterior. A correção é: o filtro limpa o bit do índice 12 para essa tabela e preserva os demais.

### 4.2 Interpretação dos outros campos

O segundo DWORD contém tokens numéricos como `0x75cd` e `0x75f3`; o terceiro contém valores de tipo/descritor; o quarto é `0x610`. Ainda não há prova suficiente para converter os segundos DWORDs em nomes de propriedades ou endereços absolutos. Permanecem como valores não resolvidos.

## 5. Reconstrução do callback `0x753cbe31`

O fluxo permanece confirmado:
1. inicializa oito bytes de saída com `0xff`;
2. percorre uma única entrada em `DAT_753d9e50`;
3. passa o GUID da entrada e a saída para `FUN_75371ab0`;
4. retorna zero.

O GUID da entrada é `c8b522bf-5cf3-11ce-ade5-00aa0044773d`; o GUID exigido por `FUN_75371ab0` é `c8b522bc-5cf3-11ce-ade5-00aa0044773d`. Como não coincidem, a chamada não percorre os descritores e não limpa o bit de índice 12. Neste callback, a saída permanece integralmente em `0xff`.

## 6. Resultado consolidado R17

- A autoria do setter `FUN_753b6c96` foi separada do bitmap principal; seu contexto é uma estrutura auxiliar inicializada pelo caminho de `FUN_753b241a`.
- Para o bitmap principal `+0x24), estão confirmados alocação, cópia, leitura e limpeza condicional do bit zero.
- A inicialização de `+0x24` passa por despacho virtual no slot +0x20; o stub `0x75371d4e` ainda precisa ser seguido até o destino final.
- Para `+0x28), permanecem comprovadas alocação, zeragem e cópia; nenhum setter individual foi localizado.
- A tabela estática tem 13 entradas; a entrada de índice 12, ID `0x04`, estava ausente da lista R16.
- `FUN_75371ab0` limpa somente o bit de índice 12 nessa tabela, e não zero bits.
- O callback `0x753cbe31` não ativa esse filtro devido à incompatibilidade dos GUIDs.

## 7. Pendências R18

1. Resolver o destino virtual do slot +0x08 do objeto delegado chamado por `0x75371d4e`, para identificar o inicializador/escritor positivo do bitmap principal `+0x24`.
2. Seguir todos os caminhos de cópia e comparar se `+0x28` representa estado derivado, cache ou plano paralelo; não atribuir semântica antes de identificar consumidores.
3. Resolver os segundos DWORDs `0x75cd..0x7617` por referências cruzadas em tabelas e strings, sem inferir nomes.
4. Identificar o papel do terceiro DWORD dos descritores e confirmar se codifica tipo VARIANT, classe de propriedade ou outro atributo.
5. Completar a correlação dos sete caminhos de wrapper de `FUN_75371ab0` com seus GUIDs e blocos de saída, verificando cada tabela e não apenas os nomes dos endereços.

## 8. Limites

Esta revisão corrige duas conclusões de R16 sem alterar os artefatos anteriores: (a) o setter positivo encontrado pertence a uma estrutura auxiliar distinta; (b) o descritor ID `0x04` foi omitido da listagem e é o único dos 13 IDs que tem seu bit limpo por `FUN_75371ab0`. Os nomes semânticos dos campos e propriedades permanecem pendentes até haver evidência direta.
