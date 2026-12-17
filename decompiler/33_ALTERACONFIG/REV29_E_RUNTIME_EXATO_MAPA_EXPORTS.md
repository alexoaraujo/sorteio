# REV29-E — inventário do runtime exato e mapa de exports para __vbaEnd

Data: 2026-12-17  
Branch: `decompiler`  
Base: `d049e1832417435e9fd66ad6049bde95cc9596f7`  
Método: sincronização do branch e artefato atual, inventário de binários, consulta de metadados públicos do PE/runtime e cruzamento de mapas de exports. Nenhum binário foi executado.

## 1. Sincronização e novo artefato

- HEAD confirmado: `d049e1832417435e9fd66ad6049bde95cc9596f7`.
- Artefato Actions mais recente: `17117335641`, `recovery-inventory`, associado ao mesmo HEAD.
- ZIP baixado e SHA-256 verificado: `b5be09a6c98bd39a23b5e9bb2e9d871a6cba6e2b4cab519c0efb31edf7991b91`.
- `summary.json`: checkout `d049e183...`, clean; 35 binários, 36 no inventário combinado; execução e compilação não certificadas.
- O artefato de inventário é metadado/SQLite, não um pacote de disassembly novo do runtime.

## 2. Descoberta importante: o runtime exato já está versionado no repositório

O inventário atualizado lista o arquivo:

- Caminho: `decompiler/sorteio_original/MSVBVM60.DLL`
- Tamanho: `1,386,496` bytes
- SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`
- Git blob SHA: `794c35890febf980e4d86402a72bb58d83139110`

O SHA-256 coincide com o runtime identificado como MSVBVM60.DLL 6.00.9782 em bases públicas de identificação de DLL. Portanto, o PE exato não está ausente do repositório: ele já está versionado. A lacuna desta etapa é a extração local dos bytes/headers e a análise de código do PE, não a identificação do arquivo.

Referências públicas para versão/hash:
- https://manuals.plus/dll/msvbvm60-dll
- https://www.freefixer.com/library/file/MSVBVM60.DLL-53918/

## 3. Mapa de exports e funções candidatas do caminho de reset

A listagem pública de exports associada à entrada 6.00.9782 confirma nomes e ordinais relevantes:
- `EbResetProject`: ordinal 231.
- `EbResetProjectNormal`: ordinal 265.
- `TipUnloadProject`: ordinal 227.
- `EbLibraryUnload`: ordinal 269.
- `EbGetHandleOfExecutingProject`: ordinal 232.

Esses símbolos constituem candidatos concretos para rastrear o reset/unload do projeto. A distinção de nomes sugere pelo menos duas rotas de reset (normal e geral), mas o nome, isoladamente, não demonstra qual delas `__vbaEnd` chama.

Um mapa de exports independente associa `__vbaEnd` ao ordinal 212. Entretanto, a tabela consultada não foi derivada diretamente dos bytes do PE SHA-256 acima; portanto, ordinal 212 fica registrado como pista corroborada externamente, ainda não como validação PE-local desta revisão. Endereços/RVAs publicados para outras builds não foram reutilizados.

## 4. O que esta etapa permite afirmar

| Questão | Estado REV29-E |
|---|---|
| Runtime exato 6.00.9782 presente no repositório | **Confirmado pelo inventário e SHA-256** |
| Nome/versão/tamanho do PE | **Confirmado por inventário e metadados públicos** |
| Exports `EbResetProject`, `EbResetProjectNormal`, `TipUnloadProject` e ordinais | **Confirmados na listagem pública associada à versão 6.00.9782** |
| Ordinal de `__vbaEnd` = 212 | Pista de mapa externo; requer validação no export directory do PE do repositório |
| RVA/VA exata de `__vbaEnd` nessa DLL | Pendente |
| Corpo de `__vbaEnd` e chamadas internas | Pendente |
| Caminho exato `__vbaEnd` → reset/unload | Pendente |
| Helper que libera os objetos module-level e prova do slot `0x004DC0A8` na enumeração | Pendente |

## 5. Próxima sequência REV29-F

1. Materializar o blob `794c35890febf980e4d86402a72bb58d83139110` para análise estática local e validar novamente o SHA-256.
2. Ler o PE export directory diretamente, resolvendo ordinal 212 para RVA/VA e confirmando o nome `__vbaEnd` no próprio binário.
3. Desassemblar a função e seguir chamadas para `EbResetProject`, `EbResetProjectNormal`, `TipUnloadProject` ou outras rotinas internas.
4. Rastrear o enumerador de variáveis globais/module-level e a rotina de Release de objetos.
5. Só declarar o slot `0x004DC0A8` coberto quando houver evidência de que a rotina percorre o descritor/área de dados do projeto onde o slot está localizado.

## 6. Segurança e limites

Análise estática somente. Nenhum EXE/DLL foi executado; nenhuma COM foi ativada; nenhum Registro ou banco foi acessado. Não foi feita inferência de RVA a partir de builds diferentes. O reset semântico documentado de VB6 `End` e o caminho do aplicativo identificado em REV29-D permanecem válidos, mas o mecanismo interno de Release ainda não está demonstrado.
