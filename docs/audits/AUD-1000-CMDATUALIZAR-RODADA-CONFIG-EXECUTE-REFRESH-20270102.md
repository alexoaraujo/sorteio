# AUD-1000 - cmdAtualizar: cadeia nativa completa de UPDATE Rodada_Config e refresh do formulario

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binario: Sorteio/Sorteio.exe (PE32 x86; SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3)
Escopo: ligar montagem de BSTR, global CommandText, ADODB.Connection.Execute e refresh de frmSorteioRandomico.

## 1. Resultado

AUD-1000 fecha a cadeia que AUD-998 havia deixado incompleta. O handler `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` monta um comando `UPDATE Rodada_Config`, grava o BSTR final no global `004DC094` e executa o SQL por `ADODB.Connection.Execute` no callsite `0047CC08`, usando a conexao global `004DC0A8` e slot COM `+0x40`.

Depois da execucao e do tratamento de HRESULT, um ramo posterior obtém/cria o formulario global `004DC0FC` e chama `AtuInfoRodada` no slot `+0x714` em `0047CF81`. Essa chamada atualiza os dados/labels da instancia global `frmSorteioRandomico`; nao e a chamada que executa SQL.

## 2. Montagem do SQL

A janela nativa do handler vai de `0047BCB0` a `0047D3E0`. AUD-998 recuperou 13 campos, nesta ordem:

1. `Vl_Cartela`
2. `Vl_Serie`
3. `Vl_Linha`
4. `Vl_Bingo`
5. `Vl_Acumulado`
6. `Vl_SuperBingo`
7. `Qt_BolaMaxima`
8. `TipoSerie`
9. `Qt_CartJogador`
10. `Fl_ValorPremioFixo`
11. `TipoRodada`
12. `Fl_HabilitarPreVenda`
13. `Dt_ProxTurno`

Seis campos monetarios passam por `rtcReplace` para normalizar separador decimal. `Dt_ProxTurno` possui caminho `NULL` ou data/hora formatada (`dd/mm/yyyy hh:mm:ss`). O template simbolico e:

~~~sql
UPDATE Rodada_Config SET
  Vl_Cartela = <Currency>, Vl_Serie = <Currency>,
  Vl_Linha = <Currency>, Vl_Bingo = <Currency>,
  Vl_Acumulado = <Currency>, Vl_SuperBingo = <Currency>,
  Qt_BolaMaxima = <Scalar>, TipoSerie = <Scalar>,
  Qt_CartJogador = <Scalar>, Fl_ValorPremioFixo = <Scalar>,
  TipoRodada = <Scalar>, Fl_HabilitarPreVenda = <Scalar>,
  Dt_ProxTurno = NULL | '<dd/mm/yyyy> <hh:mm:ss>'
~~~

Nao ha fragmento `WHERE` no comando reconstruido. A semantica do UPDATE e, portanto, atualizar todas as linhas presentes em `Rodada_Config`.

## 3. Escrita final do CommandText global

AUD-955 identifica `004DC094` como a origem do CommandText empilhado no callsite `0047CC08`. AUD-956 rastreia o ultimo escritor desse global:

- Execute callsite: `0047CC08`.
- Final global-store call: `0047CB21`. Immediate source producer: `__vbaStrVarMove` at `0047CB14`.
- Final store helper: `MSVBVM60.__vbaStrMove`.
- Immediate source producer: `MSVBVM60.__vbaStrVarMove` at `0047CB14`.
- Destino: global BSTR pointer slot `004DC094`.
- O callsite Execute carrega `mov ecx, [004DC094]` em `0047CBF2` e empilha esse BSTR como primeiro parametro COM em `0047CBF8`.

Essa cadeia demonstra a ligacao nativa entre o BSTR construido pelo handler e o parametro `CommandText`; nao depende apenas da proximidade de literais SQL.

## 4. Objeto de conexao e contrato Execute

O handler verifica o global `[004DC0A8]`:

- `0047CB94`: compara o global com zero.
- `0047CB9D`: se nulo, empilha destino `004DC0A8`.
- `0047CBA2`: empilha descriptor `00419654`.
- `0047CBA7`: chama `MSVBVM60.__vbaNew2`.
- `0047CBC3`-`0047CBC9`: carrega o objeto e seu vtable.

A chamada de execucao:

- `0047CBF2`-`0047CBF8`: empilha o BSTR de `004DC094` na posicao de `CommandText`.
- `0047CBEC`: empilha `Options = -1`.
- `0047CBD1`/`0047CBD8`: prepara o VARIANT `RecordsAffected` como `VT_ERROR / DISP_E_PARAMNOTFOUND` (opcional ausente).
- `0047CBE8`-`0047CBEB`: prepara o local para o retorno `_Recordset*` (retval).
- `0047CC08`: `call [eax+0x40]`, o membro `Connection15.Execute` identificado em AUD-951.
- `0047CC0D`-`0047CC31`: salva HRESULT e, se negativo, chama `__vbaHresultCheckObj` com slot `0x40`.
- `0047CC49`-`0047CC55`: libera os locais do retorno/VARIANT.

A assinatura TypeLib reconciliada em AUD-951/AUD-955 e `Execute(CommandText BSTR, RecordsAffected VARIANT*, Options LONG = -1) -> _Recordset*`. O retorno `_Recordset*` nao e usado como fonte dos dados atualizados; trata-se de um UPDATE.

## 5. Refresh posterior de frmSorteioRandomico

Depois do Execute, o fluxo apresenta mensagens de sucesso/confirmacao e chega a um ramo que verifica `[004DC0FC]`. Se o global estiver nulo, `0047CF48` chama `__vbaNew2` com descriptor `004151B0`. Em seguida:

- `0047CF6A`-`0047CF78`: carrega o receiver de `[004DC0FC]` e seu vtable.
- `0047CF80`: empilha o receiver.
- `0047CF81`: `call [ecx+0x714]`.

AUD-921/AUD-922 identificam o slot `+0x714` no formulario como `AtuInfoRodada`, entrypoint `004D4E40`. O corpo atualiza `Me+0x70` (`ID_Rodada`), `Me+0x74` (`Cd_Rodada`), `Me+0x78` (`TipoRodada`), labels e o renderer de valores. AUD-999 reconcilia o global `004DC0FC` como instancia global de `frmSorteioRandomico`.

Portanto, o efeito e duplo e ordenado:

1. `0047CC08`: persistencia do UPDATE por ADO.
2. `0047CF81`: refresh condicional da instancia global de formulario.

A segunda chamada nao recebe o BSTR SQL como argumento explicito e nao deve ser confundida com a primeira.

## 6. Efeito e risco de cardinalidade

O SQL nao contem `WHERE`, e o DDL snapshot de `Rodada_Config` nao define PK/UNIQUE. Assim:

- uma linha existente: essa linha recebe os 13 valores;
- multiplas linhas: todas sao elegiveis para atualizacao;
- tabela vazia: o UPDATE afeta zero linhas, sem criar a linha singleton.

A chamada ADO e a semantica do SQL estao comprovadas estaticamente; o numero real de linhas no banco e o resultado efetivo em producao nao foram observados. Nao houve conexao a banco nem execucao do SQL nesta auditoria.

## 7. Correcao das auditorias anteriores

- AUD-998 inicialmente atribuiu o consumo do SQL ao objeto `004DC0FC` no slot `+0x714`; isso estava incorreto. O consumidor SQL e `004DC0A8` (ADODB.Connection), slot `+0x40`, callsite `0047CC08`.
- AUD-999 corretamente separou `AtuInfoRodada` (`0047CF81`) de `Connection.Execute`, mas ainda descrevia a execucao SQL como uma etapa apenas analisada em separado. AUD-1000 fecha a ligacao usando AUD-955/AUD-956.
- A identidade do formulario global `004DC0FC` como `frmSorteioRandomico` permanece conforme AUD-999.

## 8. Evidencia, inferencia e pendencias

| Classificacao | Conclusao |
|---|---|
| Comprovado | BSTR final armazenado em `004DC094` por `__vbaStrMove` em `0047CB21` (com valor produzido por `__vbaStrVarMove` em `0047CB14`) (AUD-956). |
| Comprovado | O valor de `004DC094` e empilhado como CommandText em `0047CBF8`. |
| Comprovado | `0047CC08` chama `Connection15.Execute` por slot `+0x40` no receiver `004DC0A8`. |
| Comprovado | O SQL simbolico atualiza 13 campos de `Rodada_Config` e nao possui WHERE (AUD-998). |
| Comprovado | `0047CF81` chama slot `+0x714` no formulario global, depois do Execute. |
| Alta confianca | O slot `+0x714` e `AtuInfoRodada`, que atualiza o estado visual do formulario (AUD-921/AUD-922/AUD-999). |
| Em aberto | Cardinalidade real da tabela `Rodada_Config`; seed/criacao da primeira linha. |
| Em aberto | Resultado/RecordsAffected retornado em execucao real e comportamento sob zero/multiplas linhas. |
| Em aberto | Efeito transacional/commit em runtime e sincronizacao de concorrencia. |

## 9. Fontes e seguranca

Fontes: `reconstruction/sorteio_vb6/frmConfigGeralRodada.frm` (0047CB94-0047CC55 e 0047CF35-0047CFB0), AUD-951, AUD-955, AUD-956, AUD-998, AUD-999, `reconstruction/sorteio_vb6/frmSorteioRandomico.frm` (004B9212) e DDL snapshot dbBingo.

Analise estatica somente. Nenhum executavel, OCX, DLL ou COM foi carregado/executado; nenhum banco foi conectado; nenhum SQL foi executado.
