# AUD-981 ? candidatos SQL de stored procedures cruzados com os contratos DSX

Data: 2027-01-02  
Branch de trabalho: `reconstruction/vb6-source-parser-20261230`  
Branch-fonte examinada: `decompiler` (HEAD `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`)  
Commit de inclus?o dos tr?s scripts: `fe0a47cb6f5e20c94b329853c5ade76a1d67080e` (`Add files via upload`, assinatura GitHub verificada)  
DSX SHA-1: `cb29b8f2043ce0500117d80394c4c1df02243f5a`  
PE SHA-256: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`

## 1. Objetivo e regra de classifica??o

Reexaminar os tr?s stored procedures ainda pendentes no snapshot AUD-979, consultando a branch hist?rica `decompiler` e cruzando os scripts SQL com os registros serializados do DSX. Esta auditoria separa: (a) nome/target do comando, (b) assinatura de par?metros, (c) conte?do do corpo candidato e (d) evid?ncia de callsite/execu??o. Correspond?ncia de assinatura n?o ? prova de execu??o; script SQL versionado sem proveni?ncia do banco n?o ? promovido a corpo autoritativo.

## 2. Proveni?ncia observ?vel dos scripts

Os tr?s arquivos est?o na branch `decompiler` e a consulta de hist?rico por caminho aponta o mesmo commit de inclus?o `fe0a47cb6f5e20c94b329853c5ade76a1d67080e`, mensagem `Add files via upload / script 2`, datado de 2026-12-23. O HEAD atual dessa branch ? `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`.

| Arquivo | Blob SHA-1 | Alvo declarado |
|---|---|---|
| `dbo.sp_BolaSorteada.StoredProcedure.sql` | `13e3d334c7f8c54434bdc3017fd979c415b409b4` | `dbo.sp_BolaSorteada` |
| `dbo.sp_Provaveis.StoredProcedure.sql` | `f6f4233c7857628f2fe2fa9217b74b83a1a55e51` | `dbo.sp_Provaveis` |
| `dbo.sp_Chat.StoredProcedure.sql` | `17001af194274aa667556fc9f3c229ce2e2fcf93` | `dbo.sp_Chat` |

Os arquivos declaram `USE [dbBingo]` e trazem Script Date 12/16/2026. A origem do export, servidor, backup, database_id, vers?o implantada e rela??o com o cat?logo legado `dbBingo_Origem_2004` n?o est?o demonstrados pelo commit de upload. O fato de os blobs estarem versionados e o commit ser assinado autentica a integridade do commit no GitHub, n?o a origem do conte?do SQL nem sua implanta??o em produ??o.

## 3. Crosswalk DSX e assinatura

### 3.1 `sp_BolaSorteada` ? CommDispId `0x3F9`

O DSX declara `{? = CALL dbo.sp_BolaSorteada( ?, ?, ?) }` e quatro registros: `RETURN_VALUE` (Direction 4, ADO type 3), `Id_Rodada` (Input/type 3), `@BolaSorteada` (Input/type 17) e `Cancelar` (Input/type 3). O script candidato declara tr?s par?metros de entrada: `@Id_Rodada int`, `@BolaSorteada tinyint`, `@Cancelar int`. Os tr?s par?metros de entrada coincidem por ordem, nome normalizado e tipo SQL/ADO esperado. O registro `RETURN_VALUE` do DSX ? um retorno ADO da chamada e n?o aparece como par?metro formal no cabe?alho SQL.

O corpo candidato conta bolas n?o canceladas para a rodada, incrementa o ordinal da bola, atualiza `Cartelas` usando `IndiceBolas`, e ent?o insere em `BolasRodada`; no ramo `@Cancelar <> 0`, desfaz a m?scara/contagens e marca a bola como cancelada em `BolasRodada`. Isso descreve o conte?do do script candidato, n?o um efeito comprovado no servidor correspondente ao DSX.

Classifica??o: `candidate_exact_name_and_3_input_signature`; callsite designer nativo n?o localizado em AUD-949/AUD-979. N?o classificar como execu??o confirmada.

### 3.2 `sp_ProvaveisCartelas_OLD` ? CommDispId `0x4F7`

O nome do comando DSX ? `sp_ProvaveisCartelas_OLD`, mas o target expl?cito ? `dbo.sp_Provaveis`: `{? = CALL dbo.sp_Provaveis( ?, ?) }`. Os tr?s registros s?o `RETURN_VALUE` (Direction 4/type 3), `StatusRodada` (Input/type 17) e `Cd_Jogador` (Input/type 3). O script candidato `dbo.sp_Provaveis` declara `@StatusRodada tinyint` e `@Cd_Jogador int`, correspondendo aos dois par?metros de entrada por ordem e tipo.

O corpo candidato cont?m ramos SELECT em `Cartelas`: StatusRodada 10 ordena por `Qt_BolasLinhaProvavel`; StatusRodada 11 ordena pela soma das tr?s contagens de linha; `Cd_Jogador=0` seleciona todas as cartelas com jogador atribu?do e valor diferente de zero filtra pelo jogador. N?o inferir obsolesc?ncia a partir do sufixo `_OLD` do nome do comando DSX.

Classifica??o: `candidate_target_and_2_input_signature`; a diferen?a entre nome DSX e target ? expl?cita e deve ser preservada. AUD-941 documenta o target. N?o h? callsite designer nativo corroborado.

### 3.3 `sp_Chat` ? CommDispId `0x560`

O DSX declara `{? = CALL dbo.sp_Chat( ?) }` com `RETURN_VALUE` e `Cd_Sala` (Input/type 3). O script candidato declara `CREATE PROCEDURE dbo.sp_Chat @Cd_Sala int`, correspondendo ao ?nico par?metro formal.

O corpo candidato cont?m `DELETE FROM Chat_Usuarios WHERE Dt_Hit < DATEADD(s, -90, GETDATE())`. O par?metro `@Cd_Sala` n?o ? referenciado no corpo recuperado. O coment?rio do script fala em mais de dois minutos, enquanto a express?o SQL usa 90 segundos; registrar a diverg?ncia textual sem corrigir ou reinterpretar a regra. Portanto, embora o target e a assinatura sejam compat?veis, o corpo candidato descreve uma opera??o DELETE sem filtro de sala.

Classifica??o: `candidate_exact_name_and_1_input_signature`; sem callsite designer nativo corroborado. A opera??o potencialmente destrutiva n?o deve ser executada como teste.

## 4. Matriz de evid?ncia

| Comando DSX | Target | Entradas compat?veis | Corpo candidato | Callsite nativo designer | Estado |
|---|---|---:|---|---|---|
| `sp_BolaSorteada` | `dbo.sp_BolaSorteada` | 3/3 | UPDATE Cartelas; INSERT/UPDATE BolasRodada | N?o localizado | candidato, n?o autoritativo |
| `sp_ProvaveisCartelas_OLD` | `dbo.sp_Provaveis` | 2/2 | SELECT Cartelas | N?o localizado | candidato, n?o autoritativo |
| `sp_Chat` | `dbo.sp_Chat` | 1/1 | DELETE Chat_Usuarios; par?metro Cd_Sala n?o usado | N?o localizado | candidato, n?o autoritativo |

## 5. Efeito sobre AUD-979 e pend?ncias

A contagem de 16 comandos sem rela??o de execu??o manual corroborada permanece inalterada. Esta auditoria acrescenta tr?s rela??es de assinatura com scripts candidatos, mas n?o encontra callsite nativo, binder manual correspondente ou prova de execu??o. Os tr?s continuam na matriz residual como `pending_designer_call`/`no verified designer call`.

A prioridade de maior valor probat?rio passa a ser obter o artefato de origem do export (backup/cat?logo SQL, log de extra??o, hash do MDF/LDF ou deployment package) e associ?-lo ao database/catalog correto. Em paralelo, rastrear os callsites DataEnvironment/Command e os callers dos comandos DSX. Para `sp_Chat`, investigar separadamente a discrep?ncia do par?metro Cd_Sala e do limiar 90s; n?o inferir que o par?metro seja ignorado na vers?o implantada apenas pelo script candidato.

## 6. Limita??es

An?lise de arquivos est?ticos e metadados GitHub. Nenhum banco, provider, COM ou aplica??o foi iniciado; nenhum SQL/DML foi executado. Os scripts s?o candidatos de uma branch hist?rica, adicionados por upload, sem cadeia de cust?dia suficiente para atribui??o ao servidor legado. A compatibilidade de nomes e assinaturas n?o prova que sejam os corpos usados pelo execut?vel analisado nem que os comandos DSX sejam invocados.
