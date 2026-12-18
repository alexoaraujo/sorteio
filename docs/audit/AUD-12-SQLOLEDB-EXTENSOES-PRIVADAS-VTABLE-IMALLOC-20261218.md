# AUD-12 — SQLOLEDB: EXTENSÕES PRIVADAS DA VTABLE IMALLOC

Data: 18/12/2026  
Branch: `decompiler`  
Artefato: `SQLOLEDB.DLL`  
SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
Base de pseudocódigo: Ghidra 12.2 / REA, manifesto de 1.815 funções.

## 1. Objetivo e método

Esta etapa examina a continuação da tabela em `0x753d87e0`, associada ao objeto `DAT_753e24b8`, já identificado como implementação COM de `IMalloc` no AUD-11.

O conteúdo foi lido diretamente dos bytes PE, mapeando VA para offset de arquivo pela seção correspondente, e comparado ao índice e aos pseudocódigos recuperados. O hash do arquivo local foi recalculado e corresponde ao SHA-256 de referência.

A análise é estática. Não houve execução da DLL nem ativação de objetos COM.

## 2. Dump da tabela

A tabela contém ponteiros de 32 bits em little-endian. Os offsets abaixo são relativos ao início `0x753d87e0`.

| Offset | Destino | Estado no manifesto |
|---:|---:|---|
| `+0x00` | `0x753b4dad` | Corpo disponível |
| `+0x04` | `0x7537f267` | Corpo disponível |
| `+0x08` | `0x75389c63` | Corpo disponível |
| `+0x0C` | `0x753714e1` | Thunk para Alloc |
| `+0x10` | `0x75381260` | Thunk para Realloc |
| `+0x14` | `0x75371c8f` | Thunk para Free |
| `+0x18` | `0x753b4d8e` | Corpo não incluído no manifesto |
| `+0x1C` | `0x753b4d94` | Corpo não incluído no manifesto |
| `+0x20` | `0x753b4d9f` | Corpo não incluído no manifesto |
| `+0x24` | `0x75389c89` | Corpo disponível |
| `+0x28` | `0x753b4383` | Corpo disponível |
| `+0x2C` | `0x7537178d` | Corpo disponível, não contíguo |
| `+0x30` | `0x75371ef2` | Corpo disponível, não contíguo |
| `+0x34` | `0x75371f2e` | Corpo não incluído no manifesto |
| `+0x38` | `0x753ccb36` | Corpo disponível |
| `+0x3C` | `0x753b43aa` | Corpo não incluído no manifesto |
| `+0x40` | `0x753b4407` | Corpo disponível |
| `+0x44` | `0x753b445e` | Corpo não incluído no manifesto |
| `+0x48` | `0x753b43cd` | Corpo não incluído no manifesto |

O dump confirma os ponteiros da tabela; a disponibilidade de pseudocódigo varia por entrada. Ausência no manifesto não equivale a ausência de código no binário.

## 3. Métodos padrão e extensões privadas

Os offsets `+0x00` a `+0x20` são os nove slots padrão de `IMalloc`, conforme o AUD-11.

As entradas `+0x24` em diante são extensões da classe/objeto que compartilha essa vtable. A existência de métodos adicionais na tabela não os transforma em parte da interface pública `IMalloc`.

### 3.1 Slot +0x24 — finalização do objeto

Destino: `FUN_75389c89`.

O pseudocódigo executa:

1. `FUN_75389ca5(this)`;
2. se `param_1 & 1` for diferente de zero, chama `FUN_75389cb2(this)`;
3. retorna o próprio ponteiro.

O método é compatível com um destrutor com opção de desalocação do objeto. O efeito exato de `FUN_75389ca5` e `FUN_75389cb2` deve ser lido em conjunto com seus corpos; não atribuímos semântica além do fluxo observado.

### 3.2 Slot +0x28 — finalização/liberação auxiliar

Destino: `FUN_753b4383`.

O pseudocódigo chama `FUN_753b439f(this)`; se `param_1 & 1`, chama `FUN_75371c71(this)`. Retorna o ponteiro.

A chamada condicional a `FUN_75371c71` é compatível com liberação de memória pelo alocador interno. A semântica completa do primeiro helper ainda exige análise própria.

### 3.3 Slot +0x2C — inicialização/construção de estrutura de metadados

Destino: `FUN_7537178d`.

O corpo disponível mostra:

- quando o segundo argumento é nulo, chama um método virtual em `this+0x14` para obter contagens/descritores;
- aloca buffers por meio de `DAT_753e24b8`;
- mantém campos em `this+0x24` e `this+0x28`;
- aloca uma tabela de registros com stride `0x0C`;
- para cada grupo, aloca vetor de ponteiros e registros com stride `0x28`;
- em um caminho, consulta descritores e chama método virtual em `this+0x18`;
- em outro caminho, copia dados de uma estrutura de origem;
- atualiza um contador em `this+0x18` conforme flags dos registros.

A rotina parece construir ou copiar uma estrutura de metadados baseada em grupos e propriedades. O significado funcional preciso dos grupos e campos ainda não está fechado. Não deve ser confundida com o método `IMalloc::Alloc`: ela é um consumidor do alocador.

### 3.4 Slot +0x30 — busca de GUID em coleção

Destino: `FUN_75371ef2`.

O corpo percorre uma coleção de GUIDs de 16 bytes, cujo ponteiro está em `this+8` e cuja contagem está em `this+4`.

- Compara cada elemento por `memcmp(..., 0x10)`.
- Em caso de igualdade, grava o índice em `*param_2` e retorna 0.
- Se nenhum GUID corresponder, retorna 1.

Classificação funcional: busca linear de GUID em coleção. O contrato de retorno (0 encontrado, 1 não encontrado) está diretamente refletido no pseudocódigo.

### 3.5 Slot +0x38 — predicado de estado/identidade

Destino: `FUN_753ccb36`.

O corpo chama `FUN_753cde1d(param_1+0x0C, &DAT_753d8770)`. Retorna 1 se essa comparação/consulta retornar zero ou se o campo `param_1+0x1C` for igual a 2; caso contrário, retorna 0.

A constante `DAT_753d8770` ainda precisa de interpretação por bytes e xrefs. Por ora, a função deve ser descrita como predicado de estado/identidade, sem nome público.

### 3.6 Slot +0x40 — mapeamento de códigos para descritores

Destino: `FUN_753b4407`.

O corpo rejeita `param_1 != 0` com `0x80004005`. Para os códigos de entrada:

- `0x32`: zera `*param_3`, escreve tipo 3 em `*param_4`, zera o campo em `param_4+8` e retorna sucesso;
- `0x31`, `0x36` e `0x39`: zera `*param_3`, escreve tipo 11 em `*param_4`, zera `param_4+8` e retorna sucesso;
- outros códigos: escreve tipo 0 em `*param_4` e retorna sucesso.

A função realiza mapeamento de códigos para descritores tipados. A interpretação de cada código depende dos chamadores e não deve ser deduzida isoladamente.

## 4. Entradas ainda sem pseudocódigo suficiente

Os destinos `0x75371f2e`, `0x753b43aa`, `0x753b445e` e `0x753b43cd` estão presentes no dump da vtable, mas não possuem corpo disponível no conjunto de pseudocódigos recuperado.

Também não há corpo no manifesto para os destinos `0x753b4d8e`, `0x753b4d94` e `0x753b4d9f`, embora sejam os slots padrão `GetSize`, `DidAlloc` e `HeapMinimize` identificados no AUD-11. O comportamento de `HeapMinimize` foi parcialmente recuperado pela rotina chamada no slot `+0x20`, mas não se deve confundir a entrada ausente com ausência de implementação.

A próxima análise deve recuperar os limites e pseudocódigos desses destinos, e seus chamadores, antes de atribuir nomes semânticos.

## 5. Relação com o alocador

A rotina `FUN_7537178d` utiliza explicitamente `DAT_753e24b8` para alocar seus vetores e registros. Isso estabelece uma relação direta entre a implementação `IMalloc` e a estrutura de metadados que essa extensão constrói.

O vínculo comprovado é de consumidor/alocador. Ainda não está demonstrado que a estrutura construída por `FUN_7537178d` seja específica do fluxo de configuração INI, nem que seja chamada pelos executáveis consumidores.

## 6. Matriz de confiança

| Conclusão | Confiança | Base |
|---|---|---|
| Tabela de ponteiros em `0x753d87e0` | Alta | Bytes PE lidos diretamente |
| Slots padrão IMalloc até `+0x20` | Alta | IID, QueryInterface e sequência de slots |
| +0x24 e +0x28 são finalizadores com opção de liberação | Média | Fluxo de pseudocódigo e chamada condicional de liberação |
| +0x2C constrói/copia estrutura de metadados | Alta | Alocações, cópias, strides e loops explícitos |
| +0x30 busca GUID em coleção | Alta | Comparação de 16 bytes e retorno/índice |
| +0x38 é predicado de estado/identidade | Média | Chamada de comparação e teste de campo |
| +0x40 mapeia códigos para descritores | Alta | Ramos e valores gravados explícitos |
| +0x34, +0x3C, +0x44, +0x48 | Pendente | Corpo não recuperado |

## 7. Próximas verificações — REV32-BQ-R9

1. Recuperar pseudocódigo e limites dos quatro métodos privados sem corpo disponível.
2. Resolver `FUN_75389ca5`, `FUN_75389cb2` e `FUN_753b439f` para fechar o ciclo de vida.
3. Examinar a constante `DAT_753d8770` e os chamadores de `FUN_753ccb36`.
4. Identificar os chamadores de `FUN_7537178d`, `FUN_75371ef2` e `FUN_753b4407`.
5. Correlacionar a estrutura de stride `0x0C` e registros de stride `0x28` com os descritores de propriedades já documentados, sem presumir equivalência.
6. Não modificar os artefatos binários nem checkpoints originais.

## 8. Estado e preservação

- SHA-256 da DLL recalculado: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.
- Vtable lida diretamente dos bytes PE e confrontada com o manifesto.
- Pseudocódigos utilizados são saídas reconstruídas do Ghidra, não fonte original.
- Nenhuma DLL executada/carregada; nenhum objeto COM ativado; nenhum Registro ou banco de dados acessado ou alterado.
- Binários originais e checkpoints preservados.
