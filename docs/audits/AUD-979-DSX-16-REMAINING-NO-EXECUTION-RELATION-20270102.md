# AUD-979 — matriz atualizada dos 16 comandos DSX sem relação manual corroborada

Data: 2027-01-02
Branch de trabalho: reconstruction/vb6-source-parser-20261230
Branch de referência: origin/decompiler; DSX SHA-1 cb29b8f2043ce0500117d80394c4c1df02243f5a; PE SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.

## 1. Atualização de contagem

AUD-977 registrava 17 comandos sem relação manual corroborada. AUD-978 identificou que qryAtuConfigGeralRodada (0x4E8) tem um caminho manual Connection.Execute: 11/11 colunas e ordem do DSX coincidem com o prefixo do UPDATE nativo; o SQL manual acrescenta Fl_HabilitarPreVenda e Dt_ProxTurno. Não é invocação do Command designer. Assim, qryAtuConfigGeralRodada sai do conjunto sem relação manual.

Restam 16 comandos:

- 10 P1 com Recordset/ControlInfo/descriptor metadata; os descriptors não provam execução nem identificam Command receiver.
- 6 P3 sem Recordset descriptor.
- 11 com registros serializados de parâmetros; 5 sem registros e sem placeholders.
- Operações: 9 SELECT, 3 UPDATE, 1 INSERT e 3 stored procedures de efeito servidor desconhecido.
- Zero raw immediate push hits no scan de push para os 16; o xref não encontrou callsite designer verificado.

## 2. Sete relações manuais/candidatas entre os 23 pendentes

| Comando | Relação | Força / limite |
|---|---|---|
| sp_NovaRodada | binder manual CommandText com mesmo nome | assinatura diferente |
| sp_AtuInfoRodada_Config | binder manual CommandText com mesmo nome | 3 parâmetros manuais vs 2 DSX |
| qryAtuStatusRodada | binder manual com SQL UPDATE equivalente | nomes/ordem iguais, dois tipos ADO diferentes |
| qryVerStatusRodada | binder manual VerStatusRodada | subquery equivalente + getDate extra; um parâmetro compatível |
| sp_VenderCartelasPreVenda | binder de compra contextual | DSX dbo.sp_CompraCartelas vs CommandText sp_EfetivaCompraCartelas; assinatura diferente |
| qryExcluirJogadorPreVenda | ProcessaPreReserva Connection.Execute | SQL literal idêntico em 004BF256/004BF26A |
| qryAtuConfigGeralRodada | cmdAtualizar Connection.Execute | 11/11 colunas/ordem DSX + 2 campos extras |

Essas relações não são intercambiáveis nem equivalem a chamadas diretas dos Commands DSX.

## 3. Prioridade restante

### A — gravações e SPs

1. qryInserirGanhadorRodada (INSERT, quatro ParamN): localizar caller e resolver os quatro ordinais.
2. Três UPDATEs de configuração ainda sem caminho manual: qryAtuConfigRodada, qryAtuConfigRodadRES e qryAtuConfigGeralPreVenda. AUD-965/978 já relacionam os ordinais/colunas; falta localizar os callers.
3. sp_BolaSorteada, sp_ProvaveisCartelas_OLD e sp_Chat: localizar binders e obter corpos T-SQL autorizados; efeitos ainda desconhecidos.

### B — leituras

Os nove SELECTs restantes incluem qryVerBolaSorteada, qryBuscaConfigRodada, qryCadConfigGeralPreVenda, qryBuscaVlConfigRodadaGeral, qryCadTipoJogada, qryCadJogoRodadaAtual, qrySeleJogadorPreVenda, qryAchaVlArrecRodada e qrySeleTodasCartelas. Para os P1, rastrear offsets Recordset e Fields; não inferir execução a partir do EVENT_SINK descriptor.

## 4. Cinco comandos sem parâmetros restantes

qryCadConfigGeralPreVenda, qryBuscaVlConfigRodadaGeral, qryCadTipoJogada, qrySeleJogadorPreVenda e qrySeleTodasCartelas. O sexto comando originalmente sem parâmetros, qryExcluirJogadorPreVenda, tem SQL manual correlacionado (AUD-976).

## 5. Limitações

A ausência de callsite designer ou de push imediato não prova código morto. As sete relações recuperadas têm forças distintas; somente AUD-976 é correspondência literal de SQL executado por Connection.Execute, e AUD-978 é correspondência de 11 colunas/ordem com SQL manual superset. Os corpos T-SQL não foram recuperados. Nenhum banco, provider, COM ou aplicação foi executado; nenhum SQL/DML foi executado.

### Addendum AUD-980 — stored-procedure neighbors

The manual sp_SORTEIO binder (0049EF10, called at 004D13CF) shares the first three input parameter types/order with DSX sp_BolaSorteada, but has a different CommandText, no DSX ReturnValue, and four additional outputs. It is a workflow neighbor, not a confirmed match. The client reads GanhadoresRodada and updates Jogador.Premios but does not show an INSERT into GanhadoresRodada; qryInserirGanhadorRodada remains no-callsite. The 16-command count is unchanged.
