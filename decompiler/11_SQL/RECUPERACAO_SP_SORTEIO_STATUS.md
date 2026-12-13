# Recuperação SQL e finalização — revisão 2026-12-13

## Resumo executivo

A revisão ampliou a busca de sp_SORTEIO para anexos, instalador histórico, todas as branches dos repositórios relacionados e histórico Git por caminho. O corpo T-SQL ainda não foi localizado.

A nova evidência mais importante é o arquivo dbBingo.mdf anexado, mas ele não pôde ser anexado/consultado nesta execução: o ambiente não tem SQL Server/sqlcmd e o arquivo companheiro dbBingo_log.ldf não foi fornecido. O arquivo dbBingo.sql, apesar do nome, é um script de criação de Projeto_Auditoria, não um backup lógico completo de dbBingo.

A etapa de finalização avançou: o cliente chama também sp_FinalizaRodada com ID_Rodada, consulta GanhadoresRodada e incrementa Jogador.Premios. O corpo da procedure e a transação continuam desconhecidos.

## 1. Escopo de busca e proveniência

### Arquivo histórico Loto.7z

- 40 arquivos extraídos; SHA-256: 9e238e07d1429b71634e9deeaf7b66c47f72a1bbd93150382ce00a150be14c13.
- Contém executável VB6, instaladores, DLLs, OCXs, TLB e documentação textual.
- Não contém .BAK, .TRN, .MDF, .LDF, .SQL, .SQLPROJ, .DACPAC, .CAB, setup.lst ou script de implantação SQL.
- O executável Sorteio.exe extraído tem SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.

### Repositórios e branches

Foram verificadas todas as branches visíveis:

- alexoaraujo/sorteio: main, decompiler, audit/sorteio-readonly-20261212. Nenhuma árvore contém .sql, .bak, .mdf ou .ldf.
- alexoaraujo/loto: main, loto, audit/lotogames-static-re-20261210, ci/etapa-11-dotnet10.
- Nas branches loto, audit e ci, os únicos .sql encontrados são tests/legacy-equivalence/dbBingo-readonly-metadata.sql e dvVideoBingo-readonly-metadata.sql; são sondas de metadados read-only, não scripts de procedures.
- A branch main de loto não contém arquivos SQL.
- Consultas de histórico Git por dbBingo.sql e sp_SORTEIO.sql retornaram zero commits nos dois repositórios.

A branch audit/sorteio-readonly-20261212 foi mantida somente leitura.

Nota de reconciliação: a branch de auditoria é um snapshot read-only e ainda classifica o copyback final dos quatro Outputs como pendente em SRT-EV-050/PEOS-MATRIX. A revisão da listagem x86 na branch decompiler fechou essa lacuna do lado cliente, com stores em 0x004A0ABD, 0x004A0C39, 0x004A0DB9 e 0x004A0F3A. A branch de auditoria não foi modificada.

### Anexo dbBingo.sql

- SHA-256: a89bebb8b0589bcdcd12e960137b621b1bb7700d00c2d8089aeb85a727201429.
- 165.602 bytes; 3.148 linhas.
- A primeira instrução cria Projeto_Auditoria, com arquivos projeto_Data_AUDIT.MDF e projeto_Log_AUDIT.LDF em D:\projeto_new\; não cria dbBingo.
- Configura compatibility level 80, AUTO_CLOSE ON e AUTO_SHRINK ON.
- Declara SIZE de 3.082.560 KB para o arquivo de dados (aprox. 3,0 GB) e 136.064 KB para o log (aprox. 133 MB), enquanto o dbBingo.mdf anexado tem 8 MB. Somado ao nome Projeto_Auditoria e ao caminho *_AUDIT, isso reforça que o script e o MDF não são o mesmo artefato restaurável.
- Contém 177 CREATE TABLE.
- Não contém CREATE/ALTER PROCEDURE, VIEW, TRIGGER, FUNCTION, INSERT, UPDATE, IDENTITY, DEFAULT, PRIMARY KEY, FOREIGN KEY, CHECK, UNIQUE ou CREATE INDEX.
- Portanto é um export parcial de DDL/tabelas, não backup lógico completo e não contém corpo de sp_SORTEIO.

### Anexo dbBingo.mdf

- 8.388.608 bytes; SHA-256: 496ef6859d99bf5d88eef2993d54ee3e5ae34dfddf2c283cd0c05076181a32e4.
- Cabeçalho/metadados textuais apontam para SQL Server 2016 (MSSQL13.MSSQLSERVER) e para os arquivos dbBingo.mdf e dbBingo_log.ldf.
- O .ldf correspondente não foi anexado.
- Busca binária preliminar por strings UTF-16LE não encontrou nomes de objetos do domínio como BolasRodada, sp_SORTEIO, sp_BolaSorteada, GanhadoresRodada, Jogador, ID_Rodada ou BolaNum.
- Isso não prova ausência dos objetos: o MDF não foi montado nem consultado e a varredura de strings não substitui a leitura do catálogo SQL.
- Não havia SQL Server, sqlcmd ou instância LocalDB disponível neste ambiente. Nenhuma tentativa de attach/rebuild foi feita no arquivo original.

Ação segura: obter o dbBingo_log.ldf correspondente ou um .BAK; alternativamente, fazer uma cópia do MDF e testar FOR ATTACH_REBUILD_LOG apenas em VM SQL Server 2016+ isolada, se o banco tiver sido encerrado de forma limpa. Nunca experimentar no original.

## 2. Persistência em BolasRodada

O DDL fornecido descreve:

| Coluna | Tipo | Nulo |
|---|---|---|
| Chave | int | NOT NULL |
| ID_Rodada | int | NOT NULL |
| BolaNum | tinyint | NOT NULL |
| BolaSorteada | tinyint | NOT NULL |
| Fl_Cancelada | int | NOT NULL |

Não há declaração de PK/FK, índice, identity ou default nesse export.

O binder ADO de sp_SORTEIO envia apenas:
1. ID_Rodada — adInteger, Input.
2. BolaSorteada — adUnsignedTinyInt, Input.
3. Fl_Cancelar — adInteger, Input.

E recebe Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada como Output. Não há parâmetros explícitos para Chave ou BolaNum; a origem/geração deles continua desconhecida.

Consultas de leitura confirmadas:
- Sorteio.exe: SELECT TOP 1 * FROM BolasRodada WHERE ID_Rodada = ? AND Fl_Cancelada = 0 AND BolaNum > ? ORDER BY BolaNum DESC.
- Gerencial.bas no repositório relacionado: duas consultas SELECT * FROM BolasRodada WHERE ID_Rodada = <id> AND Fl_Cancelada = 0 ORDER BY BolaNum.

Não foi encontrado INSERT/UPDATE/DELETE direto em BolasRodada nos clientes examinados. O writer provável continua sendo sp_SORTEIO, mas sem o corpo não há prova do DML.

sp_BolaSorteada permanece apenas referência binária sem binder/call site VB6 demonstrado; não deve ser tratado como writer.

## 3. Cancelamento e transação

- Fl_Cancelar é Input ADO adInteger, mas o VARIANT inicial é VT_BOOL; o caminho normal passa zero.
- BolasRodada.Fl_Cancelada é int NOT NULL; as consultas do consumidor/relatório selecionam Fl_Cancelada = 0.
- Isso sustenta apenas que zero é o valor selecionado como não cancelado pelos leitores. Não prova a conversão do Input Fl_Cancelar em Fl_Cancelada, nem o comportamento de cancelamento.
- GanhadoresRodada.Fl_Cancelada é char(10) NULL, tipo distinto; não misturar os dois campos.
- Não foram encontradas chamadas textuais BeginTrans, CommitTrans ou RollbackTrans nos exports VB6 examinados (frmSorteioRandomico.frm, qryBINGO.bas, RotinasSQL.bas, basRotinasBingo.bas). Isso não exclui transação dentro de procedures SQL ausentes ou transação implícita do provider.

## 4. Finalização — novo encadeamento estático

### Saída FimRodada

No consumidor Proc_15_38_4D0750:
- O sétimo argumento ByRef do binder em 0x004D13CF é var_2C, correspondente a FimRodada.
- var_2C é testado em 0x004D1745–0x004D174B.
- A instrução em 0x004D174B é JNE 0x004D17D5; no ramo não zero, o código chama método do próprio formulário por dispatch indireto no slot vtable + 0x7B0, em 0x004D17E5.
- O thunk de dispatch em 0x00417CA5 salta para 0x004D1D50, handler Proc_15_40_4D1D50, que exibe "Rodada Finalizada !!!". O vínculo é por dispatch indireto, não por near-call direto no consumidor.

### sp_FinalizaRodada

Dentro de Proc_15_40_4D1D50:
- Chama 0x004A3EE0 em 0x004D1F3F, passando Me+0x70 (ID_Rodada).
- A rotina em 0x004A3EE0 configura CommandText = "sp_FinalizaRodada", CommandType = 4 (adCmdStoredProc) e um parâmetro Input ID_Rodada (adInteger).
- Command.Execute aparece nos ramos de criação/reutilização em 0x004A42EB e 0x004A4569.
- O inventário da auditoria chama esse endereço Proc_14_2_4A3EE0; o export agrupado qryBINGO.bas o rotula Proc_11_5_4A3EE0. O VA e o corpo são o identificador confiável; o prefixo/módulo do export é inconsistente.

### Leitura de vencedores e atualização de saldo de prêmio

Depois da chamada de sp_FinalizaRodada, Proc_15_40 constrói uma consulta equivalente a:

    SELECT Jog.Cd_Jogador, Jog.Apelido, Jog.EMail, Jog.FormatoEMail,
           Gan.Cd_Jogada, Gan.Vl_Premio,
           EMail_FromName, EMail_FromAddress, EMail_RemoteHost
    FROM GanhadoresRodada Gan
    LEFT JOIN Jogador Jog ON Jog.Cd_Jogador = Gan.Cd_Jogador
    LEFT JOIN CadFranquia ON CadFranquia.Cd_Franquia = Jog.Cd_Franquia
    WHERE ID_Rodada = <ID_Rodada>;

Para cada registo, formata Vl_Premio (normalizando separador decimal) e concatena SQL dinâmico, não parametrizado:

    UPDATE Jogador
    SET Premios = Premios + <Vl_Premio formatado>
    WHERE Cd_Jogador = <Cd_Jogador>;

Observações:
- A consulta não inclui filtro explícito por Gan.Fl_Cancelada; verificar o papel de sp_FinalizaRodada e o conteúdo de GanhadoresRodada.
- O UPDATE observado altera Jogador.Premios; não foi observado nesse bloco update de PremioLiquido.
- A procedure pode também alterar status, vencedores ou valores, mas seu corpo está ausente. Não presumir que o UPDATE do cliente seja o único efeito financeiro.
- O encadeamento sp_FinalizaRodada → SELECT de vencedores → UPDATE por jogador não tem transação cliente explícita identificada; atomicidade server-side permanece desconhecida.

Como evidência correlata, o módulo separado Gerencial.bas contém INSERT em GanhadoresRodada com ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela, Vl_Premio e UPDATE de Jogador.Premios. É outro executável/módulo; serve como contexto do modelo de dados, não como prova do corpo de sp_SORTEIO ou de sp_FinalizaRodada.

## 5. Ghidra e testes

- Ghidra/AnalyzeHeadless não está instalado neste ambiente.
- Foi possível validar trechos com GNU objdump e correlacionar o fluxo x86 com o export VB6; isso não substitui o projeto Ghidra.
- Nenhum binário foi executado.
- Não existe VM Windows nem SQL Server isolado disponível nesta execução; testes de equivalência real e transação não foram executados.
- O estado de equivalência permanece HOLD/PARTIAL.

## 6. Próxima ação objetiva

1. Obter dbBingo_log.ldf correspondente ou backup .BAK.
2. Anexar/recuperar uma cópia em SQL Server 2016+ isolado.
3. Executar INSPECIONAR_DB_BINGO_READONLY.sql nesta pasta para extrair definições de sp_SORTEIO, sp_FinalizaRodada, parâmetros, triggers, dependências, índices e constraints.
4. Se as procedures não estiverem no catálogo, procurar scripts de implantação/backup do mesmo build; verificar módulos criptografados e permissões.
5. Só depois modelar DML, cancelamento, transação, idempotência e testes de equivalência.


## Revisao complementar do PE — procedures auxiliares

A listagem VB6 recupera os seguintes comandos ADO adicionais e seus
call sites:

| CommandText | Binder VA | Call site(s) | Parametros conhecidos |
|---|---:|---|---|
| `sp_NovaRodada` | `0x004A11E0` | `0x004BABF2` | `Cd_Rodada` smallint; `Dt_IniSorteio` date |
| `sp_AtuStatusRodada` | `0x004A9530` | `0x004CE92D` | `StatusRodada` smallint; `Fl_Interrompida` boolean; `ID_Rodada` int |
| `sp_InterrompeRodada` | `0x004AA570` | `0x004B0D9A` | `ID_Rodada` int |
| `sp_RestartaVendaRodada` | `0x004AAF50` | `0x004BBF3B` | `ID_Rodada` int |
| `sp_AtuTempoRodada` | `0x004AB930` | `0x004B9AE4` | `ID_Rodada` int |
| `sp_AtuInfoRodada_Config` | `0x004A4860` | `0x004D5F47`, `0x004D6E29` | `Data` date; `Id_Programacao` int; `Cd_Rodada` smallint |
| `sp_AtualizaSituacaoProgramacao` | `0x004A3230` | sete callers; ver etapa 8 | `Data` date; `Situacao` smallint |
| `sp_CompraCartelas` | `0x004A5D70` | `0x004BE95A`, `0x004BF158` | nao consolidado |

`sp_Creditos` aparece como string/CommandText, sem caller recuperado.
`sp_BolaSorteada` permanece referencia binaria sem binder/call site.
Nenhum desses nomes fornece o corpo T-SQL. A busca textual no export
nao encontrou `CREATE/ALTER PROCEDURE` nem DML em `BolasRodada`.

As consultas de leitura de `BolasRodada` conhecidas pertencem ao
Gerencial correlato, nao ao `Sorteio.exe`; no executavel, o caminho de
bola e o comando remoto `sp_SORTEIO`.
