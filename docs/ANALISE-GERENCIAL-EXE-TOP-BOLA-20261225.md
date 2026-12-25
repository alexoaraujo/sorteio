# Gerencial.exe — evidência estática do fluxo Top Bola (2026-12-25)

## 1. Identificação e integridade do artefato
- Caminho: `D:\Loto\Gerencial.exe`
- Tamanho: 4.120.576 bytes.
- Versão: 2.04.
- Produto/empresa: Gerencial / Meta Sistemas.
- Data de criação/modificação reportada pelo filesystem: 2004-06-02 14:08:43Z.
- SHA-256: `6F344F525F51D8CDBF7A91868670B05E320C847BE385D76726A88B35A5A71233`.
- Authenticode: `NotSigned`.
- O executável não foi iniciado. A inspeção foi somente leitura de metadados e strings ASCII/UTF-16LE.

## 2. Evidências estáticas específicas de Top Bola
A extração UTF-16LE encontrou as seguintes strings SQL no executável (offsets em bytes do arquivo):
- offset 477.904: `left join GanhadoresRodada TopBola on TopBola.ID_Rodada = Rodadas.ID_Rodada and TopBola.Cd_Jogada = 91`.
- offset 479.076: identificador de procedimento `cmdLiberar_Click`.
- offset 479.392: `insert GanhadoresRodada(id_rodada,cd_jogada,cd_jogador,`.
- offset 480.020: `Cd_Jogada = 91 and Id_Rodada = ? and Cd_Jogador = ?` (consulta de existência/duplicidade).
- offset 480.148: `Select Vl_SuperBingo from Rodada_Config`.

Outras strings:
- offset 477.420: junção de `GanhadoresRodada` para `Cd_Jogada=11`;
- offset 593.288: `Case When Gan.Cd_Jogada = 10 Then 'Quina' When Gan.Cd_Jogada = 11 Then 'Loto' When Gan.Cd_Jogada = 91 Then 'Top Bola'`;
- `frmTopBola` aparece no inventário interno de formulários;
- caption `Liberar Premio p/ Top Bola`;
- descrição do formulário: `Concessão de prêmio para os jogadores que bateram o maior número de Bingos durante o período.`;
- controles incluem `grdTopBola`, `cmdProcessaData`, `cmdLiberar`, `txtDt_Inicio` e `txtDt_Fim`;
- a interface contém campos de contagem de Bingos, jogador e estado `Fl_Concedido`.

O agrupamento de `cmdLiberar_Click`, SQL de INSERT, verificação de existência do código 91 e leitura de `Vl_SuperBingo`, juntamente com o formulário `frmTopBola` e o comando `Liberar Premio p/ Top Bola`, constitui evidência estática forte de que o Gerencial implementa um fluxo administrativo de liberação de Top Bola e é o candidato concreto ao writer que faltava.

## 3. O que ainda não está provado
A extração de strings, isoladamente, não prova:
- que o handler `cmdLiberar_Click` efetivamente alcança o INSERT em todos os ramos;
- qual valor é passado como `cd_jogada` no INSERT (a verificação de existência usa explicitamente 91, mas o SQL INSERT está fragmentado e o valor é provavelmente fornecido por parâmetro);
- como são determinados os jogadores/cartelas elegíveis, qual período é aplicado e se há desempate;
- a fórmula exata de `vl_premio`, a divisão entre ganhadores e o tratamento de arredondamento;
- se existe validação adicional, transação ou logging fora das strings recuperadas.

O texto `Select Vl_SuperBingo from Rodada_Config` sugere participação desse parâmetro na rotina, mas não comprova por si só que o valor total é distribuído diretamente nem qual divisor é usado. Não substituir a divergência histórica 550/820 por uma fórmula presumida.

## 4. Relevância para os dados históricos
A evidência torna plausível o caminho que faltava para os 820 registros históricos `Cd_Jogada=91`: uma operação administrativa no Gerencial, distinta de `sp_SORTEIO_Ganhadores` e `tr_CompraMeta`. Isso explica por que o writer não apareceu no catálogo SQL nem no cliente Sorteio.exe previamente examinado, sem provar ainda que todas as linhas históricas tenham sido criadas por esta versão do Gerencial.

## 5. Próximos passos seguros
1. Obter uma cópia de trabalho do binário e preservar o original por hash antes de qualquer análise mais invasiva.
2. Decompilar/disassemblar estaticamente o handler `cmdLiberar_Click` e os procedimentos chamados; não executar o programa.
3. Reconstruir a ordem dos parâmetros do INSERT, a seleção de jogadores/cartelas e o cálculo de `vl_premio`.
4. Confrontar a regra recuperada com as 820 linhas históricas, explicando as 270 divergências antes de codificar a política no novo engine.
5. Manter o módulo Top Bola desligado no novo engine até os passos acima e testes sintéticos concluírem.

## 6. Integridade operacional
Nenhuma alteração foi feita em `C:\loto\Sorteio.exe`, nos bancos `dbBingo` ou `dbBingo_Origem_2004`, no Gerencial original ou no Registro do Windows. Os scripts auxiliares de inspeção foram gravados somente no workspace de análise.


## Atualização conclusiva — 2026-12-25, após disassembly nativo
A hipótese anterior foi resolvida: `frmTopBola.cmdLiberar_Click` é o writer do código 91 nesta versão do Gerencial. O código nativo divide `Rodada_Config.Vl_SuperBingo` pelo RecordCount da fonte de candidatos, converte por `__vbaCyVar` (Currency VB6), atualiza `Jogador.Premios` e insere `GanhadoresRodada` com `Cd_Jogada=91`. A verificação preparada usa `ID_Rodada` e `Cd_Jogador`; a cartela não faz parte da chave de duplicidade.

A fórmula e os endereços de código foram recuperados em detalhe, e um helper puro foi criado em `src/draw_engine/top_bola_legacy.py`. Ver `docs/RECONSTRUCAO-FLUXO-CMDLIBERAR-TOP-BOLA-20261225.md`. A origem histórica do RecordCount por período e as 270 divergências ainda precisam de reconciliação; não habilitar a política em produção.


## Atualização de reconciliação histórica — 2026-12-25
A análise posterior das tabelas `TOPBola` e `auxtopbola` fechou a divergência aritmética dos 820 registros. Há duas eras: 339 registros (336 rodadas) com divisor diário `QtGanhadorDia` e pools inferidos 200/198/196; e 481 registros posteriores que coincidem com o Gerencial 2.04 usando pool 200 dividido pelo RecordCount ADO (divisores 1–4). Portanto 820/820 estão alinhados com uma regra observada. O writer/binário da era diária ainda não foi identificado e os pools 198/196 são inferidos, não provenientes de histórico de configuração. Ver `RECONCILIACAO-HISTORICA-TOPBOLA-2002-2004-20261225.md`.
