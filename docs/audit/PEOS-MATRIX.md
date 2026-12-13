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
| SRT-DB-001 | Persistência da bola por rodada | dbBingo.sql BolasRodada; Sorteio.exe rsAcompanhaRodada; Gerencial.bas; qryBINGO/sp_SORTEIO | Proc_15_38 chama qryBINGO/Proc_11_0_49EF10 por bola; Command.Execute confirmado; parâmetros ADO: ID_Rodada/adInteger Input, BolaSorteada/adUnsignedTinyInt Input, Fl_Cancelar/adInteger Input, Cd_Jogada/adInteger Output, Qt_JogadoresParaBater/adInteger Output, Cartela/adVarChar(255) Output, FimRodada/adInteger Output | envJogoBingo DataEnvironment; qryBINGO binder/sp_SORTEIO; referência binária sp_BolaSorteada | DDL BolasRodada tem Chave int e BolaNum tinyint NOT NULL sem IDENTITY/DEFAULT; corpo SQL, DML, geração de Chave, derivação de BolaNum, conversão Fl_Cancelar/Fl_Cancelada, copyback final e transação não recuperados; sp_BolaSorteada continua sem call site; não equiparar JogoSorteio | PARTIAL |
| SRT-DB-002 | Configuração e estado da rodada | dbBingo.sql Rodadas e Programacao | SQL inline consulta/atualiza Rodadas, Programacao e Rodada_Config | ADO/consultas rsqry | Corpos de consultas e integridade relacional incompletos | PARTIAL |
| SRT-DB-003 | Jogadas e ordem | dbBingo.sql Rodada_Jogadas | INSERT e SELECT fragmentados em Sorteio.bas | ADO; rotina Proc_15_44/adjacentes a mapear | Sem teste de ordenação, unicidade ou rollback | PARTIAL |
| SRT-SQL-001 | Contratos SQL | Sorteio.exe UTF-16LE; Sorteio.bas Proc_11_0/Proc_13_0; DDLs | 62 objetos SQL; 24 nomes sp_*; 10 binders de procedure no BAS + sp_Creditos como propriedade; qryBINGO reutilizado; vtable ADO de sp_SORTEIO e 7 parâmetros (3 Input/4 Output) reconstruídos | envJogoBingo, qryBINGO, ADO, OLE DB, MSDERUN, SQL Server | Corpos T-SQL ausentes; dbBingo.sql não contém CREATE/ALTER PROCEDURE; parâmetros de sp_BolaSorteada não recuperados; outros call sites ainda incompletos | PARTIAL |
| SRT-FIN-001 | Cálculo de prêmio, IR, acumulado e receita | Campos Vl_IR, Vl_Acumulado, Vl_SuperBingo, Vl_ReceitaBruta; Proc_15_23; rotinas Proc_15_27 a Proc_15_34 | Proc_15_23 atualiza labels de prêmio; Proc_15_40 consulta GanhadoresRodada e constrói UPDATE Jogador.Premios = Premios + valor; fórmulas completas e transação não recuperadas | Rodadas, PremiosGanhos, JOGADOR, procedures externas | Atualização de Premios observada estaticamente; IR, prêmio garantido, acumulado, receita e sequência transacional ainda não reconstruídos | PARTIAL |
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
