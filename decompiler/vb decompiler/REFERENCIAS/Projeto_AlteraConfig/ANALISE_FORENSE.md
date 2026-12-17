# Análise forense — Projeto_AlteraConfig

Data da análise: 2026-12-17  
Branch: `decompiler`  
Projeto: `AlteraConfig` — VB6, executável `AlteraConfig.exe`

## Escopo e proveniência

Arquivos examinados:
- `Project.vbp` (blob `1edd3935a3a442cb3a3f575dd63c378fe303012c`)
- `frmConfigura.frm` (blob `e65476180c7f320999b7c5a81c7363555dad4e5c`)
- `frmVBGuard.frm` (blob `956c78b07974fe5f0e9faf6148a45c2225641834`)
- `modVBGuard.bas` (blob `862d056714fb7763a702cd33d4c6be1be7e79b4a`)
- `meta.ini` (blob `dd300053626fd2281cff3b78ef2963f7396226c4`)
- `AlteraConfig.exe` (blob `4d85f6841e39be69c224c310b01ce9cf9d3063e3`)

Os arquivos `.frm` e `.bas` contêm listagens x86 com rótulos `loc_0040...`, não corpos VB6 originais em sintaxe-fonte. Assim, são artefatos de descompilação. A existência deles não equivale à recuperação de um projeto VB6 recompilável.

## Identidade do projeto

O `.vbp` declara:
- `Type=Exe`
- `Form=frmConfigura.frm`
- `Module=modVBGuard; modVBGuard.bas`
- `Form=frmVBGuard.frm`
- `Startup="frmConfigura"`
- `ExeName32="AlteraConfig.exe"`
- `Name="AlteraConfig"`
- versão 1.04.0
- referência OLE Automation (`stdole2.tlb`).

## Persistência no Registro — evidência direta

Em `frmConfigura.frm`, procedimento `cmdOk_Click` (início em RVA/VA listada como `0x004071F0`), as chamadas ao runtime `rtcSaveSetting` gravam cinco configurações na seção `Conexao`, com os nomes:
- `Nm_Server`
- `Nm_Database`
- `User`
- `Password`
- `StrConexao`

O argumento de aplicação é a variável `var_24`, definida no início do procedimento a partir da opção de produto selecionada: `LOTO` ou `LOTOMANIA`. Pela semântica VB6 de `SaveSetting(AppName, Section, Key, Setting)`, os destinos possíveis são:

```text
HKEY_CURRENT_USER\Software\VB and VBA Program Settings\LOTO\Conexao
HKEY_CURRENT_USER\Software\VB and VBA Program Settings\LOTOMANIA\Conexao
```

O nome do projeto no arquivo `.vbp` (`AlteraConfig`) identifica o projeto/executável, mas não é o `AppName` passado nessas chamadas de persistência.

No mesmo procedimento, outras chamadas `rtcSaveSetting` usam o argumento de aplicação literal `META.INI`, seção `LOTO`, e também seções/valores de configuração de cliente e sistema. Portanto, o nome `META.INI` nesse fluxo é o argumento `AppName` de `SaveSetting`, não evidência de abertura do arquivo físico INI. O caminho correspondente do Registro é:

```text
HKEY_CURRENT_USER\Software\VB and VBA Program Settings\META.INI\LOTO
HKEY_CURRENT_USER\Software\VB and VBA Program Settings\META.INI\Cliente
HKEY_CURRENT_USER\Software\VB and VBA Program Settings\META.INI\CopyRight
HKEY_CURRENT_USER\Software\VB and VBA Program Settings\META.INI\Sistema
```

As seções `EMail` também são gravadas via `rtcSaveSetting` e usam a mesma variável `var_24` como argumento de aplicação; portanto, ficam sob `LOTO\EMail` ou `LOTOMANIA\EMail`, conforme a opção selecionada.

## Leitura e valores padrão

A rotina `Proc_0_5_408BA0`, iniciada em `0x00408BA0` (linhas 2734–4396 da listagem), contém chamadas `rtcGetSetting` para as cinco chaves `Nm_Server`, `Nm_Database`, `User`, `Password` e `StrConexao`, todas na seção `Conexao`. O nome da aplicação passado a `GetSetting` é selecionado entre `LOTO` e `LOTOMANIA` a partir do estado do formulário.

Os argumentos-padrão observáveis incluem um endereço IPv4 para `Nm_Server`, `dbBINGO` para `Nm_Database`, `sa` para `User` e um literal de senha que foi omitido deste relatório. A string padrão de `StrConexao` usa o driver ODBC `SQL SERVER` e marcadores como `[Nm_Server]`, `[User]` e `[Password]`; o fluxo também trata `[Nm_Database]`. Não se reproduz a string integral para evitar expor conteúdo de autenticação embutido no binário.

Após a leitura, o procedimento testa os marcadores na string de conexão e substitui os valores correspondentes pelos dados carregados nos campos do formulário. Isso mostra que `StrConexao` não é apenas uma chave armazenada: ela funciona como modelo de conexão editável/complementável. As chamadas `rtcGetSetting` confirmam leitura do Registro pelo runtime VB6. Não foi encontrada, nesses trechos, chamada a API de leitura/gravação de arquivo INI nem prova de que o aplicativo abra `META.INI` no sistema de arquivos.

## Fluxo de confirmação

Em `cmdOk_Click`:
1. identifica a opção de produto selecionada (`LOTO` ou `LOTOMANIA`);
2. apresenta confirmação com texto equivalente a “Atualiza configurações do ...?”;
3. processa campos associados a servidor, banco, usuário e senha;
4. executa substituições de marcadores `[Nm_Server]`, `[Nm_Database]`, `[User]` e `[Password]` em uma string de configuração;
5. grava os cinco valores em `Conexao` usando `rtcSaveSetting`;
6. grava configurações adicionais de cliente/sistema e e-mail;
7. exibe mensagem de sucesso.

A sequência foi refinada pela inspeção do bloco completo de `0x004071F0` até `0x00408424` (linhas 1193–2370):

1. Inicializa `var_24` com `LOTOMANIA` quando a condição booleana do controle de seleção é verdadeira; caso contrário, usa `LOTO`.
2. Mostra uma caixa de confirmação com botões Sim/Não e pergunta “Atualiza configurações do [produto] ?”. O fluxo de gravação só prossegue quando o retorno é `vbYes` (`6`); qualquer outra resposta salta para a saída sem executar as gravações seguintes.
3. Lê os textos dos controles de configuração. Para os valores que compõem a conexão, usa `Replace` para substituir os marcadores `[Nm_Server]`, `[Nm_Database]`, `[User]` e `[Password]` no modelo mantido no campo/string de conexão.
4. Antes de persistir, verifica o último caractere da string de conexão; se não for `;`, acrescenta esse delimitador.
5. Chama `rtcSaveSetting` em sequência para `Nm_Server`, `Nm_Database`, `User`, `Password` e `StrConexao`, sempre na seção `Conexao` e com `var_24` como `AppName`.
6. Em seguida, lê um campo adicional, converte-o para maiúsculas e compara com o literal de endereço IPv4 embutido `200.173.122.18`. Se coincidir, grava `Cd_Cliente=1`, `Cliente=LotoGames`, `CopyRight=2000-2004` e `Sistema=Loto Virtual` sob `META.INI`; se não coincidir, grava `Cd_Cliente=0`, `Cliente=Meta Sistemas` e os mesmos valores de copyright/sistema.
7. Persiste as propriedades `FromName`, `FromAddress`, `RemoteHost`, `HTM` e `TXT` na seção `EMail`, sob o `AppName` do produto (`LOTO` ou `LOTOMANIA`).
8. Emite um beep e apresenta “Configurações alteradas com sucesso !!!”.

O procedimento instala tratamento de erro VB6 (`__vbaOnError`) e encaminha a exceção para o manipulador identificado por `0040B5D0`, com identificação de rotina `frmConfigura.cmdOk_Click`. A listagem demonstra o mecanismo de tratamento, mas não autoriza inferir que a gravação seja transacional: falhas posteriores podem ocorrer depois de gravações anteriores já realizadas. O resumo abaixo é reconstrução comportamental, não código-fonte original.

## Função CRIPTO

A função pública `CRIPTO(s, xave)` começa em `0x0040A5B0` (linhas 2372–2732). A listagem permite recuperar o núcleo do algoritmo: percorre a string de entrada caractere a caractere; converte o caractere de entrada e o caractere correspondente da chave para valores ANSI; aplica XOR entre esses dois valores; converte o resultado novamente em caractere ANSI e o concatena à saída. O índice da chave começa em 1, avança a cada caractere e retorna a 1 quando alcança o comprimento da chave.

Quando `xave` é omitida, o runtime VB6 copia a chave padrão literal `CCLSW` para o argumento opcional. Portanto, o algoritmo é um XOR repetido por chave, com semântica dependente da conversão ANSI/code page do ambiente VB6. Isso é ofuscação reversível, não criptografia moderna adequada para proteger credenciais. A equivalência byte a byte ainda deve ser testada com entradas ASCII, acentos e bytes acima de `0x7F`, porque a conversão ANSI pode variar conforme a página de código.

## Limitações e próximos passos

- Recuperar CFGs integrais de `Form_Load`, `cmdOk_Click`, `CRIPTO` e `Proc_0_5_408BA0`.
- Nomear `Proc_0_5_408BA0` somente após rastrear referências cruzadas e confirmar sua finalidade; não atribuir automaticamente o nome `RecuperaRegistro`.
- Decodificar os argumentos completos de `rtcSaveSetting`/ `rtcGetSetting` para fechar o mapa de chaves, inclusive `EMail`.
- Analisar `meta.ini` sem publicar credenciais.
- Verificar o executável original por hashes, imports, recursos e strings e correlacionar os endereços com a listagem.
- Reconstituir os formulários em sintaxe VB6 e testar compilação em ambiente VB6 compatível.
- Comparar comportamento com o binário original antes de declarar equivalência.

## Conclusão

A persistência principal da conexão está comprovadamente no Registro em `HKCU\Software\VB and VBA Program Settings\LOTO\Conexao` ou `HKCU\Software\VB and VBA Program Settings\LOTOMANIA\Conexao`, conforme o produto selecionado. O literal `META.INI` também é usado como nome de aplicação em chamadas `SaveSetting`, gerando árvores distintas sob `HKCU\Software\VB and VBA Program Settings\META.INI`. Existe ainda um arquivo físico `meta.ini` no diretório do projeto, com seção `[Conexao]` e chaves `Nm_Server`, `Nm_Database`, `User`, `Password` e `StrConexao`; porém, não foi provado que o executável abra ou consuma esse arquivo. A rotina `Proc_0_5_408BA0` lê as cinco chaves da conexão no Registro, aplica defaults quando necessário e completa os marcadores do modelo `StrConexao`. A função `CRIPTO` foi reconstruída como XOR repetido por chave ANSI, com chave opcional padrão `CCLSW`; a identidade exata depende da code page. O código-fonte VB6 original e a recompilação equivalente permanecem pendentes.

## Adendo da revisão — reconstrução comportamental (2026-12-17)

### `Proc_0_5_408BA0` — leitura e montagem de conexão

- Entrada da rotina: VA `0x00408BA0`; listagem entre as linhas 2734 e 4396.
- Define o `AppName` como `LOTO` ou `LOTOMANIA` por uma expressão condicional baseada no estado/opção do formulário.
- Executa `GetSetting(AppName, "Conexao", ...)` para `Nm_Server`, `Nm_Database`, `User`, `Password` e `StrConexao`.
- Os defaults observáveis para servidor, banco e usuário incluem, respectivamente, um literal IPv4, `dbBINGO` e `sa`. O default de senha foi omitido.
- A string de conexão padrão usa o driver ODBC SQL Server e os marcadores `[Nm_Server]`, `[Nm_Database]`, `[User]` e `[Password]`. O fluxo verifica a presença dos marcadores e recompõe a string por trechos anterior/marcador/posterior, substituindo os campos correspondentes.
- A rotina trabalha com a conexão armazenada em `StrConexao` se ela existir; o fallback é um modelo padrão. Não há evidência aqui de acesso ao arquivo físico `meta.ini`.

### `CRIPTO` — pseudocódigo recuperado

```text
CRIPTO(texto, chave opcional = "CCLSW"):
    saida = ""
    indiceChave = 1
    para indiceTexto de 1 até Len(texto):
        a = Asc(Mid$(texto, indiceTexto, 1))
        b = Asc(Mid$(chave, indiceChave, 1))
        saida = saida & Chr$(a XOR b)
        indiceChave = indiceChave + 1
        se indiceChave > Len(chave):
            indiceChave = 1
    retornar saida
```

O pseudocódigo descreve a lógica observada, mas as funções VB6 de conversão ANSI (`rtcAnsiValueBstr` e `rtcVarBstrFromAnsi`) precisam ser reproduzidas com a mesma code page para garantir identidade de bytes. A função não deve ser usada como proteção criptográfica de senhas.

### `cmdOk_Click` — pseudocódigo comportamental detalhado

O pseudocódigo abaixo usa nomes descritivos para os controles; eles não devem ser confundidos com nomes originais de componentes VB6, ainda não recuperados integralmente:

```text
produto = IIf(opcaoLotomaniaSelecionada, "LOTOMANIA", "LOTO")

se MsgBox("Atualiza configurações do " & produto & " ?", vbYesNo + vbQuestion) <> vbYes:
    sair_sem_gravar

servidor = texto_controle_servidor
banco = texto_controle_banco
usuario = texto_controle_usuario
senha = texto_controle_senha
conexao = texto_controle_strconexao

conexao = Replace(conexao, "[Nm_Server]", servidor)
conexao = Replace(conexao, "[Nm_Database]", banco)
conexao = Replace(conexao, "[User]", usuario)
conexao = Replace(conexao, "[Password]", senha)
se Right$(conexao, 1) <> ";": conexao = conexao & ";"

SaveSetting produto, "Conexao", "Nm_Server", servidor
SaveSetting produto, "Conexao", "Nm_Database", banco
SaveSetting produto, "Conexao", "User", usuario
SaveSetting produto, "Conexao", "Password", senha
SaveSetting produto, "Conexao", "StrConexao", conexao

se UCase$(campo_adicional) = "200.173.122.18":
    SaveSetting "META.INI", "LOTO", "Cd_Cliente", "1"
    SaveSetting "META.INI", "Cliente", "LOTO", "LotoGames"
senão:
    SaveSetting "META.INI", "LOTO", "Cd_Cliente", "0"
    SaveSetting "META.INI", "Cliente", "LOTO", "Meta Sistemas"
' ambos os ramos também gravam CopyRight e Sistema

SaveSetting produto, "EMail", "FromName", valor_controle
SaveSetting produto, "EMail", "FromAddress", valor_controle
SaveSetting produto, "EMail", "RemoteHost", valor_controle
SaveSetting produto, "EMail", "HTM", valor_controle
SaveSetting produto, "EMail", "TXT", valor_controle
Beep
MsgBox "Configurações alteradas com sucesso !!!", vbInformation
```

**Cautela:** a sequência acima é uma abstração legível do fluxo. A listagem confirma os argumentos e a ordem dos `SaveSetting`, mas alguns controles ainda não foram associados de forma inequívoca aos nomes de campo; por isso, os identificadores `texto_controle_*` e `campo_adicional` são rótulos funcionais provisórios. Também não foi determinado se a variável comparada com `200.173.122.18` representa servidor, licença ou outro identificador; só a comparação e os efeitos condicionais de persistência estão comprovados.

### Identificação dos controles visuais (metadados do formulário)

A seção declarativa inicial de `frmConfigura.frm` preserva os nomes reais dos controles, permitindo ancorar parte dos campos sem inferi-los somente pelos deslocamentos do assembly:

| Controle VB6 | Função visível |
|---|---|
| `optLoto` | seleção do produto Loto (marcado como padrão no formulário) |
| `optLotoMania` | seleção do produto LotoMania |
| `txtNm_Server` | nome do servidor |
| `txtNm_Database` | nome do banco de dados |
| `txtUsuario` | usuário da conexão |
| `txtSenha` | senha da conexão (com `PasswordChar="*"`) |
| `txtEMailFromName` | nome da conta de e-mail |
| `txtEMailFromAddress` | endereço de e-mail |
| `txtEMailRemoteHost` | servidor remoto de e-mail |
| `txtHTM` | modelo/valor HTML |
| `txt` | modelo/valor TXT; o nome do controle está efetivamente sem sufixo |

O formulário visual não declara uma caixa de texto chamada `StrConexao`. Essa string é mantida/processada pelo código como valor interno de configuração. Os nomes acima são confirmados pelo cabeçalho do `.frm`; a associação exata de cada deslocamento interno da instância aos controles ainda deve ser fechada com análise do `Form_Load` e da tabela de membros do formulário.

### Relação entre `CRIPTO` e o evento de gravação

Foi feita busca textual por `0040A5B0` e `CRIPTO` em toda a listagem `frmConfigura.frm`. O nome aparece na declaração da função e na inicialização/registro de metadados da própria rotina, mas não há chamada direta a `CRIPTO` dentro de `cmdOk_Click`. Portanto, não há base para afirmar que o evento cifra a senha antes de `SaveSetting`. A função pode ser utilizada por outro módulo ou fluxo; seus chamadores ainda precisam ser rastreados em `modVBGuard.bas`, `frmVBGuard.frm` e demais listagens.

### Mapa objetivo de persistência executado por `cmdOk_Click`

| Ordem | AppName | Seção | Chave(s) |
|---:|---|---|---|
| 1–5 | `LOTO` ou `LOTOMANIA` | `Conexao` | `Nm_Server`, `Nm_Database`, `User`, `Password`, `StrConexao` |
| 6–9 | `META.INI` | `LOTO`, `Cliente`, `CopyRight`, `Sistema` | `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema` conforme ramo |
| 10–14 | `LOTO` ou `LOTOMANIA` | `EMail` | `FromName`, `FromAddress`, `RemoteHost`, `HTM`, `TXT` |

Os itens 6–9 correspondem a chamadas com `AppName` literal `META.INI`; a árvore resultante é Registro VB6, não o arquivo físico `meta.ini`.

### `Form_Load` — inicialização visual

O evento começa em `0x00408430` (linhas 485–980). A sequência observável:

- instala tratamento de erro VB6;
- obtém três componentes numéricos de versão por propriedades de objetos COM;
- monta o título no padrão `Altera Configurações (componente1.componente2.componente3)` e o atribui à propriedade `Caption` do formulário;
- ao final, faz uma chamada de método do formulário pela tabela virtual (slot `+0x704`), antes de encerrar o evento.

A listagem também mostra que `Form_Load` não chama diretamente `GetSetting` nem abre um arquivo INI no trecho de inicialização visual. A leitura das configurações é feita pela rotina separada `Proc_0_5_408BA0`; o vínculo de chamada entre o slot virtual e essa rotina deve ser fechado pela tabela de métodos/metadata do formulário, e não inferido apenas pelo deslocamento do slot.

### Inventário de controles que podem ser restaurados no formulário

Além dos campos de conexão e e-mail já listados, o cabeçalho declara `cmdOk` como botão padrão (`Default=True`) e `Frame1`, `Frame2` e `Frame3` como grupos visuais de conexão, e-mail e modelos de e-mail. A seleção inicial é `optLoto` (`Value=255`), portanto Loto é a opção marcada no desenho do formulário. Isso é consistente com o ramo padrão `LOTO`, sem excluir que o estado seja alterado antes da confirmação.

### Evidências e limites desta etapa

- `Proc_0_5_408BA0`: VAs `0x00408BA0`–`0x0040A5A5`; chaves e `GetSetting` visíveis nas linhas 2842–3048.
- `CRIPTO`: VA `0x0040A5B0`; loop XOR visível nas linhas 2407–2542; default opcional `CCLSW` nas linhas 2407–2418.
- `Form_Load`: VA `0x00408430`; montagem do título com três componentes numéricos em `0x00408787`–`0x00408854`; chamada final de método do formulário no slot `+0x704` em `0x004088E9`–`0x004088F8`.
- `cmdOk_Click`: VA `0x004071F0`; confirmação em `0x004073C0`–`0x00407449`; substituições em `0x00407742`–`0x004078F5`; persistência da conexão em `0x00407A1E`–`0x00407B53`; gravações condicionais META.INI em `0x00407BDA`–`0x00407D97`; configurações de e-mail em `0x00407E1E`–`0x004080DC`; mensagem de sucesso em `0x00408124`–`0x00408197`.
- Busca por `CRIPTO` em `frmConfigura.frm`: nenhuma chamada no corpo de `cmdOk_Click`; apenas definição da função em `0x0040A5B0` e metadados internos.
- Estes resultados são reconstrução comportamental a partir de assembly/listagem, não recuperação do texto-fonte original nem prova de compilação equivalente.


## Adendo da revisão técnica — offsets de campos e leituras complementares (2026-12-17)

### Campos internos usados por `Proc_0_5_408BA0`

A leitura direta do código entre `0x00408D75` e `0x004090B9` confirmou os seguintes deslocamentos em relação ao objeto recebido em `arg_8`:

| Deslocamento | Chave lida em `Conexao` | Evidência |
|---:|---|---|
| `+0x34` | `Nm_Server` | chamada `rtcGetSetting` em `0x00408D83`; cópia em `0x00408D99` |
| `+0x38` | `Nm_Database` | chamada em `0x00408E03`; cópia em `0x00408E19` |
| `+0x3C` | `User` | chamada em `0x00408EF6`; cópia em `0x00408F0C` |
| `+0x40` | `Password` | chamada em `0x00409006`; cópia em `0x0040901C` |
| `+0x44` | `StrConexao` | chamada em `0x004090A3`; cópia em `0x004090B9` |

Esses valores são deslocamentos de campos do objeto VB6 passado como `arg_8`, não offsets de arquivo nem posições de controles no formulário. Eles fecham a estrutura usada pela rotina de recuperação, mas não bastam, isoladamente, para associar cada deslocamento a um nome de controle visual.

### Leitura de e-mail e metadado do cliente

A mesma rotina também recupera cinco configurações da seção `EMail` e as atribui a propriedades `Text` de objetos obtidos por chamadas virtuais do formulário:

- `FromName` (`0x00409E49`), atribuição por propriedade `Text` em `0x00409E78`;
- `FromAddress` (`0x00409F3B`), atribuição em `0x00409F6A`;
- `RemoteHost` (`0x0040A02D`), atribuição em `0x0040A05C`;
- `HTM` (`0x0040A11F`), atribuição em `0x0040A14E`;
- `TXT` (`0x0040A211`), atribuição em `0x0040A240`.

O nome de aplicação usado para essas leituras é o mesmo valor de produto selecionado para a conexão (`LOTO` ou `LOTOMANIA`), conforme preparação do argumento de `GetSetting` no início da rotina. A associação entre cada getter virtual e o nome exato do controle é consistente com os controles declarados no formulário, mas os índices de vtable ainda precisam ser correlacionados com a metadata completa para certificar cada vínculo individual.

Também existe uma leitura separada de `Cd_Cliente`, na seção `LOTO`, com `AppName` literal `META.INI`, em `0x0040A2E3`–`0x0040A2F2`. A rotina nomeia sua própria operação de tratamento de erro como `RecuperaRegistro` em `0x0040A326`; isso é evidência adicional de que `Proc_0_5_408BA0` recupera dados de configuração/registro, não prova de que o arquivo físico `meta.ini` seja aberto.

### Slot virtual chamado por `Form_Load`

O trecho `0x004088E9`–`0x004088F8` foi confirmado: o evento carrega o ponteiro do objeto recebido em `arg_8`, obtém sua tabela virtual e chama o método no deslocamento `+0x704`, passando o próprio objeto. O destino efetivo depende do conteúdo da vtable da classe em runtime. A listagem disponível não contém, nesse ponto, uma resolução simbólica do slot para `Proc_0_5_408BA0`; portanto, o vínculo entre `Form_Load` e essa rotina permanece **não provado**. Não se deve renomear o slot nem afirmar que ele chama a recuperação do Registro até recuperar a tabela de métodos ou a metadata de classe correspondente.

### Busca de referências à função `CRIPTO`

A revisão integral por texto dos três artefatos disponíveis encontrou a definição de `CRIPTO` em `frmConfigura.frm` e nenhum identificador/call-site textual correspondente em `modVBGuard.bas` ou `frmVBGuard.frm`. Isso fortalece a conclusão limitada de que não há chamador recuperável nessas duas listagens. Não substitui análise de referências cruzadas no código de máquina: chamadas indiretas, nomes removidos ou outros módulos podem não aparecer como texto. O chamador de `CRIPTO` continua pendente.

### Resultado e pendências objetivas

- **Confirmado nesta revisão:** cinco offsets de campos de conexão; cinco chaves de e-mail lidas; leitura adicional de `META.INI/LOTO/Cd_Cliente`; chamada virtual `+0x704` no fim de `Form_Load`.
- **Ainda não confirmado:** destino da chamada virtual `+0x704`; correspondência exata de cada getter virtual com o nome do controle; chamadores reais de `CRIPTO`.
- **Limite de proveniência:** os offsets acima foram extraídos da listagem x86 do formulário. Não são prova de recuperação do fonte VB6 original e não permitem declarar o projeto recompilável.


## Adendo — auditoria dos módulos VBGuard e exposição de configuração (2026-12-17)

### `frmVBGuard.frm`: inicialização MAPI e log de erros

A rotina `frmVBGuard.Form_Load` (`0x0040D5C0`) converte os parâmetros para ANSI e chama `GetPrivateProfileInt` em `0x0040D644`, consultando o arquivo `WIN.INI`, seção `MAIL`, chave `MAPI`, com valor padrão textual `-1`. Portanto, esse trecho consulta a configuração legada de MAPI no WIN.INI; não consulta o `meta.ini` do diretório do projeto nem a seção de conexão SQL.

A rotina de tratamento de erro `Proc_2_6_40CE80` concatena o sufixo `\\Erros.txt` ao caminho-base obtido de um objeto do formulário (`0x0040CF9C`–`0x0040CFB0`), abre o arquivo para escrita por `__vbaFileOpen` (`0x0040CFD8`) e emite conteúdo por `__vbaPrintFile` (`0x0040D025`, `0x0040D031`, `0x0040D050`–`0x0040D058`). O fluxo evidencia geração de log textual de erros. A semântica exata do modo/parâmetros do `Open` deve ser lida em conjunto com a pilha completa de argumentos antes de classificar o comportamento como append ou overwrite.

### `modVBGuard.bas`: rotinas recuperadas

O módulo contém três procedimentos:
- `Proc_1_0_40B5D0`: rotina extensa de tratamento/relato de erro, acessando objeto de erro VB e montando dados de diagnóstico;
- `Proc_1_1_40C150`: consulta o nome do computador via `GetComputerName` e manipula o resultado como string;
- `Proc_1_2_40C2C0`: rotina auxiliar adicional, cuja finalidade ainda requer análise integral.

A varredura dos três procedimentos não encontrou chamadas explícitas a `CRIPTO`, `rtcGetSetting` ou `rtcSaveSetting`. Assim, não há evidência textual de que o módulo VBGuard seja responsável pela criptografia/ofuscação da senha de conexão. Isso não elimina a necessidade de xrefs no binário.

### `meta.ini`: classificação de segurança

O arquivo físico `meta.ini` versionado neste diretório contém valores preenchidos para servidor, banco, usuário, senha e string de conexão. **Não reproduzir esses valores em relatórios, logs, exemplos ou respostas.** O arquivo deve ser tratado como material sensível: avaliar a substituição por um modelo sem credenciais e a rotação da credencial exposta, sem presumir que apagar o texto em um commit futuro o remove do histórico Git. A presente análise não altera o arquivo nem tenta autenticar no banco.

### Limitação da análise do executável

O binário original permanece identificado pelo blob Git `4d85f6841e39be69c224c310b01ce9cf9d3063e3` e tamanho de 65.536 bytes. A interface de leitura disponível nesta etapa forneceu apenas uma representação Base64 do blob, sem um caminho de arquivo executável no ambiente de análise. Por isso, não foi possível executar uma análise PE/x86 local nem produzir xrefs independentes do desassemblado. Nenhum código foi executado. A resolução do slot virtual `+0x704` e dos chamadores de `CRIPTO` permanece aberta até que o binário possa ser analisado por ferramenta estática apropriada ou que sejam fornecidas listagens com xrefs/tabelas de classe.

### Estado atualizado das conclusões

- **Confirmado:** leitura de configuração MAPI em `WIN.INI` por `frmVBGuard.Form_Load`; existência de fluxo de geração de `Erros.txt`; responsabilidades gerais dos três procedimentos de `modVBGuard.bas`; presença de dados de conexão sensíveis no `meta.ini` versionado.
- **Não confirmado:** que `frmVBGuard` leia ou grave o `meta.ini`; que VBGuard chame `CRIPTO`; que o slot `+0x704` de `frmConfigura` aponte para `Proc_0_5_408BA0`; modo exato de abertura de `Erros.txt`; xrefs do executável original.


## Adendo — inspeção estática independente do executável original (2026-12-17)

### Identidade e proveniência do binário

O arquivo `AlteraConfig.exe` foi disponibilizado para análise local. O SHA-1 Git calculado sobre os 65.536 bytes é `4d85f6841e39be69c224c310b01ce9cf9d3063e3`, idêntico ao blob registrado no repositório para esse executável. A inspeção, portanto, foi feita sobre o mesmo objeto binário versionado, e não sobre uma cópia apenas semelhante.

| Propriedade | Valor observado |
|---|---|
| Tamanho | 65.536 bytes (64 KiB) |
| SHA-1 Git blob | `4d85f6841e39be69c224c310b01ce9cf9d3063e3` |
| SHA-256 | `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1` |
| Formato | PE32 |
| Máquina | Intel 386 / x86 (32 bits) |
| Subsistema | Windows GUI |
| ImageBase | `0x00400000` |
| Entry point RVA | `0x1D68` (VA `0x00401D68`) |
| Timestamp PE | 2004-06-02 18:32:49 UTC |
| Major/Minor Image Version | 1.4 |
| Seções | `.text`, `.data`, `.rsrc` |
| Runtime importado | `MSVBVM60.DLL` |
| Diretório CLR | ausente |
| Diretório de relocação | ausente; cabeçalho indica relocations stripped |
| Diretório de debug | ausente |
| Diretório de certificado | ausente |

A tabela de recursos contém `VS_VERSION_INFO`. Os metadados de versão identificam ProductName como `Configura`, InternalName como `AlteraConfig`, OriginalFilename como `AlteraConfig.exe`, FileVersion e ProductVersion como `1.04`, e CompanyName como `META SISTEMAS & ASSESSORIA`. A informação de timestamp do cabeçalho PE é metadado do linker e, isoladamente, não prova a data de distribuição ou compilação efetiva.

O binário tem apenas três seções e seu fim bruto coincide com o fim do arquivo; não foi observado overlay após as seções. O executável não contém tabela de símbolos nem diretório de depuração. Essas características limitam a recuperação de nomes e metadados de compilação.

### Confirmação direta dos offsets de conexão

A desassemblagem independente com `objdump` confirmou o corpo em `0x00408BA0`. Em particular:

- `0x00408D99`: soma `0x34` ao ponteiro do objeto antes de armazenar o resultado de `GetSetting`;
- `0x00408E19`: soma `0x38`;
- os blocos seguintes seguem o mesmo padrão para `+0x3C`, `+0x40` e `+0x44`.

Isso confirma no executável os offsets de objeto já extraídos da listagem. Eles continuam sendo deslocamentos de campos da instância VB6, não offsets de arquivo nem índices de controles.

### Confirmação da função CRIPTO e limite das referências cruzadas

O corpo de `CRIPTO` começa efetivamente em `0x0040A5B0`. A desassemblagem mostra o laço de caracteres, a conversão para valores numéricos e a instrução XOR de 16 bits em `0x0040A772` (`xor si, ax`), consistente com a descrição funcional anterior.

Foi localizado um salto de despacho em `0x00403C67` que transfere controle para `0x0040A5B0`. Esse trecho integra a área de stubs/thunks de despacho do executável; não deve ser rotulado automaticamente como chamador funcional de negócio. Uma busca por instruções diretas de chamada/salto para o endereço da função não identificou outro call-site inequívoco. Chamadas indiretas ou resolução por metadata/vtable continuam possíveis e não estão descartadas. Assim, a pergunta sobre quem efetivamente invoca `CRIPTO` permanece em aberto.

### Confirmação do caminho WIN.INI/MAPI

A inspeção do trecho `frmVBGuard.Form_Load` em `0x0040D5C0) confirmou a preparação dos parâmetros e a chamada ao wrapper `0x00404E38`. A área de dados adjacente contém o nome de API `GetPrivateProfileIntA` e o nome de arquivo `WIN.INI`; a rotina passa também pelos descritores de seção/chave já identificados na listagem. Isso reforça a conclusão de que a inicialização consulta a configuração legada MAPI no WIN.INI, não o arquivo físico `meta.ini`.

O executável contém ainda nomes de funções MAPI como `MAPILogon`, `MAPILogoff`, `MAPISendMail`, `MAPIReadMail` e outras funções `MAPI32.DLL`. Os stubs adjacentes mostram resolução dinâmica pelo mecanismo `DllFunctionCall`, em vez de uma tabela convencional de imports diretos de `MAPI32.DLL`. A presença dos nomes demonstra integração MAPI prevista no binário; não prova que todas essas funções sejam executadas em toda inicialização.

### Estado do log Erros.txt — parâmetro ainda não classificado

Na rotina de log, a desassemblagem confirma:
- montagem do caminho com o sufixo UTF-16 `\\Erros.txt` em `0x00405464);
- chamada a `__vbaFileOpen` em `0x0040CFD8), após empilhar os argumentos observáveis, incluindo as constantes `-1` e `8);
- chamadas a `__vbaPrintFile` em `0x0040D025), `0x0040D031) e `0x0040D058).

A inspeção do binário confirma o fluxo de abertura e escrita. Entretanto, a interpretação semântica da constante `8` depende da assinatura exata de `__vbaFileOpen` e da ordem completa dos argumentos na convenção interna do runtime VB6. Até essa assinatura ser validada, não classificar o comportamento como Append ou Output; o modo de abertura permanece pendente.

### Correção de limitação registrada no adendo anterior

O trecho anterior que dizia não haver cópia local do executável descrevia o estado da análise antes do recebimento do arquivo. Ele está superado por esta revisão: o binário foi agora analisado estaticamente, sem execução. Isso não resolve automaticamente as pendências de xrefs indiretas, vtables e metadata de classe.

### Resultado desta etapa

- **Confirmado de forma independente:** identidade exata do executável por Git blob SHA-1; arquitetura/formato PE32; runtime VB6; versão 1.04; offsets `+0x34) e `+0x38) no código de máquina; XOR em `CRIPTO`; consulta WIN.INI/MAPI; presença de wrappers MAPI dinâmicos; caminho e operações de escrita de `Erros.txt`.
- **Permanece pendente:** call-sites funcionais de `CRIPTO`; resolução do slot virtual `+0x704` de cada formulário; classificação definitiva do modo de abertura de `Erros.txt`; associação individual de getters virtuais aos controles; recuperação do fonte VB6 original.
- **Limite:** esta análise é estática e não executou o binário, não autenticou em banco, não acessou rede e não validou a compatibilidade de recompilação.


## Adendo — reconciliação com decompiler/33_ALTERACONFIG e resolução de vtables (2026-12-17)

### Proveniência das evidências pré-existentes

A pasta `decompiler/33_ALTERACONFIG` já continha uma cadeia de revisões mais avançada (Marcos 01–06) que não estava incorporada integralmente neste relatório. Os artefatos centrais foram lidos e reconciliados:

- `MARCO05_REV8_VTABLES.json` — SHA-256 de origem `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`, igual ao SHA-256 do executável analisado; registra descritores, tabelas, stubs e chamadas virtuais.
- `VB6_METADATA.json` — descritores VB6 extraídos do blob original `4d85f6841e39be69c224c310b01ce9cf9d3063e3`.
- `MARCO05_REV10_RESUME_SQL.json` — limites e descritores das rotinas, tabelas Resume e evidência da fronteira ADO no executável Sorteio.
- `MARCO05_REV11_NAMESPACE_UNWIND.json` e `MARCO05_REV11_READBACK.md` — revisão de namespace, contratos ADO e callbacks de unwind.
- `MARCO06_CHECKPOINT.json` e `MARCO06_LAB/README.md` — estado e limites do laboratório de compilação.

Os dados de vtable são aplicáveis ao binário atual porque o SHA-256 de origem declarado no JSON de revisão 8 coincide com o arquivo analisado nesta revisão. A CI 30 do Marco 05 foi registrada como PASS com readback independente; isso valida os artefatos estáticos cobertos pelo workflow, não execução nem equivalência semântica.

### Resolução dos slots de frmConfigura

A tabela de métodos e os corpos apontados resolvem os slots customizados relevantes (VA = ImageBase + RVA):

| Slot | Método/corpo resolvido | VA do corpo |
|---:|---|---:|
| `+0x6F8` | `CRIPTO` | `0x0040A5B0` |
| `+0x6FC` | `cmdOk_Click` | `0x004071F0` |
| `+0x700` | `Form_Load` | `0x00408430` |
| `+0x704` | `RecuperaRegistro` | `0x00408BA0` |
| `+0x708` | `optLoto_Click` | `0x0040AB30` |
| `+0x70C` | `optLotoMania_Click` | `0x0040AE30` |
| `+0x710` | corpo `0x0040B130`, nome não resolvido | `0x0040B130` |

Chamadas observadas ao slot `+0x704`:
- `0x004088F2`, dentro de `Form_Load`;
- `0x0040ABAB`, dentro de `optLoto_Click`;
- `0x0040AEAB`, dentro de `optLotoMania_Click`.

Portanto, o slot `+0x704` de `frmConfigura` chama estaticamente o corpo `RecuperaRegistro` nos três pontos registrados. Isso resolve a pendência anterior para esse formulário; não se deve confundir o mesmo deslocamento com o destino de outra classe.

### Resolução dos slots de frmVBGuard

A tabela de `frmVBGuard`, cruzada com os nomes dos procedimentos e metadados, resolve:

| Slot | Método/corpo resolvido | VA do corpo |
|---:|---|---:|
| `+0x6F8` | `SetProgrammerData` | `0x0040D330` |
| `+0x6FC` | propriedade `ErrDetails` | `0x0040D470` |
| `+0x700` | `cmdEmail_Click` | `0x0040C730` |
| `+0x704` | `Proc_2_6_40CE80` | `0x0040CE80` |
| `+0x708` | `cmdAcao_Click` | `0x0040D200` |
| `+0x70C` | `cmdImprimir_Click` | `0x0040D530` |
| `+0x710` | `Form_Load` | `0x0040D5C0` |

O evento `cmdAcao_Click` chama `+0x704` em `0x0040D299`, confirmando a ligação com `Proc_2_6_40CE80`. A tabela também registra chamadas a `+0x6F8` e `+0x6FC` em `0x0040BE33` e `0x0040BEE9`, respectivamente; os destinos são resolvidos como `SetProgrammerData` e `ErrDetails`, mas o proprietário nominal dos dois call-sites não foi identificado na listagem recuperada. O slot `+0x6F8` de `frmVBGuard` não é `CRIPTO`: slots iguais em classes distintas têm destinos diferentes.

### Correção da conclusão anterior sobre referências a CRIPTO

A conclusão anterior de que não havia call-sites funcionais identificados para `CRIPTO` estava incompleta porque considerava chamadas diretas e não havia resolvido a chamada virtual `[vtable+0x6F8]`. O cruzamento da tabela de `frmConfigura` com os limites de procedimentos do Marco 10 confirma seis chamadas virtuais para o corpo `0x0040A5B0`:

| Call-site | Procedimento proprietário | Evidência de fluxo |
|---:|---|---|
| `0x00407512` | `cmdOk_Click` | resultado atribuído ao campo `+0x3C` |
| `0x0040764B` | `cmdOk_Click` | resultado atribuído ao campo `+0x40` |
| `0x00408E63` | `RecuperaRegistro` | prepara valor padrão de `User` para `GetSetting` |
| `0x00408F73` | `RecuperaRegistro` | prepara valor padrão de `Password` para `GetSetting` |
| `0x00409C24` | `RecuperaRegistro` | transforma o campo `+0x3C` antes de atribuí-lo à propriedade de texto do controle |
| `0x00409D28` | `RecuperaRegistro` | transforma o campo `+0x40` antes de atribuí-lo à propriedade de texto do controle |

O fluxo confirma o seguinte contrato funcional:

1. Em `cmdOk_Click`, os dois valores de entrada correspondentes a `User` e `Password` passam por `CRIPTO`; os resultados são colocados nos campos `+0x3C` e `+0x40`, que são os campos lidos/gravad​os como `User` e `Password` na rotina de recuperação/persistência.
2. Em `RecuperaRegistro`, a rotina calcula defaults de `User` e `Password` com `CRIPTO` antes das chamadas `GetSetting`. O corpo de `CRIPTO` verifica se o segundo argumento opcional foi omitido e, nesse caso, usa a chave padrão `CCLSW`.
3. Após carregar os valores persistidos, `RecuperaRegistro` aplica novamente `CRIPTO` aos campos `+0x3C` e `+0x40` e atribui os resultados às propriedades de texto dos controles.

Isso confirma que o utilitário aplica uma transformação XOR reversível aos valores de usuário e senha antes de persistir e reverte a transformação ao preencher os controles. Trata-se de **ofuscação**, não de criptografia moderna. A chave padrão e o algoritmo já estão descritos acima; nenhum valor de senha, default sensível ou credencial foi reproduzido neste adendo.

### Reavaliação do Marco 05 e do Marco 06

O Marco 05 revisão 11 acrescenta evidência de 20 chamadas de configuração com seleção condicional do namespace `LOTO`/`LOTOMANIA` por `rtcImmediateIf` ordinal 681. A conclusão registrada é namespace comum condicional, não prova de identidade em todos os caminhos de inicialização ou do conteúdo efetivo do Registro.

A mesma revisão documenta a fronteira ADO no executável `Sorteio.exe`: contrato `ConnectionString` no slot +24, `Open` no +50 e consulta de `State` no +88, corroborados pela tabela ADO 2.5. Isso é evidência de integração ADO no executável Sorteio, **não prova de conexão real do AlteraConfig nem de execução SQL pelo AlteraConfig**. O default `dbBINGO` de `Nm_Database` continua confirmado na rotina `RecuperaRegistro`.

O Marco 06 está formalmente `BLOCKED`: a preparação estática do projeto de laboratório foi implementada e a CI estática passou, mas `windows_vm_verified`, `licensed_compiler_verified`, `runtime_verified`, `smoke_compile_executed` e `semantic_equivalence` permanecem falsos. `AlteraConfigLab.vbp` é apenas um scaffold de compilação: formulários vazios, módulo com `Sub Main` vazio, sem controles nem lógica recuperada. Não é reconstrução funcional do produto.

### Próxima sequência técnica revisada

1. Resolver a semântica e a ABI de `__vbaFileOpen` usando o runtime VB6 correspondente, para classificar o modo de abertura de `Erros.txt` sem inferir Append/Output apenas da constante empilhada.
2. Identificar o proprietário dos call-sites `0x0040BE33` e `0x0040BEE9` e fechar os métodos de `frmVBGuard` que os invocam.
3. Completar o rastreamento dos 7 slots de `frmVBGuard`, incluindo os corpos ainda sem nome e os eventos associados.
4. Fechar o mapeamento dos getters/setters de controles em `frmConfigura`, preservando a distinção entre offsets de campos e índices de controles.
5. Só então atualizar o checkpoint consolidado e avançar o Marco 06 quando houver VM Windows isolada e compilador VB6 licenciado efetivamente verificados.

### Estado após a reconciliação

- **Resolvido nesta reconciliação:** destino de `+0x704` em ambos os formulários; destino de `+0x6F8` e `+0x6FC` em `frmVBGuard`; seis call-sites virtuais de `CRIPTO` em `frmConfigura`; fluxo de ofuscação e reversão de `User`/`Password`.
- **Ainda parcial:** proprietário dos call-sites de `SetProgrammerData`/`ErrDetails`; semântica exata de `__vbaFileOpen`; associação integral dos métodos de `frmVBGuard`; mapeamento completo dos controles.
- **Não certificado:** fonte VB6 original integral, compilação funcional, execução do original, conexão real, SQL executado ou equivalência semântica.


## Adendo — ABI do runtime, Append e produtor do mapa de configuração (2026-12-17)

### Classificação definitiva da abertura de Erros.txt

A classificação pendente foi resolvida cruzando o call-site do AlteraConfig com o artefato de desassemblagem do runtime VB6 correspondente.

**Proveniência do runtime:**
- DLL: `Sorteio/MSVBVM60.DLL`;
- SHA-256 de origem: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`, igual ao runtime pinado na evidência de vtables;
- exportação `__vbaFileOpen`: ordinal 235, RVA `0x000D388A`, VA `0x660D388A`;
- artefato de desassemblagem: Actions artifact 16752856066, SHA-256 do ZIP `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`;
- contrato de exports: Actions artifact 16753225635, SHA-256 do ZIP `53a6c10861e50ed39794080e5dea5c5630a3455cecd1f2c3ecd657fea89cb4b9`.

No call-site `0x0040CFD8`, a ordem dos argumentos empilhados é:
1. `8`;
2. `-1`;
3. número de arquivo convertido para inteiro;
4. BSTR do caminho montado com `\\Erros.txt`.

A função do runtime lê esses parâmetros como modo em `[EBP+8]`, comprimento em `[EBP+0Ch]`, número de arquivo em `[EBP+10h]` e caminho em `[EBP+14h]`; valida o número de arquivo no intervalo 1–512 e aceita `-1` como sentinela para o comprimento. O epílogo usa `RET 10h`, coerente com os quatro argumentos de pilha.

O modo `8` corresponde a **Append** na enumeração de modos do comando Open do VB6. A rotina, portanto, abre `Erros.txt` para acrescentar conteúdo, não para sobrescrever o arquivo. O corpo prossegue com chamadas `__vbaPrintFile` e fecha o número de arquivo por `__vbaFileClose` em `0x0040D199`. A classificação anterior como pendente de Append/Output fica superada.

### Proprietário dos call-sites SetProgrammerData e ErrDetails

Os call-sites antes sem proprietário nominal foram encontrados em `modVBGuard.bas`:
- `0x0040BE33`, dentro de `Proc_1_0_40B5D0`, chama `frmVBGuard.SetProgrammerData` pelo slot `+0x6F8`;
- `0x0040BEE9`, dentro da mesma rotina, chama a propriedade `frmVBGuard.ErrDetails` pelo slot `+0x6FC`.

Assim, a rotina geral de tratamento/relato de erro do módulo prepara e envia dados ao formulário VBGuard por esses dois membros. A ligação de classe, método e proprietário do call-site está resolvida estaticamente. Os efeitos completos de cada propriedade e a semântica dos dados enviados ainda exigem rastrear os consumidores no formulário.

### Resolução do slot +0x710 de frmConfigura e produtor do mapa

O corpo do slot `+0x710` de `frmConfigura` é o procedimento recuperado como `Proc_0_6_40B130` (VA `0x0040B130`). O nome é um rótulo de recuperação por endereço, não um nome original de fonte certificado.

O procedimento constrói um array Variant de 20 posições, organizado em dez pares de descritor/nome e referência a campo do objeto, e publica o resultado na variável global `0x0040E038` por `__vbaVarMove` em `0x0040B58E`. O mapeamento recuperado é:

| Chave do descritor | Campo do objeto | Tipo Variant observado |
|---|---:|---|
| `Nm_Server` | `+0x34` | `VT_BYREF | VT_BSTR` |
| `Nm_Database` | `+0x38` | `VT_BYREF | VT_BSTR` |
| `User` | `+0x3C` | `VT_BYREF | VT_BSTR` |
| `Password` | `+0x40` | `VT_BYREF | VT_BSTR` |
| `StrConexao` | `+0x44` | `VT_BYREF | VT_BSTR` |
| `AbreDialogoImpressao` | `+0x48` | `VT_BYREF | VT_BSTR` |
| `ImprimeNotaAbaixoColorida` | `+0x4C` | `VT_BYREF | VT_BSTR` |
| `PathFotos` | `+0x50` | `VT_BYREF | VT_BSTR` |
| `LayOutPlano` | `+0x54` | `VT_BYREF | VT_BSTR` |
| `Cd_Cliente` | `+0x58` | `VT_BYREF | VT_I2` |

Os descritores são evidência direta de que os campos de configuração se estendem além dos cinco campos de conexão inicialmente identificados. Eles também fornecem associação explícita entre os offsets `+0x48` a `+0x58` e nomes de configuração; não são offsets de controles visuais.

O relatório do Marco 05 revisão 9/11 registra zero consumidores globais confirmados para `0x0040E038` na varredura linear realizada. Portanto, a produção e publicação do mapa estão confirmadas, mas seu consumidor (ou consumidores indiretos) e seu efeito em runtime ainda não estão demonstrados. Não presumir que o mapa seja a implementação completa de persistência.

### Estado atualizado das pendências desta sequência

- **Resolvido:** Append de `Erros.txt`; proprietário dos calls `0x0040BE33` e `0x0040BEE9`; todos os sete destinos de slots customizados dos dois formulários; corpo produtor do slot `frmConfigura +0x710`; dez associações chave/campo do mapa global.
- **Ainda parcial:** consumidores do global `0x0040E038`; semântica completa de `SetProgrammerData` e `ErrDetails`; associação dos campos a todos os controles visuais; caminhos de uso dos parâmetros adicionais `AbreDialogoImpressao`, `ImprimeNotaAbaixoColorida`, `PathFotos` e `LayOutPlano`.
- **Não certificado:** reconstrução integral do fonte VB6, compilação funcional e equivalência semântica.


## Revisão complementar — interfaces do frmVBGuard (2026-12-17)

### SetProgrammerData — contrato efetivamente observado

A implementação em frmVBGuard.frm, VA 0x0040D330, não lê o global 0x0040E038. O chamador é modVBGuard.Proc_1_0_40B5D0, em 0x0040BE33, por chamada virtual ao slot +0x6F8 da instância de frmVBGuard.

O chamador constrói localmente um Variant array (var_A4) a partir de seis entradas e o passa ao método. O corpo de SetProgrammerData usa __vbaVarIndexLoad duas vezes sobre o Variant recebido, converte os dois resultados para BSTR e os copia para os campos internos do objeto nos deslocamentos +0x34 e +0x38. Portanto, a operação é uma transferência de dois valores textuais de um array local para o objeto; não é a leitura do mapa global de configuração de frmConfigura.

No array construído pelo chamador, os elementos iniciais usam o mesmo endereço de literal/sentinela (0x004046B8); outras posições contêm metadados textuais e valores numéricos. A leitura do formulário em Form_Load compara o campo [instância+0x38] com essa mesma sentinela e, quando coincide, desabilita o envio de e-mail e apresenta “Não existe endereço de e-mail para envio!”. Isso sustenta que +0x38 participa do estado usado para decidir se há endereço de e-mail disponível. Não atribuo nome definitivo ao campo +0x34, nem afirmo que a sentinela seja string vazia sem decodificar o literal no PE.

### ErrDetails — destino e conteúdo

O segundo método é Public Property Let ErrDetails(s), VA 0x0040D470, chamado em 0x0040BEE9 pelo mesmo procedimento de tratamento de erro, através do slot +0x6FC.

O setter obtém um objeto filho por uma chamada virtual no slot +0x314 da instância e grava o BSTR recebido por uma chamada virtual no slot +0xA4 desse objeto. O chamador prepara a string com campos de diagnóstico, incluindo número do erro, descrição, controle interno e aplicação/rotina. O formulário declara TxtErro como caixa multilinha bloqueada, em “Detalhes do Erro”; essa associação é compatível com o propósito e com o conteúdo, mas a identidade exata do objeto retornado pelo accessor +0x314 ainda requer resolução independente da tabela de membros/controles.

### Delimitação dos globais e do progresso

- 0x0040E054 é a referência global do objeto usado pelo tratador para chamar SetProgrammerData, ErrDetails e outros membros de frmVBGuard.
- 0x0040E038 continua sendo outro global: o produtor Proc_0_6_40B130 publica nele o array de dez pares nome/referência da configuração. A sequência acima não constitui consumidor desse mapa.
- A contagem anterior de zero consumidores de 0x0040E038 permanece limitada à varredura linear de operandos absolutos e à faixa de código documentada. Referências indiretas, endereços calculados e consumo por enumeradores genéricos continuam sem exclusão.
- A identidade exata dos membros +0x34, +0x38, do accessor +0x314 e da propriedade +0xA4 ainda não está fechada. Não promover a etapa de consumidores de 0x0040E038 a concluída.

Evidências diretas: frmVBGuard.frm em 0x0040D330–0x0040D45E e 0x0040D470–0x0040D51E; modVBGuard.bas em 0x0040BC68–0x0040BE39 (array local e chamada de SetProgrammerData), 0x0040BEBC–0x0040BF39 (chamada de ErrDetails) e frmVBGuard.Form_Load em 0x0040D5C0–0x0040D748 (configuração MAPI e verificação da sentinela do campo +0x38).


### Correlação adicional dos controles de detalhe

A associação do accessor +0x314 com TxtErro ganhou evidência cruzada: em frmVBGuard.cmdEmail_Click, VA 0x0040C8F0, o formulário chama o accessor +0x314 e lê a propriedade pelo slot +0xA0; logo em seguida chama outro accessor, +0x30C, e também lê +0xA0. Em Proc_2_6_40CE80, VA 0x0040CFE4, o formulário volta a obter o objeto por +0x314 e lê seu texto antes de gravá-lo em Erros.txt. Por fim, ErrDetails usa o mesmo accessor +0x314 e grava a propriedade pelo slot +0xA4. O conjunto é consistente com getter/setter de Text do mesmo controle. Como o formulário declara TxtErro como a caixa de texto de detalhes, multilinha e bloqueada, a associação +0x314 → TxtErro passa a ser de alta confiança. O segundo accessor +0x30C é candidato a TxtCondErro, mas ainda não foi fechado por uma segunda cadeia independente de gravação/leitura.


## Revisão complementar — mapa global e quatro parâmetros adicionais (2026-12-17)

### Quatro pares adicionais do mapa

A releitura integral de frmConfigura.frm confirma que Proc_0_6_40B130 (0x0040B130) publica os quatro pares abaixo no Variant array global 0x0040E038. Os offsets são relativos à instância recebida em arg_8 e os valores são armazenados como referências BYREF a BSTR (Variant type 0x4008):

| Nome publicado | Campo da instância | Tipo do Variant |
|---|---:|---|
| AbreDialogoImpressao | +0x48 | VT_BYREF\|VT_BSTR |
| ImprimeNotaAbaixoColorida | +0x4C | VT_BYREF\|VT_BSTR |
| PathFotos | +0x50 | VT_BYREF\|VT_BSTR |
| LayOutPlano | +0x54 | VT_BYREF\|VT_BSTR |

Os quatro endereços são materializados em 0x0040B3C8, 0x0040B422, 0x0040B482 e 0x0040B4DF, respectivamente. A rotina também publica Cd_Cliente em +0x58 como VT_BYREF|VT_I2. O array é finalizado por rtcArray e movido para 0x0040E038 em 0x0040B589–0x0040B58E.

### Ausência de leitura/gravação local dos quatro campos

Na listagem integral de frmConfigura.frm, os deslocamentos +0x48, +0x4C, +0x50 e +0x54 aparecem como campos da instância somente no produtor Proc_0_6_40B130. Não aparecem como leituras/gravações de campos nos procedimentos cmdOk_Click ou RecuperaRegistro. O Form_Load e os eventos de seleção chamam RecuperaRegistro, mas a rotina recupera os cinco campos de conexão e os campos EMail; não recupera os quatro parâmetros extras. cmdOk_Click persiste os dados de conexão, EMail e metadados META.INI; não persiste esses quatro parâmetros.

Conclusão delimitada: esses quatro valores são publicados como parte de uma interface/mapa de configuração, mas não há evidência no código local de que AlteraConfig os inicialize, leia, grave ou use para controlar suas próprias telas. Seus consumidores provavelmente estão fora deste módulo/binário ou em caminho ainda não recuperado; não nomear um consumidor sem evidência adicional. Os nomes sugerem finalidades, mas não provam tipos booleanos, caminhos efetivos ou semântica de impressão.

### Rastreamento indireto de 0x0040E038 — resultado adicional

O artefato de conhecimento estático 16800562688 foi baixado e sua integridade SQLite confirmada. O resumo associado registra 2.380 arestas lineares, 1.038 fluxos Ghidra e 17 focos; o grafo indireto derivado considera 297 arestas candidatas (192 chamadas indiretas), das quais 198 arestas têm proprietário e concordância com objdump, mas nenhum receptor foi confirmado. Em Proc_0_6_40B130, as chamadas indiretas em 0x0040B20E, 0x0040B268, 0x0040B2B3, 0x0040B30D, 0x0040B366, 0x0040B3C3, 0x0040B420, 0x0040B47D, 0x0040B4DA e 0x0040B537 são os callbacks de cópia/zero de elementos Variant durante a construção do array; não são consumidores do global publicado.

A busca de operando absoluto permanece com uma única referência a 0x0040E038, em 0x0040B589, que é a publicação por __vbaVarMove. A revisão indireta não revelou, até aqui, receptor demonstrado. Isso aumenta a confiança de que o consumidor não está no fluxo linear recuperado de AlteraConfig, mas não exclui consumo por outro módulo/executável, callbacks não resolvidos, acesso calculado ou código não incluído no conjunto analisado. Status: consumidor de 0x0040E038 NÃO LOCALIZADO; não classificar como inexistente.

Evidências: frmConfigura.frm em 0x0040B130–0x0040B58E (construção/publicação do array), 0x004071F0–0x0040819A (cmdOk_Click), 0x00408430–0x00408BA0 (Form_Load) e 0x00408BA0–0x0040A57C (RecuperaRegistro); artefato de análise indireta 16800562688 e grafo derivado por alteraconfig_graph.py. O artefato tem source SHA-256 1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1. Equivalência semântica continua não certificada.


## Revisão cruzada — consumidor no Sorteio.exe (2026-12-17)

### Identidade e proveniência do segundo executável

O executável principal está versionado em `decompiler/sorteio_original/Sorteio.exe`, 909.312 bytes, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`; o inventário SHA-256 registra `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`. ImageBase `0x00400000`. A listagem analisada é `decompiler/02_CODIGO_RECUPERADO/basRotinasBingo.bas` (blob `5ac2c72553da4c0ed3111c2d7a8dc7252e4cfb1d`).

### Consumidor comprovado: IniVarConexao

A rotina `basRotinasBingo.Proc_5_0_485DD0` é identificada pelo próprio handler no endereço `0x00486C0A` como `IniVarConexao`. Ela:
- mantém o AppName em `[0x004DC0C4]`; se o valor aparado estiver vazio, atribui `LOTO` (`0x00485E68–0x00485EBF`). Caso contrário, conserva o AppName recebido; o fluxo é compatível com seleção externa de `LOTOMANIA`, mas a origem desse valor deve ser rastreada separadamente;
- lê `FromName`, `FromAddress` e `RemoteHost` da seção `EMail` e os regrava via `rtcGetSetting`/`rtcSaveSetting` (`0x00485F20–0x00486075`);
- lê `User` e `Password` da seção `Conexao` (`0x004860D6`, `0x00486143`);
- se `User` estiver vazio, aplica fallback ao par User/Password e persiste ambos (`0x00486164–0x0048627F`); não é um teste isolado de senha vazia;
- lê `Nm_Server`, `Nm_Database` e `StrConexao` da mesma seção (`0x004862DF`, `0x004863A0`, `0x00486461`); se vazios, usa defaults e persiste os valores;
- quando `StrConexao` está vazia, constrói uma string ODBC SQL Server a partir dos campos, salva a string e segue com substituições/transformações; também há chamadas à rotina `CRIPTO` do Sorteio em `0x00486B85` e `0x00486BEC`.

Assim, está comprovado o contrato funcional compartilhado: o AlteraConfig persiste as cinco chaves `Nm_Server`, `Nm_Database`, `User`, `Password`, `StrConexao` na seção `Conexao`, e o Sorteio as lê da mesma seção por meio do runtime VB6. A integração comprovada é via Registro Windows sob o AppName do produto, não por leitura do array global do AlteraConfig.

### Limite do mapa Variant publicado por AlteraConfig

O consumidor `IniVarConexao` foi localizado por análise do Sorteio.exe, mas não há evidência de que ele leia `0x0040E038`, nem de que consuma os parâmetros adicionais `AbreDialogoImpressao`, `ImprimeNotaAbaixoColorida`, `PathFotos` ou `LayOutPlano`. A hipótese de que o array seja uma interface externa permanece aberta, sem receptor demonstrado. A integração de conexão não depende dessa hipótese, pois o Registro já fornece um canal observado nos dois binários.

### Refinamento frmVBGuard

A declaração do formulário identifica explicitamente o controle `TxtCondErro` (Frame2). As chamadas ao accessor de instância `+0x30C` em `0x0040D05F` e `0x0040D0E7` obtêm seu objeto e leem sua propriedade Text; portanto, a associação `frmVBGuard +0x30C → TxtCondErro` está confirmada. O accessor `+0x314` corresponde a `TxtErro`, coerente com a declaração do formulário e com o setter `ErrDetails`.

O literal apontado por `0x004046B8` foi decodificado diretamente no PE como o BSTR UTF-16 `CRIPTO` (comprimento de 12 bytes). Ele é comparado ao campo de instância `+0x38` em `Form_Load` e ao texto aparado de `TxtCondErro` no fluxo de gravação de `Erros.txt`. Logo, não deve ser descrito como string vazia; `CRIPTO` é o marcador literal observado, enquanto a razão semântica para reutilizá-lo nesses dois contextos ainda não está fechada.

### Próximas pendências

1. Rastrear quem inicializa `[0x004DC0C4]` no Sorteio para fechar a escolha `LOTO`/`LOTOMANIA`.
2. Comparar as transformações CRIPTO do Sorteio e AlteraConfig em nível de bytes/code page, sem expor valores padrão de credenciais.
3. Continuar a busca de consumidores do mapa `0x0040E038` e dos quatro parâmetros extras; não inferir que o array é o mecanismo de integração da conexão.
4. Resolver a semântica do marcador `CRIPTO` em `frmVBGuard` e o campo `+0x34` com rastreamento do chamador `SetProgrammerData`.


## Sincronização cruzada com a publicação `main` e revisão 11 (2026-12-17)

### Proveniência da publicação principal

A branch `main` aponta para `6d71e2628338a35b9429853f365157162c76d6c9`, uma publicação inicial sem pais que acrescentou o diretório `Sorteio/` com o pacote de instalação e a listagem VB Decompiler 8.3.538. O executável `Sorteio/Sorteio.exe` tem 909.312 bytes e blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, idêntico ao executável já analisado em `decompiler/sorteio_original/Sorteio.exe`. Portanto, a nova publicação fornece uma segunda proveniência do mesmo binário, não uma nova versão do executável. A branch de trabalho `decompiler` permanece separada e não foi substituída por `main`.

A listagem independente `Sorteio/decompile/Sorteio.bas` (blob Git `633dd994a7db6d281533b3d517be53262a5ba8e3`, 24.574 linhas; cabeçalho identifica VB Decompiler 8.3.538) contém a rotina `basRotinasBingo.Proc_5_0_485DD0`, com handler `IniVarConexao` em `0x00486C12`, e reproduz as leituras/gravações das cinco chaves de conexão. Também confirma `GetSetting("META.INI", ..., "Cliente", ...)` em `0x00483948` e o uso de `CRIPTO` em `basSenhaMes` e `Rotinas`. Essa listagem é uma segunda representação descompilada do mesmo PE; não é fonte VB6 original.

### Namespace comum LOTO/LOTOMANIA — revisão 11

O readback da revisão 11 (`decompiler/33_ALTERACONFIG/MARCO05_REV11_READBACK.md`) refina o namespace da aplicação:
- No AlteraConfig, o seletor `rtcImmediateIf` (ordinal 681) escolhe entre `LOTO` e `LOTOMANIA`. Os endereços de seleção/armazenamento são `0x0040734D`/`0x00407362` no fluxo de gravação e `0x00408CE9`/`0x00408CFE` no fluxo de leitura.
- A revisão identificou 20 chamadas `Conexao`/`EMail` com carregamento explícito do AppName por locais; portanto, não se deve generalizar um único namespace constante para todos os fluxos.
- No Sorteio, `[0x004DC0C4]` é testado em `0x00485E8D`; quando vazio, o ramo atribui `LOTO` em `0x00485EBF`. O valor pode ter sido fornecido por outro caminho antes da rotina. O resultado é um namespace comum condicional, não prova do conteúdo real do Registro nem de todos os caminhos de inicialização.
- A revisão 11 também confirmou o default `dbBINGO` para `Nm_Database` em `0x00408E03`.

A conclusão segura é: AlteraConfig e Sorteio implementam persistência compatível na seção `Conexao`, com AppName de produto selecionado/propagado. O namespace efetivamente usado em uma execução específica depende do estado de seleção e do fluxo de inicialização.

### Limites ADO e execução

A revisão 11 identificou `ConnectionString` no slot +24, `Open` no slot +50 com três BSTRs vazios e `Options=-1`, e leitura de `State` no slot +88 com teste de zero. Esses contratos são compatíveis com ADO 2.5. Isso demonstra a preparação/abertura condicional de objeto de conexão no fluxo analisado, mas não demonstra conexão real a servidor, execução de SQL, gravação em banco ou equivalência funcional. `live_sql_verified=false` e `semantic_equivalence=false` permanecem.

### Integridade da revisão 11

O readback registrado reporta CI 30 PASS (runs `49391678673`, `49391678352`, `49391678554`), artefato `16808548871` validado por SHA-256/CRC/conteúdo, e quatro ZIPs de origem com manifestos verificados localmente. A revisão 11 registra `local_original_bytes_verified=false`; logo, não atribuir à validação local a montagem/verificação integral dos bytes originais do PE. Os callbacks de unwind tiveram 259 instruções/742 bytes examinados e delta normal de pilha zero dentro das premissas documentadas; isso não prova todos os caminhos excepcionais/interprocedurais.

### Estado após sincronização

- Consumidor de conexão via Registro: comprovado.
- Namespace compartilhado: comprovado como condicional, seleção de cada execução ainda dependente do fluxo.
- Segunda proveniência do Sorteio.exe: confirmada pelo blob idêntico.
- Segunda listagem descompilada: disponível e coerente; não é fonte VB6 original.
- Array global `0x0040E038`: consumidor não confirmado.
- SQL ao vivo e equivalência semântica: não verificados.


## Revisão adicional do namespace e CRIPTO no Sorteio.bas (VB Decompiler 8.3.538)

### Limite mais preciso de `0x004DC0C4`

A varredura integral da listagem independente `Sorteio/decompile/Sorteio.bas` encontrou 17 referências textuais ao global `0x004DC0C4`, todas concentradas em `Proc_5_0_485DD0`. A única atribuição explícita identificada é o fallback `"LOTO"` em `0x00485EBF), condicionado ao resultado vazio de `Trim` em `0x00485E8D`. A listagem não contém literal `LOTOMANIA` nem outra atribuição explícita a esse global. Portanto, a conclusão anterior deve ser estreitada: a rotina tem fallback para LOTO; a propagação de LOTOMANIA para esse binário não foi demonstrada. Escritas indiretas/externas ou outro executável/variante não estão excluídos. A compatibilidade AlteraConfig↔Sorteio está demonstrada para o AppName efetivamente compartilhado, mas não se deve declarar que este Sorteio seleciona LOTOMANIA sem evidência adicional.

### Duas rotinas XOR no Sorteio

A nova listagem identifica dois corpos distintos com nome de erro `CRIPTO`:
- `basSenhaMes.Proc_8_1_48D1E0`: argumento de chave opcional; quando omitido, define `CCLSW`; percorre a string, obtém o caractere de entrada com `Asc(Mid$...)`, aplica XOR com o caractere cíclico da chave e produz o caractere via `Chr`. Não há etapa hex explícita nesse corpo.
- `Rotinas.Proc_14_15_4AE070`: contém o mesmo núcleo XOR com chave opcional `CCLSW`, mas também tem etapas condicionais de conversão hexadecimal: `arg_1C` controla a conversão de pares hex de entrada para caracteres antes do XOR; `arg_20` controla a conversão da saída para representação hexadecimal depois do XOR. As condições e os loops são observáveis no fluxo `0x004AE0E9–0x004AE2A5`, `0x004AE35A–0x004AE4DA` e `0x004AE4E7–0x004AE6A7`.
- `IniVarConexao` chama `Proc_14_15_4AE070` em vários pontos para transformar valores usados na composição da conexão. Isso não autoriza assumir que cada chamada está no modo simples: os valores efetivos dos argumentos/flags precisam ser reconstruídos nos call-sites.

A função `frmConfigura.CRIPTO` do AlteraConfig também é XOR repetido por chave ANSI `CCLSW`, mas usa conversões explícitas `rtcAnsiValueBstr`/`rtcVarBstrFromAnsi`. A rotina de `basSenhaMes` usa `Asc`/`Chr`; a de `Rotinas` acrescenta conversão hexadecimal opcional. Há equivalência algorítmica provável no núcleo XOR, não equivalência byte a byte certificada. Ainda faltam os valores concretos dos flags em cada call-site, a semântica da code page do runtime distribuído e testes de bytes acima de `0x7F`.

### Leitura de metadado META.INI no Sorteio

A rotina `RotinasSQL.Proc_3_2_483880` contém em `0x00483948` uma chamada `GetSetting("META.INI", ..., "Cliente", ...)`. O primeiro argumento literal confirma `META.INI` como AppName de Registro também no Sorteio; a expressão descompilada para o argumento de seção não está resolvida com confiança e permanece pendente. A listagem não contém chave literal `CopyRight` nem uma leitura confirmada da chave `Sistema`; as ocorrências de “Sistema” são mensagens/strings gerais. Logo, ainda não há prova de que o Sorteio consuma todos os metadados `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema` gravados pelo AlteraConfig.

### Ajuste das pendências

1. Determinar se e como o AppName do Sorteio pode ser inicializado com algo diferente de `LOTO`; rastrear chamadas indiretas e verificar variantes de executável.
2. Decodificar os argumentos/flags dos call-sites de `Proc_14_15_4AE070` em `IniVarConexao`; classificar cada chamada como XOR simples, hex-decode + XOR ou XOR + hex-encode.
3. Resolver a expressão do argumento Section em `GetSetting("META.INI", ..., "Cliente", ...)` e procurar consumidores dos demais metadados.
4. Comparar `basSenhaMes.Proc_8_1_48D1E0`, `Rotinas.Proc_14_15_4AE070` e `frmConfigura.CRIPTO` com teste controlado de code page/bytes, sem credenciais reais.


### ABI observada das duas rotinas CRIPTO no Sorteio

A inspeção estática dos bytes do mesmo PE `Sorteio.exe` (blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`) acrescenta limites de ABI:
- `basSenhaMes.Proc_8_1_48D1E0` termina com `ret 8` em `0x0048D720`, limpando 8 bytes de argumentos na pilha.
- `Rotinas.Proc_14_15_4AE070` termina com `ret 1Ch` em `0x004AE97F`, limpando 28 bytes (sete palavras de 32 bits) na pilha.
- A segunda rotina lê `arg_1C` e `arg_20` como condições que governam as etapas hexadecimais. Como a listagem de alto nível resume várias chamadas como expressões com poucos argumentos, não é seguro deduzir os flags apenas pelo texto `Proc_004AE070(...)`. É necessário reconstruir o layout completo dos sete argumentos e a convenção de chamada em cada site.

Isso refina a comparação anterior: `Proc_8_1_48D1E0` é um XOR simples com duas palavras de argumento; `Proc_14_15_4AE070` é uma rotina com contrato de sete argumentos e modos adicionais. Os modos efetivos usados na inicialização de conexão continuam pendentes até a análise de pilha/call-site.


### Resolução dos flags de CRIPTO nos oito call-sites de IniVarConexao

A reconstrução da pilha nos oito call-sites de `Proc_14_15_4AE070` fecha os dois flags que estavam pendentes:
- Sites: `0x004861C5`, `0x0048622A`, `0x00486643`, `0x004866B7`, `0x00486863`, `0x00486A5D`, `0x00486B85`, `0x00486BEC`.
- Em cada site, a sequência prepara dois argumentos DWORD zero (`push 0`, `push 0)), reserva 16 bytes para quatro DWORDs de argumentos Variant, preenche esse bloco e empilha o último argumento antes da chamada.
- O callee testa `arg_1C` em `0x004AE0E3–0x004AE0E9` para a etapa de decodificação hexadecimal e `arg_20` em `0x004AE4E7` para a etapa de codificação hexadecimal. O epílogo `ret 1Ch` em `0x004AE97F` confirma a limpeza de sete DWORDs; os dois zeros ocupam as posições finais desses sete argumentos. Nos sites que também deixam um DWORD anterior na pilha, esse DWORD está além dos sete argumentos limpos pelo callee.
- Resultado: nos oito call-sites de `IniVarConexao`, `arg_1C=0` e `arg_20=0`; as etapas hexadecimais são ignoradas. Esses usos executam o modo XOR sem pré-decodificação nem pós-codificação hexadecimal.

Isso fecha o modo de transformação empregado na inicialização de conexão. Ainda não certifica equivalência byte a byte com `frmConfigura.CRIPTO`: a rotina de AlteraConfig usa conversões ANSI explícitas, enquanto Sorteio usa `Asc`/`Chr`; falta reproduzir o mesmo runtime/code page e validar entradas com acentos e bytes acima de `0x7F`.


### Proveniência da seção META.INI/Cliente — incompatibilidade encontrada

A referência de seção do Sorteio foi resolvida pela cadeia de dados:
- `RotinasSQL.Proc_3_2_483880` recebe três argumentos; o chamador em `0x004AD874` invoca a rotina com `("BINGO", "BINGO", "SORTEIO")`.
- Dentro da rotina, em `0x00483934–0x00483948`, o primeiro argumento é dereferenciado e passado como segundo parâmetro de `GetSetting`. O primeiro parâmetro é o AppName literal `META.INI`; a chave é `Cliente`.
- Assim, a leitura observada é `GetSetting("META.INI", "BINGO", "Cliente", ...)`, isto é, seção `BINGO`, não seção `LOTO`.

Já o `cmdOk_Click` do AlteraConfig chama `rtcSaveSetting` quatro vezes com AppName `META.INI` e seção literal `LOTO` para as chaves `Cd_Cliente`, `Cliente`, `CopyRight` e `Sistema` (call-sites `0x00407C7B–0x00407CF6` e `0x00407D1C–0x00407D97`). Portanto, a chave `Cliente` gravada pelo AlteraConfig em `META.INI\LOTO` não corresponde à chave lida pelo Sorteio em `META.INI\BINGO`. A integração desses metadados entre os dois binários **não está comprovada e, para esse par de seção/chave, há incompatibilidade literal de seção**.

Não inferir que os metadados `Cd_Cliente`, `CopyRight` ou `Sistema` são consumidos pelo Sorteio: a listagem independente só confirma a leitura de `Cliente` na seção `BINGO`. Investigar se há outro produtor de `META.INI\BINGO`, outro caminho de configuração, ou se a divergência representa versões/produtos diferentes.


### Varredura de fontes recuperados após identificar META.INI/BINGO

A listagem `decompiler/02_CODIGO_RECUPERADO/RotinasSQL.bas` confirma o fluxo: `arg_8` é dereferenciado em `0x00483934–0x00483937` e passado como Section à chamada `rtcGetSetting` em `0x0048393D`. O caller `0x004AD874` fornece `"BINGO"` como primeiro argumento. A rotina compara o resultado com `META_SISTEMAS` em `0x0048394F–0x00483954`.

A varredura cruzada de fontes selecionados (`Rotinas.bas`, `RotinasSQL.bas`, `basRotinasBingo.bas`, `basSORTEIO.bas`, `basSenhaMes.bas`, `frmFundo.frm`, `frmSelecConfig.frm`, inicialização e módulos de metadados/configuração recuperados) encontrou a leitura META.INI/Cliente em `RotinasSQL.bas`, mas não encontrou um `SaveSetting` correspondente em Section `BINGO`. Isso não prova ausência em todo o executável ou em fontes não recuperados; delimita a busca aos módulos efetivamente examinados.


## Correção de proveniência e semântica do Registro — REV15 (2026-12-17)

Correção obrigatória: decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/meta.ini é um arquivo auxiliar criado artificialmente durante a reconstrução. Não é o INI original do produto e não constitui evidência de configuração em runtime. Não utilizar qualquer conteúdo desse arquivo para inferir servidor, banco, usuário, senha ou StrConexao. As chamadas rtcGetSetting/rtcSaveSetting observadas correspondem ao Registro do Windows; não foi demonstrado acesso ao arquivo físico.

A ordem VB6 é SaveSetting(AppName, Section, Key, Setting). Os call-sites 0x00407C7B–0x00407CF6 e 0x00407D1C–0x00407D97 gravam AppName=META.INI, Section=LOTO, e as chaves Cd_Cliente, Cliente, CopyRight, Sistema. Portanto, o ramo correto é HKCU\\Software\\VB and VBA Program Settings\\META.INI\\LOTO, e não quatro seções independentes.

O Sorteio, em RotinasSQL.Proc_3_2_483880, executa GetSetting("META.INI", arg_8, "Cliente", ...); o caller 0x004AD874 fornece BINGO como arg_8. A leitura é AppName=META.INI, Section=BINGO, Key=Cliente. Há divergência literal entre a gravação observada no AlteraConfig (META.INI/LOTO/Cliente) e a leitura observada no Sorteio (META.INI/BINGO/Cliente). O produtor de META.INI/BINGO/Cliente não foi localizado no escopo examinado.

A leitura ampliada de basRotinasBingo.Proc_5_0_485DD0 (IniVarConexao) confirma que o global 0x004DC0C4 é aparado e recebe LOTO se vazio; o valor é usado como AppName para GetSetting/SaveSetting. A rotina lê Conexao/User, Password, Nm_Server, Nm_Database, StrConexao; preenche e persiste defaults quando vazios (Nm_Server=sqlBINGO, Nm_Database=dbBINGO), monta uma string ODBC SQL Server com server, UID, PWD, database e persiste StrConexao. Os valores sensíveis e a string completa foram omitidos. O uso de CRIPTO em UID/PWD é evidência de transformação reversível, não de segurança criptográfica moderna. A rotina não prova conexão SQL bem-sucedida.

Consulte decompiler/33_ALTERACONFIG/REV15_REGISTRO_INIVARCONEXAO.md e CONTINUIDADE_2026-12-17.md para o readback detalhado, escopo e pendências. Este adendo prevalece sobre descrições anteriores deste arquivo que tratem o meta.ini auxiliar como arquivo do produto ou que interpretem Cliente, CopyRight e Sistema como seções em vez de chaves.
