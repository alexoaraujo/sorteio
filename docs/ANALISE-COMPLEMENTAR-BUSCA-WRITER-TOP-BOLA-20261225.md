# Análise complementar — busca do writer de Top Bola (2026-12-25)

## Objetivo e limites
Prosseguir a busca pelo componente que gravou `GanhadoresRodada.Cd_Jogada=91`, sem modificar `C:\loto\Sorteio.exe`, os bancos legados ou qualquer instalação. As buscas remotas foram limitadas por tempo; ausência de resultado em diretório amplo não é prova de inexistência global.

## Novas evidências

### 1. Port PostgreSQL das procedures
O arquivo `D:\PROJETO-AUDITORIA\original\PostgreSQL\dbbingo_procedures_batch01_postgresql18.sql` foi inspecionado no trecho da procedure de avaliação de prêmio. O código contém inserções em `dbo.ganhadoresrodada` para:
- `Cd_Jogada=11` (Bingo);
- `Cd_Jogada=90` (acumulado);
- `Cd_Jogada=10` (Linha).

Não há inserção de `Cd_Jogada=91` nesse trecho. Trata-se de uma portabilidade PostgreSQL no conjunto de auditoria, não de uma nova evidência independente do runtime legado; portanto não identifica o writer ausente.

### 2. Referências a SuperBingo/CrazyBingo
Os artefatos de análise em `D:\projeto_new\GitHub_loto\` incluem `LGM-IL-service-to-BD-call-graph-v2.csv`, `LGM-IL-direct-persistence-v2.csv` e `LGM-AVM1-server-equivalence-crosswalk-v2.csv`.

O call graph atribui às famílias `SuperBingo.dll` e `crazybingo.dll` métodos como `EfetivarJogada`, `ProcessaBolaExtra`, `SortearBolaExtra`, `SortearTodasBolas` e `RecuperaSessaoPendente`. O inventário de persistência associa esses fluxos a tabelas de sessão/jogo, incluindo `Jogo`, `JogoPremiacao`, `JogoBolaExtra`, `JogoSorteio`, `CartelasAux` e saldos. Não foi identificado nesses artefatos um caminho de escrita para `GanhadoresRodada` ou para o código 91.

O crosswalk classifica `SortearTodasBolas` como não equivalente certificado entre AVM1 e as implementações server-side, por diferenças na origem/domínio das bolas. Isso reforça que essas DLLs representam fluxos de jogos distintos; não há base para atribuir-lhes o writer de Top Bola. A busca de nomes de arquivos na pasta de artefatos `GitHub_loto` não localizou os próprios binários; os resultados são inventários estáticos, não inspeção nova dos binários.

### 3. Falsos positivos de busca
A expressão que combinava `91`, `Top Bola` e valores separados por vírgula encontrou somente linhas de CSV de fingerprints/opcodes e manifestos, incluindo o número de opcode 91. Esses registros não representam `Cd_Jogada=91` e foram descartados como falsos positivos.

## Conclusão atualizada
- O writer de `Cd_Jogada=91` permanece não identificado.
- O port PostgreSQL consultado reproduz apenas os códigos 10, 11 e 90 no trecho de premiação.
- As referências SuperBingo/CrazyBingo analisadas tratam de fluxos de sessão/jogo e não demonstram escrita em `GanhadoresRodada`.
- Não foi encontrada evidência que autorize implementar 91, inferir sua fórmula de rateio ou associá-lo a uma DLL específica.
- Permanecem válidas as conclusões anteriores: 91 é classificado como Top Bola pelo catálogo histórico; 820 registros históricos coexistem com o mesmo jogador/cartela em código 11; a fórmula `Vl_SuperBingo / quantidade de registros 91` explica apenas 550/820 valores.

## Próxima etapa técnica
Continuar a busca em fontes de instalação/arquivos históricos ainda não inventariados, incluindo serviços externos e possíveis módulos de retaguarda/importação, e obter os binários originais de SuperBingo/CrazyBingo somente se disponíveis em mídia/repositório de origem. Até então, manter Top Bola fora da seleção automática de vencedores. Nenhuma alteração foi feita nos bancos legados, no executável original ou nas DLLs.


## Correção de status — 2026-12-25
A conclusão anterior de writer não identificado foi superada por análise nativa de `D:\Loto\Gerencial.exe`. O fluxo `frmTopBola.cmdLiberar_Click` foi localizado e contém a gravação de `Cd_Jogada=91`, o cálculo `CCur(Rodada_Config.Vl_SuperBingo / RecordCount)`, o incremento de `Jogador.Premios` e a guarda por (ID_Rodada, Cd_Jogador). Portanto, o writer do código 91 está identificado para Gerencial 2.04; a fórmula histórica e os lotes de datas ainda exigem reconciliação. Relatório completo: `RECONSTRUCAO-FLUXO-CMDLIBERAR-TOP-BOLA-20261225.md`.


## Atualização de reconciliação histórica — 2026-12-25
A análise posterior das tabelas `TOPBola` e `auxtopbola` fechou a divergência aritmética dos 820 registros. Há duas eras: 339 registros (336 rodadas) com divisor diário `QtGanhadorDia` e pools inferidos 200/198/196; e 481 registros posteriores que coincidem com o Gerencial 2.04 usando pool 200 dividido pelo RecordCount ADO (divisores 1–4). Portanto 820/820 estão alinhados com uma regra observada. O writer/binário da era diária ainda não foi identificado e os pools 198/196 são inferidos, não provenientes de histórico de configuração. Ver `RECONCILIACAO-HISTORICA-TOPBOLA-2002-2004-20261225.md`.
