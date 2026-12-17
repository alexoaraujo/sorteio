# REV31-B — contrato de persistência e seleção de perfil

Data: 2026-12-17  
Branch: `decompiler`  
Fonte primária: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`.

## 1. Seleção do AppName na recuperação

Rotina: bloco `00408BFB–00408D04`, dentro do evento de recuperação chamado pelo slot `frmConfigura +0x704`.

Sequência observada:
- chama getter de formulário `+0x300`;
- consulta propriedade `Value` do objeto retornado pelo slot `+0xE0`;
- prepara as strings `LOTOMANIA` e `LOTO`;
- usa `rtcImmediateIf` para selecionar uma delas;
- grava a string selecionada em `var_2C`, usada como AppName nas chamadas subsequentes a `rtcGetSetting`.

**Limite:** o objeto de seleção é confirmado, mas o vínculo individual de `+0x300` com `optLoto` ou `optLotoMania` ainda não foi demonstrado por tabela de membros completa. Não codificar essa associação por suposição.

## 2. Valores padrão recuperados

A sequência de argumentos de `rtcGetSetting` demonstra defaults embutidos:
- `Nm_Server`: default literal presente no binário (valor omitido neste relatório por ser um endereço de infraestrutura);
- `Nm_Database`: default literal `dbBINGO`;
- `User`, `Password`, `StrConexao`: parâmetros default ainda precisam ser extraídos individualmente com sua pilha completa;
- EMail: cinco chaves recuperadas, com defaults a confirmar por leitura integral dos respectivos blocos.

Os defaults de servidor e banco são argumentos padrão de `GetSetting`, não prova de que a conexão foi aberta ou de que esses destinos ainda existam.

## 3. Leitura do Registro — conexões

O evento de recuperação consulta as seguintes chaves na seção `Conexao`, usando AppName selecionado (`LOTO` ou `LOTOMANIA`):

| Chave | VA de `rtcGetSetting` | Campo interno | Estado |
|---|---:|---:|---|
| Nm_Server | `00408D83` | +0x34 | Confirmado |
| Nm_Database | `00408E03` | +0x38 | Confirmado |
| User | `00408EF6` | +0x3C | Confirmado |
| Password | `00409006` | +0x40 | Confirmado |
| StrConexao | `004090A3` | +0x44 | Confirmado |

Depois da leitura, os quatro primeiros campos são refletidos nos TextBoxes já mapeados em REV30-E; User e Password passam por `CRIPTO` antes de serem apresentados. `StrConexao` é campo interno, não TextBox.

## 4. Leitura do Registro — e-mail

AppName selecionado; seção `EMail`:

| Chave | VA de `rtcGetSetting` | Controle |
|---|---:|---|
| FromName | `00409E57` | txtEMailFromName |
| FromAddress | `00409F49` | txtEMailFromAddress |
| RemoteHost | `0040A03B` | txtEMailRemoteHost |
| HTM | `0040A12D` | txtHTM |
| TXT | `0040A21F` | txt |

## 5. Metadados META.INI — contrato efetivo

O binário usa as funções VB6 `rtcGetSetting`/`rtcSaveSetting` também para o namespace chamado literalmente `META.INI`. Isso representa armazenamento pelo mecanismo de configurações do VB6 no Registro; não é uma chamada de leitura/gravação de arquivo INI.

- AppName: `META.INI`
- Section: `LOTO`
- Key lida: `Cd_Cliente`, VA `0040A2F2`.
- `Cd_Cliente` é convertido para inteiro de 16 bits e gravado no campo interno +0x58.

No `cmdOk_Click`, o código compara o servidor em maiúsculas com um literal embutido. Conforme o resultado, grava o conjunto de quatro metadados:
- `Cd_Cliente`;
- `Cliente`;
- `CopyRight`;
- `Sistema`.

As duas ramificações gravam valores diferentes para `Cd_Cliente` e `Cliente`; `CopyRight` e `Sistema` são constantes no dump. Os valores exatos não são necessários para reproduzir a mecânica e não são copiados aqui.

## 6. Correção de nomenclatura

O identificador `META.INI` aparece como AppName passado ao runtime VB6, com seção `LOTO`. Não há, nesses call-sites, chamada a `GetPrivateProfileString`, `WritePrivateProfileString` ou equivalente para persistir esses campos. Portanto, chamar esse namespace de “arquivo meta.ini” é uma inferência incorreta baseada no nome; a evidência observada é Registro via `GetSetting`/`SaveSetting`.

## 7. Estado

| Item | Estado |
|---|---|
| AppName LOTO/LOTOMANIA por seleção | **CONFIRMADO** |
| Identidade individual do getter +0x300 | **PENDENTE** |
| Cinco chaves Conexao | **CONFIRMADAS** |
| Cinco chaves EMail | **CONFIRMADAS** |
| META.INI como AppName de Get/SaveSetting | **CONFIRMADO** |
| META.INI como arquivo físico usado por esse fluxo | **NÃO DEMONSTRADO** |
| Critério de ramificação de metadados no cmdOk_Click | **CONFIRMADO ESTATICAMENTE** |
| Equivalência runtime | **NÃO TESTADA** |

Próximo passo: resolver o slot +0x300 pela tabela de membros/ordem de criação dos controles; extrair os defaults de todos os `GetSetting`; fechar o ciclo da chave CRIPTO; então construir a camada de persistência e testes isolados.
