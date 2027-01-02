# AUD-982 — reconciliação server-side de GanhadoresRodada com qryInserirGanhadorRodada

Data: 2027-01-02  
Branch de trabalho: `reconstruction/vb6-source-parser-20261230`  
Branch de referência DSX/SQL: `decompiler` (HEAD observado `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`)  
DSX SHA-1: `cb29b8f2043ce0500117d80394c4c1df02243f5a`  
PE SHA-256: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`

## 1. Pergunta e resultado

A pergunta é se o INSERT do comando DSX `qryInserirGanhadorRodada` (CommDispId `0x4E4`) pode ser explicado pelo fluxo de sorteio já observado no cliente. A evidência disponível mostra que um fluxo manual ADO distinto chama `sp_SORTEIO`, e que o snapshot SQL local examinado contém `sp_SORTEIO` chamando internamente `sp_SORTEIO_Ganhadores`, que grava em `GanhadoresRodada`. Isto é uma relação server-side semanticamente próxima, não prova de que o Command DSX `0x4E4` seja invocado.

Classificação: `server_side_semantic_neighbor; no_DSX_CommDispId_callsite`.

## 2. Contrato do comando DSX

AUD-973/AUD-980 recuperam `qryInserirGanhadorRodada` como SQL Text:

```sql
Insert Into GanhadoresRodada
  (ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela)
VALUES (?,?,?,?)
```

O DSX contém quatro registros de parâmetros genéricos `Param1` a `Param4`, todos Input/type 3/raw size 4. A ordem permite associar os ordinais às quatro colunas acima, mas não recupera os nomes originais dos parâmetros nem os valores de origem do caller. Não há CommDispId callsite, SQL literal idêntico nem binder manual corroborado no corpus cliente pesquisado (AUD-980).

## 3. Binder e caller do fluxo alternativo confirmado

O cliente possui um binder ADO manual distinto:

- Binder: `Proc_11_0_49EF10`, VA `0049EF10`.
- CommandText: `sp_SORTEIO`; CommandType 4 (stored procedure).
- Caller: `Proc_15_38_4D0750`, callsite `004D13CF`.
- Inputs: ID_Rodada, BolaSorteada, Fl_Cancelar.
- Outputs: Cd_Jogada, Qt_JogadoresParaBater, Cartela, FimRodada.

Os três primeiros inputs têm tipos/direções compatíveis com os três inputs do DSX `sp_BolaSorteada`, mas o nome/CommandText é diferente, o binder manual não tem o ReturnValue DSX e possui quatro outputs adicionais. AUD-980 classifica-o como vizinho de workflow, não como chamada equivalente do DSX.

Após o retorno, o frame de sorteio segue com processamento de cartela/estado e caminho posterior de consulta de ganhadores. AUD-651 documenta o procedimento cliente `Proc_15_40_4D1D50`, chamado a partir do frame de sorteio, que monta SELECT sobre `GanhadoresRodada` e UPDATE sobre `Jogador.Premios`; não foi demonstrado INSERT cliente nessa rotina.

## 4. Snapshot SQL local — proveniência e limites

Foi inspecionado o arquivo local `D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Procedures_dbBingo.sql`:

- Tamanho observado: 155.114 bytes.
- SHA-256 observado: `3A7DB06437687CE8A0D0178B2A84A822E745CC8A7A123B3788D1B1CD5A68A91D`.
- LastWriteTime observado: 2026-12-16 16:36:23 (hora local do dispositivo).
- Os cabeçalhos de objeto declaram Script Date `12/16/2026 16:36:07`.
- O arquivo não é rastreado neste repositório e não foi copiado/alterado por esta auditoria.

A cadeia de custódia, servidor de origem, database_id, comando de exportação, backup e relação com `dbBingo_Origem_2004` não foram demonstrados. Por isso, o conteúdo é tratado como snapshot SQL local candidato, não como prova de versão implantada no ambiente original. Nenhuma conexão ao banco foi aberta para validá-lo.

## 5. Relação interna no snapshot SQL

O bloco `dbo.sp_SORTEIO` começa na linha 1008 e chama `sp_SORTEIO_Ganhadores` na linha 1068, passando `@ID_Rodada` e `@BolaNum`, além de quatro outputs (`@Cd_Jogada`, `@Qt_JogadoresParaBater`, `@Cartela`, `@FimRodada`).

O bloco `dbo.sp_SORTEIO_Ganhadores` começa na linha 1131 e termina antes do próximo objeto de procedure na linha 1297. O corpo contém três instruções `INSERT INTO GanhadoresRodada`, nas linhas 1178, 1185 e 1237. Cada uma grava cinco colunas: `Id_Rodada`, `Cd_Jogada`, `Cd_Jogador`, `Cd_Cartela` e `Vl_Premio`. As fontes são `SELECT` de `Cartelas` e valores calculados a partir de `Rodadas`/estado da jogada, não quatro valores passados pelo cliente.

Os ramos recuperados distinguem:

- `StatusRodada = 11`: prêmio Bingo (`Cd_Jogada = 11`) e, quando a condição de bola máxima é satisfeita, Acumulado (`Cd_Jogada = 90`).
- `StatusRodada = 10`: prêmio Linha (`Cd_Jogada = 10`).

O corpo também atualiza `Rodadas`, zera `Rodada_Config.Vl_Acumulado` no ramo de acumulado e avança `Rodada_Jogadas`/`StatusRodada`, além de definir os outputs. Isto explica um caminho server-side que pode popular a mesma tabela consultada pelo cliente, sem exigir que o cliente execute o INSERT DSX.

## 6. Comparação de contratos

| Dimensão | DSX `qryInserirGanhadorRodada` | Snapshot `sp_SORTEIO_Ganhadores` |
|---|---|---|
| Mecanismo | SQL Text / `VALUES (?,?,?,?)` | Stored procedure chamada por `sp_SORTEIO` |
| Entradas | 4 parâmetros posicionais genéricos | `ID_Rodada`, `BolaNum` |
| Outputs | nenhum no comando DSX | 4 outputs propagados por `sp_SORTEIO` |
| Colunas inseridas | 4 | 5, incluindo `Vl_Premio` |
| Fonte das linhas | quatro valores do comando | `SELECT` de `Cartelas` e cálculo de prêmio |
| Callsite cliente DSX | não localizado | não aplicável; caminho manual `sp_SORTEIO` observado |

A tabela-alvo comum não é suficiente para igualar os comandos. A assinatura, forma de inserção, quantidade de colunas e origem dos valores diferem.

## 7. Implicações e estado DSX

1. `qryInserirGanhadorRodada` permanece entre os 16 comandos sem relação de execução manual corroborada (AUD-979).
2. O INSERT de ganhadores pode ocorrer no servidor através do fluxo `sp_SORTEIO` → `sp_SORTEIO_Ganhadores`, conforme o snapshot SQL local candidato.
3. Não renomear `qryInserirGanhadorRodada` para `sp_SORTEIO_Ganhadores`, não mapear Param1..Param4 para parâmetros da procedure e não remover o comando DSX da matriz.
4. `sp_BolaSorteada` é outra procedure: o script versionado na branch `decompiler` (blob `13e3d334c7f8c54434bdc3017fd979c415b409b4`) atualiza Cartelas/BolasRodada, mas não chama `sp_SORTEIO_Ganhadores`. `sp_SORTEIO` tem inputs iniciais parecidos e acrescenta a chamada interna e outputs; continuam sendo nomes/contratos distintos.
5. Próxima prova necessária: obter a origem e a versão verificável do snapshot SQL, reconciliar o corpo de `sp_SORTEIO_Ganhadores` com `schema_dbBingo`/`schema_dbBingo_2004`, e localizar qualquer caller alternativo do CommDispId `0x4E4` sem confundir leitura de `GanhadoresRodada` com inserção.

## 8. Limitações e segurança

Análise estática de DSX, PE/decompilado e snapshot SQL local. Nenhum SQL/DML foi executado; nenhuma procedure foi chamada; nenhum banco/provider/COM foi ativado. Não há prova de que o snapshot local seja a versão implantada no ambiente legado. A ausência de callsite no corpus pesquisado não prova código morto. Não foram modificados os arquivos não rastreados em `reconstruction/gerencial/`.
