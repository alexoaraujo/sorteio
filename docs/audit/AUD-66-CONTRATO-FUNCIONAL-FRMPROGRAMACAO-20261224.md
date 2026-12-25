# AUD-66 — Reconstrução do contrato funcional de frmProgramacao
Data: 2026-12-24

## Escopo
Análise estática do FRM decompilado `frmProgramacao.frm`, incluindo Form_Load, Form_Unload, cmdVisualizar, cmdAtualizar, cmdChecaInconsistencia, rotina de abertura do Recordset e rotina de habilitação. Nenhuma execução contra banco original, edição de fonte ou build foi realizada.

## Contrato de inicialização
- Datas padrão: início = hoje; fim = amanhã.
- Horários padrão: início = 15:00:00; fim = 01:00:00.
- Configurações persistidas em `GetSetting/SaveSetting("BINGO","ProgDiaria",...)`.
- Valores persistidos: `Dt_Inicio`, `Hr_Inicio`, `Dt_Fim`, `Hr_Fim`, `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `BolaMaxima`, `TipoRodada`, `TipoSerie`, `Qt_CartJogador`.
- A rotina carrega a grade inicialmente com `Proc_10_16_49BB10(0,0)`.

## Contrato de leitura da grade
A rotina de abertura do Recordset constrói:
- Sem intervalo: `SELECT TOP 0 * FROM Programacao`.
- Com intervalo: `SELECT * FROM Programacao WHERE Data >= <início> AND Data <= <fim> ORDER BY Data`.

A rotina processa registros e calcula/atualiza o sinalizador `Fl_Inconsistente`, usando comparações de data/hora e diferença em segundos. O limite observado no código é 420 segundos (7 minutos). O valor de `lblQt_Rodada` é atualizado com o número de rodadas. A grade é habilitada/desabilitada junto aos campos.

## Contrato de escrita — INSERT parametrizado
No Form_Load, o código cria um ADODB.Command ligado à conexão e prepara INSERT para:
`Programacao (Data, Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador, TipoRodada, Fl_habilitarPreVenda, Situacao)`.

Parâmetros declarados:
| Campo | ADO type observado |
|---|---:|
| Data | 7 |
| Vl_Cartela | 6 |
| Vl_Serie | 6 |
| Vl_Linha | 6 |
| Vl_Bingo | 6 |
| Qt_BolaMaxima | 2 |
| TipoSerie | 16 |
| Qt_CartJogador | 3 |
| TipoRodada | 16 |
| Fl_HabilitarPreVenda | 2 |
| Situacao | 16 |

Os tipos ADO acima são preservados como números observados no código decompilado; não inferir precisão, nulabilidade ou escala além disso. A string SQL final é concatenada com uma constante global cujo conteúdo precisa ser resolvido no dump original para completar o contrato.

## Atualização e risco transacional
O handler `cmdAtualizar_Click`:
1. pede confirmação;
2. constrói os limites de data/hora de início e fim;
3. executa `DELETE FROM Programacao WHERE Data >= ... AND Data <= ...`;
4. itera dados e constrói registros de programação, incluindo Data, valores de cartela/série/linha/bingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador, TipoRodada, Fl_HabilitarPreVenda e Situacao;
5. informa sucesso ao final.

No trecho analisado não aparece uma fronteira explícita `BeginTrans/CommitTrans/RollbackTrans` em torno do DELETE e da reinserção. Isso é um risco de atomicidade a investigar, não prova de que a conexão não esteja transacionada externamente. A reconstrução nova deve fazer a substituição do intervalo em uma transação única, validar contagem/constraints antes do commit e rollback em qualquer falha.

## Validação de inconsistências
- O handler percorre linhas da grade, usa o campo `Data` e compara diferença temporal em segundos.
- Se detectar inconsistência, incrementa contador e desabilita `cmdAtualizar`.
- Se não houver inconsistências, habilita `cmdAtualizar`.
- O limite de 420 segundos deve ser preservado até que testes de negócio confirmem outra regra.

## Contrato da UI para substituição dos controles
- Datas/horas: preservar formato e composição data+hora, inclusive janelas que cruzam meia-noite (15:00 até 01:00 do dia seguinte).
- Campos numéricos: preservar leitura numérica usada no handler; não usar `Val` sem normalizar locale em uma implementação nova.
- Combos: persistem a seleção em `TipoRodada` e `TipoSerie`, não apenas o texto exibido.
- Grade: preservar Recordset ordenado por Data, campos de programação e sinalizador Fl_Inconsistente.
- Atualizar: desabilitado enquanto houver inconsistências.
- Fechar: persistir as preferências com SaveSetting.

## Testes necessários antes de equivalência
1. Defaults e restauração de todas as 12 preferências.
2. Períodos no mesmo dia e cruzando meia-noite.
3. Fronteiras inclusivas `Data >= início` e `Data <= fim`.
4. Recordset vazio e com múltiplas rodadas na mesma data.
5. Diferenças de 419, 420 e 421 segundos para validar a regra exata.
6. Inconsistência desabilita atualização; correção reabilita.
7. Falha após DELETE deve reverter integralmente a exclusão e todos os INSERTs.
8. Repetição da mesma atualização deve produzir o mesmo conjunto de linhas (idempotência do intervalo).
9. Separadores decimal/data em locale pt-BR e en-US.
10. Persistência e reabertura do formulário sem perda de seleção/chaves.

## Estado e limitações
- Contrato de UI e dados reconstruído parcialmente a partir de pseudocódigo decompilado.
- Texto integral do SQL final e parâmetros de execução ainda dependem da resolução das constantes globais.
- Nenhum teste de escrita foi executado, nem no banco descartável nesta etapa.
- Nenhum patch ou substituição foi aplicado.
- Não certifica equivalência integral nem desbloqueia o build geral; Data Environment e ActiveX de terceiros continuam pendentes.
