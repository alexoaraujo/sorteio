# AUD-527 — Inventário de tabelas internas e marcadores de símbolos no banco Ghidra

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Base verificada antes da escrita:** `12f78403438fc1b7c6acff79947d1e6b8c8b94ea`  
**Escopo:** leitura binária somente leitura de `db.1.gbf` extraído em memória do arquivo compactado. Nenhum Ghidra, executável ou DLL foi iniciado.

## 1. Objetivo e método

A AUD-526 identificou o banco `recovery.rep/idata/00/~00000000.db/db.1.gbf`, mas não examinou seu conteúdo interno. Nesta etapa, o arquivo foi lido como sequência de bytes e submetido a inspeção de cabeçalhos, sequências ASCII imprimíveis e ocorrências de nomes/endereço. Não houve alteração ou extração persistente do banco.

## 2. Identificação física

- Caminho dentro do TAR: `recovery.rep/idata/00/~00000000.db/db.1.gbf`.
- Tamanho: **22.511.616 bytes**.
- Prefixo hexadecimal: `2f30312c34292c2ae17d9d8f95f78ea10000000100004000ffffffff...`.
- O conteúdo não apresenta assinatura de SQLite nem cabeçalho textual simples; contém estruturas binárias e blocos de dados.
- A leitura encontrou milhares de sequências ASCII imprimíveis incorporadas no arquivo, incluindo nomes de tabelas, esquemas de colunas e nomes de símbolos.

## 3. Evidência de tabelas internas

Foram encontrados marcadores textuais de tabelas/índices internos do programa Ghidra, incluindo:

| Offset no arquivo | Marcador |
|---:|---|
| `0xA13F` | `Range Map - AddressSet - CodeMap` |
| `0xA2EB` | `Range Map - Fragment Addresses0` |
| `0xA3DA` | `Fragment Table0` |
| `0xADA3` | `Function Parameters` |
| `0xAE6C` | `Function Definitions` |
| `0xBA03` | `Key;Name;Address;Namespace;Symbol Type;Flags;...` |
| `0xBB33` | `Function Data` |
| `0xBC3F` | `Keys;Bytes;Address;InDelaySlot;` |
| `0xBD40` | `&Address;EOL;Pre;Post;Plate;Repeatable;` |
| `0xBD91` | `Address;Data Type ID;` |
| `0xBDD9` | `Address;Proto ID;Flags;` |

Esses marcadores mostram que o banco contém estruturas relacionadas a funções, parâmetros, fragmentos, mapas de endereços, instruções e símbolos. Eles são nomes/esquemas de tabelas localizados no fluxo binário; não constituem, por si só, os registros decodificados dessas tabelas.

## 4. Ocorrências dos símbolos relevantes

Foram encontradas entradas textuais de símbolos com endereço e ordinal:

- Em offset `0x2FBE15`: `0x103c99  199  MethCallEngine`.
- Em offset `0x2FBF8A`: `0xfd05d  186  ProcCallEngine`.

Também aparecem ocorrências estruturadas de nomes e endereços em outras regiões do banco. A representação inclui bytes binários entre campos, consistente com registros internos serializados, mas sem interpretação de tipo/campo completa não é seguro atribuir todos os bytes adjacentes a atributos específicos.

**Conclusão estrita:** a inspeção confirma que os nomes/endereço de entrada dos dois símbolos estão materializados no banco interno, corroborando o índice exportado. Não recupera o limite final de seus corpos nem estabelece a propriedade de `0xFD06C`.

## 5. O que ainda não foi recuperado

Apesar dos marcadores de tabelas `Function Definitions`, `Function Data`, `Fragment Table`, `CodeMap` e `Instructions`, esta leitura não decodificou:
- chaves/IDs de registros e suas relações;
- registros de definição de função e intervalos de endereços;
- limites e composição de fragmentos;
- instruções ou bytes associados aos endereços-alvo;
- referências e destinos computados;
- flags de sobreposição/compartilhamento.

A busca por strings literais `103ca2` e `fd06c` não encontrou ocorrência ASCII. Isso não significa ausência dos endereços: endereços podem estar codificados em formato binário, segmentado ou comprimido.

## 6. Decisão sobre body ownership

O banco oferece evidência mais rica que os exports TSV: seus marcadores mostram que as estruturas de funções, instruções e fragmentos existem no armazenamento original. Porém, sem decodificar os registros e as relações entre chaves, não há base para afirmar que `0xFD06C` pertence a `ProcCallEngine`.

- `MethCallEngine` permanece identificado em `0x103C99`.
- `ProcCallEngine` permanece identificado em `0xFD05D`.
- O flow `0x103CA2 -> 0xFD06C` permanece como evidência do export de flows, sem ownership comprovado.
- Não classificar a transferência como wrapper, alias, tail-call ou chamada semântica VB6/COM.

## 7. Próxima etapa técnica mínima

A continuação segura é usar um leitor compatível com o formato de banco Ghidra correspondente à versão que criou o projeto, em modo somente leitura, ou uma cópia isolada do artefato, para consultar as tabelas identificadas e exportar:
1. registros de `Function Definitions` e `Function Data` para as funções-alvo;
2. fragmentos e intervalos associados a cada função;
3. registros de instruções no intervalo `0x103C99–0x103CB0` e `0xFD05D–0xFD420`;
4. referências de fluxo e referências computadas que expliquem `0xFD06C`.

Apenas localizar nomes de tabelas ou strings não substitui essa extração. Não se deve improvisar um parser parcial e tratar bytes não interpretados como body bounds.

## 8. Segurança e integridade

- ZIP/TAR lidos em memória; banco inspecionado como dados binários.
- Nenhum projeto aberto no Ghidra.
- Nenhum executável ou `MSVBVM60.DLL` iniciado/carregado.
- Nenhum OCX/ActiveX ou Registry acessado.
- Nenhum workflow executado.
- Nenhum acesso ou alteração de banco de produção/Neon.
- Nenhum código VB6, C# ou Python alterado.
- Nenhum build ou teste executado.

## 9. Decisão

**HOLD — metadados internos identificados, registros de função ainda não decodificados.** A próxima coleta deve empregar leitor compatível com a versão do banco Ghidra e produzir export explícito de intervalos de função e instruções. Até então, a propriedade de `0xFD06C` permanece indeterminada.
