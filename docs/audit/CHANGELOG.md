# Histórico da auditoria SORTEIO

## 2026-12-13 — Evidência Z: snapshot de metadados dbBingo

- Analisado AUDITORIA_DATABASE_COMPLETA.txt.rpt (3.675.866 bytes; SHA-256 62e8bd3414d5e0c6339d89552c16162e0b723e3b72b435f747cda4face474da3; extração 2026-12-13 00:53:29.970).
- Confirmadas 177 tabelas/objetos dbo e 1.279 colunas de negócio; sete colunas adicionais de dtproperties explicam as 1.286 linhas do inventário de colunas.
- Contagens agregadas coincidem com dbBingo.sql; comparação coluna a coluna continua pendente.
- Inventário retorna somente PK/índice e default de dtproperties; zero FK, check constraints, triggers, parâmetros, dependências e synonyms; nenhum corpo de sp_SORTEIO foi recuperado.
- Confirmado BolasRodada.Chave int NOT NULL e BolaNum tinyint NOT NULL sem IDENTITY/DEFAULT; GanhadoresRodada.Fl_Cancelada é char(10) NULL, diferente de BolasRodada.Fl_Cancelada int NOT NULL.
- O relatório é metadata-only e não contém linhas de negócio; banco lógico dbBingo, is_read_only=0; associação ao arquivo físico vbBingo.mdf ainda não confirmada.
- Criado DBBINGO-SNAPSHOT-20261213.md e tools/audit/parse_db_bingo_report.py; parser validado contra o relatório, gerando summary.json e CSVs de objetos/colunas.
- Atualizados SQL-SCHEMAS.md, P0-BALL-CONSUMER-AND-SP-SORTEIO.md, P0-DATAENVIRONMENT.md, NEXT-STEPS.md, PEOS-MATRIX.md, README.md e EVIDENCE-REGISTER.csv.
- Sorteio.exe, Sorteio.bas, demais artefatos legados, banco e branch main permanecem inalterados.


## 2026-12-12 — Evidência H: estado interno e inventário SQL

- Proc_15_48_4D7D70 mapeia propriedades Fl_AguardandoInicio, Fl_RodadaEmAndamento, Fl_SorteioEmAndamento, Dt_IniProxSorteio, matBolasSorteadas, QtBolaSorteada, NBolaAtual, qryAtu_DtHrSorteio e sp_Creditos.
- Flags de tipo descompiladas: matBolasSorteadas &H6008, QtBolaSorteada &H4002, NBolaAtual &H4008, objetos ADO &H4009. A interpretação VARTYPE é provisória.
- Proc_15_39_4D1A90 contém apenas o rótulo de erro SortearBolaOLD e saída; Proc_15_44_4D5EC0 manipula o rótulo lblProxSorteio, não comprovando geração da bola.
- Call site de Proc_15_20 em Proc_15_19 (linha 17.433) recuperado; argumentos descompilados preservados, sem interpretação semântica.
- Inventário ampliado para 62 objetos SQL nomeados em SQL-OBJECTS.csv, incluindo rsqry, rssp, rs, qry e sp_*.
- Atualizados SORTEIO-ALGORITHM.md, SQL-SCHEMAS.md, PEOS-MATRIX.md, EVIDENCE-REGISTER.csv, README.md e NEXT-STEPS.md.


## 2026-12-12 — Evidência I: ambiguidade de argumentos do descompilador

- Sorteio.bas apresenta Randomize(10) e Rnd(10) na Proc_15_20.
- Gerencial.bas apresenta Date(8) em código descompilado, embora Date seja intrinsic VB6 sem argumento.
- Portanto, argumentos numéricos exibidos pelo descompilador podem ser artefatos/metadata da chamada; não se declara semente fixa 10.
- Semente, inicialização PRNG e determinismo continuam pendentes de confirmação em assembly/metadata.
- Atualizados SORTEIO-ALGORITHM.md, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.


## 2026-12-12 — Evidência J: separação entre gerador e atualização de interface

- A ordem de chamadas em Proc_15_19 foi confirmada: Proc_15_21 na linha 17.077; Proc_15_20 na linha 17.433; Proc_15_23 na linha 17.460.
- Proc_15_23 atualiza labels de Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo, Qt_BolaMaxima, CartelaInicial, CartelaFinal, QtCartelas e QtJogadores.
- Proc_15_23 chama VerValoresVenda e Proc_15_24; isso é atualização/consulta de valores para interface, não prova de cálculo financeiro.
- A sequência separa melhor a rotina geradora candidata (Proc_15_20) das rotinas de UI (Proc_15_21 e Proc_15_23).
- Atualizados SORTEIO-ALGORITHM.md, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.


## 2026-12-12 — Evidência K: parâmetros ADO do comando qryBINGO/sp_SORTEIO

- Proc_11_0_49EF10 configura o objeto qryBINGO e identifica sp_SORTEIO no tratamento de erro.
- Recuperados sete nomes únicos no primeiro bloco: ID_Rodada, BolaSorteada, Fl_Cancelar, Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada.
- Os códigos 3, 17, 11, 2, 2, 8 e 11 são compatíveis com adInteger, adUnsignedTinyInt, adBoolean, adSmallInt, adSmallInt, adBSTR e adBoolean.
- Um segundo bloco repete Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada sem códigos recuperáveis; são 11 ocorrências de binding, sem semântica definida para o bloco B.
- Não há call site interno recuperado para Proc_11_0 nem corpo T-SQL para sp_SORTEIO. Contrato permanece INFERRED_FROM_BINDER.
- sp_SORTEIO não foi classificada como writer de BolasRodada; sp_BolaSorteada continua separada e sem contrato.
- Criado SQL-PARAMETERS.csv; atualizados SORTEIO-ALGORITHM.md, SQL-SCHEMAS.md, PEOS-MATRIX.md, EVIDENCE-REGISTER.csv e README.md.


## 2026-12-12 — Evidência L: contrato físico de BolasRodada

- dbBingo.sql define BolasRodada com Chave int, ID_Rodada int, BolaNum tinyint, BolaSorteada tinyint e Fl_Cancelada int, todos NOT NULL.
- O DDL não declara PK, FK ou índice para BolasRodada.
- ID_Rodada/adInteger e BolaSorteada/adUnsignedTinyInt do binder qryBINGO/sp_SORTEIO são compatíveis com os tipos físicos no DDL.
- A compatibilidade valida tipos do caller, mas não comprova execução, persistência ou corpo T-SQL.
- Nenhuma declaração CREATE/ALTER PROCEDURE, VIEW, TRIGGER ou FUNCTION foi encontrada nos dois exports examinados.
- Atualizados SQL-SCHEMAS.md, SORTEIO-ALGORITHM.md, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.


## 2026-12-12 — Evidência M: comparação com motores .NET correlatos

- O inventário IL/BD de lotogames-next registra em crazybingo.dll e SuperBingo.dll os métodos Sorteio→sp_Sorteio, BolaSorteada→sp_BolaSorteada e SortearBolas→sp_SortearBolas, todos NonQuery.
- Em VideoBingo.dll, VideoBingoOp.SortearTodasBolas tem 257 bytes de IL/128 instruções e nenhum ADO call listado; CriaInfraEstrutura lista procedures separadamente.
- dvVideoBingo.sql define JogoSorteio com Cd_Sorteio int, Cd_Jogo int, Ordem tinyint e BolaSorteada char(2).
- O mapa semântico v10 associa Ordem à posição do registro e BolaSorteada ao valor textual no modelo VideoBingo.
- Esse modelo é distinto de dbBingo.BolasRodada; o mapa PEOS v10 mantém BolasRodada BLOQUEADO. Nenhuma equivalência foi presumida.
- Atualizados RELATED-REPOSITORY.md, SORTEIO-ALGORITHM.md, SQL-SCHEMAS.md, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.


## 2026-12-12 — Evidência N: proveniência dos assemblies .NET correlatos

- Reconciliados caminhos, tamanhos e Git blob SHA-1 de crazybingo.dll, SuperBingo.dll, VideoBingo.dll, VideoBingoOp.dll, CrazyBingoOp.dll, SuperBingoOp.dll e bingonet.dll em loto@loto.
- As DLLs são assemblies .NET do pacote lotogames/bin, distintos dos controles VB6 e runtimes de Sorteio/.
- Registradas as variantes em RELATED-REPOSITORY.md; bin/new e bin/res mantêm hashes distintos e não foram equiparadas.
- Não foi executado binário nem recuperado corpo IL nessa etapa.
- Atualizado EVIDENCE-REGISTER.csv.


## 2026-12-12 — Evidência O: temporizadores e SQL inline

- tmrSorteio_Timer desativa o timer, chama Proc_15_19 e reativa tmrIniSorteio.
- tmrIniSorteio_Timer compara a programação; no ramo de horário perdido atualiza Rodadas.Fl_Interrompida = -1; também controla tmrSorteio.
- Proc_15_45 atualiza Rodada_Config.Dt_ProxTurno e chama VerHorarioSorteio/ProxSorteio para interface.
- Não foi encontrado timer explícito por bola nem chamada comprovada de persistência em BolasRodada nesses eventos.
- Inventariadas 75 linhas com tokens/fragmentos SQL em Sorteio.bas e adicionadas três leituras completas de BolasRodada em SQL-STATEMENTS.csv.
- Criado SQL-STATEMENTS.csv; atualizados SORTEIO-ALGORITHM.md, SQL-SCHEMAS.md, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.


## 2026-12-12 — Evidência P: basSORTEIO e horário do servidor

- Sorteio.txt identifica o objeto basSORTEIO e Proc_13_0_4A1DE0.
- Proc_13_0 configura qryBINGO com SELECT getDate() as Dt_Atual e lê o campo Dt_Atual.
- qryBINGO é um objeto ADO compartilhado/reutilizado: aparece no binder de sp_SORTEIO e no helper de relógio do servidor.
- Não foi encontrado call site estático de Proc_13_0; não há prova de que a data do servidor seja usada como semente PRNG.
- Atualizados SORTEIO-ALGORITHM.md, SQL-SCHEMAS.md, SQL-OBJECTS.csv, SQL-STATEMENTS.csv, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.


## 2026-12-12 — Evidência Q: mapa de binders ADO

- Reconciliados 24 nomes sp_* do executável com as referências textuais do BAS.
- Dez procedures possuem métodos/binders reconhecíveis no BAS; sp_Creditos aparece apenas como propriedade/objeto no mapa do formulário; treze referências permanecem somente no binário.
- Recuperados parâmetros/tipos de sp_NovaRodada, sp_FinalizaRodada, sp_AtualizaSituacaoProgramacao, sp_AtuInfoRodada_Config, sp_AtuStatusRodada, sp_InterrompeRodada, sp_RestartaVendaRodada e sp_AtuTempoRodada, além do binder sp_SORTEIO.
- qryBINGO é reutilizado para comandos diferentes, incluindo sp_SORTEIO e SELECT getDate() as Dt_Atual.
- Criados SQL-BINDERS.csv e atualização de SQL-PARAMETERS.csv; atualizados SQL-SCHEMAS.md, PEOS-MATRIX.md, README.md e EVIDENCE-REGISTER.csv.


## 2026-12-12 — Evidência R: configuração de conexão e credenciais

- basRotinasBingo.Proc_5_0 usa GetSetting/SaveSetting para EMail e Conexao.
- Identificados User, Password, Nm_Server, Nm_Database e StrConexao, além de string SQL Server com UID/PWD.
- Proc_004AE070 é chamado para transformar valores, mas seu corpo não foi recuperado; removida qualquer classificação não comprovada como XOR/criptografia.
- On Error Resume Next observado; proteção em repouso e criptografia de transporte não certificadas.
- Criado SECURITY-OBSERVATIONS.md; atualizados PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.


## 2026-12-12 — Evidência S: tipos COM do estado de sorteio

- Proc_15_48_4D7D70 mapeia 26 propriedades do formulário frmSorteioRandomico.
- matBolasSorteadas = VT_ARRAY|VT_BYREF|VT_BSTR; QtBolaSorteada = VT_BYREF|VT_I2; NBolaAtual = VT_BYREF|VT_BSTR.
- Flags de estado, datas, IDs, códigos e referências ADO/COM também tiveram seus VARTYPEs registrados.
- Criado SORTEIO-STATE.csv; atualizados SORTEIO-ALGORITHM.md, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.
- Limites do array e semântica de contador/bola atual permanecem pendentes.

## 2026-12-12 — Evidência T: DataEnvironment, binder ADO e metadados PE

- Reexaminado Sorteio.exe: PE32 x86 (Machine 0x014c), ImageBase 0x00400000, entry point RVA 0x0000CC20 / VA 0x0040CC20, seções .text/.data/.rsrc.
- A tabela de import estático contém um descritor MSVBVM60.DLL com 237 entradas; isso não exclui COM/ADO carregados dinamicamente.
- Sorteio.txt identifica envJogoBingo (Proc_1_0/Proc_1_1) e qryBINGO (Proc_11_0).
- Proc_1_0 mapeia Data Source, Initial Catalog, User ID e Password como nomes de propriedades; valores efetivos não foram recuperados.
- Proc_11_0 configura sete nomes únicos de parâmetros no contexto de erro sp_SORTEIO; quatro nomes se repetem em um segundo bloco. Unknown_VTable_Call não foi classificado como Execute.
- sp_BolaSorteada e rsqryVerBolaSorteada permanecem referências binárias; não há corpo T-SQL nem call site confirmado no BAS.
- O call site de Proc_15_20 mostra argumentos descompilados não resolvidos; não foram usados para inferir limites do sorteio.
- Criado P0-DATAENVIRONMENT.md; atualizados README.md, BASELINE.md, COM-ACTIVEX.md, SORTEIO-ALGORITHM.md, NEXT-STEPS.md, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.
- Nenhum arquivo original, binário, SQL ou branch main foi alterado.

## 2026-12-12 — Evidência U: reconstrução x86 do embaralhamento

- Extraídas as instruções nativas de Proc_15_20_4BC830 no Sorteio.exe, a partir do VA 0x004BC830 / offset de arquivo 0x000BC830.
- A primeira passagem inicializa o array BSTR em Me+0x90 com os valores 1 a 90, usando índice inicial 1 e limite 90.
- A segunda passagem percorre i=90 até 1, calcula j=Fix(i*Rnd())+1 e troca A[i] com A[j], caracterizando Fisher–Yates descendente.
- A tabela de exports de MSVBVM60.DLL resolve ordinal #594 como rtcRandomize e #593 como rtcRandomNext.
- Os argumentos de Randomize e Rnd são marcadores de argumento opcional omitido (VT_ERROR / DISP_E_PARAMNOTFOUND); o texto Randomize(10)/Rnd(10) do BAS é artefato do descompilador.
- O código do gerador usa conversões BSTR/I2 e cópias de array; não foi identificado comando ADO ou write SQL nessa rotina.
- O algoritmo em memória está reconstruído estaticamente; a ordem de consumo, regras externas, persistência em BolasRodada e equivalência em runtime continuam pendentes.
- Criado P0-SHUFFLE-RECONSTRUCTION.md; atualizados SORTEIO-ALGORITHM.md, P0-DATAENVIRONMENT.md, README.md, NEXT-STEPS.md, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.
- Nenhum binário, fonte original, banco ou branch main foi alterado.

## 2026-12-12 — Evidência V: consumidor e call site ADO por bola

- Reconstruído o consumidor Proc_15_38_4D0750 (SortearBola): incrementa QtBolaSorteada em Me+0x9C, lê a posição correspondente da matriz em Me+0x90 e atualiza NBolaAtual em Me+0xA0.
- Confirmada a ordem de consumo crescente A[1], A[2], ... da permutação Fisher–Yates.
- Localizado o call site direto em VA 0x004D13CF / offset 0x000D13CF, alvo VA 0x0049EF10 (Proc_11_0_49EF10, objeto qryBINGO), contexto de comando sp_SORTEIO.
- Mapeados sete parâmetros: ID_Rodada por referência a Me+0x70; BolaSorteada da bola atual; Fl_Cancelar inicializado em zero no fluxo normal; Cd_Jogada; Qt_JogadoresParaBater; Cartela; FimRodada.
- Os seis argumentos explícitos são passados por referência. A direção ADO e os efeitos de saída ainda não estão certificados.
- Identificada a finalização Proc_15_40_4D1D50: consulta GanhadoresRodada e atualiza Jogador.Premios; não é prova do writer de BolasRodada.
- sp_BolaSorteada e rsqryVerBolaSorteada permanecem referências binárias sem call site identificado; sp_SORTEIO é o caminho ativo observado.
- Atualizados os inventários SQL, estado, parâmetros, matriz PEOS e documentação COM/ADO; criado P0-BALL-CONSUMER-AND-SP-SORTEIO.md.
- Nenhum binário, fonte original, banco ou branch main foi alterado.

## 2026-12-12 — Evidência X: reconciliação do DDL de BolasRodada

- Reconsultado o arquivo dbBingo.sql da Library, linhas 2412–2418: BolasRodada contém Chave int NOT NULL, ID_Rodada int NOT NULL, BolaNum tinyint NOT NULL, BolaSorteada tinyint NOT NULL e Fl_Cancelada int NOT NULL.
- O export analisado não declara IDENTITY, DEFAULT, PK, FK ou índice para BolasRodada; a busca no arquivo localizou somente a declaração da tabela e seu cabeçalho de objeto.
- Correlacionados os parâmetros de sp_SORTEIO: ID_Rodada/adInteger e BolaSorteada/adUnsignedTinyInt têm correspondência direta de tipo; Fl_Cancelar/adBoolean requer reconciliação com Fl_Cancelada/int.
- Chave e BolaNum não aparecem entre os sete parâmetros do binder; se sp_SORTEIO grava na tabela, a geração de Chave e a derivação de BolaNum devem ocorrer no corpo SQL ou em mecanismo externo ainda não localizado.
- O corpo T-SQL continua ausente; nenhuma regra de persistência foi inferida apenas pelo nome do procedimento.


## 2026-12-12 — Evidência Y: resolução da vtable ADO e do contrato de parâmetros

- A desmontagem x86 resolveu as chamadas de vtable de qryBINGO para a interface ADO Command15/_ADO: ActiveConnection +0x28, CommandText +0x30, Prepared +0x40, Execute +0x44, CreateParameter +0x48, Parameters +0x4C e CommandType +0x50.
- Confirmados dois call sites de Command.Execute: VA 0x0049FC95 (inicialização) e VA 0x004A08EB (reutilização). Ambos usam Options=-1; RecordsAffected e Parameters são Variants opcionais VT_ERROR/DISP_E_PARAMNOTFOUND.
- Decodificados os argumentos nativos dos sete CreateParameter: três Input e quatro Output. Tipos corretos: ID_Rodada/adInteger; BolaSorteada/adUnsignedTinyInt; Fl_Cancelar/adInteger; Cd_Jogada/adInteger; Qt_JogadoresParaBater/adInteger; Cartela/adVarChar(255); FimRodada/adInteger.
- Corrigida a classificação anterior que confundia VARTYPE do valor inicial com DataTypeEnum. Fl_Cancelar e FimRodada usam valor inicial VT_BOOL, mas tipo ADO adInteger; Cartela usa VT_BSTR, mas tipo ADO adVarChar(255).
- Confirmado o readback dos quatro Outputs após Execute por Parameters.Item e Parameter.get_Value. A coerção/copyback final para a memória do chamador continua em investigação.
- O arquivo dbBingo.sql disponível tem 3.148 linhas e não contém CREATE/ALTER PROCEDURE, VIEW, TRIGGER ou FUNCTION nem a definição sp_SORTEIO; é insuficiente para provar DML em BolasRodada.
- Criado SP-SORTEIO-ADO-PARAMETERS.csv; atualizados SQL-PARAMETERS.csv, SQL-BINDERS.csv, SQL-SCHEMAS.md, P0-DATAENVIRONMENT.md, P0-BALL-CONSUMER-AND-SP-SORTEIO.md, COM-ACTIVEX.md, SORTEIO-ALGORITHM.md, NEXT-STEPS.md, PEOS-MATRIX.md, README.md e EVIDENCE-REGISTER.csv.
- Nenhum arquivo original, binário, banco ou branch main foi alterado.
