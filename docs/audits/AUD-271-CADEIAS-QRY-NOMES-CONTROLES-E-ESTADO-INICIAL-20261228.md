# AUD-271 — Cadeias qry, nomes de controles e estado inicial dos slots

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-270. Foram expandidas as cadeias iniciadas em `00418B90`, os nomes contíguos após `00419970` e os slots de estado apontados pelos registros anteriores. Análise estática somente leitura.

## 2. Nomes de consultas em 00418B90

A região contém cadeias ANSI terminadas em zero, incluindo:

- `rsqryBuscaJogoRodada` em `00418B90`.
- `rsqryNRodadaAtual` em `00418BA8`.
- `rsqryBuscaCadJogada` em `00418BBC`.
- `rsqryVerBolaSorteada` em `00418BD0`.
- Uma cadeia iniciada por `rsqryCad...` em `00418BE8`; seu nome completo não é afirmado nesta auditoria.

Os prefixos `rsqry` e os identificadores são nomes nominais presentes no binário. Não demonstram que sejam objetos Recordset ativos, nem revelam o SQL executado, tabelas, parâmetros ou resultado de consulta.

## 3. Nomes de controles após 00419970

A expansão confirma as cadeias ANSI:

| VA | Nome |
|---|---|
| 00419970 | `Label3` |
| 00419978 | `cboProgramacao` |
| 00419988 | `Label12` |
| 00419990 | `lblRodada` |
| 0041999C | `Label10` |
| 004199B4 | `Painel` |

Os nomes são texto contíguo em metadados. Não foram associados a eventos ou procedures sem referência de código exata. A cadeia `Cartela15`, observada em `0041993C`, precede a sequência acima e permanece distinta de `Painel`.

## 4. Slots de estado em .data

Os registros apontam para endereços como `004DCAF0`, `004DCB08`, `004DCB0C`, `004DCB10`, `004DCB18` e `004DCB1C`. A seção PE correspondente é `.data`; no arquivo versionado, os DWORDs examinados a partir desses endereços são zero.

Esse achado significa apenas que os bytes gravados no arquivo nesses offsets são zero. Não autoriza concluir que as variáveis permaneçam zero durante a execução, que sejam flags booleanas, nem que correspondam a estado de controles. O loader/runtime pode inicializar ou alterar dados em memória; isso não foi observado.

## 5. Correlação limitada

1. A presença de nomes `rsqry...` e componentes ADO/DataEnvironment no mesmo conjunto de metadados é consistente com a existência de objetos relacionados a consultas no projeto VB6.
2. Não foi reconstruída nenhuma instrução SQL nem confirmada a execução de consultas.
3. Os nomes `cboProgramacao`, `lblRodada` e labels são identificadores de controles, não prova de mapeamento a procedures.
4. Os slots `004DCA...` analisados têm conteúdo inicial zero no arquivo; sem código consumidor confirmado, não se atribui semântica.

## 6. Conclusões

- Confirmadas quatro cadeias completas `rsqry...` e uma quinta cadeia parcial.
- Confirmados seis nomes nominais adicionais de controles/objetos.
- Confirmados DWORDs zero no arquivo em endereços da seção `.data`.
- Não confirmados SQL, objetos ativos, handlers, eventos ou estados runtime.

## 7. Próxima sequência prioritária

- Expandir a lista de cadeias a partir de `00418BE8` e delimitar cada terminador.
- Buscar referências estáticas exatas aos endereços dos slots em `.data` e aos nomes de consultas, distinguindo ponteiros de operandos/código.
- Correlacionar apenas nomes que tenham correspondência inequívoca no inventário de procedures.
- Preservar o binário original e manter `main` intacta.

## 8. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Não houve execução do aplicativo, DML, alteração de Registro, registro de OCX ou modificação do binário.
