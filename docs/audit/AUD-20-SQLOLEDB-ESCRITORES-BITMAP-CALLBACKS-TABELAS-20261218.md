# AUD-20 — SQLOLEDB: ESCRITORES DE BITMAP, CALLBACKS E TABELAS ESTÁTICAS

Data: 18/12/2026  
Branch: `decompiler`  
HEAD-base verificado: `f77e7fe9b86c8f3f58c507222a5878f1de96be7c`  
Artefato: workflow `50333321646`, artifact `17243537458`  
DLL SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## 1. Escopo, método e integridade

REV32-BQ-R16 continua a análise estática de `SQLOLEDB.DLL`. Foram usados os pseudocódigos Ghidra 12.2 já exportados e a desassemblagem x86 das regiões necessárias. A DLL não foi carregada nem executada; não houve ativação COM, conexão SQL, alteração do Registro ou escrita nos binários/checkpoints originais.

O índice continua com 1.815 entradas, das quais 1.501 têm pseudocódigo exportado e 314 são externas/sem corpo decompilável. Os endereços `0x753873a8` e `0x753cbe31` foram examinados diretamente em bytes porque não aparecem como funções autônomas no índice de pseudocódigo.

## 2. Escritores confirmados do bitmap em +0x24

A estrutura usada por `FUN_753b6c7d` e `FUN_753b6c96` possui:
- `+0x04`: quantidade de linhas;
- `+0x20`: largura em DWORDs por linha;
- `+0x24`: ponteiro para o bitmap.

A posição do bit é calculada como:

`word = bitmap + width * row + (index >> 5)`

`mask = 1u << (index & 31)`

As rotinas encontradas são:

| Rotina | Efeito |
|---|---|
| `FUN_753b6c7d` | Zera todo o bloco `+0x24`, com tamanho `rows * width * 4`. |
| `FUN_753b6c96` | Liga o bit `index` na linha `row`, usando OR no DWORD calculado. |
| `FUN_753b6baa` | Zera o bitmap e aplica um conjunto fixo de bits. |

O preset de `FUN_753b6baa` é precisamente:
- linha 0: índices `0, 1, 9, 4, 14, 2, 28`;
- linha 1: índices `1, 2, 3`.

A busca de referências de código identificou `FUN_753b241a` como chamador direto de `FUN_753b6baa`, no caminho em que prepara a estrutura auxiliar em `this + 0x43`. Portanto, o preset não é apenas uma rotina isolada: há um caminho de construção que o invoca.

## 3. Ciclo de vida do bitmap em +0x28

`FUN_7537178d` aloca dois blocos de tamanho idêntico `rows * width * 4`, atribuindo-os aos campos `+0x24` e `+0x28`. Nesse caminho, chama `FUN_75371a97`, que zera o bloco apontado por `+0x28`. Quando recebe uma estrutura de origem, copia o bitmap `+0x24` para o novo objeto.

`FUN_753a7031` copia o bloco `+0x28` da origem para o destino, e também percorre os registros para copiar `record + 0x0c) somente quando o valor da origem não é zero.

Resultado da busca estática nesta rodada:
- escritor positivo individual confirmado para `+0x24`: `FUN_753b6c96`;
- inicializador/limpador de `+0x24`: `FUN_753b6c7d`;
- inicializador/limpador de `+0x28`: `FUN_75371a97`;
- cópia de `+0x28`: `FUN_753a7031`;
- não foi localizado um setter equivalente a `FUN_753b6c96` para ligar bits individualmente no bitmap `+0x28`.

**Distinção importante:** o deslocamento `+0x28` aparece em outras estruturas não relacionadas. Por exemplo, `FUN_75389ef9` usa `record-container + 0x28` como vetor de DWORDs com IDs de registros; `FUN_753b8519` usa `param + 0x28` como máscara de flags e faz OR com `param_2`. Esses usos não são o bitmap paralelo desta classe. Não devem ser fundidos apenas porque compartilham o mesmo deslocamento.

## 4. Callback `0x753873a8` — slot +0x1c de `PTR_FUN_753d6160`

O endereço foi desassemblado a partir de sua entrada exata. Ele começa em `mov eax,[esp+8]` e opera sobre o descritor/registro recebido. O fluxo verifica:
- o WORD em `record + 0x24` (tipo VARIANT);
- o WORD/DWORD em `record + 0x2c` (valor/estado associado);
- o DWORD em `record + 0x00` (identificador);
- um parâmetro de modo;
- em um dos casos, o estado externo acessado por `FUN_753a8a56`.

O despacho por identificador reconhecido inclui `0x22`, `0x49`, `0x4e`, `0x75`, `0xc6`, `0xe7`, `0xec` e `0xf8`. Os ramos aplicam restrições diferentes de tipo e valor; os demais IDs seguem para o resultado padrão. O callback retorna um predicado booleano, não um HRESULT de operação de leitura/escrita.

Para o identificador `0xf8`, o caminho exige `WORD(record + 0x2c) == 0xffff` e consulta `FUN_753a8a56`. Essa auxiliar retorna verdadeiro quando o byte `+0x12dc` do objeto externo é maior que 6, ou quando `+0x12dd` é não nulo e o WORD `+0x12de` é maior que `0xe0`.

O corpo foi recuperado em desassemblagem, inclusive os destinos de salto em `0x7539c457..0x7539c536`. Como o índice Ghidra não o reconheceu como função independente (há uma tabela de saltos imediatamente anterior), a reconstrução deve ser tratada como análise de bytes e não como pseudocódigo Ghidra. A associação dos IDs a nomes semânticos de propriedades permanece pendente: não foi usado nome inferido a partir de ID isolado.

## 5. Callback `0x753cbe31` — slot +0x20 de `PTR_FUN_753d9e88`

O callback foi reconstruído integralmente:
1. recebe o ponteiro de saída em `edi`;
2. preenche 8 bytes com `0xff` por meio de `FUN_7537161c`;
3. percorre a única entrada em `DAT_753d9e50`;
4. passa o GUID apontado por essa entrada e o bloco de saída a `FUN_75371ab0`;
5. avança o ponteiro de saída em 8 bytes e termina com retorno zero.

A entrada de `DAT_753d9e50` aponta para o GUID armazenado em `0x753d83d8`, cujos bytes representam `c8b522bf-5cf3-11ce-ade5-00aa0044773d`. Já `FUN_75371ab0` só percorre a tabela de descritores quando o GUID recebido é igual a `DAT_753d8408`, cujos bytes representam `c8b522bc-5cf3-11ce-ade5-00aa0044773d`.

Os GUIDs diferem no último byte do primeiro campo (BF versus BC). Logo, neste caminho concreto, `FUN_75371ab0` retorna sem alterar o bloco. O efeito observável reconstruído do callback é, portanto, inicializar os 8 bytes em `0xff` e retornar zero. A tabela percorrida contém uma única entrada; não são duas entradas.

## 6. `FUN_75371ab0` e as tabelas estáticas

Foram confirmados sete chamadores diretos por desassemblagem:
- `0x75373500` — tabela `DAT_753d90e8`;
- `0x7537f641` — tabela `DAT_753d7b90`;
- `0x7537f88b` — tabela `DAT_753d7150`;
- `0x753824f6` — tabela `DAT_753d97d0`;
- `0x753a7739` — tabela `DAT_753d5bc8`;
- `0x753b43eb` — tabela `DAT_753d8870`;
- `0x753cbe4f` — tabela `DAT_753d9e50`.

Os wrappers inicializam a região de saída com bytes `0xff`, percorrem descritores de 16 bytes e chamam `FUN_75371ab0` para cada GUID, avançando o destino em 8 bytes. As tabelas observadas têm extensões distintas: 1, 2, 7 ou 13 entradas, conforme o limite de cada laço.

A tabela `DAT_753d7660..DAT_753d7720` contém 13 descritores de 16 bytes. Os DWORDs de identificação são:

`07, 09, 0b, 0c, e9, 3b, 3c, ba, 40, a0, 42, 11c`.

O terceiro DWORD por entrada assume os valores `08, 08, 0b, 08, 08, 08, 03, 03, 02, 08, 03, 03`; o DWORD de flags é `0x610` em todas as 13 entradas. O byte `+0x0d` é `0x06`, satisfazendo o teste `flags & 0x04`.

A lógica de seleção de `FUN_75371ab0` foi conferida contra os 13 identificadores presentes: nenhum deles satisfaz a condição final de limpeza de bit. Assim, para essa tabela estática exata, a passagem não limpa nenhum dos 13 bits. A rotina continua sendo um filtro genérico condicionado pelo GUID e pelos IDs; não se deve afirmar que ela efetivamente limpa bits nesse conjunto específico.

O segundo DWORD dos descritores contém valores pequenos (por exemplo, `0x75cd`, `0x75cf`, `0x7617`) e ainda não foi demonstrado que sejam ponteiros absolutos ou nomes de propriedade. Permanecem como offsets/tokens não resolvidos; nenhum nome de propriedade foi atribuído a partir deles.

## 7. Estado consolidado

| Item | Resultado R16 |
|---|---|
| Escritor positivo de bits em +0x24 | Identificado: `FUN_753b6c96`. |
| Inicialização de +0x24 | Identificada: `FUN_753b6c7d`; preset por `FUN_753b6baa`. |
| Origem do preset | Chamador direto `FUN_753b241a`, caminho de preparação de `this + 0x43`. |
| Inicialização de +0x28 | Identificada: `FUN_75371a97`. |
| Cópia de +0x28 | Identificada: `FUN_753a7031`. |
| Setter individual de +0x28 | Não localizado nesta rodada. |
| Callback `0x753cbe31` | Reconstruído integralmente; inicializa 8 bytes em FF e retorna zero. |
| Callback `0x753873a8` | Desassemblado integralmente; predicado por ID/tipo/valor; nomes semânticos dos IDs pendentes. |
| `FUN_75371ab0` | Sete chamadores diretos e filtro GUID/descritores reconstruídos. |
| Tabela `DAT_753d7660` | 13 entradas e campos numéricos reconstruídos; nomes semânticos ainda não mapeados. |

## 8. Pendências R17

1. Identificar os consumidores dos bitmaps `+0x24` e `+0x28` em todos os caminhos de construção/cópia, distinguindo leitura, escrita e mera transferência.
2. Investigar se há escritor de bits em `+0x28` fora dos pseudocódigos exportados ou se esse plano é deliberadamente preenchido por cópia.
3. Resolver o significado do segundo DWORD de cada entrada de `DAT_753d7660` e os offsets/tabelas auxiliares relacionados.
4. Associar os IDs do callback `0x753873a8` a nomes de propriedade apenas mediante referências cruzadas diretas com os descritores/strings.
5. Reconstruir a semântica dos wrappers de inicialização que percorrem as tabelas `DAT_753d7150`, `DAT_753d7b90`, `DAT_753d90e8`, `DAT_753d97d0`, `DAT_753d5bc8` e `DAT_753d8870`.

## 9. Limites e conclusão

R16 resolve o escritor positivo do bitmap `+0x24`, confirma o preset aplicado durante a construção, fecha o fluxo do callback `0x753cbe31` e recupera o corpo do callback `0x753873a8` a partir dos bytes. Também amplia de um para sete os chamadores diretos observados de `FUN_75371ab0` e reconstrói os 13 identificadores da tabela usada por essa rotina.

Não se conclui que `+0x28` tenha setter próprio: o que está demonstrado é alocação, zeragem e cópia. Não se atribuem nomes de propriedades aos IDs ainda não correlacionados. Os binários e checkpoints originais permanecem intocados.
