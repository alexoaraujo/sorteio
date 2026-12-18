# AUD-30 — SQLOLEDB / REV32-BQ-R26 — produtor dos registros 0x34 e cabeçalhos 0x18

Data: 2026-12-18  
Branch: `decompiler`  
Base: pseudocódigos REA/Ghidra 12.2 de `SQLOLEDB.DLL`  
SHA-256 do binário: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## Escopo e método

Reconstrução estática do formato de listas de propriedades utilizado por `FUN_753ccc86` e `FUN_7537f92e`. O pseudocódigo não é fonte original. Nenhuma execução do binário, ativação COM, alteração do Registro ou conexão a banco foi realizada. Artefatos e checkpoints originais permanecem intocados.

## 1. Produtor identificado: FUN_753ccc86

A rotina aloca blocos com tamanho `count * 0x34` e zera o bloco inteiro com `memset`. O avanço entre registros é `0x34` bytes (13 DWORDs). Para cada registro, o código:
- inicializa metadados associados a `record+0x1c` por `Ordinal_8`;
- escreve o identificador da propriedade em `record+0x00`;
- inicializa `record+0x08` (DWORD de estado) com zero;
- copia seis DWORDs de metadados constantes a partir de `DAT_753d8770` para `record+0x0c..+0x20`;
- consulta o provedor de propriedades e preenche campos de valor/descrição, incluindo a região iniciada em `record+0x24);
- em ramos de propriedades herdadas/selecionadas, utiliza descritores de grupo com stride `0x0c` e registros auxiliares de stride `0x28`.

Os offsets acima são posições observadas no pseudocódigo; não atribuem nomes nominais aos campos.

## 2. Cabeçalhos de grupo: stride 0x18

`FUN_7537f92e` recebe `param_2` grupos e percorre cada cabeçalho avançando seis DWORDs (`0x18` bytes). A partir de cada cabeçalho:
- `header+0x00`: ponteiro para a lista de registros;
- `header+0x04`: quantidade de registros;
- `header+0x08`: GUID de 16 bytes.

A rotina compara o GUID com `DAT_753d8408`, `DAT_753d7ff8`, `DAT_753d8028` e, em ramo separado, `DAT_753d8428`. Para alguns GUIDs, percorre os registros associados avançando `0x34` bytes e altera `record+0x08) para estado 6. Em outros ramos, examina IDs de propriedade no DWORD inicial e trata especialmente `0x09` e `0xa0`.

A correspondência estrutural é forte: o produtor aloca precisamente a matriz de registros de stride 0x34 e o consumidor percorre listas de registros com o mesmo stride, apontadas por cabeçalhos de 0x18 bytes. O pseudocódigo disponível não prova, isoladamente, que todos os chamadores de `FUN_753ccc86` alimentem `FUN_7537f92e`; essa ligação deve ser validada por fluxo de dados/call graph no próximo passo.

## 3. Relação com a camada de bitmaps

Os registros de stride 0x34 aqui descritos são distintos dos registros de stride 0x28 usados pela tabela de grupos de descritores dos bitmaps:
- stride 0x34: entradas de listas de propriedades, com cabeçalhos 0x18 e GUID por grupo;
- stride 0x28: registros internos percorridos por `FUN_75376ae9` e `FUN_75376bef`, com flags em +0x04 e estado em +0x0c.

Não confundir os dois formatos apenas porque ambos são arrays de registros e participam de fluxos de propriedades.

## 4. Campos confirmados e limites

| Campo | Evidência | Estado |
|---|---|---|
| Grupo +0x00 | ponteiro da lista de registros | confirmado |
| Grupo +0x04 | quantidade | confirmado |
| Grupo +0x08..+0x17 | GUID de 16 bytes | confirmado |
| Registro +0x00 | identificador da propriedade | confirmado |
| Registro +0x08 | campo de estado alterado pelo consumidor | confirmado |
| Registro +0x0c..+0x20 | seis DWORDs auxiliares inicializados a partir de `DAT_753d8770` | valores/campo nominal pendentes |
| Registro +0x24 em diante | região de metadados/valor manipulada por helpers e provedor | contrato nominal pendente |

Os GUIDs continuam representados por endereços de dados (`DAT_753d8408`, `DAT_753d7ff8`, `DAT_753d8028`, `DAT_753d8428`). Não há base suficiente nesta etapa para convertê-los em nomes de interface ou property set.

## 5. Próximas verificações REV32-BQ-R27

1. Validar por call graph e fluxo de ponteiros quais chamadas a `FUN_753ccc86` entregam os cabeçalhos/listas a `FUN_7537f92e`.
2. Decodificar os 16 bytes dos GUIDs e localizar seus consumidores adicionais, sem inferir nomes a partir de constantes isoladas.
3. Rastrear quem lê e grava os seis DWORDs auxiliares e a região de valor do registro 0x34.
4. Correlacionar IDs de propriedade com os 12 tokens da tabela `DAT_753d7660`, somente quando houver ligação direta de fluxo.
5. Retomar o rastreamento do consumidor final do bitmap +0x28 e do método virtual chamado durante a inicialização.

## Integridade

SHA-256 de `SQLOLEDB.DLL`: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. Nenhuma alteração foi feita no binário original ou nos checkpoints.
