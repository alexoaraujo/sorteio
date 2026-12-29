# AUD-272 — Inventário ampliado de objetos ADO e DataEnvironment

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Objetivo e correção de escopo

A expansão de `00418B90` revelou que a AUD-271 registrou apenas as primeiras cinco cadeias da região. Este relatório complementa aquele inventário; não invalida as quatro primeiras cadeias, mas corrige a impressão de que a lista estivesse completa. A busca foi feita no conteúdo bruto do binário e cada cadeia abaixo foi encontrada uma vez na região de dados examinada.

## 2. Inventário de nomes ANSI

| VA | Nome |
|---|---|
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

São 18 nomes completos, incluindo um objeto com prefixo `rssp_` e sufixo `_OLD`. Os nomes são identificadores armazenados como ANSI; não são o texto de comandos SQL. Não há inferência sobre tabelas, campos, parâmetros, filtros, cardinalidade ou execução.

## 3. DataEnvironment_Initialize

Em `00418DD8` há a cadeia ANSI `DataEnvironment_Initialize`. Imediatamente depois dela aparece uma estrutura binária que inclui comprimento/valores pequenos e, em seguida, uma cópia UTF-16LE do mesmo nome. Isso demonstra uma entrada nominal adicional no conjunto de metadados. Não é suficiente, isoladamente, para associar a cadeia a um endereço de procedure executável ou afirmar que o método foi chamado.

## 4. Busca de referências exatas

Foi feita busca byte a byte no intervalo de arquivo correspondente à seção `.text` para cada uma das 19 cadeias listadas. Cada ocorrência textual foi localizada apenas no respectivo bloco de dados, sem segunda cópia literal no intervalo examinado. Esse resultado não é uma busca por referências a ponteiros para os endereços das strings, nem uma varredura completa de todas as formas de referência possíveis (imediatos, offsets, relocations, estruturas de runtime). Portanto, não demonstra que as cadeias sejam órfãs ou não utilizadas.

## 5. Correlação com ADO

O inventário, em conjunto com as cadeias `ADODB`, `DataEnvironmentTypeLib`, `conBingo` e `DataEnvironment` identificadas anteriormente, sustenta que o executável preserva nomes de objetos e consultas associados a uma camada de acesso a dados ADO/DataEnvironment.

Não foram recuperados neste passo:
- comandos SQL;
- strings de conexão;
- mapeamento entre cada `rsqry...` e uma tabela;
- consumidores de cada objeto;
- chamadas efetivas a métodos ADO;
- resultados de consulta ou estado de conexão.

## 6. Conclusões

1. Foram identificados 18 nomes completos de objetos de consulta/recordset e um método nominal `DataEnvironment_Initialize`.
2. A região é um inventário nominal, não uma representação recuperada de SQL.
3. A busca textual negativa por cópias em `.text` é limitada ao padrão literal e não prova ausência de referências indiretas.
4. Nenhum comportamento de banco foi executado ou confirmado.

## 7. Próxima sequência prioritária

- Delimitar os registros binários intercalados entre as cadeias e verificar se contêm ponteiros para strings ou metadados de objeto.
- Examinar referências absolutas e relativas aos endereços das strings com alinhamentos distintos, separando ponteiros de constantes numéricas.
- Procurar nomes de métodos/procedures no inventário de decompilação e aceitar correlação apenas quando houver correspondência exata verificável.
- Preservar `main` e o binário original.

## 8. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática somente leitura; não houve execução do programa, acesso ao banco, DML, alteração de Registro ou registro de OCX.
