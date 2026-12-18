# AUD-15 — SQLOLEDB: LISTAS TIPADAS, CÓPIA DE DESCRITORES E BITMAPS

Data: 18/12/2026  
Branch: `decompiler`  
HEAD-base verificado: `b5a651218ecf3fcba18ba8edf651d4208ac707d0`  
Artefato de análise: workflow `50333321646`, artifact `17243537458`  
DLL SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
ZIP SHA-256: `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`

## 1. Escopo e preservação

Este relatório aprofunda os helpers chamados pelo destrutor compartilhado `FUN_7537c45c`, o mecanismo de lista de descritores ligado aos registros stride `0x28`, o bitmap gerenciado por `FUN_753cbde5` e os construtores/copiadores associados.

O artefato foi baixado novamente do GitHub e extraído em diretório temporário. Os hashes recalculados coincidem com os valores registrados acima. Não houve execução da DLL, ativação COM, alteração de Registro, conexão SQL ou modificação de binários/checkpoints.

## 2. Lista tipada: FUN_753cdccc, FUN_753cdf1a e FUN_753cdce9

### 2.1 Estrutura de lista

`FUN_753cdccc` percorre uma lista encadeada cujo ponteiro inicial está no primeiro DWORD do objeto de lista. Para cada nó:

1. chama `FUN_753cdf1a` para liberar payloads conforme o discriminador do nó;
2. chama `FUN_753cdce9` para desassociar o nó da lista, finalizar o campo COM/variant e liberar o próprio nó;
3. continua até o ponteiro inicial ficar nulo.

`FUN_753cdce9` implementa a remoção de uma lista duplamente encadeada:

- nó anterior em `node+0x30`;
- nó seguinte em `node+0x34`;
- atualiza o elo `next` do anterior e o elo `prev` do seguinte;
- se não houver anterior nem seguinte, zera a cabeça da lista;
- executa `Ordinal_9(node+0x20)`;
- libera o nó por `FUN_75371c71`;
- decrementa o contador em `list+0x08`.

Conclusão: trata-se de uma lista duplamente encadeada com contador e payload discriminado por tipo. O nome funcional “lista tipada de descritores” é descritivo desta reconstrução, não nome original do fornecedor.

### 2.2 Política de liberação por tipo

`FUN_753cdf1a` consulta o discriminador `node[4]` e chama o método Free do alocador `DAT_753e2494` (slot `+0x14`) nos seguintes casos:

| Discriminador | Comportamento de liberação observado |
|---:|---|
| 0 | libera `node[5]` |
| 2 | libera `node[5]` |
| 3 | libera `*node` e depois `node[5]` |
| 4 | libera `*node` |
| 1, 5, 6 | retorna sem liberar esses campos |

O método de liberação é chamado por meio da vtable do objeto apontado por `DAT_753e2494`. O contexto anterior identifica esse ponteiro como alocador OLE/COM obtido separadamente; não confundir com o heap manager privado `DAT_753e24b8`.

### 2.3 Política de cópia por tipo

`FUN_753cdf59(dst, src)` copia um descritor de acordo com `src[4]`:

| Tipo | Cópia observada |
|---:|---|
| 0 | copia campos iniciais e faz cópia profunda da string UTF-16 em `src[5]` |
| 1 | cópia dos campos iniciais e ponteiro `src[5]` (shallow) |
| 2 | copia campos iniciais e faz cópia profunda da string UTF-16 |
| 3 | aloca 16 bytes para payload, copia quatro DWORDs e duplica a string UTF-16 |
| 4 | aloca 16 bytes para payload e copia quatro DWORDs; copia também `src[5]` |
| 5 | cópia dos campos iniciais e ponteiro `src[5]` (shallow) |
| 6 | copia os quatro campos iniciais, sem copiar `src[5]` |

Falhas de alocação nos tipos 0/2/3/4 retornam `0x8007000e` quando aplicável. Tipos não contemplados pelo switch retornam `1`.

Essa tabela explica por que o destrutor não pode liberar os mesmos campos de todos os nós: a propriedade/posse dos payloads varia conforme o discriminador.

## 3. Relação com os registros stride 0x28

`FUN_75371f92` procura um descritor por identificador dentro do grupo indicado:

1. grupo de destino localizado em `this+0x0c + group*0x0c`;
2. descritores de origem localizados na estrutura de grupos em `this+0x08 + group*0x10`;
3. busca compara o primeiro DWORD de cada item do vetor;
4. o registro de destino selecionado tem stride `0x28`;
5. se a atualização exige estado composto, o método cria uma lista de 12 bytes com `FUN_753cdcbf` e a preenche por `FUN_753cddc6`;
6. antes de substituir uma lista existente, chama `FUN_753cdccc` e libera o cabeçalho da lista;
7. consulta o descritor sentinela por `FUN_753cde1d(..., &DAT_753d8770)`;
8. atualiza o estado/flags do registro de destino e encaminha a conversão de valor por `Ordinal_10`.

Isto estabelece uma relação direta entre:
- registro de destino stride `0x28`;
- lista tipada de nós stride interno `0x38` (campos usados até `+0x34`);
- discriminadores 0–6;
- comparador/sentinela do AUD-13;
- rotina de desmontagem do AUD-14.

A lista ligada é um subobjeto do descritor do registro, não deve ser confundida com a tabela externa de grupos stride `0x0C).

## 4. Construção e cópia do objeto de grupos: FUN_7537178d

A função `FUN_7537178d(this, source)` confirma o layout de um objeto de configuração de grupos:

- `this+0x04`: número de grupos;
- `this+0x08`: ponteiro para metadados de grupos, stride `0x10`;
- `this+0x0C`: vetor de descritores de grupo, stride `0x0C`;
- `this+0x20`: largura/quantidade de posições por grupo usada no cálculo do bitmap;
- `this+0x24` e `this+0x28`: duas áreas de bitmap/alocação com tamanho `this+0x20 * group_count * 4`;
- cada descritor de grupo contém vetor de IDs e vetor de registros stride `0x28).

A função usa o alocador privado `DAT_753e24b8` para reservar essas áreas e chama `FUN_75371a97` para inicialização. No caminho de construção inicial, percorre os itens da origem e materializa registros quando flags do descritor incluem a máscara `0x08000400`. No caminho de cópia, duplica os IDs e chama `FUN_753768c6` para copiar os descritores e suas listas tipadas.

A rotina conta também grupos com uma flag específica no descritor de origem. Não atribuir significado funcional de domínio à flag sem documentação externa.

## 5. Bitmap: FUN_753cbde5 e chamador FUN_753cbdbf

`FUN_753cbde5(this, row, bit)` calcula o DWORD do bitmap em:

`this+0x24 + (this+0x20 * row * 4) + ((bit >> 5) * 4)`

e limpa o bit `bit & 31`.

`FUN_753cbdbf(this, reset)` chama `FUN_7537178d(this, NULL)` para construir/inicializar o objeto. Se `reset != 0`, chama `FUN_753cbde5(this, 0, 0)`, limpando o bit zero da primeira linha.

O corpo confirma operação de limpeza de bit; o significado semântico do bit zero depende do chamador e não é inferido neste relatório.

## 6. Produtores e consumidores de FUN_7537346a

`FUN_7537346a(this, source, flags, kind)`:

- grava `flags` em `this+0x2c`;
- grava `kind` em `this+0x90`;
- chama `FUN_7537178d(this, source)`;
- se a cópia/construção for bem-sucedida e houver origem, copia 0x54 bytes de `source+0x34` para `this+0x34`;
- copia também os DWORDs em `source+0x88` e `source+0x8c`.

`FUN_75373360` é um consumidor que chama `FUN_7537346a` para subobjeto em `this+0x10c`, com origem `this` e um parâmetro de tipo. Depois, inicializa outra estrutura e prossegue com a configuração de estado.

O índice de pseudocódigo contém outros chamadores de `FUN_7537346a`: `FUN_75373db1`, `FUN_7537426a`, `FUN_7538d4ae`, `FUN_7538d4e6`, `FUN_7538d518`, `FUN_753a87bb`, `FUN_753b241a`, `FUN_753b5174`, `FUN_753be05a`, `FUN_753c10ac` e `FUN_753c14f0`. A lista é de chamadores diretos no corpus de pseudocódigo, não prova que todos usem a mesma semântica de domínio.

## 7. Tabela DAT_753d8870

O dump da seção `.rdata` no endereço virtual `0x753d8870` contém oito DWORDs:

`0x753d83f8, 4, 0x753d8830, 0, 0x75378afe, 0x7537956e, 0x7537c0b7, 0x7537dd1b`.

O slot `+0x3c` documentado no AUD-13 retorna ponteiro para esse bloco e valores escalares `1` e `2`. A área contém dois registros de 16 bytes. O primeiro aparenta ser registro de dados com ponteiros/constantes; o segundo contém quatro endereços executáveis. Sem recuperar os consumidores indiretos desses registros, não atribuir nomes de interface ou significado de negócio.

## 8. Matriz de confiança

| Conclusão | Confiança | Evidência |
|---|---|---|
| Lista duplamente encadeada com contador | Alta | `FUN_753cdce9` atualiza prev/next e contador |
| Payload liberado por discriminador | Alta | switch explícito em `FUN_753cdf1a` |
| Cópia profunda vs rasa varia por tipo | Alta | `FUN_753cdf59` |
| Lista tipada é subobjeto de registro stride 0x28 | Alta | `FUN_75371f92` e `FUN_753cddc6` |
| Grupos externos stride 0x0C e metadados stride 0x10 | Alta | `FUN_7537178d` e `FUN_75371f92` |
| Bitmap é endereçado por linha e índice de bit | Alta | `FUN_753cbde5` |
| Significado de negócio do bit zero | Pendente | Consumidores sem contrato externo |
| Semântica dos dois registros em DAT_753d8870 | Pendente | Chamadores indiretos não identificados |

## 9. Próximo marco — REV32-BQ-R12

1. Rastrear todos os chamadores diretos de `FUN_75371f92` e mapear o contrato dos parâmetros de atualização.
2. Identificar os produtores de descritores com tipos 0–6 e verificar a posse dos payloads.
3. Recuperar os chamadores indiretos dos dois registros em `DAT_753d8870`.
4. Mapear o papel dos bitmaps `this+0x24` e `this+0x28` e identificar quem consulta cada um.
5. Correlacionar a máscara `0x08000400` com as tabelas estáticas e flags dos consumidores.
6. Não promover nomes de negócio sem evidência adicional.

## 10. Reprodutibilidade

- Artefato ZIP baixado novamente do GitHub Actions.
- ZIP SHA-256: `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`.
- DLL SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.
- Fonte: pseudocódigos Ghidra e bytes PE contidos no artifact `17243537458`.
- Nenhum arquivo binário ou checkpoint foi modificado.
