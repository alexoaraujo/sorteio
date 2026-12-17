# REV32-I — recuperação de modVBGuard, fluxo de erro e persistência do cmdOk_Click

Data: 2026-12-17  
Branch: `decompiler`  
Escopo: `AlteraConfig` / `frmConfigura` / `frmVBGuard`

## Resultado principal

Foi localizado o módulo que contém a implementação de `0040B5D0`:

- `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/modVBGuard.bas`
- Procedimento no listing: `Proc_1_0_40B5D0`
- Endereço inicial: `0040B5D0`
- Blob SHA observado: `862d056714fb7763a702cd33d4c6be1be7e79b4a`

O arquivo `Project.vbp` inclui explicitamente `modVBGuard.bas` e `frmVBGuard.frm`. Portanto, o corpo do auxiliar está presente no projeto-fonte recuperado e não precisa mais ser tratado como implementação ausente.

## 1. Contrato recuperado de 0040B5D0

### Evidência direta

1. A rotina obtém o objeto de erro VB por `rtcErrObj`.
2. Lê propriedades do objeto por chamadas COM nos slots `+0x1C` e `+0x2C`, compatíveis com número e descrição do erro, respectivamente.
3. Obtém metadados do aplicativo/ambiente por objeto global e monta uma mensagem de diagnóstico.
4. A mensagem contém os campos:
   - número do erro;
   - descrição;
   - controle interno;
   - aplicação/rotina;
   - nome do procedimento;
   - número da linha via `rtcGetErl`;
   - data e hora.
5. Os dois parâmetros recebidos são concatenados separadamente na mensagem: `arg_8` é usado como identificação do formulário/aplicação e `arg_C` como nome do procedimento. O helper preenche `SetProgrammerData` pelo slot `+0x6F8` e `ErrDetails` pelo slot `+0x6FC`.
6. O fluxo prepara dados para `frmVBGuard`, invoca membros COM do formulário e obtém o resultado de decisão armazenado no global `0040E024`; no epílogo, o valor é devolvido em EAX.

### Classificação

- **Confirmado:** `0040B5D0` é um auxiliar de apresentação/encaminhamento de erro com contexto de formulário e procedimento.
- **Confirmado:** a rotina constrói diagnóstico com `Err.Number`, `Err.Description`, `Erl` e timestamp.
- **Confirmado:** o resultado da interação é propagado ao chamador.
- **Confirmado:** o membro em `+0x6F8` corresponde a `frmVBGuard.SetProgrammerData(data)` (VA `0040D330`): o helper passa o array estruturado de dados do erro.
- **Confirmado:** o membro em `+0x6FC` corresponde a `frmVBGuard.Property Let ErrDetails(s)` (VA `0040D470`): o helper passa a string de diagnóstico.
- **Pendente:** nome formal do membro em `+0x2B0` e a semântica completa da sequência de exibição/modalidade.

## 2. Significado de 3, 4 e 5

O evento `frmVBGuard.cmdAcao_Click(Index As Integer)`, endereço `0040D200`, fornece prova direta dos códigos:

| Index do botão | Valor gravado em `0040E024` | Texto associado | Efeito declarado |
|---:|---:|---|---|
| 0 | 3 | mensagem de encerramento | programa terminado |
| 1 | 5 | mensagem de erro ignorado | ignorar erro |
| 2 | 4 | mensagem de nova tentativa | tentar novamente |

A rotina então chama o slot `+0x704` do objeto do formulário, passando a mensagem de ação e a referência do próprio objeto.

Assim, as comparações de retorno 3/4/5 nos chamadores de `0040B5D0` são decisões de tratamento de erro:
- 3: encerramento;
- 4: nova tentativa;
- 5: ignorar.

Isso substitui a antiga classificação “significado pendente” por semântica comprovada no código de `cmdAcao_Click`.

## 3. Slot virtual +0x704 — estado atualizado

Ocorrências confirmadas em `frmConfigura.frm`:

| Procedimento | Endereço do call | Preparação imediatamente anterior |
|---|---:|---|
| `optLoto_Click` | `0040ABAB` | chamada virtual com o próprio objeto do formulário |
| `Form_Load` | `004088F2` | chamada virtual com o próprio objeto do formulário |
| `optLotoMania_Click` | `0040AEAB` | chamada virtual com o próprio objeto do formulário |

Ocorrência adicional em `frmVBGuard.frm`:

| Procedimento | Endereço do call | Argumentos explícitos |
|---|---:|---|
| `cmdAcao_Click` | `0040D299` | mensagem de ação e objeto do formulário |

### Conclusão rigorosa

- **Confirmado:** `+0x704` é invocado por despacho indireto sobre o objeto do formulário.
- **Confirmado:** a ocorrência em `frmVBGuard.cmdAcao_Click` recebe uma mensagem de ação, após a seleção entre encerrar, ignorar ou tentar novamente.
- **Inferência estrutural:** o slot participa de um mecanismo de callback/evento associado ao formulário.
- **Pendente:** nome formal do membro, IID/interface concreta e correspondência exata entre as ocorrências de `frmConfigura` e `frmVBGuard`. Não se deve atribuir um único nome semântico ao slot apenas pela igualdade do offset, pois as assinaturas observadas diferem.

## 4. Persistência recuperada em cmdOk_Click

O listing confirma a ordem convencional dos argumentos de `rtcSaveSetting`: valor, chave, seção e nome do aplicativo são empilhados antes da chamada (ordem de avaliação inversa da assinatura VB).

### 4.1 Configuração de conexão — cinco gravações

O nome do aplicativo é preparado em `var_24` a partir da seleção entre os perfis `LOTO` e `LOTOMANIA` (bloco `004072DF`–`0040735F`). As cinco gravações usam a seção `Conexao`:

| Chave | Origem do valor |
|---|---|
| `Nm_Server` | propriedade do controle/objeto de servidor |
| `Nm_Database` | propriedade do controle/objeto de banco |
| `User` | campo armazenado no offset `arg_8+0x3C` |
| `Password` | campo armazenado no offset `arg_8+0x40` |
| `StrConexao` | campo armazenado no offset `arg_8+0x44` |

Os valores de servidor, usuário, senha e conexão não são reproduzidos neste relatório.

### 4.2 Metadados — dois ramos mutuamente exclusivos

O código compara o nome de servidor normalizado com uma constante interna. Cada ramo grava quatro chaves em `META.INI`, seção `LOTO`:

- `Cd_Cliente`;
- `Cliente`;
- `CopyRight`;
- `Sistema`.

A escolha do ramo altera `Cd_Cliente` e `Cliente`; as demais chaves são gravadas em ambos os ramos. Os valores literais internos não são necessários para identificar o contrato e foram omitidos.

### 4.3 Configuração de e-mail — cinco gravações

As cinco chaves gravadas na seção `EMail` são:

- `FromName`;
- `FromAddress`;
- `RemoteHost`;
- `HTM`;
- `TXT`.

Os valores vêm dos controles correspondentes do formulário. O nome do aplicativo continua sendo `var_24`, isto é, o perfil `LOTO` ou `LOTOMANIA`.

### Total e ordem

O caminho de gravação contém:
- 5 chamadas para `Conexao`;
- 4 chamadas no ramo verdadeiro e 4 no ramo alternativo para `META.INI` (somente um ramo é executado);
- 5 chamadas para `EMail`.

Logo, são 18 sites estáticos de `rtcSaveSetting`, dos quais 14 são executados em cada passagem normal (5 + 4 + 5), desconsiderando saídas por erro.

## 5. Procedimentos e pontos de chamada de 0040B5D0

Chamadas já identificadas no listing de `frmConfigura.frm`:

| Procedimento/contexto | Endereço da chamada |
|---|---:|
| `optLoto_Click` | `0040ABE1` |
| `Form_Load` | `00408928` |
| `optLotoMania_Click` | `0040AEE1` |
| `cmdOk_Click` | `004081CA` |
| `CRIPTO` | `0040A8A4` |
| contexto `RecuperaRegistro` | `0040A34A` |

A presença do texto `RecuperaRegistro` como argumento de contexto no último caso não prova, por si só, que o corpo do procedimento esteja naquele bloco. A identificação do corpo e a reconstrução integral do caminho de leitura do Registro permanecem como etapa separada.

## 6. Arquivos-fonte e evidência usada

- `Project.vbp`: lista `modVBGuard.bas` e `frmVBGuard.frm`.
- `modVBGuard.bas`: corpo de `0040B5D0`, além de auxiliares próximos.
- `frmVBGuard.frm`: evento `cmdAcao_Click` e mapeamento dos códigos 3/4/5.
- `frmConfigura.frm`: `Form_Load`, eventos de seleção, `cmdOk_Click` e chamadas de tratamento.

Blob SHAs observados na branch:
- `Project.vbp`: `1edd3935a3a442cb3a3f575dd63c378fe303012c`
- `modVBGuard.bas`: `862d056714fb7763a702cd33d4c6be1be7e79b4a`
- `frmVBGuard.frm`: `956c78b07974fe5f0e9faf6148a45c2225641834`
- `frmConfigura.frm`: `e65476180c7f320999b7c5a81c7363555dad4e5c`

## 7. Pendências para REV32-J

1. Resolver o contrato/IID e o nome do membro em `+0x704`, comparando os metadados de interface dos dois formulários e a tabela de métodos.
2. Reconstruir a rotina de leitura de Registro associada ao contexto `RecuperaRegistro`, separando o procedimento real da chamada de diagnóstico `0040B5D0`.
3. Completar a matriz de leitura/gravação por perfil `LOTO` e `LOTOMANIA`, incluindo tipos e conversões.
4. Auditar os caminhos de erro em `cmdOk_Click` e a sequência de retomada após os retornos 3/4/5.
5. Não atualizar `modPersistencia.bas` até equivalência de ordem, argumentos, tipos, conversões e ramos estar demonstrada.

## Limites

Auditoria estática do listing recuperado. Não houve execução do EXE, ativação COM, gravação real no Registro ou tentativa de conexão com banco. Valores sensíveis de configuração foram omitidos.
