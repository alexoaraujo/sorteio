# REV32-A — camada de persistência: inventário e módulo reconstruído

Data: 2026-12-17  
Branch: `decompiler`

## Escopo e método

Auditoria estática do listing `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`, principalmente `cmdOk_Click` (VA `004071F0`). A rotina chama `rtcSaveSetting`, wrapper do runtime VB6 para `SaveSetting`.

## Mapa confirmado de gravação

### Perfil de aplicação

O perfil é selecionado pelo valor do OptionButton obtido pelo getter de formulário `+0x300`: valor verdadeiro escolhe `LOTOMANIA`; falso escolhe `LOTO`. A associação do getter `+0x300` ao controle `optLotoMania` continua inferida pela estrutura e deve permanecer assim até prova direta do vínculo.

### Seção `Conexao`

| Chave | Origem | Campo da instância | VA de SaveSetting |
|---|---|---:|---:|
| `Nm_Server` | Text do getter `+0x344` | `+0x34` | `00407A30` |
| `Nm_Database` | Text do getter `+0x348` | `+0x38` | `00407ADB` |
| `User` | resultado de CRIPTO aplicado ao Text de `txtUsuario` | `+0x3C` | `00407B0F` |
| `Password` | resultado de CRIPTO aplicado ao Text de `txtSenha` | `+0x40` | `00407B31` |
| `StrConexao` | campo da instância | `+0x44` | `00407B53` |

O código substitui marcadores na string `StrConexao` (`[Nm_Server]`, `[Nm_Database]`, `[User]`, `[Password]`) pelos valores correspondentes antes da gravação.

### Seção `EMail`

| Chave | Origem | VA aproximada de SaveSetting |
|---|---|---:|
| `FromName` | getter `+0x320` (Text) | bloco anterior a `00407ECC` |
| `FromAddress` | getter `+0x31C` (Text) | `00407EDB` |
| `RemoteHost` | getter `+0x324` (Text) | `00407F86` |
| `HTM` | getter `+0x308` (Text) | `00408031` |
| `TXT` | getter `+0x30C` (Text) | `004080DC` |

Observação: `+0x30C` corresponde ao controle cujo nome no listing é `txt`; não renomear para `txtTXT` sem evidência.

## Metadados

A mesma rotina chama `rtcSaveSetting` com AppName literal `META.INI`, seção `LOTO`, e as chaves `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema`. Isso é uso da API de configurações do VB6; não demonstra escrita em arquivo físico `meta.ini`.

Há dois ramos condicionais para os valores de metadados, controlados por comparação do servidor em maiúsculas. Os valores específicos não são replicados neste relatório nem codificados no módulo, pois não são necessários para a camada genérica e podem incluir dados específicos do ambiente.

## Implementação entregue

Arquivo: `reconstruido/modPersistencia.bas`.

- Wrappers `LerPreferencia` e `GravarPreferencia`.
- Validação explícita dos perfis `LOTO` e `LOTOMANIA`.
- `SalvarConexao`: grava as cinco chaves confirmadas.
- `SalvarEmail`: grava as cinco chaves confirmadas.
- `SalvarMetadadosLoto`: recebe os quatro valores por parâmetro, sem inventar defaults.
- User/Password devem ser fornecidos já transformados por `CRIPTO`, como no executável original.

## Limites / pendências

1. Completar o inventário de todos os argumentos e defaults de `rtcGetSetting` em `RecuperaRegistro`; esta etapa ainda não certifica equivalência de leitura.
2. Determinar diretamente o vínculo do getter `+0x300` ao OptionButton.
3. Testar em VB6 x86, com perfil isolado e valores fictícios, se o módulo compila e se a leitura/escrita corresponde ao executável.
4. Comparar o comportamento de erros e valores vazios com o runtime VB6.
5. Não foi aberta conexão com banco, nem alterado qualquer dado de produção.

## Classificação de evidência

- **Confirmado por instrução:** chamadas `rtcSaveSetting`, nomes das seções/chaves, campos e valores passados.
- **Inferido:** nome do controle associado ao getter `+0x300`.
- **Pendente:** defaults completos de leitura e equivalência em execução/compilação.
