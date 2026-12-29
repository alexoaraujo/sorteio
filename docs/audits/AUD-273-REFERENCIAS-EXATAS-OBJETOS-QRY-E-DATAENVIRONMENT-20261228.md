# AUD-273 — Referências exatas aos objetos qry e DataEnvironment

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-272. Foram procurados DWORDs alinhados na seção `.text` cujo valor é exatamente o VA inicial de cada cadeia nominal de consulta, além da cadeia `DataEnvironment_Initialize`. A varredura não é desassemblagem completa e não interpreta automaticamente um DWORD encontrado como uso semântico.

## 2. Referências DWORD alinhadas observadas

| Cadeia | VA da cadeia | VA da ocorrência em .text |
|---|---:|---:|
| `rsqryBuscaJogoRodada` | 00418B90 | 004EF48 |
| `rsqryNRodadaAtual` | 00418BA8 | 004EF70 |
| `rsqryBuscaCadJogada` | 00418BBC | 004EF78 |
| `rsqryVerBolaSorteada` | 00418BD0 | 004EF90 |
| `rsqryCadConfigGeralRodada` | 00418BE8 | 004EF? — não localizada na varredura desta rodada |
| `rsqrySeleTodasCartelas` | 00418C74 | 004EF98 |
| `rsqryAchaVlArrecRodada` | 00418C8C | 004EFC0 |
| `rsqrySeleJogadorPreVenda` | 00418CA4 | 004EFE8 |
| `rssp_ProvaveisCartelas_OLD` | 00418CC0 | 004F010 |
| `rsqryCadJogoRodadaAtual` | 00418CDC | 004F038 |
| `rsqryCadTipoJogada` | 00418CF4 | 004F060 |
| `rsqryBuscaVlConfigRodadaGeral` | 00418D08 | 004F088 |
| `rsqryCadConfigGeralPreVenda` | 00418D28 | 004F0B0 |
| `rsqryVerStatusRodada` | 00418D44 | 004F0D8 |
| `rsqryBuscaConfigRodada` | 00418D5C | 004F100 |
| `rsqryBuscaValoresRodada` | 00418D74 | 004F128 |
| `rsqryCartelasRodada` | 00418DA8 | 004F178 |
| `rsqryJogadoresBaterLinha` | 00418DBC | 004F1A0 |
| `DataEnvironment_Initialize` | 00418DD8 | 004180E4 |

**Nota de precisão:** para `rsqryCadConfigGeralRodada`, não foi encontrado DWORD alinhado exato na varredura atual. Não preencher endereço por interpolação. A listagem anterior de AUD-272 também observou que uma busca por string literal em `.text` não equivale a uma busca por ponteiros; esta etapa faz apenas a busca alinhada descrita acima.

## 3. Padrão espacial

As ocorrências de várias cadeias estão espaçadas em incrementos de `0x28`:
- `004EF48`, `004EF70`, `004EF78`, `004EF90` são um conjunto próximo, mas não perfeitamente uniforme.
- A sequência de `004EF98` a `004F128` contém referências espaçadas por `0x28`.
- `004F178` e `004F1A0` mantêm o mesmo passo.
- `DataEnvironment_Initialize` é referenciada separadamente em `004180E4`, fora desse agrupamento.

A regularidade é compatível com uma tabela ou conjunto de estruturas de metadados, mas sem decodificar os bytes circundantes não se atribui o formato, tipo de objeto ou função dos registros.

## 4. O que a evidência permite afirmar

- Há referências DWORD alinhadas exatas, na seção `.text`, para 17 dos 18 nomes qry/rssp listados e para `DataEnvironment_Initialize`.
- Isso conecta estruturalmente cadeias nominais específicas a locais da seção `.text`.
- Não prova que os locais sejam instruções executáveis, chamadas, dispatch de eventos ou consumidores ADO; podem integrar tabelas constantes ou descritores.
- O padrão alinhado não substitui busca por referências não alinhadas, relocations, offsets relativos ou referências indiretas.
- Nenhuma consulta foi executada, e nenhum SQL foi recuperado.

## 5. Próxima sequência prioritária

- Decodificar janelas de bytes em torno de `004EF48–004F1A0`, incluindo cabeçalhos e limites entre registros, para determinar se são dados ou código.
- Decodificar a janela de `004180E4` para caracterizar a referência a `DataEnvironment_Initialize`.
- Investigar `00418BE8` sem presumir que a ausência de ponteiro alinhado seja ausência de uso.
- Comparar o padrão com outros blocos de metadados já validados, sem extrapolar layout universal.
- Manter `main` intacta e preservar o binário original.

## 6. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática somente leitura; não houve execução do aplicativo, DML, alteração de Registro ou registro de componentes.
