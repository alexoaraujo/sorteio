# Auditoria SORTEIO — Painel PEOS

**Classificação do escopo:** software legado de sorteios, bingo e jogos. Não é infraestrutura de votação eleitoral.

**Modalidade:** READ-ONLY no legado. A branch de auditoria contém documentação e ferramenta de inventário read-only; binários e fontes legados permanecem intocados.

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
| Código descompilado | 24.573 linhas em Sorteio.bas |
| Objetos listados | 18 |
| Entradas de procedimentos | 142 |

## Estado executivo

| Frente | Estado | Evidência / impedimento |
|---|---|---|
| Baseline e manifesto Git | OBSERVED | Árvore main e blobs identificados |
| Sorteio.exe | OBSERVED | PE32 x86, 909.312 bytes, SHA-256 conferido |
| Código descompilado | OBSERVED | Sorteio.bas, Sorteio.txt e Sorteio.vdd |
| SortearTodasBolas | PARTIAL | Fisher–Yates 1..90 reconstruído em assembly; consumo, filtros externos e persistência pendentes |
| BolasRodada | PARTIAL | sp_SORTEIO executado por bola; corpo T-SQL ausente; Chave, BolaNum, Fl_Cancelada, DML e transação não demonstrados |
| DataEnvironment / ADO | PARTIAL | Command.Execute e vtable resolvidos; sete parâmetros: 3 Input/4 Output; DataTypeEnum, direções e Size reconstruídos; copyback final e corpo T-SQL pendentes |
| Esquema dbBingo | OBSERVED | DDL e snapshot: 177 tabelas/objetos e 1.279 colunas de negócio; 7 colunas adicionais de dtproperties no inventário bruto |
| Snapshot de metadados dbBingo | OBSERVED | 177 objetos dbo, 1.279 colunas de negócio; sem dados de negócio nem corpo de sp_SORTEIO |\n| Esquema dvVideoBingo | OBSERVED | 105 tabelas, 779 colunas |
| SQL inline do Sorteio.bas | PARTIAL | 45 linhas com tokens SQL; não há referência literal a BolasRodada |
| OCX / DLL / TLB | PARTIAL | Inventário PE estático de 10 OCX, 20 DLL e 1 TLB; interfaces completas e runtime pendentes |
| Cálculos financeiros | PARTIAL | Proc_15_40 constrói UPDATE de Jogador.Premios; IR, acumulado, receita e fórmulas completas ainda não certificados |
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
10. Proc_11_0 configura sete parâmetros ADO; três são Input e quatro Output; os quatro Outputs são lidos após Execute. O contrato está em SQL-PARAMETERS.csv e SP-SORTEIO-ADO-PARAMETERS.csv.
11. Motores .NET correlatos confirmam nomes semelhantes, mas usam modelo VideoBingo/JogoSorteio distinto; não foram equiparados a BolasRodada.
12. Os timers controlam agendamento da rodada e atualizam Rodadas/Rodada_Config; não foi identificado timer individual de bola.
13. Foram catalogadas 75 linhas SQL-like no BAS e três leituras completas de BolasRodada em SQL-STATEMENTS.csv.
14. O executável tem 24 nomes sp_*; dez binders aparecem no BAS e 13 referências permanecem binárias, além de sp_Creditos como propriedade.
9. Sorteio.bas não contém referência literal a BolasRodada, PremiosGanhos, TransFinan ou SaldoLiquido; a consulta de BolasRodada está embutida no executável.

15. Sorteio.txt identifica envJogoBingo e qryBINGO; Sorteio.bas mapeia Data Source, Initial Catalog, User ID e Password como nomes de propriedades, sem recuperar valores. A vtable ADO de Proc_11_0 foi resolvida e Command.Execute está confirmado nos dois ramos; os valores efetivos de conexão e o corpo T-SQL permanecem ausentes.
16. Sorteio.exe foi reanalisado como PE32 x86: ImageBase 0x00400000, entry point VA 0x0040CC20, três seções e um descritor estático MSVBVM60.DLL com 237 entradas. sp_BolaSorteada e rsqryVerBolaSorteada permanecem referências binárias sem corpo/call site comprovado.

## Documentos P0\n\n- [DBBINGO-SNAPSHOT-20261213.md](DBBINGO-SNAPSHOT-20261213.md) — inventário de metadados do banco dbBingo, esquema físico e pendências de persistência.

- [P0-DATAENVIRONMENT.md](P0-DATAENVIRONMENT.md) — mapeamento DataEnvironment, ADO, imports PE e lacunas da persistência.
- [P0-SHUFFLE-RECONSTRUCTION.md](P0-SHUFFLE-RECONSTRUCTION.md) — reconstrução x86 do array 1..90, PRNG e Fisher–Yates.
- [P0-BALL-CONSUMER-AND-SP-SORTEIO.md](P0-BALL-CONSUMER-AND-SP-SORTEIO.md) — consumo por QtBolaSorteada, call site ADO e parâmetros de sp_SORTEIO.
- [SP-SORTEIO-ADO-PARAMETERS.csv](SP-SORTEIO-ADO-PARAMETERS.csv) — tipos ADO, direções, tamanhos e VARTYPEs dos sete parâmetros.

17. A desmontagem estática de Proc_15_20 confirma inicialização BSTR de 1 a 90 e Fisher–Yates descendente: j=Fix(i*Rnd())+1. Os ordinais #594/#593 do MSVBVM60.DLL são rtcRandomize/rtcRandomNext; os argumentos opcionais estão omitidos.
18. Proc_15_38_4D0750 incrementa QtBolaSorteada (Me+0x9C), lê a matriz em Me+0x90, atualiza NBolaAtual (Me+0xA0) e chama qryBINGO/sp_SORTEIO. Command.Execute está confirmado nos VAs 0x0049FC95 e 0x004A08EB. O binder usa três parâmetros Input e quatro Output; os quatro Outputs são lidos após Execute. Fl_Cancelar=0 no fluxo normal. O DML em BolasRodada ainda não foi demonstrado.

19. dbBingo.sql (linhas 2412–2418) define BolasRodada com Chave int, ID_Rodada int, BolaNum tinyint, BolaSorteada tinyint e Fl_Cancelada int, todos NOT NULL. O export não declara IDENTITY, DEFAULT, PK, FK ou índice para essa tabela. O binder não recebe Chave nem BolaNum como parâmetros explícitos; sua geração/derivação permanece desconhecida.

## Limites da evidência

- Análise estática não comprova comportamento em execução.
- A tabela BolasRodada não prova que Sorteio.exe a persiste diretamente.
- Strings rsqry/rssp identificam nomes de componentes/consultas, não seus corpos SQL.
- A ausência de um nome em um arquivo não prova ausência em todas as DLLs, controles, consultas encapsuladas ou módulos externos.
- Os scripts SQL fornecidos são DDL; não são uma cópia comprovada do banco em execução. O snapshot AUDITORIA_DATABASE_COMPLETA.txt.rpt contém somente metadados; informa banco lógico dbBingo e is_read_only=0, e não confirma a associação física com vbBingo.mdf.
- A branch main não contém .vbp, .frm, .frx ou .cls.
- AlteraConfig.exe foi mencionado em registro anterior, mas não integra a árvore atual do repositório e não foi revalidado nesta baseline.

## Regras de preservação

- Não modificar nem substituir arquivos históricos.
- Não executar Sorteio.exe ou componentes ActiveX no ambiente de produção.
- Não executar sorteios reais, writes no banco ou migrações.
- Não alterar main, tags ou releases.
- Registrar cada nova evidência com origem, hash/identificador, método, resultado e limitações.
- Atualizar a matriz PEOS e o changelog após cada lote de evidências.
