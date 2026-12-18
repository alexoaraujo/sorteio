# AUD-31 — SQLOLEDB / REV32-BQ-R27 — sincronização de estados por GUID

Data: 2026-12-18  
Branch: `decompiler`  
Base: pseudocódigos REA/Ghidra 12.2 de `SQLOLEDB.DLL`  
SHA-256 do binário: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## Escopo

Validar a cadeia de chamadas entre o produtor de registros de stride 0x34, o consumidor que reconcilia seus estados e os fluxos de leitura de bitmaps. Análise exclusivamente estática; pseudocódigo Ghidra não é fonte original. Nenhuma execução do binário, ativação COM, alteração do Registro ou conexão a banco foi realizada.

## 1. Cadeia direta produtor → consumidor

O call graph observado é:
`FUN_753b6873 → FUN_753ccc86` e `FUN_7537dbcf → FUN_753ccc86`.

No fluxo de `FUN_7537dbcf`, após obter os grupos por `FUN_753ccc86`, a rotina percorre cada cabeçalho em stride `0x18` e cada registro em stride `0x34`. Para cada registro elegível chama:
`FUN_753c27c4(group_count, group_headers, current_group_header, current_property_record)`.

A rotina `FUN_753c27c4`:
1. percorre os cabeçalhos de grupo avançando seis DWORDs (`0x18`);
2. compara os 16 bytes de GUID em `header+0x08` com o GUID recebido;
3. para grupos com GUID igual e lista/contagem não nulas, percorre registros de stride `0x34`;
4. compara o DWORD de ID em `record+0x00` com o ID do registro corrente;
5. se o campo de estado do registro de destino (`record+0x08`) for zero, grava nele o estado de `current_property_record+0x08`.

Logo, `FUN_753c27c4` é um sincronizador condicional de estado, indexado pela dupla GUID de grupo + ID da propriedade. Não é apenas uma rotina de limpeza/liberação.

## 2. Contrato de dados confirmado

| Elemento | Offset/stride | Evidência |
|---|---:|---|
| Cabeçalho de grupo | 0x18 | ponteiro, quantidade, GUID de 16 bytes |
| GUID no cabeçalho | +0x08 | comparação de 16 bytes |
| Registro de propriedade | 0x34 | produtor e consumidor avançam 0x34 |
| ID da propriedade | +0x00 | comparação DWORD |
| Estado | +0x08 | somente grava quando destino está zero |
| Estado fonte | +0x08 | valor propagado ao destino |

A rotina produtora `FUN_753ccc86` reserva e zera `count * 0x34` bytes por lista. Os cabeçalhos retornados por ela têm stride 0x18 e armazenam ponteiro, quantidade e GUID. A ligação de fluxo é reforçada pelo uso do mesmo conjunto de cabeçalhos e listas no chamador `FUN_7537dbcf`.

## 3. Semântica limitada do sincronizador

O único significado demonstrável é a regra operacional: para GUID e ID coincidentes, um estado não nulo da fonte pode preencher um estado zero no destino. O código não substitui estado de destino já preenchido. Não se atribuem nomes como “disponível”, “suportado” ou “obrigatório” aos valores numéricos sem evidência adicional.

## 4. Exclusão de falso candidato a leitor de +0x28

A busca por padrões de bit `index >> 5` localizou `FUN_753cd3ab` e `FUN_753cd5cc`. Embora `FUN_753cd5cc` teste bits com largura por DWORD e índice de linha, seu layout é diferente:
- ponteiro de bitmap em `this+0x18`;
- largura em `this+0x14`;
- grupos em `this+0x08` e metadados em `this+0x0c`.

Portanto, esse acesso não prova leitura do buffer `this+0x28` do objeto bitmap analisado em AUD-27/AUD-29. O candidato fica excluído da matriz de leitores finais de +0x28 até que uma relação de alias/fluxo entre as bases seja demonstrada.

## 5. Estado do rastreamento

**Confirmado**
- produtor e consumidor compartilham o formato 0x34;
- cabeçalhos de grupo usam stride 0x18;
- a reconciliação é feita por GUID + ID de propriedade;
- a propagação só ocorre se o estado de destino estiver zerado.

**Pendente**
- identidade textual dos GUIDs;
- semântica nominal dos valores de estado;
- leitores finais do bitmap +0x28 da estrutura de AUD-27;
- correspondência comprovada entre os IDs de propriedade e os 12 tokens de `DAT_753d7660`.

## 6. Próxima etapa REV32-BQ-R28

1. Rastrear os chamadores e produtores de `FUN_753cd5cc` para identificar a estrutura de bitmap distinta e verificar se há conversão/cópia a partir da estrutura +0x28.
2. Seguir a propagação de GUIDs e IDs até os consumidores que interpretam estados.
3. Examinar `FUN_753ccc86` e `FUN_7537dbcf` em torno dos campos de valor `record+0x24), incluindo helpers `Ordinal_8/9/10`.
4. Continuar o rastreamento de leitores do bitmap +0x28 sem misturar layouts de objetos.
5. Só nomear tokens/GUIDs após confirmação direta por dados ou API.

## Integridade

SHA-256 de `SQLOLEDB.DLL`: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. Binário original e checkpoints preservados.
