# REV31-D — chamadas CRIPTO nos fluxos de gravação e recuperação

Data: 2026-12-17  
Branch: `decompiler`  
Fonte: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`.

## 1. Correção necessária da interpretação anterior

As strings literais encontradas antes de `rtcGetSetting` para User e Password **não são as chaves de CRIPTO**. São valores padrão (defaults) passados como primeiro argumento à função. O segundo argumento é um Variant marcado como argumento ausente, portanto CRIPTO aplica sua chave padrão `CCLSW`.

A chamada de recuperação em `00408E63` prepara o default de User; a chamada em `00408F73` prepara o default de Password. Ambas são chamadas com o argumento opcional ausente. Os literais originais não são reproduzidos neste relatório.

## 2. Chamadas no cmdOk_Click

O evento `cmdOk_Click` executa CRIPTO duas vezes antes de gravar as chaves de conexão:

| Campo de entrada | Chamada CRIPTO | Resultado transferido |
|---|---:|---|
| TextBox `txtUsuario` | `00407512` | retorno copiado para campo +0x3C |
| TextBox `txtSenha` | `0040764B` | retorno copiado para campo +0x40 |

Em ambas:
- primeiro argumento é o texto lido do controle;
- segundo argumento é um Variant com estado `VT_ERROR / DISP_E_PARAMNOTFOUND` (argumento opcional ausente);
- portanto, a rotina aplica a chave padrão `CCLSW`.

Na sequência, `rtcSaveSetting` grava os campos +0x3C e +0x40 como `User` e `Password` na seção `Conexao` (`00407B0F` e `00407B31`).

## 3. Chamadas em RecuperaRegistro

Antes das consultas ao Registro, a rotina prepara os valores padrão para User e Password chamando CRIPTO com:
- primeiro argumento: literal default do usuário/senha;
- segundo argumento: Variant opcional ausente;
- resultado: string transformada por CRIPTO, usada como default de `rtcGetSetting`.

Call-sites:
- User: `00408E63`;
- Password: `00408F73`.

As chamadas a `rtcGetSetting` ocorrem em `00408EF6` e `00409006`, respectivamente. O valor retornado é copiado para os campos +0x3C e +0x40.

## 4. Questão semântica ainda aberta

A listagem mostra a transformação aplicada aos valores lidos dos controles antes da gravação e aos valores default antes de `GetSetting`. O trecho recuperado não demonstra uma chamada CRIPTO adicional sobre o valor efetivamente retornado por `GetSetting` antes da cópia para +0x3C/+0x40.

Assim, não concluir apenas com base nos nomes “criptografar/descriptografar” qual representação é exibida na interface em todos os caminhos. Para fechar a semântica, é necessário:
1. seguir as atribuições dos campos +0x3C/+0x40 aos controles durante `RecuperaRegistro`;
2. verificar se existe transformação em setter/rotina auxiliar ou em outro evento;
3. comparar o comportamento do executável em ambiente isolado com um perfil de Registro descartável.

Não presumir que o comportamento é uma criptografia convencional. CRIPTO é simétrica como XOR, mas o sentido funcional em cada fluxo depende dos dados e da sequência de atribuições.

## 5. Persistência efetiva do cmdOk_Click

Depois das transformações, grava:
- `Nm_Server` → `Conexao`;
- `Nm_Database` → `Conexao`;
- `User` → `Conexao`;
- `Password` → `Conexao`;
- `StrConexao` → `Conexao`.

O AppName é a variável de perfil `var_24`, calculada anteriormente no evento. A seleção de perfil no caminho de recuperação escolhe LOTO/LOTOMANIA conforme o valor do OptionButton.

## 6. Estado

| Item | Estado |
|---|---|
| CRIPTO em cmdOk para txtUsuario/txtSenha | **CONFIRMADO** |
| Argumento opcional ausente nesses call-sites | **CONFIRMADO** |
| Uso da chave padrão CCLSW | **CONFIRMADO** |
| Valores transformados gravados em User/Password | **CONFIRMADO** |
| CRIPTO para gerar defaults de GetSetting | **CONFIRMADO** |
| Chaves literais diferentes por campo | **REFUTADO** |
| Representação efetiva exibida após recuperação | **PENDENTE** |
| Equivalência de ponta a ponta | **NÃO TESTADA** |
