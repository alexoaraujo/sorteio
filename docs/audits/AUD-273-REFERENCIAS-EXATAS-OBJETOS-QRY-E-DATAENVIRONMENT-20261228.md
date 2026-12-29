# AUD-273 — Referências exatas aos objetos qry e DataEnvironment

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-272. Foram procurados DWORDs alinhados na seção `.text` (endereços virtuais PE, após conversão do offset de arquivo) cujo valor é exatamente o VA inicial de cada cadeia nominal de consulta, além da cadeia `DataEnvironment_Initialize`. A varredura não é desassemblagem completa e não interpreta automaticamente um DWORD encontrado como uso semântico.

## 2. Referências DWORD alinhadas observadas

| Cadeia | VA da cadeia | VA da ocorrência em .text |
|---|---:|---:|
| `rsqryBuscaJogoRodada` | 00418B90 | 0040EEA8 |
| `rsqryNRodadaAtual` | 00418BA8 | 0040EED0 |
| `rsqryBuscaCadJogada` | 00418BBC | 0040EEF8 |
| `rsqryVerBolaSorteada` | 00418BD0 | 0040EF20 |
| `rsqryCadConfigGeralRodada` | 00418BE8 | 0040EF48 |
| `rsqrySeleTodasCartelas` | 00418C74 | 0040EF98 |
| `rsqryAchaVlArrecRodada` | 00418C8C | 0040EFC0 |
| `rsqrySeleJogadorPreVenda` | 00418CA4 | 0040EFE8 |
| `rssp_ProvaveisCartelas_OLD` | 00418CC0 | 0040F010 |
| `rsqryCadJogoRodadaAtual` | 00418CDC | 0040F038 |
| `rsqryCadTipoJogada` | 00418CF4 | 0040F060 |
| `rsqryBuscaVlConfigRodadaGeral` | 00418D08 | 0040F088 |
| `rsqryCadConfigGeralPreVenda` | 00418D28 | 0040F0B0 |
| `rsqryVerStatusRodada` | 00418D44 | 0040F0D8 |
| `rsqryBuscaConfigRodada` | 00418D5C | 0040F100 |
| `rsqryBuscaValoresRodada` | 00418D74 | 0040F128 |
| `rsqryCartelasRodada` | 00418DA8 | 0040F178 |
| `rsqryJogadoresBaterLinha` | 00418DBC | 0040F1A0 |
| `DataEnvironment_Initialize` | 00418DD8 | 004180E4 |

**Nota de precisão:** os endereços da tabela resultam de varredura DWORD alinhada no conteúdo bruto da seção `.text`; não foram inferidos por interpolação. A busca por strings literais e a busca por ponteiros são operações distintas.

## 3. Padrão espacial

As ocorrências de várias cadeias estão espaçadas em incrementos de `0x28`:
- `0040EEA8`, `0040EED0`, `0040EEF8`, `0040EF20` e `0040EF48` formam os cinco primeiros registros de consulta.
- A sequência de `0040EF98` a `0040F128` contém referências espaçadas por `0x28`, com uma entrada `DataEnvironment` em `0040EF70` antes dela.
- `0040F178` e `0040F1A0` mantêm o mesmo passo; entre eles há uma entrada nominal `conBingo` em `0040F150`.
- `DataEnvironment_Initialize` é referenciada separadamente em `004180E4`, fora desse agrupamento.

A regularidade é compatível com uma tabela ou conjunto de estruturas de metadados, mas sem decodificar os bytes circundantes não se atribui o formato, tipo de objeto ou função dos registros.

## 4. O que a evidência permite afirmar

- Há referências DWORD alinhadas exatas, na seção `.text`, para os 18 nomes qry/rssp listados e para `DataEnvironment_Initialize`.
- Isso conecta estruturalmente cadeias nominais específicas a locais da seção `.text`.
- Não prova que os locais sejam instruções executáveis, chamadas, dispatch de eventos ou consumidores ADO; podem integrar tabelas constantes ou descritores.
- O padrão alinhado não substitui busca por referências não alinhadas, relocations, offsets relativos ou referências indiretas.
- Nenhuma consulta foi executada, e nenhum SQL foi recuperado.

## 5. Próxima sequência prioritária

- Decodificar janelas de bytes em torno de `004EF48–0040F1A0`, incluindo cabeçalhos e limites entre registros, para determinar se são dados ou código.
- Decodificar a janela de `004180E4` para caracterizar a referência a `DataEnvironment_Initialize`.
- Investigar `00418BE8` sem presumir que a ausência de ponteiro alinhado seja ausência de uso.
- Comparar o padrão com outros blocos de metadados já validados, sem extrapolar layout universal.
- Manter `main` intacta e preservar o binário original.

## 6. Correção de endereçamento

Os valores originalmente publicados como `004EEA8`, `004EED0` etc. eram offsets de arquivo formatados incorretamente como VAs. A conversão correta para a imagem PE usa VA = ImageBase + RVA, e neste trecho RVA coincide com o offset de arquivo. A tabela acima foi corrigida para endereços `0040....`. O conteúdo dos DWORDs-alvo e a identificação das cadeias não mudaram.

## 7. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática somente leitura; não houve execução do aplicativo, DML, alteração de Registro ou registro de componentes.
