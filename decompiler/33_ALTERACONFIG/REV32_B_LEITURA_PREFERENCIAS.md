# REV32-B — leitura de preferências e recuperação dos controles

Data: 2026-12-17  
Branch: `decompiler`  
Base: `frmConfigura.frm`, bloco `RecuperaRegistro` (inicia VA `00408B A0`, chamada de erro identificada por literal de procedimento em `0040A326`).

## 1. Perfil

A rotina prepara o AppName em `var_2C` a partir do seletor do formulário. O mesmo perfil é usado nas seções `Conexao` e `EMail`. A lógica de escolha LOTO/LOTOMANIA está confirmada; a associação do getter `+0x300` ao controle `optLotoMania` segue como inferência estrutural.

## 2. Seção Conexao — GetSetting

| Chave | VA GetSetting | Destino | Default estático |
|---|---:|---:|---|
| `Nm_Server` | `00408D83` | campo `+0x34` | literal de ambiente, omitido |
| `Nm_Database` | `00408E03` | campo `+0x38` | literal de banco, omitido |
| `User` | `00408EF6` | campo `+0x3C` | passa por CRIPTO com chave padrão |
| `Password` | `00409006` | campo `+0x40` | passa por CRIPTO com chave padrão |
| `StrConexao` | `004090A3` | campo `+0x44` | template ODBC com marcadores |

Os defaults concretos de servidor, usuário/senha e infraestrutura não são reproduzidos. Os dois valores de credencial são transformados pela rotina CRIPTO antes de serem usados como defaults de GetSetting. O template de conexão contém marcadores para servidor, banco, usuário e senha; a rotina segue com substituição dos marcadores e armazenamento no campo `+0x44`.

## 3. Seção EMail — GetSetting e atribuição

O default fornecido às cinco leituras é o literal sentinela `CRIPTO`.

| Chave | VA GetSetting | Getter de controle | Controle confirmado |
|---|---:|---:|---|
| `FromName` | `00409E57` | `+0x320` | `txtEMailFromName` |
| `FromAddress` | `00409F49` | `+0x31C` | `txtEMailFromAddress` |
| `RemoteHost` | `0040A03B` | `+0x324` | `txtEMailRemoteHost` |
| `HTM` | `0040A12D` | `+0x308` | `txtHTM` |
| `TXT` | `0040A21F` | `+0x30C` | controle declarado como `txt` |

A escrita do valor recuperado é feita pelo setter Text `+0xA4`. O uso do sentinela é confirmado como default de GetSetting; não se presume que ele represente um endereço real.

## 4. Metadado Cd_Cliente

- AppName: `META.INI`
- Seção: `LOTO`
- Chave: `Cd_Cliente`
- VA: `0040A2F2`
- Resultado convertido para inteiro de 16 bits e armazenado no campo `+0x58`.
- O valor default do Variant é numérico e está inicializado no bloco anterior à chamada.

Não há prova nesta chamada de abertura ou gravação de arquivo físico chamado `meta.ini`; é o AppName passado às funções de configuração do VB6.

## 5. Relação com REV31

REV31-E já havia confirmado que User e Password são transformados por CRIPTO depois de recuperados do Registro e antes de serem atribuídos aos TextBoxes. Assim, o ciclo observado é:

1. `cmdOk_Click`: TextBox -> CRIPTO -> campo da instância -> `SaveSetting`.
2. `RecuperaRegistro`: `GetSetting` -> campo da instância -> CRIPTO -> TextBox.

O XOR repetido com a mesma chave torna a operação reversível. Isso não constitui criptografia forte.

## 6. Pendências

1. Extrair com precisão todos os defaults Variant e confirmar seus tipos/valores sem expor credenciais ou dados do ambiente.
2. Confirmar o default numérico de `Cd_Cliente` e a conversão para I2 em runtime.
3. Identificar diretamente o vínculo de `+0x300` ao OptionButton.
4. Testar em VB6 x86 com dados fictícios a equivalência de `GetSetting`, `SaveSetting` e CRIPTO.
5. Confirmar os pontos exatos de gravação de `FromName` e `FromAddress` no relatório REV32-A por uma leitura isolada do bloco.

## Classificação

- **Confirmado por instrução:** seções, chaves, chamadas GetSetting, campos de destino, getters/setters de controle e fluxo CRIPTO.
- **Confirmado como literal, conteúdo omitido:** defaults de conexão e sentinela EMail.
- **Inferido:** associação de `+0x300` ao controle optLotoMania.
- **Pendente:** equivalência de execução/compilação e auditoria completa dos tipos Variant.
