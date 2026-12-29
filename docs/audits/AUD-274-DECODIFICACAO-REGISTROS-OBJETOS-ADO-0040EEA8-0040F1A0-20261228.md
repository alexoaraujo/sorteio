# AUD-274 — Decodificação dos registros de objetos ADO/DataEnvironment

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo e método

Foi examinada a região de dados/metadata em VAs `0040EEA8–0040F1C8`, com leitura DWORD little-endian e conversão PE validada para a seção `.text`. A sequência inclui registros com stride de `0x28` e um registro terminal de formato distinto. Nenhuma rotina foi executada.

## 2. Sequência nominal

Foi delimitada uma sequência de 20 registros com stride `0x28`, começando em `0040EE80` e terminando em `0040F1A0`, precedida por um cabeçalho em `0040EE60`:
- 19 entradas cujo primeiro campo aponta para nomes `rsqry...` ou `rssp_...`;
- uma entrada cujo nome é `DataEnvironment` (`0040EF70`);
- uma entrada cujo nome é `conBingo` (`0040F150`).

A entrada terminal em `0040F1A0` tem campos finais diferentes dos registros anteriores e inclui ponteiros para código/tabelas. O cabeçalho `0040EE60` antecede a sequência e não deve ser contado como um dos 20 registros.

## 3. Esquema recorrente observado

Em muitos registros, os dez DWORDs no stride `0x28` seguem esta disposição observável:

| Deslocamento | Conteúdo observado |
|---|---|
| +00 | ponteiro para cadeia nominal |
| +04 | valor pequeno variável (identificador/código ainda sem semântica) |
| +08 | frequentemente `000B0008` |
| +0C | valor crescente/variável, de `0x3C` até `0x84` |
| +10 | frequentemente ponteiro para `00418B14` |
| +14 | valor pequeno variável |
| +18 | frequentemente zero |
| +1C | frequentemente zero |
| +20 | ponteiro para bloco auxiliar dentro da imagem |
| +24 | valor/ponteiro externo repetido, frequentemente `05181D30` |

A regularidade é estrutural, mas os rótulos “identificador”, “tamanho” e “bloco auxiliar” são apenas descrições posicionais; a semântica dos campos ainda não foi estabelecida.

## 4. Registros e exceções relevantes

| Início | Nome apontado | +04 | +08 | +0C | +10 | +14 | +20 | +24 |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| 0040EE80 | `rsqryJogadoresBaterBingo` | 0501 | 000B0008 | 0038 | 00418B14 | 0583 | 0040F204 | 05181D30 |
| 0040EEA8 | `rsqryBuscaJogoRodada` | 0583 | 000B0008 | 003C | 00418B14 | 0596 | 0040F258 | 05181D30 |
| 0040EED0 | `rsqryNRodadaAtual` | 0596 | 000B0008 | 0040 | 00418B14 | 04E1 | 0040F2AC | 05181D30 |
| 0040EEF8 | `rsqryBuscaCadJogada` | 04E1 | 000B0008 | 0044 | 00418B14 | 0433 | 0040F300 | 05181D30 |
| 0040EF20 | `rsqryVerBolaSorteada` | 0433 | 000B0008 | 0048 | 00418B14 | 0558 | 0040F354 | 05181D30 |
| 0040EF48 | `rsqryCadConfigGeralRodada` | 0558 | 00020008 | 004C | 00418C04 | FFFFFFFF | 0040F3B0 | 05181D40 |
| 0040EF70 | `DataEnvironment` | FFFFFFFF | 000B0008 | 0050 | 00418B14 | 0537 | 0040F3E0 | 05181D30 |
| 0040EF98 | `rsqrySeleTodasCartelas` | 0537 | 000B0008 | 0054 | 00418B14 | 052D | 0040F434 | 05181D30 |
| 0040EFC0 | `rsqryAchaVlArrecRodada` | 052D | 000B0008 | 0058 | 00418B14 | 0512 | 0040F488 | 05181D30 |
| 0040EFE8 | `rsqrySeleJogadorPreVenda` | 0512 | 000B0008 | 005C | 00418B14 | 058E | 0040F4DC | 05181D30 |
| 0040F010 | `rssp_ProvaveisCartelas_OLD` | 058E | 000B0008 | 0060 | 00418B14 | 04D5 | 0040F530 | 05181D30 |
| 0040F038 | `rsqryCadJogoRodadaAtual` | 04D5 | 000B0008 | 0064 | 00418B14 | 04CC | 0040F584 | 05181D30 |
| 0040F060 | `rsqryCadTipoJogada` | 04CC | 000B0008 | 0068 | 00418B14 | 04C9 | 0040F5D8 | 05181D30 |
| 0040F088 | `rsqryBuscaVlConfigRodadaGeral` | 04C9 | 000B0008 | 006C | 00418B14 | 053B | 0040F62C | 05181D30 |
| 0040F0B0 | `rsqryCadConfigGeralPreVenda` | 053B | 000B0008 | 0070 | 00418B14 | 047D | 0040F680 | 05181D30 |
| 0040F0D8 | `rsqryVerStatusRodada` | 047D | 000B0008 | 0074 | 00418B14 | 0517 | 0040F6D4 | 05181D30 |
| 0040F100 | `rsqryBuscaConfigRodada` | 0517 | 000B0008 | 0078 | 00418B14 | 0534 | 0040F728 | 05181D30 |
| 0040F128 | `rsqryBuscaValoresRodada` | 0534 | 00090008 | 007C | 00418D8C | 03E9 | 0040F77C | 05181D50 |
| 0040F150 | `conBingo` | 03E9 | 000B0008 | 0080 | 00418B14 | 04FF | 0040F7C8 | 05181D30 |
| 0040F178 | `rsqryCartelasRodada` | 04FF | 000B0008 | 0084 | 00418B14 | 0500 | 0040F81C | 05181D30 |

| 0040F1A0 | `rsqryJogadoresBaterLinha` | 0500 | 0040F878 | 0040F885 | 00000000 | 0040EE60 | 0040CBD0 | 0040CBD6 |

A última entrada `0040F1A0` aponta para `rsqryJogadoresBaterLinha` e tem:
- +00 `00418DBC`
- +04 `00000500`
- +08 `0040F878`
- +0C `0040F885`
- +10 `00000000`
- +14 `0040EE60`
- +18 `0040EDDC`
- +1C `0040CBCA`
- +20 `0040CBD0`
- +24 `0040CBD6`

Os endereços `0040F878` e `0040F885` começam por instruções `E9 rel32`, cujos destinos calculados são `0047ACD0` e `0047B890`. Nenhum dos dois endereços foi encontrado no inventário textual `Sorteio/decompile/Sorteio.txt`. Isso apenas delimita destinos de salto; não identifica seus papéis.

## 5. Metadados binários apontados pelos registros

- `00418B14` contém 16 bytes `66 02 00 00 00 00 10 00 80 00 00 AA 00 6D 2E A4`, com forma GUID-like.
- `00418C04` contém 16 bytes `34 50 E4 C0 75 57 D0 11 B3 88 00 A0 C9 05 5D 8E`; a cadeia `DataEnvironment` começa em `00418C14`.
- `00418D8C` antecede a cadeia `conBingo` em `00418D9C` e contém bytes binários compatíveis com um identificador de 16 bytes.
- Os ponteiros `0040F258` a `0040F81C` apontam para blocos auxiliares distintos. O passo entre vários desses alvos é `0x54`, compatível com uma coleção de descritores de tamanho regular, mas o conteúdo desses blocos ainda precisa ser decodificado.
- O valor externo `05181D30` repete-se em muitos registros; não é VA dentro da imagem preferida e não deve ser interpretado como endereço estático válido sem contexto de runtime.

Nenhum GUID/CLSID/ProgID foi resolvido nesta etapa. A semelhança com identificadores COM/ADO não autoriza atribuir classe ou interface.

## 6. Conclusões

1. O conjunto de 19 nomes qry/rssp, além de `DataEnvironment` e `conBingo`, integra uma sequência estruturada, não apenas strings soltas.
2. Há um formato recorrente de 10 DWORDs em stride `0x28`, com exceções claras em `0040EF48`, `0040F128` e no registro terminal `0040F1A0`.
3. Os campos de nome, códigos, comprimentos e ponteiros podem agora ser acompanhados individualmente; sua semântica e o comportamento runtime continuam em aberto.
4. A cadeia `DataEnvironment_Initialize` tem referência em `004180E4`, mas isso não prova chamada.
5. Não foi recuperado SQL, string de conexão ou fluxo de execução de consultas.

## 7. Próxima sequência prioritária

- Decodificar os blocos auxiliares `0040F258–0040F81C`, começando pelos alvos do primeiro, do último registro regular e do registro terminal.
- Investigar os identificadores binários em `00418B14`, `00418C04` e `00418D8C` por comparação de bytes e referências, sem resolver CLSID por suposição.
- Decodificar `0040EDDC`, `0040EE60` e as três entradas de thunk do registro terminal.
- Revisar o mapeamento de campos especiais de `0040EF48` e `0040F128`.
- Preservar `main` e o binário original.

## 8. Integridade e limites

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática somente leitura. Não houve execução do aplicativo, conexão ao banco, DML, alteração de Registro ou registro de OCX/ActiveX.
