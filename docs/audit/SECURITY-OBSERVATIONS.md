# Observações de segurança — SORTEIO

## Escopo

Análise estática READ-ONLY de Sorteio/decompile/Sorteio.bas e strings de Sorteio.exe. Nenhum executável foi iniciado; nenhuma configuração de máquina ou registro foi alterada. Não foram coletados nem publicados valores de credenciais.

## SEC-001 — Configuração de conexão em registro

Evidência: basRotinasBingo.Proc_5_0_485DD0, linhas 2.926–3.145.

A rotina usa GetSetting/SaveSetting para ler/gravar configurações nas seções:
- EMail: FromName, FromAddress, RemoteHost.
- Conexao: User, Password, Nm_Server, Nm_Database, StrConexao.

Valores padrão recuperados:
- Nm_Server: fallback sqlBINGO.
- Nm_Database: fallback dbBINGO.
- RemoteHost: fallback 192.168.0.1.

A rotina constrói uma string de conexão no formato:

    driver={SQL SERVER};server=<server>;UID=<user>;PWD=<password>;database=<database>

A string é armazenada em StrConexao por SaveSetting. O executável também contém os nomes globais gConexao, gStrConexao, gNm_Server, gNm_Database, gUser e gPassWord.

Risco: credenciais e string de conexão são geridas pelo armazenamento de configurações do Windows/usuário. O nível de proteção em repouso e o contexto exato da chave de registro ainda não foram validados.

## SEC-002 — Transformação de credenciais não recuperada

A rotina chama Proc_004AE070 para transformar valores de User e Password ao ler/gravar configurações e ao compor a string de conexão. O corpo dessa função não foi localizado no BAS recuperado.

Não classificar como XOR, criptografia ou hash até recuperar o corpo e testar a transformação. A simples presença de chamadas não comprova proteção criptográfica.

## SEC-003 — Opções de transporte não demonstradas

A string recuperada contém driver, server, UID, PWD e database. Não foram observados parâmetros Encrypt, TLS, TrustServerCertificate ou equivalentes nesse fragmento.

Isso é ausência de evidência de configuração explícita de criptografia no fragmento recuperado; não prova, isoladamente, que o transporte em runtime seja sempre não criptografado.

## SEC-004 — Tratamento de erros

Proc_5_0 contém On Error Resume Next. Isso pode ocultar erros de leitura/gravação de configuração ou inicialização da conexão. O efeito real depende do fluxo posterior e deve ser testado em ambiente isolado.

## Próximos passos READ-ONLY

1. Recuperar o corpo de Proc_004AE070 em código de máquina/metadata e identificar a transformação.
2. Reconciliar AlteraConfig.exe com as chaves User, Password, Nm_Server, Nm_Database e StrConexao.
3. Determinar o caminho exato do registro e o escopo de usuário/aplicação.
4. Verificar se a string de conexão persistida contém credenciais em claro ou transformadas.
5. Identificar a versão do driver SQL Server e opções efetivas de transporte.
6. Preparar testes negativos de falha de conexão sem alterar Production ou arquivos originais.

Status: OBSERVADO/PARCIAL. Não há certificação de armazenamento seguro nem de criptografia de transporte.
