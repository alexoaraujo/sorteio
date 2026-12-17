# REV32-K — auditoria do slot +0x704 e matriz bidirecional de configuração

Data: 2026-12-17  
Branch: `decompiler`  
Projeto: `AlteraConfig`

## 1. Objetivo

Reexaminar os quatro usos do deslocamento `+0x704`, comparar suas assinaturas e confrontar os achados com a tabela de objetos VB6 já extraída para `VB6_METADATA.json`. Em paralelo, consolidar a matriz de leitura e gravação das preferências de conexão, e-mail e metadados.

## 2. Evidência dos quatro despachos

| Formulário/procedimento | VA da chamada | Instrução de despacho | Argumentos explícitos empilhados |
|---|---:|---|---|
| `frmConfigura.optLoto_Click` | `0040ABAB` | `call [eax+0x704]` | `arg_8` (referência do próprio formulário) |
| `frmConfigura.Form_Load` | `004088F2` | `call [edx+0x704]` | `arg_8` (referência do próprio formulário) |
| `frmConfigura.optLotoMania_Click` | `0040AEAB` | `call [eax+0x704]` | `arg_8` (referência do próprio formulário) |
| `frmVBGuard.cmdAcao_Click` | `0040D299` | `call [eax+0x704]` | string de ação e `esi` (referência do próprio formulário) |

### Sequência observada em frmConfigura

Nos três procedimentos, a instrução segue o padrão:

1. carregar a referência do formulário;
2. ler o ponteiro da tabela de métodos no primeiro DWORD do objeto;
3. empilhar a referência do próprio formulário;
4. chamar o endereço localizado no deslocamento `+0x704` dessa tabela.

Em `frmVBGuard.cmdAcao_Click`, antes da chamada, o código seleciona uma mensagem de ação e empilha essa string, além da referência do formulário.

### Conclusão

- **Confirmado:** os quatro sites executam uma chamada indireta por um ponteiro localizado em `+0x704` na tabela alcançada a partir do objeto.
- **Confirmado:** os argumentos explícitos visíveis não são idênticos entre os formulários.
- **Não demonstrado:** que os quatro sites resolvam para o mesmo método semântico, a mesma interface ou a mesma assinatura de origem.
- **Pendente:** nome do membro, IID/interface, protótipo completo e destino efetivo do ponteiro em tempo de execução.

Não atribuir nomes como `RaiseEvent`, `Refresh`, `Initialize` ou equivalentes sem prova adicional.

## 3. Confronto com VB6_METADATA.json

A tabela de objetos recuperada do metadata contém:

| Objeto | Descriptor VA | ObjectInfo VA | Métodos declarados no metadata | Métodos nomeados recuperados |
|---|---:|---:|---:|---|
| `frmConfigura` | `00403CE8` | `00402D80` | 7 | `CRIPTO` |
| `modVBGuard` | `00403D18` | `004022A8` | 5 | nenhum |
| `frmVBGuard` | `00403D48` | `004026E0` | 21 | `SetProgrammerData`, `ErrDetails` |

O campo `declared_slots` representa a contagem declarada recuperada da estrutura de metadados; não equivale a uma enumeração completa dos ponteiros de função efetivamente usados em runtime.

O deslocamento `0x704`, se contado como offset de DWORD a partir do início da tabela, está muito além das contagens declaradas acima. Isso indica que não é seguro interpretar esse offset como índice simples na lista de métodos públicos extraída do Object Table. Pode pertencer a outra tabela/estrutura de interface ou a uma camada de despacho específica do runtime; essas possibilidades permanecem hipóteses.

O metadata também marca como `owner: unresolved` os contextos de nomes de evento `cmdOk_Click`, `Form_Load` e `RecuperaRegistro`. Esses literais são usados como contexto no tratamento de erro e não resolvem o proprietário formal do procedimento.

## 4. O que falta para resolver +0x704

A resolução exige pelo menos uma destas evidências adicionais:

1. dump/decodificação completa da interface ou tabela de métodos do objeto em runtime;
2. typelib, IDL ou metadata de interface que contenha IID e vtable layout;
3. listing integral da área de dados/objetos do executável que permita seguir o ponteiro armazenado no slot;
4. correspondência inequívoca entre o ponteiro de destino e o início de um procedimento conhecido.

Os arquivos-fonte VB6 disponíveis (`Project.vbp`, `frmConfigura.frm`, `frmVBGuard.frm`, `modVBGuard.bas`) não declaram explicitamente um membro público chamado pelo código-fonte com esse deslocamento. O projeto lista somente a referência OLE Automation padrão em seu `Project.vbp`; não há, nesse arquivo, uma typelib customizada declarada que feche a identificação.

## 5. Matriz bidirecional de persistência

### 5.1 Perfil selecionado

- Escrita em `cmdOk_Click`: o AppName é escolhido em `var_24`, alternando entre `LOTO` e `LOTOMANIA`.
- Leitura em `Proc_0_5_408BA0`: o AppName é escolhido em `var_2C`, com a mesma alternância.
- A correspondência entre os dois caminhos é consistente com a seleção do perfil no formulário.

### 5.2 Conexão

| Seção | Chave | Leitura | Escrita | Correspondência |
|---|---|---:|---:|---|
| `Conexao` | `Nm_Server` | sim | sim | direta |
| `Conexao` | `Nm_Database` | sim | sim | direta |
| `Conexao` | `User` | sim | sim | direta |
| `Conexao` | `Password` | sim | sim | direta |
| `Conexao` | `StrConexao` | sim | sim | direta |

Offsets de destino na leitura:
- `Nm_Server`: `arg_8+0x34`;
- `Nm_Database`: `arg_8+0x38`;
- `User`: `arg_8+0x3C`;
- `Password`: `arg_8+0x40`;
- `StrConexao`: `arg_8+0x44`.

A gravação usa os mesmos campos/controles como origem. Defaults e valores concretos de infraestrutura/credenciais são omitidos.

### 5.3 E-mail

| Seção | Chave | Leitura | Escrita | Correspondência |
|---|---|---:|---:|---|
| `EMail` | `FromName` | sim | sim | direta |
| `EMail` | `FromAddress` | sim | sim | direta |
| `EMail` | `RemoteHost` | sim | sim | direta |
| `EMail` | `HTM` | sim | sim | direta |
| `EMail` | `TXT` | sim | sim | direta |

A leitura atribui os valores à propriedade Text dos controles recuperados do formulário. A gravação lê as propriedades correspondentes desses controles.

### 5.4 Metadados

| AppName | Seção | Chave | Leitura neste procedimento | Escrita em cmdOk_Click |
|---|---|---|---:|---:|
| `META.INI` | `LOTO` | `Cd_Cliente` | sim | sim |
| `META.INI` | `LOTO` | `Cliente` | não | sim |
| `META.INI` | `LOTO` | `CopyRight` | não | sim |
| `META.INI` | `LOTO` | `Sistema` | não | sim |

`Cd_Cliente` é convertido para inteiro de 16 bits e armazenado em `arg_8+0x58`. As demais chaves de metadados são gravadas nos ramos de `cmdOk_Click`, mas não são consumidas pelo procedimento de leitura identificado.

## 6. Contagem estática de gravações

O caminho de gravação identificado em `cmdOk_Click` tem:

- 5 sites de gravação para `Conexao`;
- 4 sites no ramo verdadeiro e 4 sites no ramo alternativo para `META.INI`, sendo os ramos mutuamente exclusivos;
- 5 sites para `EMail`.

Total: 18 sites estáticos de `rtcSaveSetting`; no caminho normal, 14 chamadas são executadas (5 + 4 + 5), sem considerar desvios por erro.

A contagem descreve sites estáticos e fluxo normal, não uma execução observada.

## 7. Estado de modPersistencia.bas

O módulo reconstruído não foi alterado. A matriz de nomes e grupos está consistente entre leitura e gravação, mas a equivalência integral ainda exige:

- validação de todos os valores default e conversões, sem publicar conteúdo sensível;
- comparação exata da ordem e dos ramos de erro;
- resolução do despacho `+0x704`;
- confirmação dos tipos VB e das propriedades de controle envolvidas.

## 8. Próximo marco — REV32-L

1. Obter a imagem binária/listing de dados completo para seguir os ponteiros da tabela de métodos e identificar o destino real de `+0x704`.
2. Se houver typelib/IDL associado ao executável ou às dependências, decodificar IID e vtable.
3. Recuperar a tabela completa de nomes de métodos de `frmConfigura` e `frmVBGuard`, sem confundir Object Table com a tabela de interface em runtime.
4. Fechar a correspondência de tipos e conversões de `GetSetting`/ `SaveSetting`.
5. Só então atualizar `modPersistencia.bas`.

## Limites

Auditoria estática de arquivos e metadata versionados na branch `decompiler`. Não houve execução do binário, inspeção de memória de processo, ativação COM ou acesso real ao Registro/banco. Nenhum default de credencial ou string de conexão foi reproduzido.
