# AUD-33 — SQLOLEDB / REV32-BQ-R29: identificação dos GUIDs e dos 12 tokens DBPROPSET_DBINIT

**Data:** 2026-12-18  
**Escopo:** engenharia reversa estática de `SQLOLEDB.DLL`, correlação de tabelas de GUID/propriedade com o contrato OLE DB público.  
**Artefato:** SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.  
**Método:** pseudocódigo Ghidra 12.2, desassemblagem x86, bytes PE `.rdata` e comparação com definições públicas de OLE DB. Nenhuma execução do binário ou conexão com banco de dados.

## 1. GUIDs resolvidos por bytes do artefato

A conversão dos GUIDs armazenados no segmento `.rdata` (ordem little-endian dos campos Data1/Data2/Data3) confirma:

| Endereço | GUID | Identidade OLE DB |
|---|---|---|
| `DAT_753d8408` | `C8B522BC-5CF3-11CE-ADE5-00AA0044773D` | `DBPROPSET_DBINIT` |
| `DAT_753d83e8` | `C8B522BE-5CF3-11CE-ADE5-00AA0044773D` | `DBPROPSET_ROWSET` |
| `DAT_753d83f8` | `C8B522BD-5CF3-11CE-ADE5-00AA0044773D` | `DBPROPSET_INDEX` |
| `DAT_753d8418` | `C8B522BB-5CF3-11CE-ADE5-00AA0044773D` | `DBPROPSET_DATASOURCEINFO` |
| `DAT_753d8428` | `C8B522BA-5CF3-11CE-ADE5-00AA0044773D` | `DBPROPSET_DATASOURCE` |
| `DAT_753d8438` | `C8B522B9-5CF3-11CE-ADE5-00AA0044773D` | `DBPROPSET_COLUMN` |
| `DAT_753d8398` | `C8B522C6-5CF3-11CE-ADE5-00AA0044773D` | `DBPROPSET_SESSION` |
| `DAT_753d8008` | `5CF4CA11-EF21-11D0-97E7-00C04FC2AD98` | `DBPROPSET_SQLSERVERROWSET` |
| `DAT_753d7ff8` | `5CF4CA10-EF21-11D0-97E7-00C04FC2AD98` | `DBPROPSET_SQLSERVERDBINIT` |
| `DAT_753d8028` | `C836E6DE-0A7C-11D1-97EF-00C04FC2AD98` | GUID OLE DB adicional; nome simbólico não atribuído neste relatório |

A identificação de `DBPROPSET_DBINIT` é especialmente importante: a tabela `DAT_753d7660` é referenciada como seu conjunto de 12 propriedades na lista iniciada em `DAT_753d7b90`.

## 2. Associação integral dos 12 tokens

Cada entrada em `DAT_753d7660` tem stride `0x10`. O DWORD em +0 é o `dwPropertyID`; o DWORD em +4 é o token interno; +8 contém metadado de tipo; +0x0c contém flags/constante. A associação de ID com nome é confirmada pela enumeração pública `DBPROPENUM` e pelas constantes `DBPROP_INIT_*` do OLE DB.

| # | Property ID | Nome OLE DB | Token interno | Tipo DWORD2 |
|---:|---:|---|---:|---:|
| 0 | `0x07` | `DBPROP_AUTH_INTEGRATED` | `0x75CD` | `0x08` |
| 1 | `0x09` | `DBPROP_AUTH_PASSWORD` | `0x75CF` | `0x08` |
| 2 | `0x0B` | `DBPROP_AUTH_PERSIST_SENSITIVE_AUTHINFO` | `0x75D1` | `0x0B` |
| 3 | `0x0C` | `DBPROP_AUTH_USERID` | `0x75D2` | `0x08` |
| 4 | `0xE9` | `DBPROP_INIT_CATALOG` | `0x7617` | `0x08` |
| 5 | `0x3B` | `DBPROP_INIT_DATASOURCE` | `0x75D4` | `0x08` |
| 6 | `0x3C` | `DBPROP_INIT_HWND` | `0x75D5` | `0x03` |
| 7 | `0xBA` | `DBPROP_INIT_LCID` | `0x75DC` | `0x03` |
| 8 | `0x40` | `DBPROP_INIT_PROMPT` | `0x75D9` | `0x02` |
| 9 | `0xA0` | `DBPROP_INIT_PROVIDERSTRING` | `0x75DD` | `0x08` |
| 10 | `0x42` | `DBPROP_INIT_TIMEOUT` | `0x75DB` | `0x03` |
| 11 | `0x11C` | `DBPROP_INIT_GENERALTIMEOUT` | `0x75D3` | `0x03` |

**Resultado:** a associação dos 12 tokens internos aos nomes OLE DB está fechada. Os tokens não são GUIDs nem índices dos descritores 107; são identificadores internos ligados aos `dwPropertyID` do conjunto `DBPROPSET_DBINIT`.

## 3. Chamadores de FUN_75371ab0 e interpretação do filtro

A busca por chamadas x86 diretas a `FUN_75371ab0` encontrou chamadas nas rotinas em torno de:

- `0x753734e2`, com lista em `DAT_753d90e8`;
- `0x7537f639`, com lista em `DAT_753d7b90`;
- `0x7537f883`, com lista em `DAT_753d7150`;
- `0x753824f6`, com lista em `DAT_753d97d0`;
- `0x753a7739`, com lista em `DAT_753d5bc8`;
- `0x753b43eb`, com lista em `DAT_753d8870`;
- `0x753cbe4f`, com lista em `DAT_753d9e50`.

Cada lista é uma coleção de descritores de 16 bytes com ponteiro para GUID, count/flags e ponteiro para uma tabela de propriedades. A lista em `DAT_753d7b90` contém explicitamente `DBPROPSET_DBINIT`, count `0x0c`, apontando para `DAT_753d7660`. Assim, o caminho de seleção que utiliza os 12 tokens está identificado como filtro de propriedades do conjunto DBINIT.

A função `FUN_75371ab0` compara o GUID recebido com `DAT_753d8408`; se diferente, retorna sem alterar o bitmap. Se igual, percorre as 12 entradas e opera sobre bits por índice da entrada. Isso confirma que o primeiro DWORD da entrada é ID de propriedade e que o índice da entrada é a posição de bit; não confundir essas duas grandezas.

## 4. Efeito específico do método virtual 0x753734e2

A rotina localizada na etapa R28 faz:

1. `memset(buffer, 0xFF, 0x10)`;
2. percorre duas entradas de GUID em `DAT_753d90e8`;
3. chama `FUN_75371ab0(guid, buffer)` para cada uma.

As duas entradas são:
- `C8B522BE-5CF3-11CE-ADE5-00AA0044773D` (`DBPROPSET_ROWSET`);
- `5CF4CA11-EF21-11D0-97E7-00C04FC2AD98`.

Nenhuma é `DBPROPSET_DBINIT`. Portanto, nessas duas chamadas específicas, `FUN_75371ab0` não altera o buffer: o efeito comprovado do método é deixar os 16 bytes em `0xFF`. Isso corrige a interpretação inicial de R28: o método conhece a rotina genérica de filtro, mas o par de GUIDs desse callsite não ativa o filtro DBINIT.

Outros callsites, especialmente o que usa `DAT_753d7b90`, incluem DBINIT e alcançam o filtro de 12 propriedades. A distinção entre os contextos de chamada deve ser preservada.

## 5. Consequências para os bitmaps e pendências

- O mapa de nomes dos 12 tokens DBINIT está resolvido.
- A tabela `DAT_753d7660` corresponde a 12 propriedades DBINIT e não aos 107 descritores estáticos.
- O método virtual de inicialização associado à subestrutura de R28 preenche o buffer com `0xFF`; os GUIDs específicos desse callsite não fazem o filtro DBINIT atuar.
- O leitor final semântico do bitmap principal `+0x28` continua não demonstrado.
- O layout alternativo `this+0x18` de `FUN_753cd5cc` permanece distinto, sem conversão direta provada para `+0x28`.
- Os GUIDs `5CF4CA10` e `5CF4CA11` foram identificados como `DBPROPSET_SQLSERVERDBINIT` e `DBPROPSET_SQLSERVERROWSET`, respectivamente, pela tabela pública de GUIDs OLE DB do Ghidra. O GUID `C836E6DE-0A7C-11D1-97EF-00C04FC2AD98` permanece sem nome simbólico confirmado.

## 6. Fontes públicas usadas apenas para nomear constantes OLE DB

- Definições de GUIDs e `DBPROPENUM` em `oledb.h`: https://chromium.googlesource.com/chromium/deps/perl/+/6f3e5028eb65d0b4c5fdd792106ac4c84eee1eb3/c/i686-w64-mingw32/include/oledb.h
- Nomes públicos dos GUIDs SQL Server OLE DB: https://github.com/NationalSecurityAgency/ghidra/blob/master/Ghidra/Features/Base/data/typeinfo/win32/msvcrt/guids.txt
- Enumeração de IDs em `.NET System.Data.OleDb`: https://source.dot.net/System.Data.OleDb/OleDb_Util.cs.html
- Documentação Microsoft do conjunto de inicialização: https://learn.microsoft.com/en-us/previous-versions/windows/desktop/ms723127(v=vs.85)

A evidência primária para a associação continua sendo os GUIDs, IDs e tokens presentes no próprio binário. As fontes públicas apenas fornecem os nomes simbólicos padronizados para esses valores numéricos.

## 7. Próximas etapas

1. Correlacionar cada callsite de `FUN_75371ab0` com o objeto-base e o buffer recebido, determinando quais filtros populam cada bitmap.
2. Resolver os GUIDs adicionais `5CF4CA10`, `5CF4CA11` e `C836E6DE`.
3. Cruzar os 12 nomes DBINIT com os 107 descritores e seus campos intermediários, sem supor correspondência um-para-um.
4. Continuar a busca do leitor final de `+0x28` e dos escritores/callbacks restantes.
