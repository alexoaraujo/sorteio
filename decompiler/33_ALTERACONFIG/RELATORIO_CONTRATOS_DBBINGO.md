# AlteraConfig.exe — auditoria estática e reconciliação dbBingo

Data: 2026-12-14. Estado: PARCIAL / HOLD para certificação de equivalência.
Origem: decompiler/utilitários/AlteraConfig.exe, blob 4d85f6841e39be69c224c310b01ce9cf9d3063e3, 65536 bytes.
Método: leitura binária, PE32, tabela de imports, strings ASCII/UTF-16, busca de referências absolutas de 32 bits. Nenhuma execução do binário ou alteração de banco.

## PE e dependências
x86 (0x14c), base 0x400000, entry RVA 0x1d68; assinatura VB5! em 0x2404. Seções .text (RVA 0x1000, raw 53248), .data (RVA 0xe000, raw 4096), .rsrc (RVA 0x10000, raw 4096). Import estático: MSVBVM60.DLL. Referências textuais adicionais: VBA6.DLL, kernel32/GetComputerNameA, GetPrivateProfileIntA, MAPI32.DLL/MAPILogon/MAPILogoff/MAPISendDocuments/MAPIDeleteMail. Estas últimas não são prova de execução. Não foi comprovada dependência direta de ADODB.

## Evidências e contratos
Offsets de arquivo em hexadecimal; referências são ocorrências de ponteiro absoluto, ainda não CFG verificado.
| Literal | Offset | Ocorrências selecionadas | Interpretação |
|---|---|---|---|
| cmdOk_Click | 0x40a8 | 0x81a7 | evento confirmado por nome |
| [Nm_Server] | 0x4154 | 0x774d, 0x9148 | placeholder |
| [Nm_Database] | 0x4170 | 0x781f, 0x92ae | placeholder |
| [User] | 0x4190 | 0x787a, 0x9657 | placeholder |
| Conexao | 0x41c8 | 0x7a28, 0x8d7b | grupo candidato de configuração |
| Nm_Server | 0x41dc | 0x7a23, 0x8d76 | chave candidata |
| Nm_Database | 0x41f4 | 0x7ace, 0x8df6 | chave candidata |
| User | 0x4210 | 0x7b02, 0x8ee9 | chave candidata |
| StrConexao | 0x4238 | 0x7b46, 0x9096 | string de conexão candidata |
| META.INI | 0x427c | 0x7c86, 0xa2ee | arquivo de configuração referenciado |
| Cd_Cliente | 0x4294 | 0x7c7c, 0xa2e4 | identificador de cliente |
| EMail | 0x4360 | 0x7e28, 0x9e4f | grupo candidato |
| FromName | 0x4370 | 0x7e23, 0x9e4a | remetente |
| FromAddress | 0x4388 | 0x7ece, 0x9f3c | endereço de remetente |
| RemoteHost | 0x43a4 | 0x7f79, 0xa02e | host de e-mail |
| mensagem de sucesso | 0x43d8 | 0x814a | retorno visual candidato |
| Form_Load | 0x44cc | 0x8905 | evento |
| RecuperaRegistro | 0x4568 | 0xa327 | rotina |
| dbBINGO | 0x4590 | 0x8db8 | nome histórico do banco |
| template ODBC SQL SERVER | 0x45e0 | 0x9058 | conexão, credenciais omitidas |
| optLoto_Click | 0x46e4 | não analisadas | opção LOTO |
| optLotoMania_Click | 0x4704 | não analisadas | opção LOTOMANIA |
| Erros.txt | 0x5464 | 0xcfa1 | arquivo de erros candidato |
| WIN.INI | 0x5530 | 0xd60c | referência de configuração de erros |

Controles: frmConfigura, Form1, txtUsuario, txtSenha, txtNm_Server, txtNm_Database, txtEMailRemoteHost, TxtCondErro, TxtErro. Literais de infraestrutura e potenciais credenciais não são publicados neste relatório. Rotacionar quaisquer segredos históricos ainda válidos.

## Reconciliação com export histórico
Arquivo dbBingo.sql (165602 bytes, 3148 linhas), export lógico Projeto_Auditoria com nome físico lógico dbBingo_Data. 177 instruções CREATE TABLE; zero CREATE PROCEDURE/VIEW/FUNCTION/TRIGGER identificadas por regex ancorada no início da linha. Não representa confirmação da existência dos objetos em banco ativo.
- Linhas 2295–2309: dbo.CadFranquia, EMail_FromName, EMail_FromAddress e EMail_RemoteHost (varchar(50), NULL), correspondência semântica com FromName/FromAddress/RemoteHost. Cd_Franquia é int NOT NULL; associação com Cd_Cliente não demonstrada.
- Linhas 311–320: dbo.USUARIOS contém CD_USUARIO e SENHA; não equiparar a credenciais ODBC.
- Linhas 752–767: dbo.Rodada_Config contém configuração de jogo, não os parâmetros de conexão do utilitário.
- Linhas 2412–2418: dbo.BolasRodada existe, mas nenhuma dependência direta de AlteraConfig.exe foi demonstrada.
- Nenhum literal SQL DML ou referência nominal às tabelas acima localizado pelo filtro aplicado. SQL dinâmico, indireto e chamadas COM ainda não excluídos.
- Neon: cinco branches dos projetos lotogames-next e Lotogames examinadas; nomes de banco loto_audit e neondb, nenhum dbBingo nessas branches. Não se consultou registros nem se alterou banco.

## Gate seguinte
Desmontar rotinas cmdOk_Click, Form_Load, RecuperaRegistro, optLoto_Click e optLotoMania_Click; reconstruir CFG e argumentos de chamadas de persistência; provar armazenamento efetivo (INI/registro/outro), caminhos, precedência e defaults, tratamento de falhas e fronteira SQL. Confirmar em laboratório Windows isolado somente com dados sintéticos e rede desabilitada se autorizado. Testar equivalência sem credenciais históricas. SHA-256 e descompilação integral ainda pendentes. Nenhum código fonte original recuperado nesta etapa.
