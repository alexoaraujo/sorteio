# AUD-14 — SQLOLEDB: DESTRUTORES COMPARTILHADOS E MÉTODOS PADRÃO IMALLOC

Data: 18/12/2026  
Branch: `decompiler`  
HEAD-base: `bcb610342df805e12563f842aecb984c292b6947`  
Artefato: `SQLOLEDB.DLL`  
SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
Workflow: `50333321646` — Artifact ID `17243537458`

## 1. Escopo

Este documento complementa AUD-11, AUD-12 e AUD-13 com a leitura do pseudocódigo recuperado de `FUN_7537c45c`, seus chamadores e os três slots padrão da vtable `IMalloc` em `0x753d87e0`.

A fonte foi o pseudocódigo Ghidra 12.2 já armazenado no artefato do workflow, confrontado com os bytes do PE para os métodos curtos. O pseudocódigo é saída de descompilação, não código-fonte original.

Análise estática somente. Não houve execução da DLL, ativação COM, acesso ao Registro ou conexão SQL.

## 2. FUN_7537c45c — desmontagem compartilhada

Pseudocódigo disponível: intervalo `0x7537c45c–0x7537c505`.

A rotina começa substituindo o primeiro DWORD do objeto por `PTR_FUN_753d9f10`. Em seguida, se `param_1[3]` não for nulo, percorre `param_1[1]` grupos com stride `0x0C`.

Para cada grupo:

1. O DWORD no início do registro é usado como quantidade de elementos.
2. O terceiro DWORD do registro fornece a base da área de elementos; a iteração começa em base + `0x18`.
3. Cada elemento ocupa `0x28` bytes.
4. O ponteiro no campo imediatamente anterior à posição atual (offset `-4`, equivalente a `+0x14` dentro do elemento) é testado.
5. Se não nulo, chama `FUN_753cdccc` e depois `FUN_75371c71` sobre esse ponteiro.
6. Chama `Ordinal_9` sobre o endereço do elemento em cada iteração.
7. Ao terminar o grupo, libera os ponteiros nos offsets `+0x04` e `+0x08` do registro de grupo.

Depois de todos os grupos, libera a própria tabela de grupos. Por fim, libera os campos `param_1[9]`, `param_1[10]` e `param_1[5]`.

### Interpretação e limites

- A tabela externa tem stride `0x0C`; os elementos internos têm stride `0x28`.
- O método percorre e libera estruturas aninhadas, com tratamento especial de um ponteiro interno e de um campo por `Ordinal_9`.
- A rotina é um destrutor/limpador de estrutura composta, não uma simples liberação de um único bloco.
- O ordinal 9 é chamado em cada elemento. A identidade nominal desse ordinal não foi usada para inferir semântica adicional neste relatório.
- Não foi estabelecido o significado de negócio dos campos nem se todos os grupos representam propriedades de conexão.

## 3. Chamadores de FUN_7537c45c

O índice de pseudocódigo contém chamadas diretas confirmadas a partir de:

| Chamador | Comportamento visível |
|---|---|
| `FUN_753b439f` | Troca a vtable para `PTR_FUN_753d8808` e chama o limpador compartilhado |
| `FUN_7537d68f` | Desmonta subobjeto em `param_1 + 0x43` durante a finalização de objeto maior |
| `FUN_75389965` | Inicializa vtable `PTR_FUN_753d7da0`, define `param_1[1]=7` e chama o limpador |
| `FUN_7538940b` | Inicializa vtable `PTR_FUN_753d97f0` e chama o limpador |
| `FUN_753cbf63` | Inicializa vtable `PTR_FUN_753d9e60` e chama o limpador |
| `FUN_753cbf8a` | Inicializa vtable `PTR_FUN_753d9e88` e chama o limpador |
| `FUN_753cc990` | Executa o limpador; se bit 0 de parâmetro estiver ativo, libera o objeto via `FUN_75371c71` |

A reutilização em objetos com vtables distintas demonstra que `FUN_7537c45c` implementa uma rotina comum de desmontagem para uma família de estruturas relacionadas. Não demonstra, por si só, que todos esses objetos implementem a mesma interface COM pública.

## 4. Finalização do objeto associado à vtable IMalloc privada

A cadeia observada no AUD-12/AUD-13 fica mais precisa:

- Slot `+0x24`: `FUN_75389c89`, que chama `FUN_75389ca5` e, conforme o parâmetro de destruição, `FUN_75389cb2`.
- `FUN_75389ca5`: troca a vtable primeiro para `PTR_FUN_753d87e0` e depois para `PTR_LAB_753d87b8`.
- `FUN_75389cb2`: chama `FUN_75371ca1(DAT_753e2af8, objeto)`, liberando o bloco pelo heap manager interno.
- Slot `+0x28`: `FUN_753b4383`, que chama `FUN_753b439f` e, condicionalmente, `FUN_75371c71`.
- `FUN_753b439f`: troca a vtable para `PTR_FUN_753d8808` e chama `FUN_7537c45c`.
- `FUN_7537c45c`: desmonta a estrutura composta, percorrendo os grupos e liberando buffers e elementos associados.

A cadeia mostra dois caminhos distintos: liberação de um bloco pelo heap manager privado e desmontagem de uma estrutura composta com limpeza de seus membros. Não se deve fundir essas operações numa única função de destruição sem considerar o estado e a identidade do objeto.

## 5. Métodos padrão da vtable — bytes x86

Os três endereços estavam presentes na tabela em AUD-12, mas sem corpo no manifesto de pseudocódigo. A desassemblagem direta dos bytes em `0x753b4d8e–0x753b4daa` permite caracterizá-los.

### Slot +0x18 — `0x753b4d8e` (GetSize)

Instruções:

- `or eax, 0xffffffff`
- `ret 0x8`

Resultado: retorna `0xffffffff` (valor `-1` em representação signed) independentemente do argumento, e limpa oito bytes de argumentos na pilha.

Interpretação: o método não fornece tamanho de alocação conhecido; retorna o sentinela `-1`.

### Slot +0x1C — `0x753b4d94` (DidAlloc)

Instruções:

- carrega o argumento em EAX;
- executa `neg eax`;
- executa `sbb eax,eax`;
- retorna limpando oito bytes da pilha.

Comportamento lógico: retorna `0` quando o argumento é zero e `0xffffffff` (signed `-1`) quando o argumento é diferente de zero.

Interpretação: o método retorna `0` para ponteiro nulo e `-1` (sentinela de resultado desconhecido na convenção de `IMalloc::DidAlloc`) para qualquer ponteiro não nulo. Não retorna `1` para confirmar alocação. Não há evidência de inspeção do cabeçalho ou de validação de pertencimento ao heap; portanto, não concluir que ele identifica a procedência real de qualquer ponteiro arbitrário.

### Slot +0x20 — `0x753b4d9f` (HeapMinimize)

Instruções:

- empilha `DAT_753e2af8`;
- chama `FUN_753b4eb5`;
- retorna limpando quatro bytes da pilha.

O wrapper encaminha para a rotina `FUN_753b4eb5`, já caracterizada no AUD-11 como percurso dos heaps e chamada de `HeapCompact` sob seção crítica, retornando o maior resultado observado.

## 6. Matriz de confiança

| Conclusão | Confiança | Evidência |
|---|---|---|
| `FUN_7537c45c` desmonta uma estrutura composta | Alta | Pseudocódigo e offsets/strides explícitos |
| A estrutura contém grupos stride 0x0C e elementos stride 0x28 | Alta | Laços e incrementos no pseudocódigo |
| A função é reutilizada por múltiplas classes/estruturas | Alta | Chamadas diretas em sete rotinas |
| GetSize retorna -1 | Alta | Bytes x86 diretos |
| DidAlloc retorna 0 para nulo e -1 (desconhecido) para não nulo | Alta | Bytes x86 e avaliação das flags |
| DidAlloc verifica a origem real do ponteiro | Não demonstrado | Não há leitura de cabeçalho/heap no corpo |
| HeapMinimize encaminha para FUN_753b4eb5 | Alta | Bytes x86 diretos |
| Os grupos representam as 19 propriedades de conexão | Não demonstrado | Strides e campos ainda não correlacionados |

## 7. Próximo marco — REV32-BQ-R11

1. Identificar o contrato dos dois registros em `DAT_753d8870` e a tabela `DAT_753d7660`, sem atribuir nomes de negócio prematuramente.
2. Examinar `FUN_753cdccc` e o papel do ponteiro armazenado em `elemento+0x14`.
3. Determinar a semântica dos campos liberados em `param_1[5]`, `param_1[9]` e `param_1[10]` por análise dos construtores e consumidores.
4. Verificar se os grupos stride `0x0C` compartilham layout com as estruturas do AUD-08; manter como hipótese até prova.
5. Examinar chamadores indiretos dos slots privados, com foco em vtables concretas e ajustes de ponteiro de subobjeto.
6. Preservar o binário e checkpoints originais.

## 8. Preservação

- DLL: 545.040 bytes; SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.
- ZIP: 2.853.953 bytes; SHA-256 `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`.
- Nenhum binário/checkpoint foi alterado.
- Nenhuma execução de código, ativação COM, alteração de Registro ou conexão SQL foi realizada.
