# Investigação complementar — Cd_Jogada 91 e StatusRodada 254
Data: 2026-12-25
Origem dos dados: consultas somente leitura em `dbBingo_Origem_2004`, Windows/ODBC Driver 17, Trusted Connection. Nenhuma instrução de escrita foi executada.

## 1. Resultado de distribuição
Consultas agregadas em `GanhadoresRodada`, `Rodadas`, `CadJogada` e `Rodada_Jogadas`:
- `GanhadoresRodada.Cd_Jogada=91`: 820 registros em 817 rodadas distintas.
- As 817 rodadas associadas tinham `Rodadas.StatusRodada=255` e `Fl_Interrompida=0`.
- Nos mesmos 817 grupos de rodadas, os registros de ganhadores coexistem com códigos 10 (924 linhas), 11 (820 linhas), 12 (2 linhas em 1 rodada) e 90 (24 linhas em 24 rodadas).
- `CadJogada` não possui linha `Cd_Jogada=91`.
- `Rodada_Jogadas` possui zero linhas `Cd_Jogada=91`.
- As datas das rodadas com código 91 vão de 2002-03-16 18:41:24 a 2004-04-11 23:45:37.960.
- `Fl_Cancelada` foi lido como NULL nas linhas 91 amostradas; não se atribui semântica de cancelamento a esse campo.

Esses fatos classificam 91 como código presente no histórico de ganhadores, mas ausente do cadastro e da sequência normal de jogadas. O vínculo com rodadas encerradas é comprovado; a origem da gravação não.

## 2. Corpos T-SQL consultados no banco histórico
As definições foram obtidas por `OBJECT_DEFINITION(OBJECT_ID(...))`, sem modificar o banco.

### `dbo.sp_FinalizaRodada`
A definição:
- marca `Rodada_Jogadas.Fl_Jogou=-1` para a rodada, exceto `Cd_Jogada=255`;
- preenche `Rodadas.Dt_FimRodada`;
- marca `Programacao.Situacao=4`.

O corpo consultado não insere registros em `GanhadoresRodada` nem atribui `Cd_Jogada=91`.

### `dbo.sp_SORTEIO_Ganhadores`
A definição:
- para `StatusRodada=10`, insere ganhadores com `Cd_Jogada=10`;
- para `StatusRodada=11`, insere ganhadores com `Cd_Jogada=11`;
- no ramo de acumulado, insere `Cd_Jogada=90`;
- quando há próxima ação, seleciona `Rodada_Jogadas.Cd_Jogada` pendente (excluindo 255), grava-a em `Rodadas.StatusRodada` e marca a ação como jogada;
- quando não há próxima ação, define `StatusRodada=255` e `FimRodada=-1`.

O corpo consultado não contém inserção de `Cd_Jogada=91`.

### `dbo.tr_CompraMeta`
A trigger em `Rodadas` verifica:
`@StatusAnt = 11 AND @StatusAtu <> 254 AND @Qt_BolasBingo <= @Qt_BolaMaxima`.
Quando a condição é verdadeira, copia os ganhadores de `Cd_Jogada=11` para novos registros `Cd_Jogada=12`, atribuindo `Vl_Acumulado`, e zera o acumulado.

### `dbo.sp_CancelaRodada`
A definição consultada é explícita:
- `UPDATE Rodadas SET StatusRodada = 254 WHERE ID_Rodada = @ID_Rodada`;
- `INSERT INTO Rodadas_Canceladas (ID_Rodada, Dt_Cancelamento, Cd_Usuario, Motivo) VALUES (...)`.
- Não atualiza `Fl_Interrompida`.

A reconciliação dos dados históricos confirma a operação: existem 428 rodadas atualmente em status 254 e todas as 428 têm registro correspondente em `Rodadas_Canceladas`. A tabela de cancelamento contém 434 registros/rodadas no total; seis dessas rodadas estão atualmente em status 255, mostrando que o status pode ser alterado após o registro de cancelamento. Entre as 428 rodadas ainda em 254, 405 têm `Fl_Interrompida=0` e 23 têm `Fl_Interrompida=-1`.

**Conclusão específica sobre 254:** está comprovado que `sp_CancelaRodada` usa 254 como status de cancelamento e grava a trilha de motivo/usuário/data. A trigger `tr_CompraMeta` exclui esse status da criação automática do prêmio acumulado 12 na transição a partir do status 11. Isso explica a associação observada e demonstra que 254 não é sinônimo de `Fl_Interrompida`. O fato de seis registros de cancelamento estarem atualmente em 255 também indica que 254 não é necessariamente o estado final imutável.

### Distinção de `dbo.sp_InterrompeRodada` e `dbo.sp_RestartaVendaRodada`
A procedure `sp_InterrompeRodada` usa `StatusRodada=255`, `Fl_Interrompida=-1`, preenche `Dt_FimRodada`, desabilita pré-venda e marca como realizadas as ações diferentes de 255. Já `sp_RestartaVendaRodada` retorna a rodada a `StatusRodada=1`, limpa `Fl_Interrompida=0` e reabre as ações 10 e 12. Assim, o caminho SQL de interrupção é diferente do cancelamento por `sp_CancelaRodada` (254 + log em `Rodadas_Canceladas`). O valor 255 também é usado no encerramento normal por `sp_SORTEIO_Ganhadores`, portanto 255 sozinho não identifica interrupção.

A mesma definição funcional de `sp_CancelaRodada` foi conferida também em `dbBingo`: atualiza `StatusRodada=254` e grava `Rodadas_Canceladas`. A rotina `sp_InterrompeRodada` e `sp_RestartaVendaRodada` também estão presentes nos dois bancos. Já `tr_CompraMeta` foi encontrada apenas em `dbBingo_Origem_2004` no levantamento atual; não está presente em `dbBingo`. O registro `DescPremio.ID_Premio=91` também foi encontrado no catálogo de dados histórico `dbBingo_Origem_2004`, mas não retornou linha no `DescPremio` vazio de `dbBingo`.

## 3. Escopo de módulos que escrevem GanhadoresRodada
A consulta a `sys.sql_modules` por definições contendo `GanhadoresRodada` retornou apenas:
- `sp_SORTEIO_Ganhadores`;
- `tr_CompraMeta`.

`sp_FinalizaRodada` existe no catálogo, mas seu corpo consultado não faz INSERT em `GanhadoresRodada`. A trigger `tr_JogadorPremioLiquido` existe, mas não foi listada como módulo que referencia `GanhadoresRodada`.

Dentro desses módulos recuperados:
- 10, 11 e 90 vêm de `sp_SORTEIO_Ganhadores`;
- 12 vem de `tr_CompraMeta`;
- 91 não é produzido por nenhum dos dois corpos consultados.

Isso restringe a origem de 91 a outro caminho: outro cliente/serviço, importação/manual, módulo SQL fora do escopo/versão ou escrita histórica não preservada no catálogo atual. Não escolher uma hipótese sem evidência.

## 4. Relação com o fluxo cliente
O executável `Sorteio.exe` possui um comando DSX `qryInserirGanhadorRodada`:
`INSERT INTO GanhadoresRodada (ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela) VALUES (?,?,?,?)`.
Entretanto, o inventário de cobertura de chamadas estático registra zero call sites corroborados para esse comando (`000004E4`). A existência do comando não prova execução pelo cliente Sorteio.exe.

O executável também tem uma rotina que lê `qryBuscaJogoRodada`, cujo SQL seleciona `Rodada_Jogadas.Cd_Jogada` pendente. No call site `0x004CE92D`, o valor obtido do campo `Cd_Jogada` é convertido para inteiro e passado ao binder `0x004A9530`, que executa `UPDATE Rodadas` com status, flag e ID da rodada. Isso demonstra um caminho cliente no qual o status recebe o código da ação pendente. O código 91, porém, não aparece na sequência `Rodada_Jogadas` observada.

## 5. Identificação funcional de `Cd_Jogada=91`
A tabela `dbo.DescPremio` contém a linha `(ID_Premio=91, Descricao='Top Bola', Ordem=22)`. Essa é a descrição cadastrada para o código 91 e confirma sua classificação funcional como prêmio **Top Bola** (não como jogada de sequência).

A reconciliação adicional dos 820 registros 91 mostrou:
- todos os 820 registros têm a mesma combinação de rodada/jogador/cartela também registrada com `Cd_Jogada=11` (Bingo);
- 45 registros também coincidem com uma linha do mesmo jogador/cartela em `Cd_Jogada=10`;
- os 820 registros distribuem-se em 817 rodadas: 814 rodadas com um registro 91 e 3 rodadas com dois registros 91;
- o valor de `Vl_Premio` coincide exatamente com `Rodadas.Vl_SuperBingo / quantidade de registros 91 da rodada` em 550/820 linhas. Os outros 270 não coincidem, portanto não promover essa expressão a fórmula oficial. O campo de valor pode refletir snapshots/configurações históricas diferentes ou outra regra de rateio ainda não identificada.

`PremiosGanhos` contém apenas códigos 10 e 11 na amostra histórica consultada; o único módulo SQL que referencia essa tabela é `tr_Premiacao`. Isso não explica o writer de Top Bola em `GanhadoresRodada`.

## 6. Busca complementar nos binários disponíveis
Foi feita busca binária estática (ASCII e UTF-16LE) pelos termos `GanhadoresRodada`, `Cd_Jogada`, `DescPremio`, `Top Bola`, `Vl_SuperBingo`, `sp_CancelaRodada` e `PremiosGanhos`:
- `C:\loto\Sorteio.exe` contém referências UTF-16LE a `GanhadoresRodada` e `Cd_Jogada`, e referências a `Vl_SuperBingo`; não contém `DescPremio`, `Top Bola`, `sp_CancelaRodada` ou `PremiosGanhos` nas buscas realizadas. Isso é coerente com o cliente consumir dados de ganhadores, mas não identifica o writer de Top Bola.
- `VideoBingo.dll` (430.080 bytes) não apresentou nenhum dos termos pesquisados.
- `AlteraConfig.exe` (65.536 bytes) não apresentou nenhum dos termos pesquisados.
- Busca de nomes de arquivo não encontrou binário `Gerencial` em `C:\` ou `D:\`; em `C:\loto` o único EXE localizado foi `Sorteio.exe`. Isso delimita o inventário local, mas não prova inexistência de outro cliente em mídia/host externo.

## 7. Conclusões e pendências
1. A classificação funcional de `Cd_Jogada=91` como Top Bola está confirmada por `DescPremio`. O componente que grava esses registros continua não identificado; 91 foi excluído dos corpos consultados de `sp_SORTEIO_Ganhadores`, `sp_FinalizaRodada` e `tr_CompraMeta`.
2. `StatusRodada=254` é o status de cancelamento usado por `sp_CancelaRodada`, que também grava `Rodadas_Canceladas`; a trigger de acumulado exclui explicitamente esse estado. O comportamento posterior de seis rodadas canceladas que aparecem hoje em status 255 requer modelagem separada.
3. O código de status passado pelo call site cliente analisado deriva de `Rodada_Jogadas.Cd_Jogada`, e não de constante 2/254.
4. Não integrar ainda Top Bola (91) à seleção de vencedores: falta localizar o writer e validar a regra de rateio. Modelar cancelamento (254) como operação própria, incluindo log de auditoria, e não como simples mudança de estado; só integrar após definir como as rodadas canceladas que depois passam a 255 devem ser representadas.
5. O banco histórico foi consultado apenas em leitura. Nenhuma tabela, procedure, trigger ou dado foi alterado.
