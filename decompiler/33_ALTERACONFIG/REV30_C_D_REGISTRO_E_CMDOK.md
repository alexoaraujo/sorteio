# REV30-C/D — recuperação do Registro e cmdOk_Click

Data: 2026-12-17  
Branch: `decompiler`  
Base: commit REV30-A/B `b3ca2f5f34d7e77c25d0b5d0d47f7040d3bf56df`  
Fonte: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`  
Blob: `e65476180c7f320999b7c5a81c7363555dad4e5c`.

## 1. Resultado

A auditoria do corpo x86 de `RecuperaRegistro` (`0x00408BA0`) e de `cmdOk_Click` (`0x004071F0`) fecha a estrutura funcional de leitura e gravação da configuração. A persistência é feita pelas rotinas VB6 `rtcGetSetting` e `rtcSaveSetting`, que implementam `GetSetting` e `SaveSetting`.

Nenhuma evidência nesses call-sites exige abrir um arquivo físico `meta.ini`. `META.INI` é o argumento AppName literal das chamadas ao Registro.

## 2. Recuperação da configuração — RecupRegistro

### 2.1 Seleção do AppName

O procedimento obtém o estado do controle de seleção (getter virtual `+0x300`) e usa `rtcImmediateIf` para escolher:
- `LOTO`;
- `LOTOMANIA`.

Esse valor é guardado em variável local e reutilizado como AppName para as leituras de conexão e e-mail.

### 2.2 Cinco chaves da seção Conexao

| Ordem | AppName | Section | Key | Campo interno | VA GetSetting |
|---:|---|---|---|---:|---:|
| 1 | LOTO/LOTOMANIA | Conexao | Nm_Server | +0x34 | 00408D83 |
| 2 | LOTO/LOTOMANIA | Conexao | Nm_Database | +0x38 | 00408E03 |
| 3 | LOTO/LOTOMANIA | Conexao | User | +0x3C | 00408EF6 |
| 4 | LOTO/LOTOMANIA | Conexao | Password | +0x40 | 00409006 |
| 5 | LOTO/LOTOMANIA | Conexao | StrConexao | +0x44 | 004090A3 |

Os deslocamentos são campos da instância VB6, não índices de controles. As chaves são lidas por `rtcGetSetting`; cada valor é copiado para o campo interno correspondente.

### 2.3 Defaults

Os defaults observados incluem:
- `Nm_Server`: literal IPv4 embutido no executável;
- `Nm_Database`: `dbBINGO`;
- `User`: default transformado pelo método virtual `+0x6F8` (CRIPTO);
- `Password`: default transformado pelo mesmo método;
- `StrConexao`: modelo de conexão ODBC SQL Server com marcadores.

Por segurança, o endereço/default de senha e o conteúdo completo do modelo não são reproduzidos aqui. O valor de usuário default visível na listagem é tratado como dado de configuração sensível e não precisa ser divulgado para reconstituir o contrato.

### 2.4 CRIPTO e os campos User/Password

A tabela de métodos de `frmConfigura` resolve:
- `+0x6F8` → `CRIPTO`, VA `0x0040A5B0`;
- `+0x704` → `RecuperaRegistro`, VA `0x00408BA0`.

Na recuperação:
- o default de User é transformado antes de ser usado como default do GetSetting;
- o default de Password também é transformado;
- depois da leitura do Registro, os campos internos +0x3C e +0x40 passam novamente por CRIPTO antes de serem enviados às propriedades Text dos controles.

A transformação é XOR reversível com chave opcional padrão `CCLSW`, dependente da conversão ANSI/code page VB6. É ofuscação, não criptografia moderna.

### 2.5 StrConexao

O valor armazenado é mantido em +0x44. O fluxo testa e substitui os marcadores do modelo pelos valores internos:
- `[Nm_Server]`;
- `[Nm_Database]`;
- `[User]`;
- `[Password]`.

As substituições são feitas com `rtcReplace`. O resultado atualizado permanece no campo +0x44 e é disponibilizado no fluxo de gravação. O modelo contém atributos ODBC/SQL Server, mas isso não comprova que AlteraConfig estabeleça uma conexão SQL.

### 2.6 EMail e metadado

A rotina também recupera cinco chaves da seção `EMail`, usando o mesmo AppName de produto:
- `FromName`;
- `FromAddress`;
- `RemoteHost`;
- `HTM`;
- `TXT`.

As chamadas estão nos VAs `00409E57`, `00409F49`, `0040A03B`, `0040A12D` e `0040A21F`. O resultado é atribuído por chamadas de propriedade Text (vtable +0xA4) a objetos/controles obtidos da instância do formulário.

Há também leitura separada:
- AppName `META.INI`;
- Section `LOTO`;
- Key `Cd_Cliente`;
- call-site `0040A2F2`.

## 3. cmdOk_Click — sequência de gravação

### 3.1 Seleção e confirmação

O evento começa em `0x004071F0`, instala SEH e tratamento de erro VB6, consulta o estado do controle de produto e escolhe o AppName `LOTO` ou `LOTOMANIA` em `var_24`.

Em `0x004073C0`–`0x00407405`, monta a mensagem de confirmação com o nome do produto e chama `rtcMsgBox`. A comparação em `0x0040740D` verifica o retorno `6` (vbYes). Se a resposta não for Sim, o fluxo salta para a saída sem executar o bloco de gravação.

### 3.2 Captura de campos e transformação de credenciais

O evento lê os campos de conexão por getters virtuais da instância:
- servidor;
- banco de dados;
- usuário;
- senha.

As chamadas virtuais `+0x6F8` em `0x00407512` e `0x0040764B` são resolvidas como `CRIPTO`. Seus resultados são copiados aos campos internos:
- User → +0x3C;
- Password → +0x40.

Os valores de servidor e banco são obtidos por getters próprios e mantidos nos campos de configuração. A senha não é armazenada em claro pelo fluxo observado: o valor é transformado antes de `SaveSetting`, e `RecuperaRegistro` reverte a transformação ao preencher a interface.

### 3.3 Substituição dos marcadores

O evento executa `rtcReplace` no campo +0x44 (StrConexao), com os valores atuais dos campos internos:
1. `[Nm_Server]`;
2. `[Nm_Database]`;
3. `[User]`;
4. `[Password]`.

A seguir, verifica se o campo/servidor satisfaz a condição de comparação usada para escolher os metadados. O código converte o valor comparado para maiúsculas antes do teste.

### 3.4 Gravação da seção Conexao

Após a confirmação e a montagem da string, as cinco chamadas `rtcSaveSetting` gravam:

| VA | AppName | Section | Key | Value |
|---:|---|---|---|---|
| 00407A30 | var_24 (LOTO/LOTOMANIA) | Conexao | Nm_Server | campo de servidor |
| 00407ADB | var_24 | Conexao | Nm_Database | campo de banco |
| 00407B0F | var_24 | Conexao | User | +0x3C (ofuscado) |
| 00407B31 | var_24 | Conexao | Password | +0x40 (ofuscado) |
| 00407B53 | var_24 | Conexao | StrConexao | +0x44 (modelo substituído) |

Equivalente lógico:

```vb
SaveSetting AppName, "Conexao", "Nm_Server", Nm_Server
SaveSetting AppName, "Conexao", "Nm_Database", Nm_Database
SaveSetting AppName, "Conexao", "User", User_Ofuscado
SaveSetting AppName, "Conexao", "Password", Password_Ofuscada
SaveSetting AppName, "Conexao", "StrConexao", StrConexao
```

### 3.5 Metadados META.INI — ramo condicional

O evento normaliza o valor de servidor para maiúsculas e compara com o literal de servidor default do executável. O resultado escolhe um de dois conjuntos constantes. Ambos são gravados com AppName `META.INI` e Section `LOTO`.

| Key | Quando coincide com default | Quando não coincide |
|---|---|---|
| Cd_Cliente | "1" | "0" |
| Cliente | LotoGames | Meta Sistemas |
| CopyRight | literal de copyright embutido | mesmo literal |
| Sistema | Loto Virtual | mesmo literal |

Call-sites do ramo positivo:
- `00407C8A` Cd_Cliente;
- `00407CB4` Cliente;
- `00407CD5` CopyRight;
- `00407CF6` Sistema.

Call-sites do ramo alternativo:
- `00407D2B` Cd_Cliente;
- `00407D55` Cliente;
- `00407D76` CopyRight;
- `00407D97` Sistema.

O relatório evita expor o literal IPv4 comparado; a condição é documentada por igualdade com o default compilado, não pelo valor.

### 3.6 Gravação da seção EMail

O evento obtém cada valor do controle correspondente e grava com AppName `var_24` (LOTO/LOTOMANIA) e Section `EMail`:

| VA SaveSetting | Key |
|---:|---|
| 00407E30 | FromName |
| 00407EDB | FromAddress |
| 00407F86 | RemoteHost |
| 00408031 | HTM |
| 004080DC | TXT |

Os valores vêm das propriedades dos controles; os nomes de controle estão declarados no recurso do formulário.

### 3.7 Finalização

Depois das gravações, o fluxo chama a rotina de interface para exibir uma mensagem final de sucesso e executa `rtcBeep`. Se a confirmação inicial não foi positiva, não entra no bloco de gravação.

## 4. Árvore de Registro reconstruída

Caminhos derivados da semântica documentada de SaveSetting/GetSetting VB6:

```text
HKEY_CURRENT_USER
└─ Software
   └─ VB and VBA Program Settings
      ├─ LOTO
      │  ├─ Conexao
      │  │  ├─ Nm_Server
      │  │  ├─ Nm_Database
      │  │  ├─ User
      │  │  ├─ Password
      │  │  └─ StrConexao
      │  └─ EMail
      │     ├─ FromName
      │     ├─ FromAddress
      │     ├─ RemoteHost
      │     ├─ HTM
      │     └─ TXT
      ├─ LOTOMANIA
      │  ├─ Conexao (mesmas cinco chaves)
      │  └─ EMail (mesmas cinco chaves)
      └─ META.INI
         └─ LOTO
            ├─ Cd_Cliente
            ├─ Cliente
            ├─ CopyRight
            └─ Sistema
```

As árvores LOTO e LOTOMANIA são namespaces alternativos selecionados pelo formulário. O conjunto META.INI é independente do namespace de produto.

## 5. Reconstrução VB6 de alto nível (documental)

```vb
Private Sub cmdOk_Click()
    Dim appName As String

    If optLotoMania.Value Then
        appName = "LOTOMANIA"
    Else
        appName = "LOTO"
    End If

    If MsgBox("Atualiza configurações do " & appName & " ?", _
              vbYesNo) <> vbYes Then Exit Sub

    ' Captura servidor e banco.
    ' User e Password passam por CRIPTO antes da persistência.
    ' Substitui os quatro marcadores em StrConexao.

    SaveSetting appName, "Conexao", "Nm_Server", Nm_Server
    SaveSetting appName, "Conexao", "Nm_Database", Nm_Database
    SaveSetting appName, "Conexao", "User", CRIPTO(User)
    SaveSetting appName, "Conexao", "Password", CRIPTO(Password)
    SaveSetting appName, "Conexao", "StrConexao", StrConexao

    ' Grava metadados de META.INI/LOTO conforme comparação
    ' entre o servidor e o default compilado.

    SaveSetting appName, "EMail", "FromName", FromName
    SaveSetting appName, "EMail", "FromAddress", FromAddress
    SaveSetting appName, "EMail", "RemoteHost", RemoteHost
    SaveSetting appName, "EMail", "HTM", HTM
    SaveSetting appName, "EMail", "TXT", TXT
End Sub
```

Este código é pseudocódigo semântico. Não é uma transcrição compilável e não deve substituir a listagem de instruções.

## 6. Estado e limites

| Item | Estado |
|---|---|
| AppName condicional LOTO/LOTOMANIA | Confirmado |
| Cinco chaves Conexao lidas | Confirmado |
| Cinco chaves Conexao gravadas | Confirmado |
| Cinco chaves EMail lidas e gravadas | Confirmado |
| Cd_Cliente lido de META.INI/LOTO | Confirmado |
| Quatro metadados gravados em dois ramos | Confirmado |
| Transformação de User/Password | Confirmada como XOR/ofuscação |
| Substituição dos quatro marcadores StrConexao | Confirmada |
| Associação de todos os getters virtuais aos nomes de controle | Parcial |
| Execução de conexão SQL pelo AlteraConfig | Não demonstrada |
| Abertura do arquivo físico meta.ini | Não demonstrada |
| Equivalência funcional em runtime | Não testada |

## 7. Próximas tarefas

1. REV30-E: fechar tabela de propriedades/índices de controles para os getters usados em `cmdOk_Click` e `RecuperaRegistro`.
2. REV30-F: recuperar o corpo `0x0040B130` e identificar sua responsabilidade, sem atribuir nome por suposição.
3. REV30-G: fechar os caminhos de erro e os efeitos em `modVBGuard`.
4. REV30-H: integrar os módulos VB6 com contratos e dependências explícitos.
5. Testar em VM isolada com Registro temporário e servidor SQL fictício; não conectar ao banco de produção.

**Critério de conclusão:** mapa completo de parâmetros de GetSetting/SaveSetting, associação controle-campo, pseudocódigo coerente com os call-sites e testes isolados reproduzíveis. A recompilação permanece bloqueada até obter ambiente VB6 licenciado e verificar controles/OCX dependentes.
