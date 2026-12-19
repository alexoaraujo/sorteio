# AUD-43 — SQLOLEDB / REV32-BQ-R36: resolução binária dos GUIDs de property sets

**Data:** 2026-12-18  
**Marco:** REV32-BQ-R36  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Artefato:** workflow REA `17243537458`  
**Método:** leitura direta dos 16 bytes dos objetos globais em `.rdata`, conversão GUID little-endian, correlação com os comparadores em `FUN_75371ab0` e `FUN_7537f92e`; confronto nominal com o inventário público de GUIDs do Ghidra. Sem execução do binário.

## 1. Extração dos bytes

A seção PE `.rdata` tem VMA `0x753D5000` e offset de arquivo `0x66000`. Os quatro objetos comparados têm os seguintes 16 bytes:

| Símbolo | Endereço | Bytes no arquivo (GUID little-endian) | GUID normalizado |
|---|---:|---|---|
| `DAT_753d8408` | `0x753D8408` | `bc 22 b5 c8 f3 5c ce 11 ad e5 00 aa 00 44 77 3d` | `C8B522BC-5CF3-11CE-ADE5-00AA0044773D` |
| `DAT_753d7ff8` | `0x753D7FF8` | `10 ca f4 5c 21 ef d0 11 97 e7 00 c0 4f c2 ad 98` | `5CF4CA10-EF21-11D0-97E7-00C04FC2AD98` |
| `DAT_753d8028` | `0x753D8028` | `de e6 36 c8 7c 0a d1 11 97 ef 00 c0 4f c2 ad 98` | `C836E6DE-0A7C-11D1-97EF-00C04FC2AD98` |
| `DAT_753d8428` | `0x753D8428` | `ba 22 b5 c8 f3 5c ce 11 ad e5 00 aa 00 44 77 3d` | `C8B522BA-5CF3-11CE-ADE5-00AA0044773D` |

A conversão respeita o armazenamento little-endian dos três primeiros campos do GUID; não é uma simples impressão sequencial dos bytes.

## 2. Identidades nominais confirmadas

O confronto com o catálogo público de GUIDs do Ghidra resolve três dos quatro símbolos:

| Símbolo | Identidade |
|---|---|
| `DAT_753d8408` | `DBPROPSET_DBINIT` |
| `DAT_753d7ff8` | `DBPROPSET_SQLSERVERDBINIT` |
| `DAT_753d8428` | `DBPROPSET_DATASOURCE` |
| `DAT_753d8028` | GUID extraído, identidade nominal ainda não confirmada |

Fonte de referência nominal: catálogo `guids.txt` do Ghidra, em `Ghidra/Features/Base/data/typeinfo/win32/msvcrt/guids.txt`, que lista `DBPROPSET_DBINIT`, `DBPROPSET_SQLSERVERDBINIT` e `DBPROPSET_DATASOURCE` com os GUIDs acima. A evidência primária do valor binário continua sendo a seção `.rdata` da DLL alvo; o catálogo externo só fornece o nome simbólico.

## 3. Correlação com os consumidores

### 3.1 FUN_75371ab0

A rotina compara o GUID de entrada exclusivamente com `DAT_753d8408`. Portanto, seu filtro de 12 entradas é específico de `DBPROPSET_DBINIT`, não um filtro genérico de todos os property sets.

O array `DAT_753d7660` contém 12 entradas stride 0x10. A rotina examina o DWORD inicial, o byte +0x0D e o índice ordinal para limpar bits do buffer fornecido. Os tokens do DWORD 1 continuam associados aos nomes DBPROP de inicialização já documentados em AUD-33.

### 3.2 FUN_7537f92e

A rotina compara cada GUID de registro com quatro objetos globais. Três identidades estão agora resolvidas: `DBPROPSET_DBINIT`, `DBPROPSET_SQLSERVERDBINIT` e `DBPROPSET_DATASOURCE`. O quarto GUID é conhecido em bytes, mas ainda sem nome.

Quando a comparação cai em um dos três primeiros símbolos aceitos pelo ramo inicial, a rotina percorre registros de stride 0x34 e grava estado 6 em `record+0x08`. A classificação é, portanto, associada ao property set, e não a um callback identificado.

O ramo separado que compara `DAT_753d8428` (`DBPROPSET_DATASOURCE`) trata IDs específicos de propriedade, incluindo os valores 0x25, 0xED e 0xF7, e atualiza flags/estados do contexto. Essa evidência confirma que o GUID de DAT_753d8428 é usado como conjunto de propriedades da fonte de dados.

## 4. Limites

- A identidade de `DAT_753d8028` não foi inferida a partir da proximidade numérica ou da semelhança de família; permanece explicitamente sem nome.
- A resolução de um property set não identifica automaticamente a interface COM, o callback ou o ponto de registro que fornece o GUID.
- Os nomes dos três property sets não resolvem o consumidor final do bitmap +0x28.
- Nenhuma operação COM foi executada; os nomes são correlação estática entre bytes e catálogo de GUIDs.

## 5. Próxima passagem

1. Resolver `C836E6DE-0A7C-11D1-97EF-00C04FC2AD98` por comparação com headers/type libraries de OLE DB e verificar se pertence a um conjunto SQL Server ou a uma interface distinta.
2. Extrair os GUIDs completos adjacentes a `DAT_753d8028` e mapear os xrefs de `DAT_753d8038`, evitando assumir que dados vizinhos pertencem ao mesmo array.
3. Seguir os produtores dos registros stride 0x18 que `FUN_7537f92e` recebe e estabelecer a origem dos GUIDs e do ponteiro para registros stride 0x34.
4. Manter a busca do leitor de +0x28 separada da resolução de property sets.

## 6. Integridade

A leitura foi feita diretamente do artefato de workflow. A DLL original e os checkpoints permaneceram intocados. O resultado é documentação de engenharia reversa e auditoria estática; pseudocódigo Ghidra não é fonte original.
