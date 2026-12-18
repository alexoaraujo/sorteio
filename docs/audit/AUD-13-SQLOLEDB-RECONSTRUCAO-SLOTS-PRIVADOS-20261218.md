# AUD-13 — SQLOLEDB: RECONSTRUÇÃO ESTÁTICA DOS SLOTS PRIVADOS RESIDUAIS

Data: 18/12/2026  
Branch de trabalho: `decompiler`  
HEAD observado antes desta publicação: `ec6674fd4abf5deba028699d777df8b2a9a4ce87`  
Artefato: `SQLOLEDB.DLL`  
SHA-256 da DLL: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
Git blob SHA-1: `ba5cca6f0f31ab34b6a1defe3819395e0afaa760`  
Workflow de referência: `50333321646`  
Artifact ID: `17243537458`  
SHA-256 do ZIP: `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`

## 1. Objetivo e limites

Esta etapa continua o REV32-BQ-R9, com foco nos slots privados da vtable em `0x753d87e0` que não possuíam pseudocódigo no manifesto REV32-BQ.

O ZIP do workflow foi baixado novamente e extraído em diretório temporário. O binário foi confrontado com o SHA-256 e Git blob já registrados. Para os endereços ausentes do manifesto, foram usados os bytes PE e desassemblagem x86; quando disponível, pseudocódigo Ghidra foi usado para validar o fluxo.

A desassemblagem é evidência do código máquina, mas não substitui pseudocódigo nem autoriza atribuir nomes públicos aos métodos. A análise continua estática: não houve execução/carregamento da DLL, ativação COM, alteração do Registro, conexão SQL ou execução de consultas.

## 2. Slots residuais reconstruídos

Os destinos abaixo já estavam confirmados no dump da vtable AUD-12. Nesta etapa, os corpos foram recuperados por desassemblagem direta, embora permaneçam ausentes do conjunto de pseudocódigos selecionados.

### 2.1 Slot +0x34 — destino `0x75371f2e`

O corpo ocupa o trecho principal `0x75371f2e–0x75371f8f` e usa um epílogo fora de linha em `0x753a2ae4–0x753a2aeb`.

Fluxo observado:

1. Recebe um índice de grupo e usa `this+0x08` para localizar o registro do grupo, com stride `0x10`.
2. Lê a contagem e o vetor de elementos do grupo.
3. Percorre os elementos com stride `0x10`, comparando o primeiro DWORD de cada registro com o identificador recebido.
4. Se não encontra correspondência, retorna `1`.
5. Se encontra, grava o índice em um parâmetro de saída.
6. Calcula o endereço de um bitmap usando os campos `this+0x20` e `this+0x24`; testa o bit correspondente ao índice encontrado.
7. Retorna `0` quando o bit está marcado e `1` quando não está.

Classificação funcional: consulta de associação/ativação de um identificador dentro de um grupo, usando vetor de registros e bitmap. Não é uma comparação completa de GUID: a busca compara somente o primeiro DWORD do registro, e o stride observado é `0x10`.

A existência do bitmap é evidência direta; o significado de negócio dos identificadores e dos grupos não está demonstrado.

### 2.2 Slot +0x3C — destino `0x753b43aa`

O método recebe três parâmetros de saída e grava:

- primeiro parâmetro: `1`;
- segundo parâmetro: ponteiro `0x753d8870`;
- terceiro parâmetro: `2`;
- retorno: `0`.

O conteúdo em `0x753d8870` ocupa dois registros de `0x10` bytes, até `0x753d888f`. O método, portanto, expõe um ponteiro para uma tabela estática de dois registros, além de dois valores escalares.

Classificação funcional: método de consulta/enumeração de metadados estáticos. Os três valores e a tabela são confirmados; a semântica dos parâmetros (por exemplo, versão, contagem ou flags) não foi provada.

### 2.3 Slot +0x44 — destino `0x753b445e`

O método recebe um parâmetro de estado e um ponteiro para registro. Retorna `0` para registros aceitos e `1` para rejeição.

Condições observadas:

- O primeiro parâmetro precisa ser zero.
- Para código `0x32`, o WORD em `registro+0x24` precisa ser `3`, e o DWORD em `registro+0x2c` precisa estar no intervalo inclusivo `1..100`.
- Para códigos `0x31`, `0x36` ou `0x39`, o WORD em `registro+0x24` precisa ser `11`; o WORD em `registro+0x2c` não pode ser zero nem `0xffff`.
- Outros códigos são rejeitados.

Esta rotina valida os mesmos mapeamentos encontrados no slot `+0x40` (`FUN_753b4407`): `0x32 -> tipo 3`; `0x31/0x36/0x39 -> tipo 11`. A correspondência entre o produtor e o validador aumenta a confiança na interpretação dos tipos, sem esclarecer ainda a semântica externa dos códigos.

### 2.4 Slot +0x48 — destino `0x753b43cd`

O método:

1. Inicializa uma área de saída com `0xff`, tamanho de oito bytes, por meio de `memset`.
2. Percorre dois registros de `0x10` bytes a partir de `0x753d8870`.
3. Para cada registro, passa o primeiro DWORD e a posição de saída para `FUN_75371ab0`.
4. Avança a saída em oito bytes e a origem em `0x10`.
5. Retorna `0`.

O helper `FUN_75371ab0` compara o primeiro argumento com os 16 bytes em `DAT_753d8408`. Quando há igualdade, percorre descritores em `DAT_753d7660` até `DAT_753d7720` e limpa bits selecionados no bitmap de saída. A seleção depende de flags nos descritores e de seus identificadores.

Classificação funcional: construção de uma máscara de oito bytes a partir de dois registros estáticos e de uma tabela de descritores. Não há evidência suficiente para nomear os dois registros como categorias específicas nem para associar essa máscara a uma propriedade pública.

## 3. Comparador de descritores e constante `DAT_753d8770`

O pseudocódigo de `FUN_753cde1d` foi revisitado para interpretar o predicado `FUN_753ccb36`.

O comparador:

- rejeita ponteiros nulos;
- verifica compatibilidade de um discriminador de tipo no offset `+0x10`, usando também a tabela `DAT_753d9f08`;
- para determinadas classes de tipo, compara 16 bytes, diretamente ou por ponteiro indireto, conforme flags;
- para outras classes, compara strings UTF-16, incluindo `wcscmp`;
- para uma classe adicional, exige igualdade de ponteiros no campo `+0x14`.

Os primeiros 16 bytes de `DAT_753d8770` são zero; os campos em `+0x10` e `+0x14` também são zero. Portanto, a constante funciona como registro sentinela/default de comparação, e não deve ser rotulada como IID apenas por ter 16 bytes iniciais.

`FUN_753ccb36` retorna verdadeiro quando o registro em `param_1+0x0c` é equivalente a esse sentinela, ou quando o DWORD em `param_1+0x1c` é igual a `2`. Classificação mantida: predicado de estado/descritor, sem nome público inferido.

## 4. Fechamento parcial do ciclo de vida

Os três helpers de finalização foram conferidos:

- `FUN_75389ca5` troca o ponteiro de vtable do objeto para dois endereços de tabela sucessivos, terminando em `PTR_LAB_753d87b8`.
- `FUN_75389cb2` encaminha a liberação para `FUN_75371ca1(DAT_753e2af8, objeto)`.
- `FUN_753b439f` troca a vtable para `PTR_FUN_753d8808` e transfere o fluxo para `FUN_7537c45c`.

Assim, o ramo de finalização condicional de `FUN_75389c89` e `FUN_753b4383` é confirmado como transição de estado de vtable seguida de rotinas de liberação/finalização. A semântica interna completa de `FUN_7537c45c` e os efeitos colaterais de cada destrutor ainda devem ser examinados antes de documentar a ordem de destruição de todos os subobjetos.

## 5. Xrefs e chamadores

A varredura de instruções `CALL rel32` no intervalo executável não encontrou chamadas diretas para os destinos `0x75371f2e`, `0x753b43aa`, `0x753b43cd`, `0x753b445e`, `0x753b4d8e`, `0x753b4d94` ou `0x753b4d9f`.

Isso é esperado para métodos chamados por ponteiros de vtable e não prova ausência de chamadores. Os quatro primeiros destinos aparecem como ponteiros na tabela em `0x753d87e0`; os três últimos são os slots padrão `GetSize`, `DidAlloc` e `HeapMinimize` já mapeados no AUD-11.

Chamadas diretas recuperadas para funções relacionadas:

- `FUN_753cde1d`: chamadas diretas em `0x753a2c20`, `0x753a2cdb`, `0x753a765a` e no próprio predicado `FUN_753ccb36`.
- `FUN_7537178d`: chamadas diretas em `0x75373486` e `0x753cbdc4`.
- `FUN_7537346a` define campos de estado e encaminha a construção/cópia para `FUN_7537178d`.
- `FUN_753cbdbf` também chama `FUN_7537178d(this, NULL)` e, se solicitado, chama `FUN_753cbde5`.

Os chamadores confirmam que `FUN_7537178d` é uma rotina reutilizada de construção/cópia de metadados; não a restringem ao fluxo de configuração INI.

## 6. Matriz de confiança atualizada

| Conclusão | Confiança | Evidência |
|---|---|---|
| Slot +0x34 consulta identificador em grupo e bitmap | Alta | Desassemblagem completa do fluxo e epílogo |
| Slot +0x3C retorna ponteiro para dois registros estáticos | Alta | Instruções e valores gravados diretamente |
| Slot +0x44 valida os tipos associados a 0x31/0x32/0x36/0x39 | Alta | Condições e campos lidos diretamente |
| Slot +0x48 constrói máscara de oito bytes usando dois registros | Alta | Laço, stride, tamanho e helper chamados |
| `DAT_753d8770` é sentinela/default de comparação | Média-alta | Bytes e comparador `FUN_753cde1d` |
| Finalizadores trocam vtable e encaminham liberação | Alta | Pseudocódigo dos helpers e chamadas observadas |
| Semântica de negócio dos códigos e registros estáticos | Pendente | Chamadores externos e documentação do contrato ainda ausentes |

## 7. Pendências REV32-BQ-R10

1. Recuperar pseudocódigo/limites de `FUN_7537c45c`, `FUN_75371f2e` e das entradas padrão `GetSize`, `DidAlloc` e `HeapMinimize`, se o provedor conseguir expor seus corpos.
2. Identificar os consumidores indiretos dos slots `+0x34`, `+0x3c`, `+0x44` e `+0x48` por análise de vtables e chamadas indiretas.
3. Examinar a tabela `DAT_753d7660` e o bloco `DAT_753d8408` para explicar a máscara gerada por `FUN_753b43cd`.
4. Mapear os dois registros em `DAT_753d8870` sem atribuir nomes não sustentados.
5. Correlacionar os registros de stride `0x10`, a tabela de stride `0x0c` e os vetores/registros de stride `0x28`, sem presumir equivalência com as 19 propriedades do AUD-08.
6. Manter os binários originais e checkpoints intocados.

## 8. Preservação e reprodutibilidade

- DLL do artefato REV32-BQ: 545.040 bytes; SHA-256 confirmado conforme cabeçalho.
- ZIP do artifact ID `17243537458`: 2.853.953 bytes; SHA-256 conforme cabeçalho.
- Fonte da desassemblagem: bytes do PE contido no ZIP do workflow `50333321646`.
- Pseudocódigos Ghidra usados como apoio são saídas reconstruídas, não fonte original.
- A branch estava em `ec6674fd4abf5deba028699d777df8b2a9a4ce87` antes desta publicação; o workflow de referência foi produzido no commit `0fb62b8133eee2a84e1d8193085b9f0201ec2c35`.
- Nenhum binário/checkpoint original foi alterado; nenhum código foi executado.
