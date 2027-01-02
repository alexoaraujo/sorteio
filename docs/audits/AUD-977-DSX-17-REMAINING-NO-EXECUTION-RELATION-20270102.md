# AUD-977 — matriz atualizada dos 17 comandos DSX sem relação de execução corroborada

Data: 2027-01-02
Branch de trabalho: reconstruction/vb6-source-parser-20261230
Branch de referência: origin/decompiler; DSX SHA-1 cb29b8f2043ce0500117d80394c4c1df02243f5a; PE SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.

## 1. Atualização de contagem

AUD-975 registrava 18 comandos sem relação direta. AUD-976 demonstrou que qryExcluirJogadorPreVenda (0x513) tem um caminho nativo manual Connection.Execute com SQL literal idêntico ao DSX. O Command designer continua sem callsite CommDispId, mas a SQL é executada em ProcessaPreReserva. Portanto, ele sai do conjunto sem relação corroborada.

Restam 17 comandos:

- 10 P1 com Recordset/ControlInfo/descriptor metadata; os descriptors não provam execução nem identificam Command receiver.
- 7 P3 sem Recordset descriptor.
- 12 com registros serializados de parâmetros; 5 sem registros e sem placeholders.
- Operações: 9 SELECT, 4 UPDATE, 1 INSERT e 3 stored procedures de efeito servidor desconhecido.
- Zero raw immediate push hits no scan de push para os 17; o xref não encontrou callsite designer verificado.

## 2. Relações já recuperadas entre os 23 pendentes

| Comando | Relação recuperada | Força / limite |
|---|---|---|
| sp_NovaRodada | binder manual CommandText com mesmo nome | assinatura diferente; não é designer Comm call |
| sp_AtuInfoRodada_Config | binder manual CommandText com mesmo nome | 3 parâmetros manuais vs 2 DSX |
| qryAtuStatusRodada | binder manual com SQL UPDATE equivalente | nomes/ordem iguais, dois tipos ADO diferentes |
| qryVerStatusRodada | binder manual VerStatusRodada | subquery equivalente + getDate extra; um parâmetro compatível |
| sp_VenderCartelasPreVenda | binder de compra contextual | DSX dbo.sp_CompraCartelas vs CommandText sp_EfetivaCompraCartelas; assinatura diferente |
| qryExcluirJogadorPreVenda | ProcessaPreReserva Connection.Execute | SQL literal idêntico em 004BF256; Execute em 004BF26A; não é designer Comm call |

Estas seis relações não são intercambiáveis nem equivalem a seis chamadas diretas dos Commands DSX.

## 3. Prioridade restante

### A — gravações e SPs

1. qryInserirGanhadorRodada (INSERT, quatro ParamN): localizar caller e resolver os quatro ordinais.
2. Quatro UPDATEs de configuração (9–13 parâmetros): AUD-965 já correlacionou ordinais/colunas; localizar os callers/eventos.
3. sp_BolaSorteada, sp_ProvaveisCartelas_OLD e sp_Chat: localizar binders e obter corpos T-SQL autorizados; efeitos ainda desconhecidos.

### B — leituras

Os nove SELECTs restantes incluem `qryVerBolaSorteada`, `qryBuscaConfigRodada`, `qryCadConfigGeralPreVenda`, `qryBuscaVlConfigRodadaGeral`, `qryCadTipoJogada`, `qryCadJogoRodadaAtual`, `qrySeleJogadorPreVenda`, `qryAchaVlArrecRodada` e `qrySeleTodasCartelas`. Para os P1, rastrear os offsets Recordset e Fields; não inferir execução a partir do EVENT_SINK descriptor.

## 4. Cinco comandos sem parâmetros restantes

`qryCadConfigGeralPreVenda`, `qryBuscaVlConfigRodadaGeral`, `qryCadTipoJogada`, `qrySeleJogadorPreVenda` e `qrySeleTodasCartelas`. O sexto comando originalmente sem parâmetros, `qryExcluirJogadorPreVenda`, agora tem SQL manual correlacionado (AUD-976).

## 5. Limitações

A ausência de callsite designer ou de push imediato não prova código morto. As seis relações recuperadas têm forças distintas; somente AUD-976 é correspondência literal de SQL executado por Connection.Execute. Os corpos T-SQL não foram recuperados. Nenhum banco, provider, COM ou aplicação foi executado; nenhum SQL/DML foi executado.

### Superseded count note — AUD-978/AUD-979

AUD-978 correlated qryAtuConfigGeralRodada (0x4E8) with cmdAtualizar_UnknownEvent_9: 11/11 DSX columns/ordinals match the first 11 fields of a manual Connection.Execute UPDATE, with two additional columns. The current remaining count is 16, per AUD-979.
