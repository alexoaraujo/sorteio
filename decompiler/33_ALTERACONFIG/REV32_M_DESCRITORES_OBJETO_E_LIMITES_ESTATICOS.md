# REV32-M — descritores de objeto VB6 e limites da análise estática

Data: 2026-12-17  
Branch: `decompiler`  
Binário: `AlteraConfig.exe` — blob `4d85f6841e39be69c224c310b01ce9cf9d3063e3`

## 1. Escopo

Prosseguir da validação dos call sites em REV32-L, examinando os bytes do Object Table, os três descritores de objeto, os ObjectInfo e os ponteiros de metadados associados. O objetivo é verificar se a imagem estática contém uma tabela que permita resolver diretamente o destino de `+0x704`.

## 2. Estruturas de objeto confirmadas

Os endereços registrados no metadata foram relidos diretamente no PE. A tabela de descritores usa stride de 48 bytes (`0x30`) nos três registros:

| Objeto | Descriptor | ObjectInfo | Nome pointer | Contagem declarada |
|---|---:|---:|---:|---:|
| `frmConfigura` | `00403CE8` | `00402D80` | `00403DE8` | 7 |
| `modVBGuard` | `00403D18` | `004022A8` | `00403DF8` | 5 |
| `frmVBGuard` | `00403D48` | `004026E0` | `00403E04` | 21 |

### Campos visíveis dos descritores

| VA | DWORD +0x00 | DWORD +0x04 | DWORD +0x08 | DWORD +0x18 | DWORD +0x1C |
|---|---:|---:|---:|---:|---:|
| `00403CE8` | `00402D80` | `FFFFFFFF` | `00404074` | `00403DE8` | 7 |
| `00403D18` | `004022A8` | `FFFFFFFF` | `004044A4` | `00403DF8` | 5 |
| `00403D48` | `004026E0` | `FFFFFFFF` | `00405234` | `00403E04` | 21 |

Os campos foram transcritos como DWORDs observados. A semântica de cada campo além das relações já documentadas não é presumida aqui.

## 3. ObjectInfo: ponteiros e conteúdo

### `frmConfigura` — ObjectInfo `00402D80`

Primeiros campos:
- `+0x00 = 00000001`
- `+0x04 = 00403C94`
- `+0x0C = 00406F94`
- `+0x1C = 00403E58`
- `+0x2C = 00402E00`
- `+0x3C = 00403204`

O conteúdo seguinte contém pares de ponteiro/valor e referências a metadados de controles/propriedades. Não é uma tabela simples de ponteiros de funções: por exemplo, `00402DE0` contém `01B70007`, `006C0068`, `004031E8`, `0040EBB8`, indicando campos heterogêneos no registro.

### `modVBGuard` — ObjectInfo `004022A8`

Primeiros campos:
- `+0x00 = 00010001`
- `+0x04 = 00403C94`
- `+0x18 = 00403D18`
- `+0x1C = 0040E01C`
- `+0x24 = 004022E0`
- `+0x34 = 004022E0`

A região a partir de `004022E8` contém referências a endereços de código/metadados em `00404E20`–`004051E0), acompanhadas por valores pequenos (predominantemente 7). Esses pares não foram reinterpretados como vtable: o formato e a função dos campos ainda exigem validação contra a especificação do formato VB6.

### `frmVBGuard` — ObjectInfo `004026E0`

Primeiros campos:
- `+0x00 = 00020001`
- `+0x04 = 00403C94`
- `+0x0C = 00406FD4`
- `+0x18 = 00403D48`
- `+0x1C = 0040E04C`
- `+0x20 = 0000000E`
- `+0x24 = 0040275C`

A região `00402700` em diante inclui descritores heterogêneos de controles/propriedades, não uma sequência inequívoca de destinos de função. O ponteiro `00406FD4` também foi inspecionado: seus DWORDs iniciais incluem `004026E0` e referências para `00407014`/ `00407104`, mas não há evidência de que essa estrutura seja a tabela alcançada pelos call sites `+0x704`.

## 4. Metadados de métodos e nomes

O cruzamento com strings e registros do binário confirma nomes já extraídos:
- `CRIPTO` em torno de `0040406C);
- `SetProgrammerData` em `00405210)–`0040521F);
- `ErrDetails` em `00405220)–`0040522F).

Esses nomes são coerentes com os métodos/propriedades mapeados em REV32-I/J. Não foi demonstrado que qualquer um deles seja o membro chamado por `+0x704`.

## 5. Seção .data e implicação

A seção `.data` tem RVA `0xE000`, RawPointer `0xE000`, RawSize `0x1000`. A inspeção dos DWORDs na faixa inicial `0040E000`–`0040E37F` encontrou somente zeros no arquivo.

Isso é compatível com armazenamento global inicializado em zero no arquivo e preenchido durante a execução, mas não prova que todos os objetos dinâmicos residam nessa faixa. Os ponteiros vistos em ObjectInfo apontam para endereços de metadados e estruturas em outras regiões da imagem. O conteúdo estático da seção `.data` não fornece uma vtable pronta para leitura do slot 449.

## 6. Relação com +0x704

REV32-L confirmou as instruções:
- `004088F2: FF 92 04 07 00 00`
- `0040ABAB: FF 90 04 07 00 00`
- `0040AEAB: FF 90 04 07 00 00`
- `0040D299: FF 90 04 07 00 00`

A análise dos descritores/ObjectInfo não encontrou, até aqui, uma tabela estática identificável cuja entrada em `+0x704` corresponda ao destino dessas chamadas. O offset é grande em relação às contagens de métodos declarados, mas isso não autoriza classificá-lo como índice de método público.

### Estado epistemológico

**Confirmado**
1. Os três descritores e seus ObjectInfo existem nos endereços indicados.
2. O stride observado entre descritores é `0x30).
3. Os ObjectInfo contêm ponteiros para outras estruturas de metadados e registros heterogêneos.
4. A região bruta inicial examinada de `.data` está zerada no arquivo.
5. Os nomes `CRIPTO`, `SetProgrammerData` e `ErrDetails` aparecem no binário.

**Inferido**
1. Os ObjectInfo organizam metadados de objetos VB6, controles e propriedades.
2. Parte das estruturas globais é inicializada ou preenchida pelo runtime durante a execução.

**Pendente**
1. Semântica formal de todos os campos dos ObjectInfo.
2. Identidade e layout da tabela usada como base pelos quatro dispatches.
3. Destino de `[objeto+0x704]` e assinatura da função.
4. Correspondência entre o ponteiro `00406F94`/`00406FD4` e estruturas de dispatch — ainda não provada.

## 7. Próxima etapa — REV32-N

1. Seguir estaticamente os ponteiros de ObjectInfo para separar tabelas de eventos, controles, propriedades e metadados de métodos.
2. Identificar os descritores de `Form_Load`, `cmdOk_Click`, `RecuperaRegistro` e eventos de opção usando os endereços e nomes de strings, sem inferir o proprietário apenas pelo texto.
3. Confrontar as entradas recuperadas com o mapa de procedimentos do listing.
4. Se não surgir tabela que contenha o destino, encerrar a hipótese estática e registrar como requisito um dump de memória em runtime, com objeto-base e DWORD em `+0x704`.

## 8. Impacto

Nenhuma alteração em `modPersistencia.bas`. Nenhum nome foi atribuído ao slot `+0x704`. REV32-M amplia a evidência sobre as estruturas VB6, mas não resolve o destino do dispatch.
