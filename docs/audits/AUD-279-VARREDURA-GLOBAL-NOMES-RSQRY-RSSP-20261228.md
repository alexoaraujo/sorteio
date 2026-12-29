# AUD-279 — Varredura global de nomes rsqry/rssp

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Objetivo e método

Após a descoberta de `rsqryJogadoresBaterBingo` na AUD-277, foi feita uma varredura byte a byte de todo o arquivo `Sorteio/Sorteio.exe` para ocorrências ASCII dos prefixos `rsqry` e `rssp_`, extraindo cada cadeia até o terminador NUL (limite de leitura de 100 bytes por ocorrência). A varredura é sobre o arquivo bruto completo, não apenas sobre a região `00418B34–00418DBC`.

## 2. Resultado global

Foram encontradas **19 cadeias únicas**, todas na região contígua correspondente a VAs `00418B34–00418DBC`. Não houve outras ocorrências dos prefixos pesquisados no restante do arquivo.

| VA | Nome |
|---|---|
| 00418B34 | `rsqryJogadoresBaterBingo` |
| 00418B90 | `rsqryBuscaJogoRodada` |
| 00418BA8 | `rsqryNRodadaAtual` |
| 00418BBC | `rsqryBuscaCadJogada` |
| 00418BD0 | `rsqryVerBolaSorteada` |
| 00418BE8 | `rsqryCadConfigGeralRodada` |
| 00418C74 | `rsqrySeleTodasCartelas` |
| 00418C8C | `rsqryAchaVlArrecRodada` |
| 00418CA4 | `rsqrySeleJogadorPreVenda` |
| 00418CC0 | `rssp_ProvaveisCartelas_OLD` |
| 00418CDC | `rsqryCadJogoRodadaAtual` |
| 00418CF4 | `rsqryCadTipoJogada` |
| 00418D08 | `rsqryBuscaVlConfigRodadaGeral` |
| 00418D28 | `rsqryCadConfigGeralPreVenda` |
| 00418D44 | `rsqryVerStatusRodada` |
| 00418D5C | `rsqryBuscaConfigRodada` |
| 00418D74 | `rsqryBuscaValoresRodada` |
| 00418DA8 | `rsqryCartelasRodada` |
| 00418DBC | `rsqryJogadoresBaterLinha` |

## 3. Conclusão de completude delimitada

Para os prefixos ASCII exatos `rsqry` e `rssp_`, a varredura global do arquivo não encontrou cadeias adicionais além das 19 listadas. Isso fecha o inventário nominal desses dois prefixos no binário analisado.

A conclusão não abrange:
- nomes com outros prefixos;
- nomes codificados em UTF-16 ou em outro formato;
- nomes construídos dinamicamente;
- objetos não nomeados;
- consultas SQL armazenadas sem esses prefixos;
- metadados ou objetos criados apenas em runtime.

A cadeia `DataEnvironment` e a conexão `conBingo` continuam sendo identificadores separados, não incluídos na contagem de 19 consultas qry/rssp.

## 4. Correlação estrutural

A lista completa está conectada a registros nominais na coleção que começa em `0040EE80), com cabeçalho em `0040EE60), descritor `0040EDDC) e blocos auxiliares documentados nas AUD-274 a AUD-278. A associação é estrutural; não comprova que as consultas sejam executadas ou que exista SQL recuperável.

## 5. Próxima sequência prioritária

- Consolidar a tabela dos 19 objetos com os endereços de registros, códigos e blocos auxiliares já validados.
- Examinar nomes de outros prefixos e metadados Unicode na mesma região, mantendo o inventário separado por classe de evidência.
- Não promover a inferência de objeto ADO para SQL, tabela ou comportamento sem evidência direta.
- Manter `main` intacta e o binário original sem execução.

## 6. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática somente leitura; não houve execução do aplicativo, conexão ao banco, DML, alteração de Registro ou registro de OCX/ActiveX.
