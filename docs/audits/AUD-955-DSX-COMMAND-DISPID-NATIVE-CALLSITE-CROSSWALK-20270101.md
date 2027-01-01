# AUD-955 — Extração de CommDispId/RsDispId do DSX e crosswalk com callsites nativos

Data: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230

## 1. Resultado executivo

O binário `envJogoBingo.dsx` contém um par de IDs de 32 bits imediatamente antes do primeiro campo UTF-16LE com o nome de cada comando. Para os 34 nomes inventariados em AUD-941, os dois inteiros little-endian foram extraídos em 34/34 registros.

A atribuição dos campos é sustentada por correspondências nativas:

- Primeiro DWORD (`name_offset - 8`): `CommDispId`.
- Segundo DWORD (`name_offset - 4`): `RsDispId`; `0xFFFFFFFF` significa ausência de Recordset associado.

O crosswalk numérico encontrou **11/34 CommDispIds** em chamadas nativas e **8/19 RsDispIds positivos** em chamadas nativas. Permanecem **23 comandos sem callsite CommDispId** no corpus de listagens pesquisado. Ausência no corpus não prova que o comando seja inutilizado.

O resultado integral por registro, incluindo offsets de string e VAs nativas, está em `AUD-955-DSX-COMMAND-DISPID-NATIVE-CALLSITE-CROSSWALK-20270101.csv`.

## 2. Fonte e método de extração

- Arquivo: `D:\Ghidra_Loto\Nova pasta\envJogoBingo.dsx`
- Tamanho: 15.356 bytes
- SHA-256: `0587959b2880ef7e93d983af7755fbd980b35a993e50648d4f4f213fed36fb81`
- Inventário de nomes: AUD-941, 34 registros.
- Encoding dos nomes: UTF-16LE.
- Para cada `data_environment_name`, foi localizada a primeira ocorrência UTF-16LE no DSX. Os DWORDs assinados nos oito bytes anteriores foram lidos como `CommDispId` e `RsDispId`.

Validações:

- 34/34 nomes encontrados.
- 34/34 CommDispIds distintos e positivos.
- 19 RsDispIds positivos e distintos; 15 registros têm RsDispId `-1`.
- A ordem dos offsets de nome acompanha a sequência dos registros do inventário.
- O CSV registra a quantidade total de ocorrências de cada nome, evitando ocultar nomes repetidos também no texto SQL.

Os nomes dos campos não aparecem como rótulos ASCII/Unicode no trecho binário. A identificação Comm/Rs é uma interpretação estrutural, validada pelas chamadas nativas abaixo e por cross-checks anteriores; não é uma string de campo literal no DSX.

## 3. Cross-checks independentes

| Comando | CommDispId | RsDispId | Callsite Comm | Callsite Rs | Evidência anterior |
|---|---:|---:|---|---|---|
| `qryBuscaJogoRodada` | `0x4D6` | `0x583` | `004CE529` | `004CE373` e outros | AUD-924 |
| `qryBuscaCadJogada` | `0x4DC` | `0x4E1` | `004CF377` | `004CF031` e outros | AUD-924 |
| `qryAtuJogoRodadaAtual` | `0x4F1` | `-1` | `004CEBA8` | — | AUD-924 |

Esses matches confirmam a leitura dos dois DWORDs como IDs distintos de comando e Recordset.

## 4. Callsite scan nativo

Corpus: 23 arquivos de listagem `.bas`, `.frm`, `.dsr` e `.vbp` em `D:\Ghidra_Loto\Nova pasta`, mais o listing consolidado `Sorteio/decompile/Sorteio.bas` do repositório.

Método: procurar pushes imediatos correspondentes aos IDs extraídos e verificar o helper late-bound subsequente:

- `CommDispId`: push seguido de `__vbaLateIdCall`.
- `RsDispId`: push seguido de `__vbaLateIdCallLd`, seguido nos exemplos por `__vbaCastObjVar` e armazenamento do objeto Recordset.

Os callsites mapeados carregam o receiver DataEnvironment a partir do global `004DC064`. Exemplos representativos:

- `004CE529`: CommDispId `0x4D6`, `__vbaLateIdCall`.
- `004CE373`: RsDispId `0x583`, `__vbaLateIdCallLd`.
- `004CF377`: CommDispId `0x4DC`, `__vbaLateIdCall`.
- `004CF031`: RsDispId `0x4E1`, `__vbaLateIdCallLd`.
- `004D5067`: CommDispId `0x3FE`, `__vbaLateIdCall`.
- `004D4F2C`: RsDispId `0x596`, `__vbaLateIdCallLd`.

### 4.1 Os 11 comandos com CommDispId localizado

| Comando | CommDispId | RsDispId | VA Comm | VA(s) Rs |
|---|---:|---:|---|---|
| `qryNRodadaAtual` | `0x3FE` | `0x596` | `004D5067` | `004D4F2C` |
| `qryCartelasRodada` | `0x434` | `0x4FF` | `004C0726` | `004C05EB` |
| `qryJogadoresBaterLinha` | `0x448` | `0x500` | `004D4421` | `004D42E6` |
| `qryJogadoresBaterBingo` | `0x44E` | `0x501` | `004D48C1` | `004D4786` |
| `sp_IniciarVenda` | `0x458` | `-1` | `004BC29C` | — |
| `qryCadConfigGeralRodada` | `0x4AC` | `0x558` | `0047D9AC` | `0047D871` |
| `qryBuscaJogoRodada` | `0x4D6` | `0x583` | `004CE529` | 10 callsites, ver CSV |
| `qryBuscaCadJogada` | `0x4DC` | `0x4E1` | `004CF377` | 5 callsites, ver CSV |
| `qryAtuJogoRodadaAtual` | `0x4F1` | `-1` | `004CEBA8` | — |
| `qryBuscaValoresRodada` | `0x52F` | `0x534` | `004BF7FB` | `004BF687` |
| `sp_AtuConfigRodadaEmVenda` | `0x581` | `-1` | `004D4ED8` | — |

O total de oito RsDispIds mapeados corresponde a oito comandos; os callsites repetidos para `0x583` e `0x4E1` representam usos repetidos do mesmo Recordset, não novos comandos.

## 5. Os 23 comandos sem CommDispId callsite no corpus

| Comando | CommDispId | RsDispId |
|---|---:|---:|
| `sp_NovaRodada` | `0x3F3` | `-1` |
| `sp_BolaSorteada` | `0x3F9` | `-1` |
| `qryVerBolaSorteada` | `0x42B` | `0x433` |
| `qryBuscaConfigRodada` | `0x45A` | `0x517` |
| `qryAtuConfigRodadRES` | `0x46D` | `-1` |
| `qryAtuStatusRodada` | `0x46F` | `-1` |
| `qryVerStatusRodada` | `0x478` | `0x47D` |
| `qryCadConfigGeralPreVenda` | `0x4A8` | `0x53B` |
| `qryBuscaVlConfigRodadaGeral` | `0x4C0` | `0x4C9` |
| `qryCadTipoJogada` | `0x4CA` | `0x4CC` |
| `qryCadJogoRodadaAtual` | `0x4CD` | `0x4D5` |
| `qryInserirGanhadorRodada` | `0x4E4` | `-1` |
| `qryAtuConfigGeralPreVenda` | `0x4E6` | `-1` |
| `qryAtuConfigGeralRodada` | `0x4E8` | `-1` |
| `sp_ProvaveisCartelas_OLD` | `0x4F7` | `0x58E` |
| `qrySeleJogadorPreVenda` | `0x509` | `0x512` |
| `sp_VenderCartelasPreVenda` | `0x510` | `-1` |
| `qryExcluirJogadorPreVenda` | `0x513` | `-1` |
| `qryAchaVlArrecRodada` | `0x528` | `0x52D` |
| `qrySeleTodasCartelas` | `0x535` | `0x537` |
| `qryAtuConfigRodada` | `0x556` | `-1` |
| `sp_Chat` | `0x560` | `-1` |
| `sp_AtuInfoRodada_Config` | `0x57A` | `-1` |

### 5.1 Relação com os comandos ADO dinâmicos

`sp_NovaRodada` (`CommDispId 0x3F3`) e `sp_AtuInfoRodada_Config` (`CommDispId 0x57A`) não aparecem como pushes de CommDispId no corpus. Os mesmos nomes aparecem como BSTRs de CommandText em objetos ADODB.Command dinâmicos, em AUD-942/AUD-943/AUD-954. Isso demonstra dois caminhos estáticos distintos; não prova que os comandos DSX sejam inutilizados.

## 6. Limites

- A extração de IDs cobre os 34 nomes do DSX; não recupera o código-fonte VB6 nem o SQL server-side.
- O scan depende de pushes imediatos e dos helpers late-bound reconhecidos. Outros padrões de acesso, módulos ausentes ou código não presente nas listagens podem conter callsites adicionais.
- Um ID sem callsite no corpus significa `NOT_FOUND_IN_SCANNED_LISTINGS`, não `UNUSED`.
- O valor `RsDispId = -1` indica ausência de Recordset associado no registro DSX; não indica falha de execução.
- A classificação dos campos foi inferida e validada por correspondências cruzadas, pois os nomes CommDispId/RsDispId não aparecem como rótulos textuais no bloco binário.

## 7. Próximas etapas

1. Rastrear os 23 CommDispIds sem callsite através de listagens de módulos/formulários ausentes, P-code e referências de objetos.
2. Separar o acesso ao comando DataEnvironment (`CommDispId`) do acesso ao Recordset (`RsDispId`) em cada procedimento.
3. Investigar especialmente os comandos DSX `sp_NovaRodada` e `sp_AtuInfoRodada_Config`, cujos nomes também são usados em ADO CommandText dinâmico.
4. Manter `Sub Main`, os módulos de zero bytes e os oito destinos stored procedure sem implementação autoritativa como pendências independentes.

Nenhuma conexão de banco foi aberta, nenhum comando SQL foi executado e nenhum DLL/OCX foi registrado.

## 8. Confirma??o entre branches

A branch `decompiler` (commit `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`) cont?m `envJogoBingo.dsx` com Git blob SHA `cb29b8f2043ce0500117d80394c4c1df02243f5a`, id?ntico ao `git hash-object` do DSX local. O crosswalk hist?rico `DSX_COMANDOS_XREF_CANDIDATOS.csv` confirma os primeiros offsets UTF-16LE de nome em **34/34 comandos**. A valida??o hist?rica dos par?metros informa 79 registros, 79 offsets ?nicos e zero diverg?ncias de releitura, sem valida??o runtime/provider. Detalhes e diverg?ncias de binder est?o em AUD-956.

## 9. Valida??o no execut?vel

O arquivo `Sorteio.exe` (PE32/i386, ImageBase `00400000`, 909.312 bytes, SHA256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`) foi analisado diretamente. A se??o execut?vel `.text` come?a em VA `00401000`, tem 897.024 bytes; o disassembler x86-32 (Capstone, skipdata) decodificou 313.023 instru??es.

O scan procurou `push imm32` com os 34 CommDispIds e 19 RsDispIds positivos, seguido em at? 15 instru??es de chamada ao helper IAT `00401044` (`__vbaLateIdCall`) ou `004011D4` (`__vbaLateIdCallLd`). Resultado: **32 matches** ? 11 CommDispId e 21 RsDispId ? e todos coincidem exatamente com os VAs do crosswalk de listagens. Nenhum callsite adicional foi encontrado no `.text` para os 23 comandos sem CommDispId no AUD-955.

O CSV `AUD-955-DSX-EXECUTABLE-BINARY-CALLSITE-VALIDATION-20270101.csv` registra os 32 matches. Limite: o scan valida esse padr?o de chamada e a se??o execut?vel; n?o exclui dispatch indireto, IDs materializados por outras instru??es, wrappers alternativos ou c?digo ausente da imagem analisada. Portanto, ?sem callsite? significa sem ocorr?ncia do padr?o pesquisado, n?o prova de comando inutilizado.

### 9.1 Busca de operandos imediatos dos IDs pendentes

Os 34 IDs sem callsite late-bound (23 CommDispIds e 11 RsDispIds) tamb?m foram pesquisados como qualquer operando imediato decodificado na se??o `.text`. Houve somente duas ocorr?ncias, ambas falsas correspond?ncias de controle de fluxo e sem helper late-bound pr?ximo:

- `sp_ProvaveisCartelas_OLD` / CommDispId `0x4F7` em `00433FF9`: operando de `retf 0x4f7`.
- `qryCadJogoRodadaAtual` / RsDispId `0x4D5` em `00450E5E`: seletor de `ljmp 0x4d5:0xac3420b8`.

Os outros 32 IDs n?o apareceram como operandos imediatos decodificados. O arquivo `AUD-955-DSX-PENDING-ID-IMMEDIATE-SCAN-20270101.csv` cont?m uma linha por ID pendente e classifica as duas falsas correspond?ncias. Esse resultado continua limitado ? decodifica??o linear da se??o `.text`; n?o cobre IDs carregados indiretamente, tabelas, wrappers ou instru??es fora do padr?o decodificado.
