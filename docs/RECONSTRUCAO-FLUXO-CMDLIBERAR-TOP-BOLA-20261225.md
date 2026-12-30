# Reconstrução do fluxo de liberação Top Bola — Gerencial.exe 2.04

Data: 2026-12-25  
Escopo: análise estática do binário original e consultas SQL exclusivamente read-only.  
Binário: `D:\Loto\Gerencial.exe`, 4.120.576 bytes, versão 2.04, Meta Sistemas.  
SHA-256: `6F344F525F51D8CDBF7A91868670B05E320C847BE385D76726A88B35A5A71233`.

## 1. Conclusão principal

O writer histórico de `GanhadoresRodada.Cd_Jogada=91` foi identificado no módulo administrativo `frmTopBola`, rotina nativa `cmdLiberar_Click` (entrada reconstruída em VA `0x00621ED0`). O executável contém a rotina de inserção, o literal SQL `91,`, a consulta de verificação de duplicidade e a lógica de cálculo do prêmio.

O Gerencial não foi executado. A inspeção foi feita sobre bytes, strings UTF-16LE, referências de strings e disassembly x86 com Capstone. Nenhuma alteração foi feita no executável original ou nos bancos legados.

## 2. Identificação da rotina e SQL

Strings recuperadas:
- Formulário: `frmTopBola`.
- Evento: `cmdLiberar_Click`.
- Caption: `Liberar Premio p/ Top Bola`.
- Descrição: concessão de prêmio para jogadores que bateram o maior número de Bingos durante o período.
- Comando de inserção: `insert GanhadoresRodada(id_rodada,cd_jogada,cd_jogador,cd_cartela,vl_premio) values (`.
- Fragmento constante: `91,`.
- Campos de origem: `ID_Rodada`, `Cd_Jogador`, `Cd_Cartela`, `Vl_SuperBingo`.

O fluxo constrói a inserção com os valores da rodada, o literal 91, jogador, cartela e a parcela calculada. A consulta preparada de duplicidade é:

```sql
SELECT Id_Rodada
FROM GanhadoresRodada
WHERE Cd_Jogada = 91
  AND Id_Rodada = ?
  AND Cd_Jogador = ?
```

Os parâmetros são identificados pelos nomes `pId_Rodada` e `pCd_Jogador`. A chave lógica de duplicidade é, portanto, (rodada, jogador), não (rodada, jogador, cartela). Se o mesmo jogador aparecer com duas cartelas na mesma rodada, a segunda linha não gera outro prêmio.

## 3. Fórmula efetivamente recuperada

O handler obtém:
1. `RecordCount` da fonte de candidatos (objeto de dados associado ao formulário);
2. `Vl_SuperBingo` do recordset de configuração `Rodada_Config`.

Em seguida, a rotina chama `__vbaVarDiv` para dividir o valor configurado pelo RecordCount e `__vbaCyVar` para converter o resultado em Currency VB6:

```
Vl_Premio = CCur(Rodada_Config.Vl_SuperBingo / CandidateRecordCount)
```

O valor Currency calculado é convertido para texto e usado em duas operações:
- `UPDATE Jogador SET Premios = Premios + <share> WHERE Cd_Jogador = <player>`;
- `INSERT GanhadoresRodada(..., Cd_Jogada=91, ..., Vl_Premio=<share>)`.

O valor é calculado uma vez para o conjunto de candidatos e reaproveitado por linha. A rotina não redistribui o resto. A conversão Currency difere do helper SQL `legacy_money_share`, que reproduz truncamento SQL Server `money`.

### Testes sintéticos de Currency

Executados com o componente VBScript/Automation do Windows:
- 1 / 3 -> 0,3333
- 1 / 6 -> 0,1667
- 1 / 7 -> 0,1429
- 2 / 3 -> 0,6667

Assim, 3 parcelas de 2,0000 podem totalizar 2,0001 depois do arredondamento Currency. Isso é diferente de SQL `money` 2,0000 / 3 = 0,6666.

## 4. Divisor e idempotência

O divisor é o RecordCount completo da fonte de candidatos, antes da verificação de duplicidade por linha. A consulta da tela marca `Fl_Concedido` por meio de LEFT JOIN ao código 91; o handler também consulta a chave rodada/jogador e pula linhas já existentes.

Consequências observadas no fluxo:
- Linhas já concedidas ou duplicadas continuam contando no RecordCount.
- O handler não recalcula o divisor depois de pular uma linha.
- A mesma pessoa na mesma rodada só recebe uma linha, independentemente de outra cartela.
- O share não é redistribuído entre os candidatos restantes.

A fonte de candidatos é construída a partir de rodadas concluídas e registros de Bingo (`Cd_Jogada=11`), com `Qt_BolasBingo`, jogador, cartela e indicador de concessão. O formulário processa um intervalo de datas e seleciona as rodadas/candidatos correspondentes. Os registros de prêmio não preservam o intervalo de datas escolhido pelo operador; por isso, não é possível reconstruir com segurança todos os lotes históricos apenas pela tabela final.

## 5. Confronto com os dados SQL históricos

Consulta read-only em `dbBingo_Origem_2004`:
- `Rodada_Config`: uma linha atual, `Vl_SuperBingo=200.0000`.
- `Rodadas`: 161.808 linhas; distribuição de `Vl_SuperBingo`:
  - 0.0000: 82.625 rodadas;
  - 200.0000: 79.039 rodadas;
  - 500.0000: 144 rodadas.

O Gerencial lê `Rodada_Config.Vl_SuperBingo`, não `Rodadas.Vl_SuperBingo`. O valor atual da configuração não constitui histórico de configuração de 2004.

Por isso, a comparação anterior em que 550/820 linhas coincidiram com `Rodadas.Vl_SuperBingo / quantidade de linhas 91 por rodada` não reproduz o algoritmo recuperado. O numerador e o divisor usados pelo Gerencial são diferentes: valor global da configuração e RecordCount do conjunto de candidatos do período. As 270 divergências permanecem abertas até localizar a configuração histórica e os intervalos/lotes de liberação.

## 6. Modelo puro implementado no novo engine isolado

Arquivos:
- `src/draw_engine/top_bola_legacy.py`
- `src/draw_engine/test_top_bola_legacy.py`

O helper:
- calcula a parcela por RecordCount com conversão de float e quantização Currency em quatro casas;
- conta todas as linhas candidatas no divisor;
- usa chave de duplicidade (round_id, player_id);
- mantém a ordem original das linhas;
- pula chaves já concedidas e repetições posteriores do mesmo jogador/rodada;
- não faz SQL, não atualiza saldo e não grava ledger.

O helper é uma especificação de compatibilidade, não está integrado à determinação de ganhadores nem ao ledger transacional. A integração permanece bloqueada até validar a origem histórica de configuração, os intervalos de processamento e as 270 divergências.

Validação local:
- `py_compile` aprovado para os dois módulos novos;
- 9 testes Top Bola aprovados;
- 7 testes do helper SQL money aprovados;
- nenhum banco foi escrito durante a recuperação estática ou os testes puros.

## 7. Segurança e limites

- `C:\loto\Sorteio.exe` não foi modificado.
- `D:\Loto\Gerencial.exe` não foi executado nem alterado.
- `dbBingo` e `dbBingo_Origem_2004` foram consultados somente por SELECT/metadata.
- Não foram executadas atualizações de `Jogador.Premios` nem inserções em `GanhadoresRodada`.
- A rotina mostra UPDATE de saldo e INSERT como comandos separados. Não foi localizada string explícita `BeginTrans`, `CommitTrans` ou `RollbackTrans`; não assumir atomicidade sem análise adicional.
- O PR #27 permanece Draft até a validação integral dos gates.
- PIX permanece para a última fase do projeto.


## Atualização de reconciliação histórica — 2026-12-25
A análise posterior das tabelas `TOPBola` e `auxtopbola` fechou a divergência aritmética dos 820 registros. Há duas eras: 339 registros (336 rodadas) com divisor diário `QtGanhadorDia` e pools inferidos 200/198/196; e 481 registros posteriores que coincidem com o Gerencial 2.04 usando pool 200 dividido pelo RecordCount ADO (divisores 1–4). Portanto 820/820 estão alinhados com uma regra observada. O writer/binário da era diária ainda não foi identificado e os pools 198/196 são inferidos, não provenientes de histórico de configuração. Ver `RECONCILIACAO-HISTORICA-TOPBOLA-2002-2004-20261225.md`.
