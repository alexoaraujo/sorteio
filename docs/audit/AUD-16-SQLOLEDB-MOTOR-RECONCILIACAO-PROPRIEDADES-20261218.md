# AUD-16 — SQLOLEDB: MOTOR DE RECONCILIAÇÃO DE PROPRIEDADES E ESTADOS

Data: 18/12/2026  
Branch: `decompiler`  
HEAD-base: `dfba17dd5f44aaba40c3a41ef6062046e0f3780b`  
Artefato: workflow `50333321646`, artifact `17243537458`  
DLL SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## 1. Escopo

Esta etapa identifica o consumidor direto de `FUN_75371f92` e reconstrói o fluxo de comparação/atualização de descritores. Foram examinados os pseudocódigos `FUN_75371dbf`, `FUN_75371f92`, `FUN_753768c6`, `FUN_753cdd7e`, `FUN_753cddc6`, `FUN_753cdf59`, `FUN_753cdccc` e `FUN_753cbde5`.

O artefato foi extraído em diretório temporário. A DLL analisada corresponde ao hash registrado. Análise estática apenas; não houve execução, ativação COM, alteração de Registro ou conexão SQL.

## 2. Chamador direto: FUN_75371dbf

A varredura do corpus de 1.815 funções encontrou `FUN_75371dbf` como chamador direto de `FUN_75371f92`. A mesma varredura identificou nove pontos de chamada de `FUN_75371dbf` no corpus; portanto, o reconciliador é reutilizado por múltiplos fluxos de nível superior.

A rotina recebe um conjunto de descritores e percorre os grupos/itens de origem. Para cada item:

1. consulta um método da vtable em `this+0x08` para obter o grupo correspondente;
2. em caso de resultado especial (`1`), marca os registros de origem com estado `1` e acumula flag interna `0x08`;
3. caso contrário, consulta o identificador do item no grupo e obtém o índice correspondente;
4. examina o tipo do descritor e flags no registro de metadados do grupo;
5. compara valores existentes com `FUN_753cd2f0`, consulta métodos da vtable em `this+0x10` e `this+0x1c`, e usa `FUN_753cde1d` para comparar com o sentinela `DAT_753d8770`;
6. quando a atualização é permitida, chama `FUN_75371f92` para atualizar o registro stride `0x28`;
7. acumula bits de resultado para diferenciar atualização, incompatibilidade e necessidade de tratamento adicional.

O retorno final combina duas condições acumuladas:
- se a flag interna `0x08` não foi definida, retorna `0`;
- se foi definida, retorna `0x80040e21` ou `0x800000b9`, conforme a flag interna `0x04`.

Não atribuir nomes OLE DB específicos aos HRESULTs sem uma tabela de símbolos/documentação adicional; os valores literais são evidência direta.

## 3. Chamadores de FUN_75371dbf

Foram localizados nove pontos de chamada no corpus Ghidra:

| Chamador | Contexto diretamente observável |
|---|---|
| `FUN_753b44b3` | Reconciliação com parâmetro final `1`; valida estados após retorno especial e examina descritor GUID `DAT_753d83f8`. |
| `FUN_753afe5a` | Monta descritor sintético com GUID/sentinela `DAT_753d8770` e executa a rotina para um único grupo. |
| `FUN_753a77e8` | Reconciliação com parâmetro final `0`; trata condições especiais em metadados e descritores GUID. |
| `FUN_7537f92e` | Caminho de processamento de entrada; chama a rotina sobre objeto em `param_1+4+0x74`; pode filtrar descritores GUID antes da chamada. |
| `FUN_753cbedb` | Encaminha os descritores ao reconciliador e usa o resultado no fluxo chamador. |
| `FUN_753a8729` | Executa reconciliação de um grupo com descritor local. |
| `FUN_753a6c7e` | Atualiza subobjeto em `param_1+4+0x10c`; valida metadados de contexto antes/depois da chamada. |
| `FUN_753c2134` | Reconcilia objeto em `param_1+4+0x84`; em seguida examina estados de descritores para uma condição de retorno agregada. |
| `FUN_7537dbcf` | Reconcilia objeto em `param_1+0x43`; integra o resultado ao fluxo de preparação/execução de consulta e a tratamento de descritores. |

A lista representa pontos de chamada identificados no pseudocódigo recuperado, não nove interfaces públicas distintas. Os nomes são identificadores automáticos do Ghidra.

## 4. Máquina de estados de FUN_75371dbf

Os valores escritos no campo de estado do descritor de origem (`puVar6[0]`) são:

| Estado | Condição observada |
|---:|---|
| 0 | comparação/atualização considerada bem-sucedida ou compatível |
| 1 | grupo/descritor não localizado pelo método de consulta |
| 2 | incompatibilidade de tipo/condição de comparação |
| 3 | categoria de descritor fora dos casos aceitos |
| 4 | conflito detectado por consulta de estado/validação |
| 6 | comparação de valor não satisfeita em caminho específico |

A rotina também acumula bits de resultado:
- `0x04`: houve pelo menos uma atualização aceita;
- `0x08`: ocorreu condição que exige retorno de erro/aviso;
- `0x10`: foi acionado um caminho especial após consulta à vtable.

Esses estados são códigos internos de fluxo, não enumerações públicas. A tabela descreve condições de atribuição no pseudocódigo, não uma semântica de domínio universal.

## 5. Atualizador: FUN_75371f92

O atualizador localiza o grupo em `this+0x0c + group*0x0c`, o metadado correspondente em `this+0x08 + group*0x10` e procura o ID no vetor do grupo.

O registro selecionado é calculado como `records + index*0x28`.

### 4.1 Atualização sem lista composta

Quando o discriminador de origem no offset `+0x24` é zero:

- se a flag `0x01` do metadado estiver ativa, destrói a lista anterior do registro (`record+0x14`) e zera o ponteiro;
- inicializa/atualiza o valor COM/VARIANT no registro por `Ordinal_9(record+0x18)`;
- limpa o bit 0 do campo de flags em `record+0x04`;
- chama o método da vtable no slot `+0x18`, passando grupo, ID, registro e endereço do valor;
- converte o resultado para o campo de estado `record+0x0c`.

### 4.2 Atualização com lista composta

Quando o discriminador não é zero:

- se a flag `0x01` do metadado não está ativa, atualiza o ID e converte o valor via `Ordinal_10`;
- se a flag está ativa e o descritor de origem corresponde ao sentinela `DAT_753d8770`, destrói a lista anterior, zera o ponteiro, atualiza o ID e converte o valor;
- caso contrário, cria um cabeçalho de lista de `0x0c` bytes quando ainda não existe;
- chama `FUN_753cddc6` para inserir/c copiar o descritor na lista;
- em sucesso, define estado zero e ativa o bit 0 em `record+0x04`.

Falha de alocação do cabeçalho resulta em `0x8007000e`. A função também retorna imediatamente se a cópia/inserção falhar.

## 6. Máscara 0x08000400 e construção dos grupos

`FUN_75371b50(this, group)` percorre a lista de descritores de origem do grupo, com stride `0x10), e conta os itens cujo campo de flags contém `0x08000400`.

`FUN_7537178d` usa essa contagem para alocar:
- vetor de IDs com quatro bytes por item;
- vetor de registros com stride `0x28).

No caminho de construção, cada descritor com essa máscara é materializado por chamada ao método da vtable no slot `+0x18`. O registro inicial recebe valores constantes nos campos de controle, inicializa o valor COM/VARIANT e recebe o estado de retorno.

Conclusão: `0x08000400` é uma máscara de seleção de descritores que determina quais itens são materializados nos vetores internos. Não foi identificado um nome público para a flag.

## 7. Cópia profunda do objeto: FUN_753768c6

A função percorre os registros do grupo de origem e copia seus campos para registros de destino:

- copia campos escalares do registro de stride `0x28`;
- se existir lista composta, cria cabeçalho de `0x0c` bytes;
- percorre a lista de origem com `FUN_753cdd7e`;
- copia cada item para a lista de destino com `FUN_753cddc6`;
- copia o valor COM/VARIANT por `Ordinal_10`;
- finaliza o VARIANT temporário com `Ordinal_9`.

`FUN_753cdd7e` expõe o nó atual, copia seu descritor com `FUN_753cdf59`, copia o VARIANT e avança o cursor. `FUN_753cddc6` cria nó com `FUN_753cdd2f`, copia o descritor e o valor associado e desfaz a inserção se ocorrer falha.

A combinação confirma cópia de lista por reconstrução de nós, não cópia cega de ponteiros da lista encadeada.

## 8. Semântica de propriedade dos payloads — refinamento

A leitura conjunta de `FUN_753cdf1a` e `FUN_753cdf59` confirma:

- tipos 0 e 2: duplicam string UTF-16; a liberação posterior é feita sobre o ponteiro de string;
- tipo 1 e 5: copiam o ponteiro `node[5]` sem duplicação; o destrutor não libera esse campo;
- tipo 3: alocam payload de 16 bytes e duplicam string; o destrutor libera ambos;
- tipo 4: aloca payload de 16 bytes e copia o ponteiro auxiliar; o destrutor libera o payload principal;
- tipo 6: copia campos escalares iniciais e não define payload `node[5]`.

A propriedade dos payloads é, portanto, dependente do discriminador. Para os tipos 1 e 5, o ponteiro auxiliar é não-proprietário no contexto dessa lista; não concluir que seja globalmente não-proprietário em todos os outros contextos.

## 9. Bitmaps e limites da correlação

`FUN_753cbde5` limpa um bit em `this+0x24`, indexado por linha e posição. `FUN_7537178d` aloca duas regiões de bitmap em `this+0x24` e `this+0x28`, ambas com tamanho calculado a partir de `group_count * width * 4`.

A etapa atual não prova que `this+0x28` seja consultado pela mesma família de funções, nem associa esses bits a estados de negócio. O significado funcional de cada bitmap permanece pendente.

## 10. Relação com AUD-08 e as 19 propriedades

Foi demonstrada uma arquitetura genérica de:
- grupos e descritores de entrada;
- seleção por flags;
- vetor de IDs;
- registros internos de 0x28 bytes;
- lista de descritores tipados;
- valor COM/VARIANT;
- estados internos de comparação/atualização.

Ainda não foi demonstrada uma correspondência um-para-um entre esses registros e as 19 propriedades do AUD-08. Para tal correlação são necessários nomes/IDs dos produtores e consumidores, não apenas semelhança estrutural.

## 11. Matriz de confiança

| Conclusão | Confiança | Evidência |
|---|---|---|
| FUN_75371dbf é chamador direto de FUN_75371f92 | Alta | Corpo de FUN_75371dbf; corpus de 1.815 funções |
| FUN_75371dbf é reutilizada por nove pontos de chamada | Alta | Varredura de referências no corpus de pseudocódigo |
| Atualizador seleciona registro por grupo, ID e stride 0x28 | Alta | Aritmética e comparações explícitas |
| Estados 0/1/2/3/4/6 são atribuídos pelo fluxo | Alta | Escritas diretas no campo de estado |
| 0x08000400 seleciona descritores materializados | Alta | FUN_75371b50 e FUN_7537178d |
| Cópia de lista reconstrói nós | Alta | FUN_753768c6, FUN_753cdd7e e FUN_753cddc6 |
| Os dois bitmaps têm semânticas distintas | Pendente | Só um caminho de limpeza foi caracterizado |
| Estruturas correspondem às 19 propriedades do AUD-08 | Pendente | Identificadores/nomes de domínio ausentes |

## 12. Próximo marco — REV32-BQ-R14

1. Rastrear os métodos de vtable nos slots `+0x08`, `+0x0c`, `+0x10`, `+0x18) e `+0x1c` usados pelo reconciliador.
2. Identificar implementações concretas desses métodos e os valores de retorno especiais.
3. Localizar todos os leitores/escritores de `record+0x04`, `record+0x0c`, `record+0x14) e `record+0x18`.
4. Determinar consumidores dos dois bitmaps.
5. Correlacionar IDs de grupo e descritores de entrada com as tabelas estáticas.
6. Manter a correspondência com AUD-08 como pendente até localizar evidência identificadora.

## 13. Preservação

- ZIP: 2.853.953 bytes; SHA-256 `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`.
- DLL: 545.040 bytes; SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.
- Pseudocódigo Ghidra é evidência reconstruída, não fonte original.
- Nenhum binário/checkpoint foi modificado; nenhuma rotina foi executada.


## 14. Errata de contagem e rastreabilidade

A versão inicial deste relatório indicava incorretamente uma varredura de 1.501 pseudocódigos e descrevia `FUN_75371dbf` como se tivesse um único chamador. A contagem foi refeita sobre os 1.815 registros do índice `decompile-index.json`. O resultado é nove pontos de chamada de `FUN_75371dbf`; permanece correto que `FUN_75371dbf` é o chamador direto identificado de `FUN_75371f92`. A distinção é: nove chamadores de `FUN_75371dbf`, um chamador de `FUN_75371f92` no corpus.
