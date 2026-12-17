# REV32-J — reconstrução da leitura do Registro e identificação de RecuperaRegistro

Data: 2026-12-17  
Branch: `decompiler`  
Escopo: `frmConfigura`, procedimento `Proc_0_5_408BA0`, leitura de preferências e metadados.

## 1. Identificação do corpo de leitura

O listing de `frmConfigura.frm` contém o procedimento decompilado como:

- `Proc_0_5_408BA0`
- VA inicial: `00408BA0`
- intervalo do procedimento no listing: linhas 2734–4397.

O procedimento executa a sequência de leitura via `rtcGetSetting` e atualiza os controles/campos do formulário. No bloco de tratamento de erro, em `0040A326`, ele copia o literal `"RecuperaRegistro"` e o passa ao auxiliar `0040B5D0`, junto com `"frmConfigura"`. O fluxo normal após a leitura de `Cd_Cliente` salta para `0040A51C`, evitando o bloco de erro.

### Classificação do nome

- **Confirmado:** o literal de contexto usado pelo próprio bloco de erro é `RecuperaRegistro`.
- **Inferência de alta confiança:** `Proc_0_5_408BA0` corresponde à rotina funcional `RecuperaRegistro`, pois seu bloco de erro nomeia o procedimento dessa forma e o corpo contém a leitura de configurações persistidas.
- **Pendente:** associação formal do endereço a um nome original via tabela de eventos/símbolos, caso haja artefato de metadados adicional.

## 2. Seleção do perfil usado no Registro

No início de `Proc_0_5_408BA0`:

1. O código obtém o objeto do controle de opção por chamada virtual em `00408C04`.
2. Lê sua propriedade por chamada virtual em `00408C31`.
3. Prepara os literais `LOTO` e `LOTOMANIA`.
4. Usa `rtcImmediateIf` em `00408CE9` e converte o resultado para string em `00408CF3`.
5. Armazena a string escolhida em `var_2C`.

**Conclusão confirmada:** `var_2C` é o AppName passado às leituras da seção `Conexao` e `EMail`; ele alterna entre os perfis `LOTO` e `LOTOMANIA` conforme a opção selecionada no formulário.

Os valores default passados a `GetSetting` não são reproduzidos aqui, pois incluem configuração de infraestrutura/credenciais.

## 3. Leitura de conexão

Cada chamada usa `rtcGetSetting` e atribui a string retornada ao campo correspondente de `arg_8`:

| Chave | AppName | Seção | VA da chamada | Campo/offset destino |
|---|---|---|---:|---|
| `Nm_Server` | `var_2C` (`LOTO`/`LOTOMANIA`) | `Conexao` | `00408D83` | `arg_8+0x34` |
| `Nm_Database` | `var_2C` | `Conexao` | `00408E03` | `arg_8+0x38` |
| `User` | `var_2C` | `Conexao` | `00408EF6` | `arg_8+0x3C` |
| `Password` | `var_2C` | `Conexao` | `00409006` | `arg_8+0x40` |
| `StrConexao` | `var_2C` | `Conexao` | `004090A3` | `arg_8+0x44` |

A atribuição ocorre por `__vbaStrCopy` nos offsets do objeto, depois da conversão/movimentação da string retornada. O mapeamento dos offsets é consistente com o layout recuperado anteriormente e com as gravações em `cmdOk_Click`.

## 4. Leitura de e-mail

As cinco chaves são lidas no mesmo AppName selecionado em `var_2C`, seção `EMail`. Cada retorno é enviado à propriedade Text do controle recuperado do formulário (setter COM `+0xA4`).

| Chave | VA da chamada GetSetting | Getter do controle no objeto do formulário | Controle identificado |
|---|---:|---:|---|
| `FromName` | `00409E57` | `+0x320` | `txtEMailFromName` |
| `FromAddress` | `00409F49` | `+0x31C` | `txtEMailFromAddress` |
| `RemoteHost` | `0040A03B` | `+0x324` | `txtEMailRemoteHost` |
| `HTM` | `0040A12D` | `+0x308` | `txtHTM` |
| `TXT` | `0040A21F` | `+0x30C` | controle TextBox declarado como `txt` no formulário |

A identificação dos controles é sustentada pela correspondência entre os getters do formulário no caminho de leitura, os mesmos getters usados em `cmdOk_Click` no caminho de gravação e as declarações de controles no cabeçalho de `frmConfigura.frm`.

## 5. Leitura de Cd_Cliente

Em `0040A2F2`, a rotina executa:

- AppName: `META.INI`;
- seção: `LOTO`;
- chave: `Cd_Cliente`.

A string retornada é convertida para inteiro de 16 bits por `__vbaI2Str` em `0040A304` e armazenada em `arg_8+0x58` em `0040A30D`.

Esse acesso é independente de `var_2C`: o AppName permanece `META.INI` e a seção permanece `LOTO`, mesmo quando o perfil de conexão selecionado é `LOTOMANIA`.

## 6. Tratamento de erro dentro de RecuperaRegistro

O caminho normal após armazenar `Cd_Cliente` salta em `0040A31A` para `0040A51C`. O bloco iniciado em `0040A31F` é o caminho de erro:

1. copia `"RecuperaRegistro"`;
2. copia `"frmConfigura"`;
3. chama `0040B5D0` em `0040A34A`;
4. compara o retorno com 3, 4 e 5.

Com REV32-I, os valores agora têm semântica demonstrada:
- 3: encerrar;
- 4: tentar novamente;
- 5: ignorar.

O tratamento de erro, portanto, está integrado ao mesmo auxiliar `VBGuard` recuperado em `modVBGuard.bas`.

## 7. Relação com gravação em cmdOk_Click

O contrato de leitura espelha os grupos de gravação recuperados em REV32-I:

| Grupo | Leitura | Gravação | AppName |
|---|---|---|---|
| Conexão | 5 chaves | 5 chaves | perfil selecionado: `LOTO` ou `LOTOMANIA` |
| E-mail | 5 chaves | 5 chaves | perfil selecionado: `LOTO` ou `LOTOMANIA` |
| Metadados | `Cd_Cliente` | `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema` | `META.INI` |

A leitura de metadados só consome `Cd_Cliente`; as demais chaves são escritas por `cmdOk_Click`, mas não são lidas neste procedimento.

## 8. Slot +0x704 — adendo de evidência

O módulo `modVBGuard.bas` chama os slots `+0x6F8` e `+0x6FC` no formulário `frmVBGuard`. A correspondência com os métodos recuperados é direta:

- `+0x6F8`: `SetProgrammerData(data)`, VA `0040D330`, recebe a matriz de dados do diagnóstico;
- `+0x6FC`: `Property Let ErrDetails(s)`, VA `0040D470`, recebe a string de detalhes do erro.

Essa correspondência confirma os membros usados pelo auxiliar. Ela **não resolve** o slot `+0x704`, que aparece em `cmdAcao_Click` com uma mensagem de ação e também nos eventos de `frmConfigura` com assinaturas distintas. Seu nome/IID continuam pendentes; não deve ser confundido com `SetProgrammerData` ou `ErrDetails`.

## 9. Estado e próximos passos — REV32-K

1. Localizar a descrição completa do contrato COM de `frmConfigura` e `frmVBGuard` para identificar `+0x704`.
2. Auditar os defaults de `GetSetting` em separado, mantendo credenciais e infraestrutura fora dos relatórios públicos.
3. Confirmar por tabela de eventos/símbolos se `Proc_0_5_408BA0` é nomeado originalmente `RecuperaRegistro`.
4. Construir uma matriz bidirecional de leitura/gravação por perfil, incluindo tipos e conversões.
5. Só então avaliar a atualização de `modPersistencia.bas`; por ora, o arquivo reconstruído permanece inalterado.

## Limites

Análise estática do listing e dos metadados versionados. Nenhum executável foi iniciado, nenhuma chave real foi lida/escrita no Registro e nenhuma conexão com banco foi realizada. Valores default sensíveis foram omitidos.
