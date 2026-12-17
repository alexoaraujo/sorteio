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

A rotina auxiliar iniciada em `0x00408BA0` (listada como `Proc_0_5_408BA0`) contém chamadas `rtcGetSetting` para `Nm_Server`, `Nm_Database`, `User` e `Password`, na seção `Conexao`. Antes das leituras, a listagem inicializa valores padrão para servidor, banco e usuário. O conteúdo de senha presente na listagem foi deliberadamente omitido deste relatório por segurança.

Isso confirma leitura do Registro pelo runtime VB6. Não foi encontrada, nos trechos analisados, chamada a API de leitura/gravação de arquivo INI nem prova de que o aplicativo abra `META.INI` no sistema de arquivos.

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

A função pública `CRIPTO(s, xave)` começa em `0x0040A5B0`. A listagem demonstra processamento caractere a caractere, operações sobre valores ANSI e XOR, além de lógica de comprimento/argumentos opcionais. A rotina usa a constante textual `CCLSW` no fluxo de inicialização. Ainda não foi certificada uma tradução VB6 equivalente; não substituir por algoritmo presumido.

## Limitações e próximos passos

- Recuperar CFGs integrais de `Form_Load`, `cmdOk_Click`, `CRIPTO` e `Proc_0_5_408BA0`.
- Nomear `Proc_0_5_408BA0` somente após rastrear referências cruzadas e confirmar sua finalidade; não atribuir automaticamente o nome `RecuperaRegistro`.
- Decodificar os argumentos completos de `rtcSaveSetting`/ `rtcGetSetting` para fechar o mapa de chaves, inclusive `EMail`.
- Analisar `meta.ini` sem publicar credenciais.
- Verificar o executável original por hashes, imports, recursos e strings e correlacionar os endereços com a listagem.
- Reconstituir os formulários em sintaxe VB6 e testar compilação em ambiente VB6 compatível.
- Comparar comportamento com o binário original antes de declarar equivalência.

## Conclusão

A persistência principal de conexão está comprovadamente no Registro em `HKCU\Software\VB and VBA Program Settings\AlteraConfig\Conexao`. O literal `META.INI` também é usado como nome de aplicação em chamadas `SaveSetting`, gerando outra árvore sob `HKCU\Software\VB and VBA Program Settings\META.INI`. Existe também um arquivo físico `meta.ini` no diretório do projeto, com seção `[Conexao]` e chaves `Nm_Server`, `Nm_Database`, `User`, `Password` e `StrConexao`. Entretanto, a rotina de configuração examinada persiste essas mesmas chaves via `rtcSaveSetting`; ainda não foi provado que esse arquivo físico seja aberto ou consumido pelo executável. O código-fonte VB6 original e a recompilação equivalente permanecem pendentes.
