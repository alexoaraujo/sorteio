# AUD-287 — Delimitação da região 00401000–004015D8 e mapas locais de procedimentos

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação das AUD-276/AUD-286. A região `00401000–004015D8` foi examinada como DWORDs little-endian e WORDs, com varredura de referências absolutas e comparação dos endereços apontados. O objetivo foi separar a região compacta de slots dos blocos estruturados adjacentes, sem converter os valores compactados em endereços presumidos.

## 2. Limite da região compacta

Entre `00401000` e `004013B0`, inclusive, há 237 DWORDs consecutivos. Todos apresentam byte mais significativo `0x66`; os valores do WORD superior observados e suas frequências são:

| WORD superior | Ocorrências |
|---|---:|
| 6600 | 1 |
| 6601 | 5 |
| 6602 | 41 |
| 660D | 21 |
| 660E | 77 |
| 660F | 35 |
| 6610 | 57 |
| **Total** | **237** |

A partir de `004013B4`, esse padrão termina e surgem DWORDs zero, valores pequenos e VAs lineares para regiões de código/dados. Isso delimita uma transição física; não resolve a codificação dos 237 DWORDs anteriores.

Os slots usados nas AUD-276/AUD-286 — incluindo `00401084`, `004010A8`, `00401198`, `004011D8`, `004011E8`, `00401208`, `0040130C` e `0040133C` — contêm valores da região compacta ou de sua continuação imediata. Os bytes permanecem sem interpretação como VAs lineares.

## 3. Primeiro bloco estruturado: procedimento iniciado em 0047A0D0

O endereço `004013B8` é carregado pelo código em `0047A0FC` para a variável local indicada pela instrução `C7 45 EC B8 13 40 00`. O inventário decompilado identifica `0047A0D0` como `frmDtIniSorteio.cmdCancelar_UnknownEvent_9`.

A estrutura apontada por `004013B8` contém:

| VA | DWORD |
|---|---:|
| 004013B8 | 00140075 |
| 004013BC | 0047A3A7 |
| 004013C0 | 00000000 |
| 004013C4 | 0047A3AE |
| 004013C8 | 00401428 |
| 004013CC | 004013D8 |
| 004013D0 | 00401438 |
| 004013D4 | 00000000 |

O endereço `004013D8` inicia uma tabela com contagem `0x11` e 17 DWORDs de destino, de `004013DC` a `0040141C`. Os 17 valores apontam para endereços dentro da janela do procedimento iniciado em `0047A0D0`:

`0047A125, 0047A12C, 0047A13B, 0047A13B, 0047A14B, 0047A14B, 0047A19F, 0047A1A4, 0047A1A4, 0047A221, 0047A226, 0047A37F, 0047A381, 0047A390, 0047A392, 0047A3A1, 0047A3A1`.

O endereço `00401438` inicia outra tabela com contagem `0x11` e 17 WORDs de estado/índice em `0040143E–0040145E`. Os valores incluem `0000`, `0064` e `0065`; não foi atribuída semântica aos códigos.

## 4. Segundo bloco estruturado: procedimento iniciado em 0047A420

O endereço `00401460` é carregado em variável local pelo código em `0047A44C`, com instrução `C7 45 EC 60 14 40 00`. O inventário identifica `0047A420` como `frmDtIniSorteio.cmdOK_UnknownEvent_9`.

A estrutura começa com:
- `+00 = 00140075`;
- `+04 = 0047A6F7`;
- `+08 = 00000000`;
- `+0C = 0047A6FE`;
- `+10 = 004014D0`;
- `+14 = 00401480`;
- `+18 = 004014E0`;
- `+1C = 00000000`.

A tabela em `00401480` contém contagem `0x11` e 17 DWORDs de destino em `00401484–004014C4`, todos dentro da janela do procedimento iniciado em `0047A420`. A tabela em `004014E0` contém contagem `0x11` e 17 WORDs em `004014E6–00401506`.

## 5. Terceiro bloco estruturado: procedimento iniciado em 0047A770

O endereço `00401508` é carregado em variável local pelo código em `0047A79C`, com instrução `C7 45 EC 08 15 40 00`. O inventário identifica `0047A770` como `frmDtIniSorteio.Form_Load`.

A estrutura começa com:
- `+00 = 00140075`;
- `+04 = 0047AB55`;
- `+08 = 00000000`;
- `+0C = 0047AB5D`;
- `+10 = 00401590`;
- `+14 = 00401528`;
- `+18 = 004015A0`;
- `+1C = 00000000`.

A tabela em `00401528` contém contagem `0x18` e 24 DWORDs de destino em `0040152C–00401588`, dentro da janela do procedimento iniciado em `0047A770`. A tabela em `004015A0` contém contagem `0x18` e 24 WORDs em `004015A6–004015D4`.

## 6. Interpretação limitada

Os três blocos repetem uma forma estrutural:
- cabeçalho com valor `00140075`;
- dois endereços de código dentro do procedimento;
- ponteiros para uma tabela de DWORDs com destinos internos;
- ponteiro para uma tabela paralela de WORDs;
- contagens iguais nas duas tabelas de cada procedimento.

A combinação de ponteiros para endereços internos, tabelas paralelas de contagem igual e carregamento do endereço-base em variável local no início dos procedimentos é compatível com metadados locais de estado/controle de fluxo, possivelmente ligados a tratamento de erro ou limpeza de recursos. Essa hipótese não foi promovida a fato: a semântica dos campos e dos WORDs ainda não está demonstrada.

Essas tabelas não foram classificadas como listas de eventos de formulário, vtables COM ou destinos de métodos ADO.

## 7. Próxima sequência prioritária

- Comparar os três blocos com estruturas equivalentes de outros procedimentos, especialmente procedimentos de `envJogoBingo` e `RotinasSQL`.
- Decodificar os usos dos campos `+04`, `+0C`, `+10`, `+14` e `+18` no código consumidor.
- Verificar se os WORDs das tabelas paralelas representam estados, índices ou outra codificação, sem atribuição antecipada.
- Manter os 237 DWORDs com WORD superior `0x66xx` como codificação não resolvida.

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — IAT de MSVBVM60 identificada (AUD-300)

A região `00401000–004013B4` é a IAT do único descriptor de importação, `MSVBVM60.DLL`, não uma tabela opaca de tokens. O PE informa IAT RVA `0x1000`, tamanho `0x3B8`, FirstThunk `0x1000`, OriginalFirstThunk `0xDABFC), 237 importações e DWORD zero terminador em `004013B4`. As 237 entradas são resolvidas pelo INT; os valores `0x66xx` são ponteiros vinculados ao runtime VB6. A região de dados estruturados começa em `004013B8`, após o terminador. Ver AUD-300 para a tabela integral.
