# AUD-975 — Matriz de priorização dos 18 comandos DSX sem referência direta

Data: 2027-01-02
Branch de trabalho: `reconstruction/vb6-source-parser-20261230`
Branch de referência: `origin/decompiler`; DSX SHA-1 `cb29b8f2043ce0500117d80394c4c1df02243f5a`; PE SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Escopo reconciliado

Dos 23 comandos pendentes AUD-964, cinco têm relação manual ADO/CommandText documentada (AUD-972/AUD-974 e a relação contextual AUD-973): `sp_NovaRodada`, `qryAtuStatusRodada`, `sp_AtuInfoRodada_Config`, `qryVerStatusRodada`, `sp_VenderCartelasPreVenda`. Isso não os promove a invocação direta do designer. Os 18 restantes não têm referência direta/callsite corroborado no corpus pesquisado e são listados no CSV desta auditoria.

## 2. Distribuição dos 18

- 10 comandos P1 com Recordset/ControlInfo/descriptor; a prioridade corrigida é `P1_recordset_descriptor_metadata`, não Command receiver. Os descritores não provam execução.
- 8 comandos P3 sem Recordset descriptor, classificados por nome/evento.
- 12 têm registros serializados de parâmetros; 6 não têm registros de parâmetros e também não têm placeholders SQL.
- Operações: 9 SELECT, 4 UPDATE, 1 INSERT, 1 DELETE e 3 stored procedures cujo efeito servidor não foi recuperado.
- O scan de push imediato não encontrou hits para os 18. O xref continua sem callsite designer verificado; isso não prova código morto.

## 3. Risco e ordem recomendada

### Prioridade A — efeitos de escrita

1. `qryExcluirJogadorPreVenda` (`0x513`): DELETE sem parâmetros, `Cd_PreVenda = 0`. Determinar se zero é sentinela e localizar caller; não executar.
2. `qryInserirGanhadorRodada` (`0x4E4`): INSERT com quatro parâmetros genéricos `Param1..Param4`; mapear ordinalmente a ID_Rodada/Cd_Jogada/Cd_Jogador/Cd_Cartela e localizar evento.
3. Os quatro UPDATEs de configuração (`0x46D`, `0x4E6`, `0x4E8`, `0x556`): 9–13 parâmetros. AUD-965 já relaciona ordinais/colunas; falta localizar quem invoca cada comando.

### Prioridade B — stored procedures sem corpo servidor

- `sp_BolaSorteada` (`0x3F9`): 4 parâmetros, incluindo ReturnValue, Id_Rodada, @BolaSorteada e Cancelar.
- `sp_ProvaveisCartelas_OLD` (`0x4F7`): 3 parâmetros, ReturnValue, StatusRodada e Cd_Jogador; nome `_OLD` não prova obsolescência.
- `sp_Chat` (`0x560`): 2 parâmetros, ReturnValue e Cd_Sala.

Localizar os binders e obter SQL/T-SQL de origem confiável antes de reconstruir efeitos. Não inferir que stored procedure seja somente leitura.

### Prioridade C — consultas e Recordsets

- Com descritores P1: `qryVerBolaSorteada`, `qryBuscaConfigRodada`, `qryCadConfigGeralPreVenda`, `qryBuscaVlConfigRodadaGeral`, `qryCadTipoJogada`, `qryCadJogoRodadaAtual`, `qrySeleJogadorPreVenda`, `qryAchaVlArrecRodada`, `qrySeleTodasCartelas` e `sp_ProvaveisCartelas_OLD`.
- Os descritores EVENT_SINK são metadados, não callsites. Próximo método é rastrear os offsets do DataEnvironment e o uso de Recordset/Fields, não promover o owner do sink a receiver de Command.

## 4. Seis comandos sem registros de parâmetros

`qryCadConfigGeralPreVenda`, `qryBuscaVlConfigRodadaGeral`, `qryCadTipoJogada`, `qrySeleJogadorPreVenda`, `qryExcluirJogadorPreVenda`, `qrySeleTodasCartelas`. Os SQLs recuperados têm zero placeholders. Para os cinco SELECTs, procurar o caller/uso do Recordset; para o DELETE, tratar como operação potencialmente destrutiva e resolver a semântica de `Cd_PreVenda=0` antes de qualquer reconstrução de execução.

## 5. Limitações

A matriz é uma priorização estática. `raw_immediate_push_hits=0` cobre apenas o padrão de push pesquisado; o xref não exclui aliases, dispatch dinâmico ou outro mecanismo de execução. Os corpos T-SQL não foram recuperados. Nenhum banco, provider, COM ou aplicação foi ativado; nenhum SQL/DML foi executado. Não classificar ausência de referência como dead code.

### Superseded count note — AUD-976/AUD-977

A matriz desta auditoria é um snapshot anterior. AUD-976 recuperou execução manual Connection.Execute do SQL de qryExcluirJogadorPreVenda; a contagem atual é 17 comandos sem relação de execução corroborada, conforme AUD-977.

### Final supersession note — AUD-979

AUD-978 also correlated qryAtuConfigGeralRodada (0x4E8) with the cmdAtualizar manual UPDATE. The current count is 16 commands without a corroborated manual execution relation, as recorded in AUD-979. This AUD-975 file remains a historical snapshot.
