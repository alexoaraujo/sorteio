# REV15 — Registro, IniVarConexao e META.INI

Data: 2026-12-17  
Branch: decompiler  
Escopo: leitura estática de fontes recuperadas; nenhum executável foi executado e nenhum banco/Registro foi alterado.

### REV15 — readback de IniVarConexao e correção formal da semântica META.INI (2026-12-17)

#### 1. Inicialização e namespace usado pelo Sorteio

A rotina basRotinasBingo.Proc_5_0_485DD0 (IniVarConexao, início 0x00485DD0) lê o global 0x004DC0C4, aplica Trim e, se estiver vazio, grava nele o literal LOTO (0x00485E49–0x00485EBF). Em seguida usa esse valor como primeiro argumento (AppName) das chamadas GetSetting/SaveSetting. O trecho examinado não contém atribuição alternativa LOTOMANIA para esse global. Portanto, o comportamento demonstrado para esse caminho do executável Sorteio é fallback LOTO; não se pode afirmar que o AlteraConfig configurado para LOTOMANIA seja consumido por esse caminho sem evidência adicional de quem inicializa 0x004DC0C4 antes da rotina.

#### 2. Registro de conexão: leitura, defaults e persistência

IniVarConexao consulta AppName=LOTO (ou o conteúdo previamente fornecido em 0x004DC0C4), Section=Conexao, nas chaves User, Password, Nm_Server, Nm_Database e StrConexao.

- User e Password são lidos do Registro. Quando User está vazio, o fluxo prepara defaults e persiste User/Password; os literais sensíveis não são reproduzidos neste relatório.
- Nm_Server vazio recebe o default literal sqlBINGO e é gravado em Conexao.
- Nm_Database vazio recebe dbBINGO e é gravado em Conexao.
- StrConexao vazio é montado com o driver ODBC SQL SERVER, campos server, UID, PWD e database, e então persistido em Conexao.
- Os valores de usuário e senha passam pela rotina 0x004AE070 (núcleo CRIPTO já analisado) durante a montagem/normalização da string. O relatório não publica os valores de credenciais nem a string completa.
- Quando StrConexao já existe, o fluxo procura os marcadores UID= e PWD= e recompõe trechos da string usando os valores carregados e CRIPTO; o fluxo também atualiza os campos de conexão mantidos em memória.

Isso demonstra que o Sorteio não é apenas leitor passivo: IniVarConexao também inicializa e grava defaults no Registro. Não demonstra, por si só, que a conexão ADO tenha sido aberta com sucesso, nem que uma consulta ou escrita SQL tenha ocorrido.

#### 3. Semântica correta de SaveSetting e correção do texto legado

A ordem dos argumentos VB6 é SaveSetting(AppName, Section, Key, Setting). No AlteraConfig, as instruções em 0x00407C7B–0x00407CF6 e 0x00407D1C–0x00407D97 passam:

- AppName = "META.INI"
- Section = "LOTO"
- Key = "Cd_Cliente", "Cliente", "CopyRight" ou "Sistema"

Logo, os dados são armazenados no ramo de Registro HKCU\Software\VB and VBA Program Settings\META.INI\LOTO, com as chaves citadas. Não são quatro seções distintas LOTO, Cliente, CopyRight e Sistema. Referências anteriores neste relatório que descrevam essas strings como seções devem ser lidas como corrigidas por este adendo.

No Sorteio, RotinasSQL.Proc_3_2_483880 usa GetSetting("META.INI", arg_8, "Cliente", ...) em 0x0048392D–0x00483948. O caller em 0x004AD874 passa BINGO como primeiro argumento da rotina, e a rotina dereferencia esse argumento como Section. Assim, a leitura é AppName=META.INI, Section=BINGO, Key=Cliente — ramo HKCU\Software\VB and VBA Program Settings\META.INI\BINGO, valor Cliente.

Divergência confirmada: AlteraConfig grava META.INI / LOTO / Cliente; Sorteio lê META.INI / BINGO / Cliente. A chave escrita pelo AlteraConfig não satisfaz diretamente essa leitura. A hipótese de outro produtor para META.INI/BINGO/Cliente permanece aberta; não foi encontrado produtor correspondente nos módulos examinados. O arquivo físico meta.ini versionado é um artefato auxiliar artificial e não participa desta conclusão.

#### 4. Arquivo físico meta.ini — correção de proveniência obrigatória

O arquivo decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/meta.ini foi criado artificialmente durante a reconstrução. Não é o arquivo original do produto, não é evidência de arquivo usado em runtime e não deve ser usado como fonte de servidor, banco, usuário, senha ou string de conexão. A evidência recuperada aponta para GetSetting/SaveSetting do runtime VB6, isto é, persistência no Registro do Windows. Não foi demonstrada abertura/leitura/gravação de um INI físico pelo AlteraConfig ou pelo trecho de inicialização examinado no Sorteio.

#### 5. Evidências e referências de código

- decompiler/02_CODIGO_RECUPERADO/basRotinasBingo.bas: Proc_5_0_485DD0, 0x00485DD0–0x00486BF8; fallback LOTO, leituras e gravações de Conexao, defaults sqlBINGO/dbBINGO, montagem de StrConexao.
- decompiler/02_CODIGO_RECUPERADO/RotinasSQL.bas: 0x0048392D–0x00483948, leitura META.INI / [arg_8] / Cliente; arg_8 é a Section.
- decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm: 0x00407C7B–0x00407D97, argumentos literais de SaveSetting para META.INI / LOTO.

#### 6. Estado atualizado e próximos critérios

| Item | Estado | Observação |
|---|---|---|
| LOTO/Conexao no Registro | Confirmado estaticamente | Sorteio lê, preenche defaults e grava valores; AlteraConfig grava as mesmas chaves para AppName de produto. |
| LOTOMANIA/Conexao consumido pelo Sorteio | Não demonstrado | O global observado recebe fallback LOTO; inicialização alternativa não localizada. |
| META.INI/LOTO/Cliente | Confirmado como gravação | AlteraConfig usa AppName META.INI, Section LOTO, Key Cliente. |
| META.INI/BINGO/Cliente | Confirmado como leitura | Sorteio usa AppName META.INI, Section BINGO, Key Cliente. |
| Produtor de META.INI/BINGO/Cliente | Pendente | Não localizado no escopo versionado examinado. |
| Arquivo físico meta.ini original | Não comprovado | O arquivo presente no repositório é auxiliar/artificial. |
| Conexão SQL em runtime | Não verificada | Não há execução real do binário ou conexão ao banco nesta revisão. |

Próximos passos P0: (a) rastrear todos os escritores do global 0x004DC0C4 e a ordem de inicialização/callers de IniVarConexao; (b) ampliar a busca de SaveSetting para o universo completo de módulos e binários disponíveis, procurando especificamente AppName=META.INI, Section=BINGO, Key=Cliente; (c) identificar a origem do ConfSite.clsConfSite no projeto web separado antes de atribuir a ele a string de conexão ASP; (d) testar CRIPTO em Windows/ACP compatível, sem credenciais reais. Marco 05 permanece PARTIAL e Marco 06 BLOCKED.

## Status de certificação

Esta revisão aumenta a cobertura estática da inicialização da conexão, mas não demonstra conexão ADO bem-sucedida, execução SQL, equivalência semântica integral, nem origem do valor META.INI/BINGO/Cliente. O Marco 05 continua PARTIAL; Marco 06 continua BLOCKED.
