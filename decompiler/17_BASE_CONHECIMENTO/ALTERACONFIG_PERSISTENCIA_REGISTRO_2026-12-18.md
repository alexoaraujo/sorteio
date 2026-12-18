# REV32-BP — AlteraConfig: persistência real de Conexao e META.INI

Data: 2026-12-18  
Branch: decompiler  
Binário: utilitários/AlteraConfig.exe  
SHA-256: 1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1

## 1. Identificação dos ordinais VB6

AlteraConfig.exe importa de MSVBVM60.DLL:
- ordinal 689, IAT VA 0x00401188;
- ordinal 690, IAT VA 0x00401004;
- ordinal 681, IAT VA 0x0040116C.

A leitura da tabela de exports do MSVBVM60.DLL (SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e) resolveu:
- ordinal 681 = rtcImmediateIf;
- ordinal 689 = rtcGetSetting;
- ordinal 690 = rtcSaveSetting.

Workflow de evidência: https://github.com/alexoaraujo/sorteio/actions/runs/50332665886  
Artefato: 17242207272; SHA-256 ZIP: 23f44cfa2cb21705d5b9e2d589c7a12b923e4bfdad67b98c451b8dc4cea9d081.  
Script: `decompiler/33_ALTERACONFIG/msvbvm60_ordinal_lookup.py`.

## 2. Consequência: os valores são persistidos no Registro

Os argumentos das chamadas batem com as assinaturas VB6:
- GetSetting(AppName, Section, Key, Default);
- SaveSetting(AppName, Section, Key, Setting).

A documentação Microsoft especifica que SaveSetting/GetSetting usam a raiz:
`HKEY_CURRENT_USER\Software\VB and VBA Program Settings`. <Cite refs={["turn416863search1","turn416863search6"]}/>

Portanto, as chamadas recuperadas não representam escrita/leitura de arquivo INI. São operações de Registro por meio do runtime VB6.

## 3. Chaves de conexão

Em cmdOk_Click (função 0x004071F0), as chamadas rtcSaveSetting (ordinal 690) gravam:
- seção: `Conexao`;
- chaves: `Nm_Server`, `Nm_Database`, `User`, `Password`, `StrConexao`.

O primeiro argumento AppName é calculado pela seleção de perfil LOTO/LOTOMANIA. O caminho de cmdOk_Click usa rtcImmediateIf (ordinal 681) para escolher o AppName conforme o perfil marcado; RecuperaRegistro usa o mesmo AppName selecionado, que aparece como registrador preservado EBX/EDI no pseudocódigo. O default de inicialização identificado nos checkpoints anteriores é LOTO.

A aplicação efetiva, portanto, fica no caminho:

`HKEY_CURRENT_USER\Software\VB and VBA Program Settings\<AppName-em-EBX/EDI>\Conexao`

Valores:
- `Nm_Server`
- `Nm_Database`
- `User`
- `Password`
- `StrConexao`

O domínio de valores do AppName está limitado aos perfis LOTO e LOTOMANIA conforme o estado dos controles; o perfil default é LOTO. A escolha efetiva depende do perfil selecionado no AlteraConfig. Não usar SORTEIO como AppName sem evidência.

## 4. Chaves de e-mail

As mesmas chamadas rtcSaveSetting/rtcGetSetting usam a seção `EMail` para:
- FromName;
- FromAddress;
- RemoteHost;
- duas chaves adicionais cujos nomes são endereços de dados constantes no binário.

Esses valores usam o mesmo AppName variável de EBX/EDI.

## 5. O que significa META.INI

O literal `META.INI` é passado diretamente como o argumento AppName de rtcSaveSetting/rtcGetSetting, com:
- seção `LOTO`;
- chaves `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema`.

Assim, o caminho correspondente é:

`HKEY_CURRENT_USER\Software\VB and VBA Program Settings\META.INI\LOTO`

Valores:
- Cd_Cliente;
- Cliente;
- CopyRight;
- Sistema.

**Conclusão:** nos callsites examinados, `META.INI` é o nome do aplicativo/projeto usado pela API VB6 de Registro. Não é um caminho de arquivo. Não há evidência nesses callsites de que AlteraConfig abra ou grave um arquivo físico chamado META.INI. A branch atual contém um arquivo físico de referência em `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/meta.ini`, com a seção `[Conexao]` e as chaves `Nm_Server`, `Nm_Database`, `User`, `Password` e `StrConexao`. Sua presença no repositório não demonstra que o executável o leia. Nos callsites examinados, a persistência de AlteraConfig continua sendo Registro VB6; não foi localizado vínculo estático entre esse arquivo de referência e `GetSetting/SaveSetting`. Os valores foram omitidos por conterem dados de conexão sensíveis. Se corresponderem a um ambiente real, devem ser substituídos por placeholders e as credenciais rotacionadas.

Um arquivo externo com esse nome ainda poderia ser usado por outro módulo, mas não é o mecanismo destas chamadas.

## 6. String StrConexao e substituição de marcadores

Em cmdOk_Click, o código:
1. obtém os valores dos campos da tela;
2. aplica substituições de marcadores `[Nm_Server]`, `[Nm_Database]`, `[User]` e `[Password]` na string de conexão;
3. grava o resultado/campo StrConexao com rtcSaveSetting na seção Conexao.

O código de RecuperaRegistro usa rtcGetSetting para recuperar StrConexao e os quatro campos de conexão.

A lógica comprova o formato de template, mas o valor literal inicial da string não foi encontrado como constante textual no executável. O valor final depende do conteúdo da configuração e dos controles/campos recuperados.

## 7. Mapeamento com ODBC/SQL Server

Os contratos estáticos já recuperados são compatíveis:
- Nm_Server → SERVER;
- Nm_Database → DATABASE;
- User → UID;
- Password → PWD;
- StrConexao → string ODBC com prefixo ODBC; consumida por MSJET40.

SQLSRV32.DLL possui tabela de 36 palavras-chave que inclui DRIVER, SERVER, UID, PWD, DATABASE e Trusted_Connection. ODBC32.DLL lê ODBC.INI/ODBCINST.INI, resolve DRIVER/DSN, carrega a DLL e encaminha SQLDriverConnectW. O nome de driver registrado "SQL Server" aponta para SQLSRV32.DLL.

Forma compatível candidata:
`ODBC;DRIVER=SQL Server;SERVER=<Nm_Server>;DATABASE=<Nm_Database>;UID=<User>;PWD=<Password>`

Isso é uma forma tecnicamente suportada pela cadeia Jet/ODBC/SQL Server, mas não é o valor literal extraído de uma instalação. O conteúdo efetivo de StrConexao permanece no Registro da máquina/usuário original e não está presente no repositório.

## 8. Resultado e pendências

**Comprovado**
- ordinal 689 = rtcGetSetting;
- ordinal 690 = rtcSaveSetting;
- Conexao e EMail são seções do Registro VB6;
- StrConexao é uma chave do Registro na seção Conexao;
- META.INI é AppName da seção LOTO, não nome de arquivo nesses callsites;
- os marcadores são substituídos antes da persistência.

**Pendente**
- resolver o valor exato de AppName passado em EBX/EDI;
- obter export/backup do Registro do usuário que executava AlteraConfig;
- recuperar o valor real de StrConexao;
- confirmar se o valor salvo é a string ODBC completa ou template após as substituições para cada campo.

Nenhuma chave do Registro foi criada, alterada ou lida no Windows durante esta auditoria. A identificação foi feita por análise estática do executável e do runtime.


## 9. CRIPTO no ciclo de User/Password

Os checkpoints REV31-D/REV31-E confirmam o ciclo completo:
- `cmdOk_Click` aplica CRIPTO aos textos de `txtUsuario` e `txtSenha` antes de salvar `User` e `Password`;
- a chave opcional é omitida nos callsites, então a chave padrão `CCLSW` é usada;
- `RecuperaRegistro` aplica CRIPTO aos defaults usados em GetSetting;
- após GetSetting, aplica CRIPTO novamente aos valores recuperados antes de atribuí-los aos controles Text.

Call-sites:
- gravação: User `00407512`, Password `0040764B`;
- defaults: User `00408E63`, Password `00408F73`;
- apresentação após leitura: User `00409C24`, Password `00409D28`;
- SaveSetting: User `00407B0F`, Password `00407B31`.

A rotina CRIPTO é XOR simétrica com a chave padrão CCLSW. A auditoria confirma a transformação antes de persistir e após recuperar, sem concluir que o conteúdo de StrConexao em todas as instalações seja texto puro ou cifrado: o fluxo do Sorteio também normaliza UID/PWD por sua rotina 0x004AE070 antes de montar a string final.

## 10. Perfil de Registro e nome de aplicação

A seleção de AppName para Conexao/EMail é entre `LOTO` e `LOTOMANIA`, conforme os controles de perfil. O default identificado nos checkpoints é `LOTO`. A função ordinal 681 (`rtcImmediateIf`) participa dessa seleção.

A seção de metadados usa separadamente o AppName literal `META.INI`, seção `LOTO`. No consumidor Sorteio, o checkpoint REV15 identificou leitura de `META.INI`/seção `BINGO`; a divergência LOTO vs BINGO permanece como questão de produtor/consumidor, não como prova de arquivo INI físico.
