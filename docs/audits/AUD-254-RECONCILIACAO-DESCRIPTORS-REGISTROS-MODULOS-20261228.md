# AUD-254 — Reconciliação dos descriptors por registro nominal de módulo

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário de referência:** `Sorteio/Sorteio.exe`  
**Tamanho:** 909.312 bytes  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**SHA-256 de referência:** `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`

## 1. Objetivo e resultado

A sequência anterior propôs seguir os descriptors `0040CDB8`, `0040D5F0`, `0040D350` e `0040CC68` como possíveis elementos encadeados. A leitura conjunta dos registros de módulo e dos pools de nomes mostra que eles correspondem a registros nominais distintos, adjacentes na região de metadata, e não devem ser tratados como filhos do descriptor de `frmImgBola` ou como uma única cadeia de subestruturas.

A correlação nominal foi feita por três elementos observados em cada registro: ponteiro para nome ANSI, ponteiro para descriptor e campo +0x18 do descriptor apontando para o respectivo sub-bloco.

## 2. Matriz de reconciliação

| Nome ANSI | Registro | Descriptor | Sub-bloco apontado |
|---|---:|---:|---:|
| `frmConfigGeralRodada` | `00417DEC` | `0040CCD8` | `00417E04` |
| `frmFundo` | `00417E34` | `0040D350` | `00417E34` |
| `basRotinasBingo` | `00417E64` | `0040CC68` | `00417E64` |
| `frmImgBola` | `00417EC4` | `0040CF40` | `00417EC4` |
| `basSenhaMes` | `00417EF4` | `0040CDB8` | `00417EF4` |
| `frmSenhaMes` | `00417F24` | `0040D5F0` | `00417F24` |

**Nota de interpretação:** a coluna “sub-bloco apontado” repete o início do registro correspondente porque o descriptor, em cada caso, aponta para esse endereço. Os registros são contíguos na região de metadata. Essa contiguidade não significa que um registro seja continuação do anterior, nem que os descriptors sejam aninhados uns nos outros.

## 3. Evidências individuais

### 3.1 basSenhaMes — descriptor 0040CDB8

O descriptor contém:
- +0x00: `00080001`;
- +0x04: `00417D20`;
- +0x18: `00417EF4`;
- +0x1C: `004DC178`;
- +0x24: `051DBF10`.

O registro/sub-bloco em `00417EF4` contém:
- +0x00: `0040CDB8` (referência ao descriptor);
- +0x08: `0041CA98`;
- +0x10: `004DC180`;
- +0x18: `00418328`;
- +0x1C: `00000008`.

O pool em `00418328` inicia no segmento ANSI `basSenhaMes`. A identificação nominal é coerente com o descriptor e com o registro.

### 3.2 frmSenhaMes — descriptor 0040D5F0

O descriptor contém:
- +0x00: `00090001`;
- +0x04: `00417D20`;
- +0x0C: `00479A2C`;
- +0x18: `00417F24`;
- +0x1C: `004DC194`;
- +0x24: `07C70DA0`.

O registro/sub-bloco em `00417F24` contém:
- +0x00: `0040D5F0`;
- +0x08: `0041CBEC`;
- +0x18: `00418334`;
- +0x1C: `00000003`;
- +0x20: `0041813C`.

O pool em `00418334` inicia no nome ANSI `frmSenhaMes`.

### 3.3 frmFundo — descriptor 0040D350

O descriptor contém:
- +0x00: `00040001`;
- +0x04: `00417D20`;
- +0x0C: `004799EC`;
- +0x18: `00417E34`;
- +0x1C: `004DC108`;
- +0x24: `051CB348`.

O registro/sub-bloco em `00417E34` contém:
- +0x00: `0040D350`;
- +0x08: `0041A3D8`;
- +0x18: `004182F0`;
- +0x1C: `00000001`;
- +0x20: `0041811C`.

O pool em `004182F0` inicia no nome ANSI `frmFundo`.

### 3.4 basRotinasBingo — descriptor 0040CC68

O descriptor contém:
- +0x00: `00050001`;
- +0x04: `00417D20`;
- +0x18: `00417E64`;
- +0x1C: `004DC080`;
- +0x24: `051AF6D8`.

O registro/sub-bloco em `00417E64` contém:
- +0x00: `0040CC68`;
- +0x08: `00418E3C`;
- +0x0C: `0041C618`;
- +0x10: `004DC088`;
- +0x14: `004DC140`;
- +0x18: `004182FC`;
- +0x1C: `0000000E`.

O pool em `004182FC` inicia no nome ANSI `basRotinasBingo`.

## 4. Referências cruzadas e cautelas

A busca por referências DWORD encontrou:
- `0040CDB8`: referência no registro `00417EF4` e uma referência em `0040CDB4`;
- `0040D5F0`: registro `00417F24`, além de referências em `.text` e na região de descriptors;
- `0040D350`: registro `00417E34`, referências em `.text` e na região de descriptors;
- `0040CC68`: registro `00417E64`.

As referências em `.text` indicam que os descriptors são mencionados pelo código, mas não revelam, por si só, o papel exato dos operandos, a instância em runtime ou a tabela de eventos. A correlação nominal de módulo também não identifica handlers individuais.

Os pools `004182F0`, `004182FC`, `00418328` e `00418334` são segmentos de uma região de nomes ANSI concatenados. A associação de cada início de segmento ao nome do módulo é sustentada pela leitura do texto, mas os campos numéricos próximos não foram interpretados como índice de evento sem evidência adicional.

## 5. Correção de interpretação para a sequência

Os endereços examinados nesta etapa são descriptors de módulos distintos:
- `0040CDB8` → `basSenhaMes`;
- `0040D5F0` → `frmSenhaMes`;
- `0040D350` → `frmFundo`;
- `0040CC68` → `basRotinasBingo`.

Eles não constituem, com base nos dados observados, uma cadeia de descriptors-filhos de `frmImgBola`. O fato de seus registros estarem próximos e aparecerem na região contígua iniciada em `00417EC4` não autoriza agrupar suas semânticas.

O descriptor `0040CCD8` continua associado nominalmente a `frmConfigGeralRodada`, conforme AUD-253. O descriptor `0040CF40` continua associado a `frmImgBola`.

## 6. Próxima sequência prioritária

1. Reconciliar o restante da tabela de registros de módulo, avançando por registros identificados por seus próprios ponteiros para nomes e descriptors.
2. Para cada descriptor, documentar apenas referências de código com contexto de instrução e distinguir referências a metadata de referências a instâncias.
3. Investigar os campos de metadata que parecem conter contagens/flags, sem atribuir semântica por semelhança.
4. Correlacionar nomes de procedures com os registros de eventos e só então testar a hipótese de ligação a VAs de handlers.
5. Preservar as associações ainda candidatas como tais; não inferir dispatch por proximidade, nome parecido ou referência isolada.

## 7. Segurança

Análise estática, somente leitura, sobre o executável versionado e com identidade SHA-256 validada. Nenhuma execução do aplicativo, operação de banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment, modificação do executável ou alteração de `main` foi realizada.
