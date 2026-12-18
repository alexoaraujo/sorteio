# REV32-BP — Adendo: frmConfigura, VBGuard e persistência de configuração

Data: 2026-12-18  
Branch: \`decompiler\`  
Base observada: \`b0620be9ee3ec3091ca6ee1f46b23e358fd122dd\`  
Escopo: análise estática dos artefatos recuperados; sem executar os binários, alterar o Registro do Windows ou conectar a banco externo.

## 1. Artefatos examinados

- \`decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm\`
- \`decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmVBGuard.frm\`
- \`decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/modVBGuard.bas\`
- \`decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/meta.ini\`
- \`decompiler/17_BASE_CONHECIMENTO/ALTERACONFIG_PERSISTENCIA_REGISTRO_2026-12-18.md\`
- \`decompiler/33_ALTERACONFIG/REA_READBACK_2026-12-18.md\`
- \`decompiler/21_RECOVERY_CONTROL/roadmap.json\`

## 2. Persistência real: Registro VB6 versus arquivo INI

A leitura e gravação feitas por \`rtcGetSetting\` e \`rtcSaveSetting\` são chamadas do runtime VB6 (ordinais 689 e 690 de MSVBVM60.DLL). Elas usam a raiz:

\`\`\`text
HKEY_CURRENT_USER\Software\VB and VBA Program Settings
\`\`\`

### 2.1 Perfis dinâmicos

O primeiro argumento de aplicação para as seções \`Conexao\` e \`EMail\` é selecionado entre \`LOTO\` e \`LOTOMANIA\`, conforme os controles de modalidade. O perfil inicial identificado nos checkpoints é \`LOTO\`.

| AppName | Seção | Chaves gravadas/recuperadas |
|---|---|---|
| \`LOTO\` ou \`LOTOMANIA\` | \`Conexao\` | \`Nm_Server\`, \`Nm_Database\`, \`User\`, \`Password\`, \`StrConexao\` |
| \`LOTO\` ou \`LOTOMANIA\` | \`EMail\` | \`FromName\`, \`FromAddress\`, \`RemoteHost\`, \`HTM\`, \`TXT\` |
| \`META.INI\` | \`LOTO\` | \`Cd_Cliente\`, \`Cliente\`, \`CopyRight\`, \`Sistema\` |

Endereços/callsites principais em \`frmConfigura.frm\`:

- \`cmdOk_Click\`: \`0x004071F0\`; chamadas de gravação em \`0x00407A30\`, \`0x00407ADB\`, \`0x00407B0F\`, \`0x00407B31\` e \`0x00407B53\`.
- Metadados \`META.INI/LOTO\`: chamadas \`rtcSaveSetting\` na região \`0x00407C7B–0x00407D97\`.
- E-mail: chamadas \`rtcSaveSetting\` na região \`0x00407E22–0x004080DC\`.
- \`RecuperaRegistro\`: \`0x00408BA0\`; leituras \`rtcGetSetting\` na região \`0x00408D83–0x0040A2F2\`.
- \`CRIPTO\`: \`0x0040A5B0\`.

### 2.2 O arquivo físico meta.ini

Existe um arquivo de referência versionado em:

\`decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/meta.ini\`

A estrutura recuperada contém a seção \`[Conexao]\` e as chaves \`Nm_Server\`, \`Nm_Database\`, \`User\`, \`Password\` e \`StrConexao\`.

A existência desse arquivo não demonstra que \`AlteraConfig.exe\` o leia ou grave. Nos callsites acima, a persistência é feita pelo runtime VB6 no Registro. Não foi encontrada ligação estática entre o arquivo de referência e essas chamadas. Os valores do arquivo não são reproduzidos neste relatório por serem dados de conexão sensíveis.

Se os valores versionados forem de um ambiente real, devem ser substituídos por dados fictícios e as credenciais rotacionadas. O XOR usado pelo aplicativo não deve ser tratado como proteção criptográfica forte.

### 2.3 Leitura INI efetivamente identificada

Em \`frmVBGuard.Form_Load\` (\`0x0040D5C0\`) existe uma chamada a \`GetPrivateProfileIntA\` em \`0x0040D644\`, com os argumentos:

| Argumento | Valor |
|---|---|
| Arquivo | \`WIN.INI\` |
| Seção | \`MAPI\` |
| Chave | \`MAIL\` |
| Padrão | \`-1\` |

O resultado é comparado a 1 e usado para configurar o estado do controle de envio por e-mail. Esta é uma leitura INI distinta; não é leitura de \`META.INI\`.

## 3. Ciclo de User e Password

O fluxo recuperado confirma:

1. \`cmdOk_Click\` aplica \`CRIPTO\` aos valores de \`txtUsuario\` e \`txtSenha\` antes de persistir \`User\` e \`Password\`.
2. \`RecuperaRegistro\` prepara defaults transformados para \`GetSetting\`.
3. Após a leitura, aplica novamente \`CRIPTO\` aos valores recuperados antes de preencher os controles.

A chave padrão identificada é \`CCLSW\`; a transformação é XOR simétrica sobre caracteres ANSI. Isso é reversível e não equivale a criptografia moderna.

A rotina também trabalha com o template literal:

\`\`\`text
driver={SQL SERVER};server=[Nm_Server];UID=[User];PWD=[Password];database=[Nm_Database];
\`\`\`

Os marcadores \`[Nm_Server]\`, \`[Nm_Database]\`, \`[User]\` e \`[Password]\` são substituídos no fluxo de montagem. O valor efetivo persistido depende do perfil e dos dados da instalação; não deve ser presumido a partir de um exemplo.

## 4. frmVBGuard: ações e integrações

### 4.1 Ações do usuário

\`cmdAcao_Click(Index)\`, em \`0x0040D200\`, grava o estado global \`0x0040E024\` e encaminha uma mensagem:

| Index | Ação | Estado | Mensagem identificada |
|---:|---|---:|---|
| 0 | Sair | 3 | \`O programa foi terminado\` |
| 1 | Ignorar | 5 | \`O erro foi ignorado\` |
| 2 | Tentar novamente | 4 | \`Foi feita uma nova tentativa\` |

### 4.2 MAPI: declarações e chamadas efetivas

As declarações MAPI incluem \`MAPIResolveName\`, \`MAPIDetails\`, \`BMAPIGetAddress\`, \`BMAPIAddress\`, \`MAPISaveMail\`, \`MAPISendMail\`, \`MAPIDeleteMail\`, \`MAPISendDocuments\`, \`MAPIFindNext\`, \`BMAPIGetReadMail\`, \`BMAPIReadMail\`, \`MAPILogoff\` e \`MAPILogon\`.

Nos três arquivos examinados, a única chamada direta localizada para esses wrappers é:

- \`MAPISendMail\`, em \`frmVBGuard.cmdEmail_Click\`, callsite \`0x0040CAF4\`.

Portanto, as demais operações devem permanecer classificadas como declarações identificadas, sem afirmar que Logon, Logoff, ResolveName ou Address são executados nesse fluxo.

\`cmdEmail_Click\` (\`0x0040C730\`) constrói o relatório de erros e chama o envio MAPI. \`cmdImprimir_Click\` (\`0x0040D530\`) delega a impressão a um método de objeto no deslocamento de vtable \`0x2B8\`; o destino semântico desse método ainda não foi resolvido.

## 5. modVBGuard: relatório de erros

Procedimentos e evidências:

| Procedimento/endereço | Evidência |
|---|---|
| \`Proc_1_0_40B5D0\` | Montagem do relatório de erro |
| \`Proc_1_1_40C150\` | Chamada a \`GetComputerNameA\` em \`0x0040C1F7\` |
| \`Proc_1_2_40C2C0\` | Resolução do código do módulo usando a chave textual \`MODULO\` |

Os campos textuais do relatório incluem número e descrição do erro, controle interno, aplicação/rotina, nome do procedimento, linha, data/hora, usuário, computador e código do módulo.

- A linha do erro usa \`rtcGetErl\`.
- Data/hora usa \`rtcGetPresentDate\`.
- Nome do computador é obtido por \`GetComputerNameA\`.
- O campo \`Código do Módulo\` passa pelo helper \`0x0040C2C0\`, que usa \`rtcSplit\`, comparação de texto e conversão para maiúsculas.
- O rótulo \`Usuário do sistema\` existe, mas não foi identificado neste módulo um callsite de \`GetUserName\` nem outra origem inequívoca para o valor. A origem permanece pendente.

## 6. Arquivo Erros.txt

A rotina \`Proc_2_6_40CE80\` (\`0x0040CE80\`) compõe um caminho acrescentando \`\\Erros.txt\` ao resultado de um getter de objeto. Em seguida usa \`__vbaFileOpen\`, \`__vbaPrintFile\` e \`__vbaFileClose\`.

Está comprovada a gravação por arquivo; a origem exata do diretório-base e o modo de abertura devem ser confirmados antes de classificar o comportamento como append ou overwrite.

## 7. Vetor de dados de configuração

\`Proc_0_6_40B130\`, em \`frmConfigura.frm\`, constrói um Variant array de 20 posições, organizado como dez pares nome/valor:

1. \`Nm_Server\`
2. \`Nm_Database\`
3. \`User\`
4. \`Password\`
5. \`StrConexao\`
6. \`AbreDialogoImpressao\`
7. \`ImprimeNotaAbaixoColorida\`
8. \`PathFotos\`
9. \`LayOutPlano\`
10. \`Cd_Cliente\`

Os valores são associados a campos/offsets consecutivos do objeto de origem, começando em \`+0x34\` e terminando em \`+0x58\`. O método público \`SetProgrammerData(data)\` (\`0x0040D330\`) foi recuperado e lê dois valores do array para os campos internos \`+0x34\` e \`+0x38\`; a ligação de chamada entre esse método e o produtor \`0x0040B130\` ainda não foi demonstrada por um callsite direto nos três arquivos. Manter a associação como hipótese até fechar o fluxo.

## 8. Pendências preservadas

1. Identificar a origem do valor exibido no campo \`Usuário do sistema\`.
2. Resolver a origem do getter que fornece o diretório-base de \`Erros.txt\` e o modo de abertura.
3. Fechar a ligação entre o Variant array de \`0x0040B130\` e os consumidores, incluindo \`SetProgrammerData\`.
4. Resolver a origem semântica do código retornado pelo helper \`0x0040C2C0\`.
5. Confrontar o produtor \`META.INI/LOTO\` com o consumidor Sorteio documentado em checkpoint anterior como \`META.INI/BINGO\`; não presumir que as seções sejam equivalentes.
6. Prosseguir pelo roadmap em \`REV32-BQ_SQLOLEDB_PROVIDER_ANALYSIS\`, preservando a distinção entre o template de \`StrConexao\`, o provider ADO/Jet e a cadeia ODBC.

## 9. Limites desta revisão

Esta revisão é estática. Não foram executados \`AlteraConfig.exe\`, \`Sorteio.exe\` ou \`Gerencial.exe\`; não foram lidas ou modificadas chaves reais do Registro; não foi aberta conexão SQL; e nenhum valor de credencial do arquivo de referência foi reproduzido.
