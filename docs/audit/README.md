# Auditoria SORTEIO — Painel PEOS

**Classificação do escopo:** software legado de sorteios, bingo e jogos. Não é infraestrutura de votação eleitoral.

**Modalidade:** READ-ONLY no legado. A branch de auditoria contém somente documentação.

## Fontes históricas complementares

A branch loto do repositório alexoaraujo/loto foi comparada em modo READ-ONLY: os 39 arquivos de Sorteio/ são idênticos aos 39 arquivos de alexoaraujo/sorteio@main. Gerencial.bas e Utilitarios/AlteraConfig.exe foram identificados como evidências complementares. Consulte [RELATED-REPOSITORY.md](RELATED-REPOSITORY.md).

## Baseline

| Propriedade | Valor |
|---|---|
| Repositório | alexoaraujo/sorteio |
| Branch original | main |
| Commit de referência | 6d71e2628338a35b9429853f365157162c76d6c9 |
| Arquivos | 39 |
| Tamanho total | 20.706.438 bytes |
| Inventário | 4 EXE, 20 DLL, 10 OCX, 1 TLB, 2 TXT, 1 BAS, 1 VDD |
| DataEnvironment / ADO | PARTIAL | Call site Proc_15_38 → Proc_11_0_49EF10; sete parâmetros por referência; vtable Execute e corpo SQL pendentes |
| DataEnvironment / ADO | PARTIAL | Call site Proc_15_38 → Proc_11_0_49EF10; sete parâmetros por referência; vtable Execute e corpo SQL pendentes |
| Entradas de procedimentos | 142 |

## Estado executivo

| DataEnvironment / ADO | PARTIAL | Call site Proc_15_38 → Proc_11_0_49EF10; sete parâmetros por referência; vtable Execute e corpo SQL pendentes |
|---|---|---|
| DataEnvironment / ADO | PARTIAL | Call site Proc_15_38 → Proc_11_0_49EF10; sete parâmetros por referência; vtable Execute e corpo SQL pendentes |
| Sorteio.exe | OBSERVED | PE32 x86, 909.312 bytes, SHA-256 conferido |
| DataEnvironment / ADO | PARTIAL | Call site Proc_15_38 → Proc_11_0_49EF10; sete parâmetros por referência; vtable Execute e corpo SQL pendentes |
| SortearTodasBolas | PARTIAL | Fisher–Yates 1..90 reconstruído em assembly; consumo, filtros externos e persistência pendentes |
| BolasRodada | PARTIAL | Consumidor SortearBola chama o binder qryBINGO/sp_SORTEIO por bola; DML, transação e vínculo com BolaNum ainda não comprovados |
| DataEnvironment / ADO | PARTIAL | Call site Proc_15_38 → Proc_11_0_49EF10; sete parâmetros por referência; vtable Execute e corpo SQL pendentes |
| Esquema dbBingo | OBSERVED | 177 tabelas, 1.279 colunas |
| Esquema dvVideoBingo | OBSERVED | 105 tabelas, 779 colunas |
| BolasRodada | PARTIAL | Consumidor SortearBola chama o binder qryBINGO/sp_SORTEIO por bola; DML, transação e vínculo com BolaNum ainda não comprovados |
| OCX / DLL / TLB | PARTIAL | Inventário PE estático de 10 OCX, 20 DLL e 1 TLB; interfaces completas e runtime pendentes |
| DataEnvironment / ADO | PARTIAL | Call site Proc_15_38 → Proc_11_0_49EF10; sete parâmetros por referência; vtable Execute e corpo SQL pendentes |
| Crédito e saque | BLOCKED | Estruturas SQL identificadas; fluxos e transações não reconstruídos |
| Equivalência funcional | HOLD | Sem testes de equivalência reproduzíveis |

## Evidências centrais já obtidas

1. Sorteio.exe é um executável PE32 x86, Windows GUI, com seções .text, .data e .rsrc. Seu import estático direto é MSVBVM60.DLL. O executável contém referências a ctrlCartela15.ocx, ctrlPainel.ocx e vários objetos rsqry.
2. Sorteio.bas contém 24.573 linhas, 18 objetos no inventário decompilado e 142 entradas de procedimentos.
3. Proc_15_20_4BC830 contém Randomize, Rnd e CInt, além de uma escrita em estrutura indexada. Proc_15_48 mapeia matBolasSorteadas, QtBolaSorteada e NBolaAtual como propriedades do formulário.
4. Proc_15_23 atualiza os rótulos de valores de venda e premiação; isso não comprova fórmulas financeiras.
4. Sorteio.vdd contém símbolos SortearTodasBolas, SortearBolaOLD e ProxSorteio.
5. Proc_15_21_4BCDF0 atualiza a apresentação da bola e o painel de bolas recentes.
6. dbBingo.sql contém a tabela BolasRodada, sem PK, FK ou índice declarado no DDL.
7. dbBingo.sql define BolasRodada com ID_Rodada int, BolaNum tinyint, BolaSorteada tinyint e Fl_Cancelada int; sem PK/FK/índice declarado.
8. A varredura UTF-16LE de Sorteio.exe recuperou rsAcompanhaRodada e o SELECT TOP 1 em BolasRodada; também recuperou sp_BolaSorteada e outras 23 referências sp_*.
8. Gerencial.bas contém duas consultas SELECT adicionais a BolasRodada, ambas filtrando Fl_Cancelada = 0 e ordenando por BolaNum; também mapeia BolaSorteada ao relatório rptResumoRodada.
9. Sorteio.exe contém 62 objetos de consulta, recordset e procedure nomeados; o inventário está em SQL-OBJECTS.csv.
10. Proc_11_0 configura sete nomes únicos e repete quatro em um segundo bloco ADO para qryBINGO/sp_SORTEIO; o contrato inferido está em SQL-PARAMETERS.csv.
11. Motores .NET correlatos confirmam nomes semelhantes, mas usam modelo VideoBingo/JogoSorteio distinto; não foram equiparados a BolasRodada.
12. Os timers controlam agendamento da rodada e atualizam Rodadas/Rodada_Config; não foi identificado timer individual de bola.
13. Foram catalogadas 75 linhas SQL-like no BAS e três leituras completas de BolasRodada em SQL-STATEMENTS.csv.
14. O executável tem 24 nomes sp_*; dez binders aparecem no BAS e 13 referências permanecem binárias, além de sp_Creditos como propriedade.
9. Sorteio.bas não contém referência literal a BolasRodada, PremiosGanhos, TransFinan ou SaldoLiquido; a consulta de BolasRodada está embutida no executável.

15. Sorteio.txt identifica envJogoBingo e qryBINGO; Sorteio.bas mapeia Data Source, Initial Catalog, User ID e Password como nomes de propriedades, sem recuperar valores. Proc_11_0 configura sete nomes únicos de parâmetros no contexto sp_SORTEIO; Unknown_VTable_Call não foi classificado como Execute.
16. Sorteio.exe foi reanalisado como PE32 x86: ImageBase 0x00400000, entry point VA 0x0040CC20, três seções e um descritor estático MSVBVM60.DLL com 237 entradas. sp_BolaSorteada e rsqryVerBolaSorteada permanecem referências binárias sem corpo/call site comprovado.

## Documentos P0

- [P0-DATAENVIRONMENT.md](P0-DATAENVIRONMENT.md) — mapeamento DataEnvironment, ADO, imports PE e lacunas da persistência.
- [P0-SHUFFLE-RECONSTRUCTION.md](P0-SHUFFLE-RECONSTRUCTION.md) — reconstrução x86 do array 1..90, PRNG e Fisher–Yates.
- [P0-BALL-CONSUMER-AND-SP-SORTEIO.md](P0-BALL-CONSUMER-AND-SP-SORTEIO.md) — consumo por QtBolaSorteada, chamada ADO e parâmetros de sp_SORTEIO.

17. A desmontagem estática de Proc_15_20 confirma inicialização BSTR de 1 a 90 e Fisher–Yates descendente: j=Fix(i*Rnd())+1. Os ordinais #594/#593 do MSVBVM60.DLL são rtcRandomize/rtcRandomNext; os argumentos opcionais estão omitidos. O consumidor e a persistência continuam pendentes.

18. Proc_15_38_4D0750 incrementa QtBolaSorteada (Me+0x9C), lê a matriz em Me+0x90, atualiza NBolaAtual (Me+0xA0) e chama Proc_11_0_49EF10/qryBINGO com sp_SORTEIO. O chamador passa ID_Rodada por referência e seis argumentos adicionais; Fl_Cancelar=0 no fluxo normal. O DML em BolasRodada ainda não foi demonstrado.

## Limites da evidência

- Análise estática não comprova comportamento em execução.
- A tabela BolasRodada não prova que Sorteio.exe a persiste diretamente.
- Strings rsqry/rssp identificam nomes de componentes/consultas, não seus corpos SQL.
- A ausência de um nome em um arquivo não prova ausência em todas as DLLs, controles, consultas encapsuladas ou módulos externos.
- Os scripts SQL fornecidos são DDL; não são uma cópia comprovada do banco em execução.
- A branch main não contém .vbp, .frm, .frx ou .cls.
- AlteraConfig.exe foi mencionado em registro anterior, mas não integra a árvore atual do repositório e não foi revalidado nesta baseline.

## Regras de preservação

- Não modificar nem substituir arquivos históricos.
- Não executar Sorteio.exe ou componentes ActiveX no ambiente de produção.
- Não executar sorteios reais, writes no banco ou migrações.
- Não alterar main, tags ou releases.
- Registrar cada nova evidência com origem, hash/identificador, método, resultado e limitações.
- Atualizar a matriz PEOS e o changelog após cada lote de evidências.
