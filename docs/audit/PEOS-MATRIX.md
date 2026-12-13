# Matriz PEOS — equivalência e rastreabilidade SORTEIO

## Legenda

- OBSERVED: diretamente identificado no artefato.
- PARTIAL: evidência direta, mas reconstrução incompleta.
- BLOCKED: falta corpo de código, contrato ou dependência essencial.
- NOT_TESTED: não houve execução ou teste de equivalência.
- HOLD: não certificável no estado atual.

| ID | Domínio / regra | Evidência original | Implementação observada | Dependências | Risco / lacuna | Estado |
|---|---|---|---|---|---|---|
| SRT-ALG-001 | Geração aleatória de bolas | tmrIniSorteio_Timer; tmrSorteio_Timer; Proc_15_19/20/21/23; Proc_15_48 state map | Fisher–Yates 1..90 reconstruído; SortearBola incrementa QtBolaSorteada e consome A[índice] em ordem crescente; atualiza NBolaAtual e encaminha BolaSorteada para qryBINGO/sp_SORTEIO; ADO binder com 3 Input e 4 Output | VB6 runtime; frmSorteioRandomico; ADO Command | Command.Execute confirmado nos dois ramos; corpo sp_SORTEIO ausente; copyback dos quatro Outputs, filtros externos e DML em BolasRodada pendentes | PARTIAL |
| SRT-ALG-002 | Sequenciamento e temporização | tmrSorteio_Timer; tmrIniSorteio_Timer; Proc_15_19 | Timers encaminham o fluxo a Proc_15_19 | Timer VB6; controles COM | Ordem e transições completas ainda não formalizadas | PARTIAL |
| SRT-UI-001 | Exibição e painel de sorteio | Proc_15_21; Proc_15_23; ctrlPainel.txt | imgBolaSorteada, lblBolasRecentes; labels de valores de venda, prêmio, acumulado e Qt_BolaMaxima | ctrlPainel.ocx; ctrlCartela15.ocx; envJogoBingo | Eventos e estados visuais não testados em runtime | PARTIAL |
| SRT-DB-001 | Persistência da bola por rodada | dbBingo.sql + snapshot DB-001; Sorteio.exe rsAcompanhaRodada; Gerencial.bas; binder qryBINGO/sp_SORTEIO | Proc_15_38 chama o binder por bola; 3 Input/4 Output; snapshot confirma 5 colunas NOT NULL em BolasRodada, sem IDENTITY/DEFAULT/PK/FK/índice | Corpo T-SQL, DML, geração de Chave, derivação de BolaNum, conversão Fl_Cancelar/Fl_Cancelada, copyback final e transação não recuperados; snapshot não contém dados; GanhadoresRodada usa Fl_Cancelada char(10) NULL | PARTIAL |
| SRT-DB-002 | Configuração e estado da rodada | dbBingo.sql Rodadas e Programacao | SQL inline consulta/atualiza Rodadas, Programacao e Rodada_Config | ADO/consultas rsqry | Corpos de consultas e integridade relacional incompletos | PARTIAL |
| SRT-DB-003 | Jogadas e ordem | dbBingo.sql Rodada_Jogadas | INSERT e SELECT fragmentados em Sorteio.bas | ADO; rotina Proc_15_44/adjacentes a mapear | Sem teste de ordenação, unicidade ou rollback | PARTIAL |
| SRT-DB-004 | Finalização e persistência de ganhadores | Sorteio.bas Proc_15_40_4D1D50; snapshot DB-001 (GanhadoresRodada, PremiosGanhos, Rodadas, JOGADOR) | Campos físicos e tipos confirmados; Rodadas.Dt_FimRodada datetime NULL; GanhadoresRodada.Vl_Premio money NOT NULL; JOGADOR.PREMIOS money NOT NULL | Sem linhas de dados, corpo T-SQL, prova de vínculo FimRodada/Dt_FimRodada, transação ou confirmação de atualização | PARTIAL |
| SRT-SQL-001 | Contratos SQL | Sorteio.exe UTF-16LE; Sorteio.bas; DDLs; snapshot DB-001 | 62 objetos SQL nomeados; 24 nomes sp_*; binders ADO e contrato de sp_SORTEIO reconstruídos; snapshot não retorna corpo de procedure | Corpos T-SQL ausentes; seção de definições do snapshot contém somente default de dtproperties; parâmetros/triggers/dependências vazios; outros call sites incompletos | PARTIAL |
| SRT-FIN-001 | Cálculo de prêmio, IR, acumulado e receita | Proc_15_23; Proc_15_27 a Proc_15_34; snapshot DB-001 (GanhadoresRodada/JOGADOR) | Proc_15_40 consulta GanhadoresRodada e constrói UPDATE Jogador.Premios = Premios + valor; snapshot confirma PREMIO/PremioLiquido money NOT NULL | Fórmulas completas, dados de ganhadores, IR, prêmio garantido, acumulado, receita e sequência transacional não recuperados | PARTIAL |
| SRT-FIN-002 | Crédito e saque | TransFinan, Saldo, SaldoLiquido, ContaPremiacao e ContaCorrente | Estruturas de dados identificadas no DDL | módulos externos, ADO, bancos e retornos | Nenhum fluxo end-to-end comprovado | BLOCKED |
| SRT-COM-001 | Controles próprios de cartela e painel | ctrlCartela15.ocx, ctrlPainel.ocx, ctrlPainel.txt | Propriedades e métodos estáticos identificados | VB6 runtime, OLE Automation | CLSID/TypeLib/eventos completos pendentes | PARTIAL |
| SRT-COM-002 | Controles de terceiros | 8 OCX de terceiros e DLLs associadas | Famílias Sheridan, APEX, GreenTree e Bunka identificadas | COM, OLE DB, MFC, runtimes | Registro, licenças e compatibilidade não testados | PARTIAL |
| SRT-CFG-001 | Configuração externa | loto@loto Utilitarios/AlteraConfig.exe | PE32 x86; strings META.INI, WIN.INI, Nm_Server, Nm_Database, User, Password, SQL Server, CRIPTO e SMTP | VB6 runtime; arquivos INI; SQL Server | Fluxo real de configuração e algoritmo CRIPTO não reconstruídos | PARTIAL |
| SRT-CERT-001 | Equivalência funcional | Nenhum conjunto de testes reproduzíveis concluído | Sem runtime autorizado nesta etapa | ambiente isolado e dados sintéticos | Não há prova de equivalência ou certificação | HOLD |

## Critério para avançar

Nenhum item P0 será marcado PASS apenas por existência de tabela, string, nome de função ou import. Cada regra deve ser ligada a:
1. artefato original e hash;
2. trecho de código ou contrato;
3. regra de negócio reconstruída;
4. dependências e persistência;
5. teste negativo e positivo reproduzível;
6. resultado e evidência independente.
