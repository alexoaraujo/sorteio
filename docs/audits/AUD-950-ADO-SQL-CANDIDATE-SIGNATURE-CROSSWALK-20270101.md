# AUD-950 — Crosswalk das assinaturas ADO com SQL candidates da branch decompiler

Data: 2027-01-01
Branch de trabalho: reconstruction/vb6-source-parser-20261230
Branch consultada: origin/decompiler
HEAD consultado: b1dcefca3f9e28227c91d5b49edd0e5bcad50248

## 1. Resultado

Os oito stored procedures chamados pelos objetos ADODB.Command em qryBINGO.bas têm arquivos SQL correspondentes em origin/decompiler. A comparação das assinaturas confirma forte compatibilidade estrutural entre os parâmetros ADO nativos e os parâmetros declarados nesses scripts candidatos.

Resultado da comparação:

- 5 assinaturas com nomes, aridade e tipos essencialmente exatos: sp_FinalizaRodada, sp_EfetivaCompraCartelas, sp_InterrompeRodada, sp_RestartaVendaRodada e sp_AtuTempoRodada.
- 2 assinaturas compatíveis por ordinal/conversão: sp_NovaRodada e sp_AtuInfoRodada_Config.
- 1 assinatura parcial com diferenças que exigem confirmação: sp_SORTEIO.
- 8/8 candidatos têm a mesma quantidade de parâmetros que o binder ADO.
- Os scripts SQL permanecem CANDIDATOS, não fonte original certificada.

## 2. Proveniência dos scripts candidatos

Os oito arquivos existem em origin/decompiler e compartilham o mesmo último commit:

- Commit: fe0a47cb6f5e20c94b329853c5ade76a1d67080e
- Data: 2026-12-22T23:34:19-03:00
- Mensagem: Add files via upload
- Branch head consultado: b1dcefca3f9e28227c91d5b49edd0e5bcad50248
- Os scripts exibem internamente Script Date 12/16/2026 15:51:05 e USE [dbBingo].

O commit comum de upload não fornece histórico de extração, ferramenta, instância de origem ou vínculo individual com um backup. Os arquivos não têm uma cadeia de commits que prove terem sido extraídos do banco original.

### 2.1 Limite do catálogo MDF/LDF

O relatório EVIDENCIA_MDF_LDF_DBBINGO_PAR_20261215.md registra que o catálogo SQL Server 2008 R2 SP3 extraído da cópia dbBingo_AUDIT apresentou 177 tabelas, 1.279 colunas e zero módulos (procedures/functions/triggers). Portanto, os oito scripts não foram corroborados pelo catálogo nativo dessa cópia. O fato de os scripts usarem dbBingo e de o MDF conter o nome interno dbBingo não basta para certificar identidade de versão.

A documentação SQL_E_PERSISTENCIA.md também registra os corpos T-SQL como não recuperados. A leitura consistente é: há scripts candidatos em outra branch, mas não há prova de que sejam os módulos originais da cópia MDF/LDF examinada.

## 3. Crosswalk de assinaturas

| Procedure | Parâmetros ADO nativos | Assinatura do SQL candidate | Resultado |
|---|---|---|---|
| sp_SORTEIO | 7: 3 Input + 4 Output | 7: ID_Rodada int, BolaSorteada tinyint, Cancelar int, Cd_Jogada int OUTPUT, Qt_JogadoresParaBater int OUTPUT, Cartela varchar(255) OUTPUT, FimRodada smallint OUTPUT | Parcial |
| sp_NovaRodada | 2 Input: Cd_Rodada adInteger; Dt_IniSorteio adDBTimeStamp | Cd_Rodada integer; Dt_IniSorteio datetime | Compatível |
| sp_FinalizaRodada | 1 Input: ID_Rodada adInteger | ID_Rodada int | Exato |
| sp_AtuInfoRodada_Config | 3 InputOutput: Data adDate; Id_Programacao adInteger; Cd_Rodada adInteger | Dt smalldatetime OUTPUT; ID_Programacao int OUTPUT; Cd_RodadaProgramacao int OUTPUT | Compatível por ordinal |
| sp_EfetivaCompraCartelas | 4 Input adInteger | Cd_Jogador int; Qt int; Fl_VendaAntecipada int; Fl_ProcessandoPreReserva int | Exato |
| sp_InterrompeRodada | 1 Input: ID_Rodada adInteger | ID_Rodada int | Exato |
| sp_RestartaVendaRodada | 1 Input: ID_Rodada adInteger | ID_Rodada int | Exato |
| sp_AtuTempoRodada | 1 Input: ID_Rodada adInteger | ID_Rodada int | Exato |

### 3.1 Divergências em sp_SORTEIO

O binder nativo cria Fl_Cancelar, enquanto o candidate declara @Cancelar. Os demais nomes correspondem sem diferença semântica aparente, considerando maiúsculas/minúsculas. O binder cria FimRodada como adInteger, enquanto o candidate declara smallint OUTPUT. ADO/SQL Server pode fazer conversão, mas não é igualdade exata de tipos. Não assumir que a diferença de nome é inofensiva: confirmar o modo de binding do provider e a ordem dos parâmetros.

A assinatura do candidate é coerente em aridade com o binder: três entradas e quatro saídas.

### 3.2 sp_AtuInfoRodada_Config

O candidate declara três parâmetros OUTPUT: Dt, ID_Programacao e Cd_RodadaProgramacao. O binder nativo cria três parâmetros InputOutput: Data, Id_Programacao e Cd_Rodada. A ordem e os tipos são compatíveis; os nomes variam em Dt/Data e Cd_RodadaProgramacao/Cd_Rodada.

Isso explica a assinatura nativa melhor do que o texto DSX, que registra retorno + um placeholder explicito, enquanto os metadados serializados do DSX listam Data, Id_Programacao e Cd_Rodada. A divergencia pode estar na serializacao/associacao dos parametros ou na versao do comando. Como o SQL candidate nao e certificado, nao se deve substituir a assinatura DSX por esta sem evidencia do banco original.

### 3.3 sp_NovaRodada

O candidate declara Cd_Rodada integer e Dt_IniSorteio datetime, compativeis com adInteger e adDBTimeStamp do binder. O DSX tambem tem retorno + dois placeholders, mas os rotulos serializados sao RETURN_VALUE, Dt_IniRodada e Dt_IniSorteio; o binder nativo e o SQL candidate usam Cd_Rodada e Dt_IniSorteio. A representacao do retorno no fluxo ADO continua a ser reconciliada.

## 4. Indícios dos corpos SQL candidatos

Os seguintes comportamentos aparecem nos scripts da branch decompiler e são apenas candidatos:

| Procedure | Corpo candidato observado |
|---|---|
| sp_SORTEIO | Conta bolas não canceladas; atualiza Cartelas; insere em BolasRodada; no caminho de cancelamento marca Fl_Cancelada; chama sp_SORTEIO_Ganhadores com quatro outputs. |
| sp_NovaRodada | Calcula Cd_Rodada, insere registro em Rodadas e atualiza Programacao para situação 2 em programações anteriores não efetuadas. |
| sp_FinalizaRodada | Marca jogadas não terminais como jogadas, define Dt_FimRodada e muda Programacao.Situacao para 4. |
| sp_AtuInfoRodada_Config | Seleciona a próxima Programacao e copia dados para parâmetros de saída; atualiza Rodada_Config. |
| sp_EfetivaCompraCartelas | Verifica créditos/limites, trata venda antecipada e insere em CartelasVendidas. |
| sp_InterrompeRodada | Atualiza StatusRodada, Fl_Interrompida, Dt_FimRodada, configuração de pré-venda e Fl_Jogou. |
| sp_RestartaVendaRodada | Retorna StatusRodada para 1, limpa Fl_Interrompida e reinicializa jogadas específicas. |
| sp_AtuTempoRodada | Atualiza Tempo_Ini_Rodada e Tempo_Fim_Venda via dbo.f_DifMinSeg. |

### 4.1 Writer candidato de BolasRodada

O script candidato sp_SORTEIO contém explicitamente INSERT INTO BolasRodada e UPDATE de Cartelas. É a melhor pista encontrada nesta comparação para o writer da tabela. Contudo, o catálogo extraído do MDF/LDF não contém módulos e o script foi adicionado por upload sem proveniência verificável. Portanto:

- Evidência A: o binder ADO nativo chama sp_SORTEIO com parâmetros compatíveis.
- Evidência B: o SQL candidate sp_SORTEIO contém INSERT INTO BolasRodada.
- Não demonstrado: que esse script seja exatamente o corpo implantado no banco usado pelo executável original.

O writer de BolasRodada permanece CANDIDATE_ONLY até localizar backup/script de implantação autoritativo ou catálogo de uma instância histórica com o módulo.

## 5. Efeito sobre DSX e reconstrução

1. A assinatura nativa de sp_AtuInfoRodada_Config (3 InputOutput) coincide com o SQL candidate; o texto DSX tem retorno + 1 placeholder, mas a metadata serializada lista tres nomes, exigindo decodificacao.
2. sp_NovaRodada coincide em dois argumentos entre ADO e SQL candidate; o DSX tambem tem dois placeholders e um retorno, mas o primeiro rotulo serializado e Dt_IniRodada, enquanto ADO/candidate usam Cd_Rodada.
3. Seis stored procedures dinâmicas adicionais têm SQL candidate na branch decompiler, mas não têm nomes correspondentes entre os oito stored procedures DSX.
4. O SQL candidate sp_SORTEIO fornece uma hipótese explícita para INSERT em BolasRodada; ainda não fecha a prova de origem.
5. As 23 pendências DSX continuam abertas. A reconciliação dos comandos dinâmicos não substitui a validação de cada definição do designer.

## 6. Arquivos e blobs da branch origin/decompiler

| Arquivo | Git blob |
|---|---|
| dbo.sp_SORTEIO.StoredProcedure.sql | af78b61a4615bdac3428502ca7d1c13f6d5cc490 |
| dbo.sp_NovaRodada.StoredProcedure.sql | 94ff1f71e923c0c228625235be6024d680927270 |
| dbo.sp_FinalizaRodada.StoredProcedure.sql | 1530ac03c614f0c69a0d90f904af35d07233edce |
| dbo.sp_AtuInfoRodada_Config.StoredProcedure.sql | 6a6f6cc67ecf42a4c542d14aec63f03f56a35e6c |
| dbo.sp_EfetivaCompraCartelas.StoredProcedure.sql | da9d4703a4b16f5716cbe314e368163ac54376a1 |
| dbo.sp_InterrompeRodada.StoredProcedure.sql | 59a13c04019f6b64aae30b073be731d9b5217324 |
| dbo.sp_RestartaVendaRodada.StoredProcedure.sql | 59c5fb2f56b22e29193696878ac8c81b7c440c37 |
| dbo.sp_AtuTempoRodada.StoredProcedure.sql | 8078055f5f6d7e368a72d5f5f5b7f77d8fd12e05 |

Nenhum arquivo foi copiado ou mesclado da branch decompiler para a branch de trabalho. Nenhum banco foi conectado ou modificado. Esta auditoria apenas documenta a comparação estática.
