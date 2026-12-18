# AUD-34 — SQLOLEDB / REV32-BQ-R30: decodificação dos 22 IDs DBPROP dos 151 descritores

**Data:** 2026-12-18  
**Escopo:** engenharia reversa estática de SQLOLEDB.DLL; decodificação do campo intermediário dos 151 descritores e associação ao conjunto de propriedades OLE DB.  
**Artefato:** SHA-256 138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec.  
**Método:** pseudocódigo Ghidra 12.2, bytes PE .rdata, comparação com oledb.h e validação cruzada com a tabela de 69 propriedades associada a DBPROPSET_ROWSET. Binário não executado.

## 1. Campo intermediário: ID de propriedade OLE DB

Nos descritores de 32 bits, a decomposição é:

- bits 31..20: índice de registro (descriptor >> 20);
- bits 19..8: ID de propriedade ((descriptor >> 8) & 0xFFF);
- bits 7..0: flags/opções do descritor (descriptor & 0xFF).

Os 22 valores distintos do campo intermediário correspondem a nomes simbólicos da enumeração OLE DB DBPROPENUM / DBPROPENUM20. A associação foi cruzada com a lista de propriedades do conjunto DBPROPSET_ROWSET presente no próprio binário.

| Property ID | Nome OLE DB |
|---:|---|
| 0x06C | DBPROP_SERVERCURSOR |
| 0x02A | DBPROP_DEFERRED |
| 0x07F | DBPROP_IRowsetChange |
| 0x082 | DBPROP_IRowsetLocate |
| 0x085 | DBPROP_IRowsetScroll |
| 0x086 | DBPROP_IRowsetUpdate |
| 0x00E | DBPROP_BOOKMARKS |
| 0x012 | DBPROP_CANFETCHBACKWARDS |
| 0x015 | DBPROP_CANSCROLLBACKWARDS |
| 0x013 | DBPROP_CANHOLDROWS |
| 0x043 | DBPROP_LITERALBOOKMARKS |
| 0x057 | DBPROP_OTHERINSERT |
| 0x058 | DBPROP_OTHERUPDATEDELETE |
| 0x059 | DBPROP_OWNINSERT |
| 0x05A | DBPROP_OWNUPDATEDELETE |
| 0x063 | DBPROP_QUICKRESTART |
| 0x066 | DBPROP_REMOVEDELETED |
| 0x084 | DBPROP_IRowsetResynch |
| 0x0BC | DBPROP_CHANGEINSERTEDROWS |
| 0x0EF | DBPROP_SERVERDATAONINSERT |
| 0x0EE | DBPROP_UNIQUEROWS |
| 0x02F | DBPROP_IMMOBILEROWS |

**Conclusão:** o campo intermediário é o dwPropertyID OLE DB. Os 22 IDs pertencem ao vocabulário de propriedades de rowset.

## 2. Associação ao GUID DBPROPSET_ROWSET

Os bytes em DAT_753d83e8 formam o GUID C8B522BE-5CF3-11CE-ADE5-00AA0044773D, que corresponde a DBPROPSET_ROWSET.

Na lista iniciada em DAT_753d90e8, a entrada correspondente contém:
- GUID pointer: DAT_753d83e8;
- count: 0x45 (69);
- propriedade-array pointer: DAT_753d8c58.

A tabela de 69 entradas em DAT_753d8c58 contém todos os 22 IDs presentes no campo intermediário dos 151 descritores. A interseção foi verificada integralmente: nenhum dos 22 IDs ficou de fora.

Isso liga o campo intermediário ao conjunto DBPROPSET_ROWSET, não apenas a nomes isolados.

## 3. Os sete perfis estáticos de descritores

A tabela DAT_753d9400 possui sete cabeçalhos de stride 0x0C, com ponteiro, count e flags:

| Perfil | Lista | Count | Flags do cabeçalho |
|---:|---:|---:|---:|
| 0 | 0x753d9198 | 21 | 0x101 |
| 1 | 0x753d9248 | 21 | 0x023 |
| 2 | 0x753d91f0 | 21 | 0x011 |
| 3 | 0x753d92f8 | 22 | 0x081 |
| 4 | 0x753d92a0 | 22 | 0x043 |
| 5 | 0x753d93a8 | 22 | 0x080 |
| 6 | 0x753d9350 | 22 | 0x042 |
| **Total** | | **151** | |

Os sete perfis usam o mesmo conjunto de IDs rowset, com diferenças de presença e de flags locais:
- Perfis 0, 1 e 2 têm 21 descritores e não incluem DBPROP_IMMOBILEROWS (0x2F).
- Perfis 3, 4, 5 e 6 têm 22 descritores e incluem DBPROP_IMMOBILEROWS.
- Os demais IDs são compartilhados; as flags inferiores variam conforme o perfil.

O nome funcional de cada perfil (por classe concreta, versão ou modo de operação) ainda não está atribuído. A evidência permite chamá-los de perfis estáticos 0..4, sem inventar nomes de classe.

## 4. Semântica observada no consumidor

FUN_75376ae9(this, profile) seleciona a lista por DAT_753d9400[profile], percorre seus descritores e usa:

- descriptor >> 20 para localizar um registro de stride 0x28;
- descriptor & 0x30 para selecionar o caminho de FUN_75387424;
- bits 0x01, 0x02, 0x04, 0x08 para ramificações de classificação/estado.

A rotina atualiza flags nos registros e contadores por perfil. O campo dwPropertyID fica semanticamente identificado, embora esta função não o compare diretamente com o conteúdo de um registro. O índice alto e o ID da propriedade são dimensões diferentes e não devem ser fundidos.

FUN_75371b50 conta entradas de um grupo auxiliar cujo campo de flags contém 0x08000400; essa contagem participa da preparação dos buffers de stride 0x28 em FUN_7537178d.

## 5. Correções e limites

- A interpretação anterior de “campo intermediário sem semântica nominal” está superada por esta associação.
- A cobertura completa é de 151 posições: 21 + 21 + 21 + 22 + 22 + 22 + 22. O subtotal de 107 corresponde apenas aos perfis 0..4.
- O ID da propriedade não é o índice de registro codificado nos bits 31..20.
- As flags do byte inferior ainda não têm nomes simbólicos completos; somente seus ramos e a passagem do subcampo 0x30 ao gate foram demonstrados.
- A identidade dos sete perfis de cabeçalho continua em aberto.
- A descoberta não fecha o leitor final do bitmap principal +0x28; esse fluxo permanece separado.

## 6. Fontes de nomenclatura OLE DB

- oledb.h, enumerações DBPROPENUM, DBPROPENUM20 e GUID DBPROPSET_ROWSET: https://chromium.googlesource.com/chromium/deps/perl/+/6f3e5028eb65d0b4c5fdd792106ac4c84eee1eb3/c/i686-w64-mingw32/include/oledb.h
- .NET System.Data.OleDb, constantes de IDs DBPROP: https://source.dot.net/System.Data.OleDb/OleDb_Util.cs.html

As fontes públicas são usadas para nomear IDs padronizados; a presença dos valores, sua ordenação e sua associação ao array de 69 propriedades são evidências do próprio binário.

## 7. Próximas trilhas paralelas

1. Nomear e separar os sete perfis estáticos usando os callsites de FUN_75376ae9 e a origem dos parâmetros.
2. Mapear os flags inferiores 0x01/0x02/0x04/0x08/0x10/0x20 para os estados dos registros 0x28.
3. Relacionar os 22 IDs rowset aos descritores intermediários e aos callbacks/produtores que preenchem os campos de estado.
4. Continuar a busca do leitor final de +0x28, sem usar o leitor do layout alternativo +0x18 como substituto.


## 8. Errata de contagem

A leitura completa do bloco de cabeçalhos e o fluxo de controle de FUN_7537697a demonstram sete perfis. Além dos cinco primeiros (subtotal 107), existem os perfis 5 e 6, nas listas 0x753d93a8 e 0x753d9350, com 22 descritores cada. A contagem integral é 151. O título e as referências ao subtotal devem ser lidos à luz desta errata.
