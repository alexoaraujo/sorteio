# AUD-281 — Consolidação dos 19 objetos rsqry/rssp e reconciliação da coleção ADO

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho:** 909.312 bytes

## 1. Objetivo e método

Consolidação das pendências da AUD-279 e correção da contagem da coleção descrita nas AUD-274/AUD-277. O binário foi recuperado em Base64 e decodificado após remoção de whitespace. Os campos foram lidos como DWORD little-endian, nomes como strings ANSI terminadas em NUL, e todos os blocos auxiliares listados foram comparados diretamente.

A análise permanece estática. Os códigos, flags e campos posicionais são preservados como valores observados; não são renomeados como identificadores de objeto, métodos ou operações sem evidência semântica.

## 2. Correção da contagem e limites

A sequência começa em `0040EE80`, termina em `0040F1A0` e usa stride `0x28`. A diferença entre os endereços é `0x320`, equivalente a 20 intervalos de `0x28`; contando o primeiro e o último registro, são **21 registros**.

A composição confirmada é:
- 19 registros cujo nome começa por `rsqry` ou `rssp_`;
- 1 registro `DataEnvironment`;
- 1 registro `conBingo`.

Assim, a formulação anterior de “20 registros” para a sequência inclusiva estava aritmeticamente incorreta. O cabeçalho `0040EE60` não faz parte desses 21 registros. A contagem global de 19 nomes qry/rssp da AUD-279 permanece consistente.

## 3. Tabela consolidada dos 20 registros regulares

Os campos exibidos são os valores nos offsets indicados em cada registro. `+00` é o ponteiro para o nome ANSI; `+20` aponta para o bloco auxiliar regular.

| Registro | Nome | VA do nome | +04 | +08 | +0C | +10 | +20 |
|---|---|---:|---:|---:|---:|---:|---:|
| 0040EE80 | `rsqryJogadoresBaterBingo` | 00418B34 | 0501 | 000B0008 | 0038 | 00418B14 | 0040F204 |
| 0040EEA8 | `rsqryBuscaJogoRodada` | 00418B90 | 0583 | 000B0008 | 003C | 00418B14 | 0040F258 |
| 0040EED0 | `rsqryNRodadaAtual` | 00418BA8 | 0596 | 000B0008 | 0040 | 00418B14 | 0040F2AC |
| 0040EEF8 | `rsqryBuscaCadJogada` | 00418BBC | 04E1 | 000B0008 | 0044 | 00418B14 | 0040F300 |
| 0040EF20 | `rsqryVerBolaSorteada` | 00418BD0 | 0433 | 000B0008 | 0048 | 00418B14 | 0040F354 |
| 0040EF48 | `rsqryCadConfigGeralRodada` | 00418BE8 | 0558 | 00020008 | 004C | 00418C04 | 0040F3B0 |
| 0040EF70 | `DataEnvironment` | 00418C14 | FFFFFFFF | 000B0008 | 0050 | 00418B14 | 0040F3E0 |
| 0040EF98 | `rsqrySeleTodasCartelas` | 00418C74 | 0537 | 000B0008 | 0054 | 00418B14 | 0040F434 |
| 0040EFC0 | `rsqryAchaVlArrecRodada` | 00418C8C | 052D | 000B0008 | 0058 | 00418B14 | 0040F488 |
| 0040EFE8 | `rsqrySeleJogadorPreVenda` | 00418CA4 | 0512 | 000B0008 | 005C | 00418B14 | 0040F4DC |
| 0040F010 | `rssp_ProvaveisCartelas_OLD` | 00418CC0 | 058E | 000B0008 | 0060 | 00418B14 | 0040F530 |
| 0040F038 | `rsqryCadJogoRodadaAtual` | 00418CDC | 04D5 | 000B0008 | 0064 | 00418B14 | 0040F584 |
| 0040F060 | `rsqryCadTipoJogada` | 00418CF4 | 04CC | 000B0008 | 0068 | 00418B14 | 0040F5D8 |
| 0040F088 | `rsqryBuscaVlConfigRodadaGeral` | 00418D08 | 04C9 | 000B0008 | 006C | 00418B14 | 0040F62C |
| 0040F0B0 | `rsqryCadConfigGeralPreVenda` | 00418D28 | 053B | 000B0008 | 0070 | 00418B14 | 0040F680 |
| 0040F0D8 | `rsqryVerStatusRodada` | 00418D44 | 047D | 000B0008 | 0074 | 00418B14 | 0040F6D4 |
| 0040F100 | `rsqryBuscaConfigRodada` | 00418D5C | 0517 | 000B0008 | 0078 | 00418B14 | 0040F728 |
| 0040F128 | `rsqryBuscaValoresRodada` | 00418D74 | 0534 | 00090008 | 007C | 00418D8C | 0040F77C |
| 0040F150 | `conBingo` | 00418D9C | 03E9 | 000B0008 | 0080 | 00418B14 | 0040F7C8 |
| 0040F178 | `rsqryCartelasRodada` | 00418DA8 | 04FF | 000B0008 | 0084 | 00418B14 | 0040F81C |

A tabela preserva as relações por campo, sem associar automaticamente um identificador binário ao nome do registro seguinte. Por exemplo, `0040EF48+10` aponta para `00418C04`, enquanto o nome do registro seguinte, `DataEnvironment`, começa em `00418C14). Da mesma forma, `0040F128+10` aponta para `00418D8C`, enquanto o nome do registro seguinte, `conBingo`, começa em `00418D9C). A proximidade física não substitui a semântica dos campos.

## 4. Registro terminal

O registro `0040F1A0` contém `rsqryJogadoresBaterLinha`, com nome em `00418DBC`, e não segue o layout regular de dez DWORDs:

| Campo | Valor |
|---|---:|
| +00 | 00418DBC |
| +04 | 00000500 |
| +08 | 0040F878 |
| +0C | 0040F885 |
| +10 | 00000000 |
| +14 | 0040EE60 |
| +18 | 0040EDDC |
| +1C | 0040CBCA |
| +20 | 0040CBD0 |
| +24 | 0040CBD6 |

Os alvos `0040F878` e `0040F885` começam com saltos `E9 rel32`, cujos destinos calculados são `0047ACD0` e `0047B890`. Os destinos permanecem sem nome e sem papel funcional atribuído.

## 5. Reconciliação dos blocos auxiliares

Os 20 registros regulares apontam, por `+20`, para os seguintes blocos:

`0040F204`, `0040F258`, `0040F2AC`, `0040F300`, `0040F354`, `0040F3B0`, `0040F3E0`, `0040F434`, `0040F488`, `0040F4DC`, `0040F530`, `0040F584`, `0040F5D8`, `0040F62C`, `0040F680`, `0040F6D4`, `0040F728`, `0040F77C`, `0040F7C8`, `0040F81C`.

A comparação direta confirmou, em todos esses 20 blocos, o mesmo prefixo de dez DWORDs:

| Offset no bloco | Conteúdo |
|---|---|
| +00 | 00000000 |
| +04 | ponteiro para o campo +08 do registro correspondente |
| +08 | 0040EDDC |
| +0C | 0040CBCA |
| +10 | 0040CBD0 |
| +14 | 0040CBD6 |
| +18 | 0040CC00 |
| +1C | 0040CC06 |
| +20 | 0040CC0C |
| +24 | 0040CC12 |

Isso confirma o vínculo estrutural registro→bloco auxiliar→descritor compartilhado e a repetição dos sete endereços de thunk. Não identifica o significado dos códigos nos registros nem o método ou destino final de cada thunk.

### 5.1 Exceção adicional de rsqryCadConfigGeralRodada

Além do bloco regular `0040F3B0`, o registro `0040EF48` está relacionado à subestrutura `0040F3A8`. Seus DWORDs iniciais observados são:

- +00 `FFFFFFFA`;
- +04 `60030000`;
- +08 `00000000`;
- +0C `0040EF50`;
- +10 `0040EDDC`;
- +14 em diante: sequência de entradas de thunk;
- +34 `0040F870`.

A subestrutura é uma exceção composta; não foi normalizada como se fosse um bloco regular.

### 5.2 Cabeçalho e bloco terminal

O bloco `0040F1B0` tem o mesmo padrão de descritor e sete stubs, mas seu campo +04 aponta para o cabeçalho `0040EE60`, não para o campo +08 de um registro nominal.

O bloco terminal `0040F1A8` contém:
- +00 `0040F878`;
- +04 `0040F885`;
- +08 zero;
- +0C `0040EE60`;
- +10 `0040EDDC`;
- +14..+2C os sete stubs compartilhados.

Esses dois blocos não foram contados entre os 20 blocos auxiliares regulares.

## 6. Inventário dos sete stubs compartilhados

| Stub | Slot indireto |
|---|---:|
| 0040CBCA | 00401208 |
| 0040CBD0 | 0040117C |
| 0040CBD6 | 004011E8 |
| 0040CC00 | 004011D8 |
| 0040CC06 | 004010BC |
| 0040CC0C | 00401000 |
| 0040CC12 | 00401054 |

Os stubs executam saltos indiretos `FF 25` para slots distintos. Conforme a AUD-276, os bytes estáticos nesses slots não foram resolvidos como VAs lineares. Portanto, o destino efetivo permanece desconhecido; não se atribui aos stubs a semântica de métodos ADO.

## 7. Conclusões

1. A coleção inclusiva contém 21 registros com stride `0x28`: 19 nomes `rsqry/rssp_`, `DataEnvironment` e `conBingo`.
2. Os 19 nomes do inventário AUD-279 estão presentes na coleção; nenhum nome foi associado apenas por ordem ou proximidade.
3. Os 20 registros regulares têm blocos auxiliares com o mesmo prefixo estrutural, o descritor `0040EDDC` e sete stubs em sequência estável.
4. `rsqryCadConfigGeralRodada` possui subestrutura adicional `0040F3A8`; o registro terminal `rsqryJogadoresBaterLinha` e seu bloco `0040F1A8` são estruturalmente distintos.
5. O cabeçalho `0040EE60`, os blocos auxiliares e os registros estão correlacionados por ponteiros exatos. Isso não demonstra execução de consulta, SQL, chamada de método ADO ou comportamento runtime.
6. A contagem anterior de 20 para a sequência inclusiva fica corrigida para 21; o histórico dos relatórios anteriores é preservado.

## 8. Próxima sequência prioritária

- Decodificar os contextos de código que referenciam os campos +04/+14 dos registros, distinguindo comparações, indexação e uso real.
- Investigar os destinos `0047ACD0` e `0047B890` do registro terminal com análise de prólogo, fluxo e referências.
- Manter sem resolução os sete destinos indiretos até que a codificação dos slots seja explicada por evidência adicional.
- Preservar `main` e o executável original.

## 9. Segurança e integridade

Binário de referência: blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, 909.312 bytes. Análise estática somente leitura. Nenhuma execução do aplicativo, conexão ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
