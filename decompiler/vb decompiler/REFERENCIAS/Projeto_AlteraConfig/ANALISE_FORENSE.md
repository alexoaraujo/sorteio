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

A ordem e o comportamento de erro precisam ser validados por reconstrução do CFG completo; a lista acima é um resumo do fluxo identificado, não uma implementação substituta.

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

A persistência principal da conexão está comprovadamente no Registro em `HKCU\\Software\\VB and VBA Program Settings\\LOTO\\Conexao` ou `HKCU\\Software\\VB and VBA Program Settings\\LOTOMANIA\\Conexao`, conforme o produto selecionado. O literal `META.INI` também é usado como nome de aplicação em chamadas `SaveSetting`, gerando árvores distintas sob `HKCU\\Software\\VB and VBA Program Settings\\META.INI`. Existe ainda um arquivo físico `meta.ini` no diretório do projeto, com seção `[Conexao]` e chaves `Nm_Server`, `Nm_Database`, `User`, `Password` e `StrConexao`; porém, não foi provado que o executável abra ou consuma esse arquivo. A rotina `Proc_0_5_408BA0` lê as cinco chaves da conexão no Registro, aplica defaults quando necessário e completa os marcadores do modelo `StrConexao`. A função `CRIPTO` foi reconstruída como XOR repetido por chave ANSI, com chave opcional padrão `CCLSW`; a identidade exata depende da code page. O código-fonte VB6 original e a recompilação equivalente permanecem pendentes.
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

### Evidências e limites desta etapa

- `Proc_0_5_408BA0`: VAs `0x00408BA0`–`0x0040A5A5`; chaves e `GetSetting` visíveis nas linhas 2842–3048.
- `CRIPTO`: VA `0x0040A5B0`; loop XOR visível nas linhas 2407–2542; default opcional `CCLSW` nas linhas 2407–2418.
- `cmdOk_Click`: VA `0x004071F0`; o mapeamento de persistência permanece sustentado pelas chamadas `rtcSaveSetting` analisadas anteriormente.
- Estes resultados são reconstrução comportamental a partir de assembly/listagem, não recuperação do texto-fonte original nem prova de compilação equivalente.
