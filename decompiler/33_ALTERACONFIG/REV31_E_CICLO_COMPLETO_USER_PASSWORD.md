# REV31-E — fechamento do ciclo User/Password e correção REV31-D

Data: 2026-12-17  
Branch: `decompiler`  
Fonte: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`.

## 1. Ciclo completo confirmado

A leitura adicional de `00409A32–00409DCD` fecha o trecho que faltava no relatório REV31-D: após recuperar User e Password do Registro, o método chama novamente `CRIPTO` antes de atribuir os valores às caixas de texto.

### Gravação — cmdOk_Click

1. Lê o texto de `txtUsuario`.
2. Chama CRIPTO com o argumento opcional de chave ausente (default `CCLSW`).
3. Copia o retorno para o campo interno +0x3C.
4. Lê `txtSenha`.
5. Chama CRIPTO com o argumento opcional de chave ausente.
6. Copia o retorno para +0x40.
7. Grava +0x3C como `User` e +0x40 como `Password` na seção `Conexao`.

Call-sites CRIPTO: `00407512` e `0040764B`.  
Call-sites SaveSetting: `00407B0F` e `00407B31`.

### Recuperação — RecuperaRegistro

1. Calcula os defaults de User e Password chamando CRIPTO nos valores padrão, com chave opcional ausente.
2. Executa `GetSetting` para `User` e `Password`.
3. Copia os valores recuperados para os campos +0x3C e +0x40.
4. Obtém o controle `txtUsuario` e chama CRIPTO sobre +0x3C, com chave opcional ausente.
5. Atribui o retorno à propriedade Text do controle por setter COM `+0xA4`.
6. Repete o mesmo processo para +0x40 e `txtSenha`.

Call-sites CRIPTO de defaults: `00408E63`, `00408F73`.  
Call-sites CRIPTO para apresentação: `00409C24`, `00409D28`.  
Setters Text: `00409C79`, `00409D7D`.

## 2. Conclusão semântica

A função XOR é usada simetricamente:
- ao gravar: transforma o texto digitado antes de persistir;
- ao recuperar: transforma novamente o valor armazenado antes de apresentá-lo.

Como XOR com a mesma sequência de bytes é reversível, o ciclo é consistente com a mesma chave padrão. A função de recuperação também aplica CRIPTO aos defaults produzidos antes de `GetSetting`, e aplica CRIPTO ao valor efetivamente retornado antes de exibir.

Não há evidência nos call-sites de chaves diferentes para User e Password. Os argumentos opcionais estão marcados como ausentes nos quatro fluxos, então todos usam `CCLSW`.

## 3. Correção explícita do relatório REV31-D

A parte de REV31-D que classificava a representação exibida após recuperação como pendente foi superada por esta análise. O fluxo completo está agora confirmado estaticamente. Os valores literais usados como defaults de User/Password não são chaves distintas; são defaults de entrada para CRIPTO.

## 4. Mapa final do ciclo

| Dado | Operação | Evidência |
|---|---|---|
| Texto digitado em txtUsuario | CRIPTO (CCLSW) | `00407512` |
| Retorno | campo +0x3C | `00407554` |
| Campo +0x3C | SaveSetting User | `00407B0F` |
| GetSetting User | campo +0x3C | `00408EF6`, `00408F0F` |
| Campo +0x3C | CRIPTO (CCLSW) | `00409C24` |
| Retorno | Text de txtUsuario | `00409C79` |
| Texto digitado em txtSenha | CRIPTO (CCLSW) | `0040764B` |
| Retorno | campo +0x40 | `00407696` |
| Campo +0x40 | SaveSetting Password | `00407B31` |
| GetSetting Password | campo +0x40 | `00409006`, `0040901F` |
| Campo +0x40 | CRIPTO (CCLSW) | `00409D28` |
| Retorno | Text de txtSenha | `00409D7D` |

## 5. Estado

| Item | Estado |
|---|---|
| XOR ANSI com chave repetida | **CONFIRMADO ESTATICAMENTE** |
| Chave padrão CCLSW nos fluxos | **CONFIRMADO** |
| Transformação antes de SaveSetting | **CONFIRMADA** |
| Transformação após GetSetting | **CONFIRMADA** |
| Exibição de valores recuperados em TextBoxes | **CONFIRMADA** |
| User/Password persistidos transformados | **CONFIRMADO** |
| Equivalência runtime para ANSI estendido | **PENDENTE DE TESTE** |
