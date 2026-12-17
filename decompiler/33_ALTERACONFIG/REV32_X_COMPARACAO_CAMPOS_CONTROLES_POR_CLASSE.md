# REV32-X — comparação dos campos da tabela de controles por classe

**Branch:** `decompiler`  
**Base:** `edadcc74b34709afdab6b36c3d1266533521954b` (REV32-W)  
**Fonte binária:** `AlteraConfig.exe`, blob `4d85f6841e39be69c224c310b01ce9cf9d3063e3`.  
**Preservação:** `modPersistencia.bas` e todos os artefatos originais permanecem intocados.

## 1. Método

Foram enumeradas as 25 entradas de `00402E08` a `004031B8`, stride `0x28`, e dereferenciados os nomes pelo campo `+0x18`. Para cada entrada foram comparados os dez dwords, agrupando-se por descritor de classe e nome.

## 2. Padrões por classe

O campo `+0x00` aponta para descritores distintos:
| Classe inferida pelo descritor/nome | Descritor | Exemplos |
|---|---:|---|
| Label | `00403E88` | Label3, Label2, Label9, Label5, Label6, Label7, Label8, Label4, Label1 |
| Frame | `00403F1C` | Frame2, Frame1, Frame3 |
| TextBox | `00403F48` | txtHTM, txtUsuario, txtSenha, txtNm_Server, txtNm_Database, txtEMailFromName, txtEMailRemoteHost, txtEMailFromAddress, txt |
| OptionButton | `00403F88` | optLoto, optLotoMania |
| Form | `00403FB8` | Form |
| CommandButton | `00403FF0` | cmdOk |

A classificação de classe é sustentada pelo nome e pelo descritor compartilhado entre registros da mesma classe.

## 3. Campos compartilhados e campos individuais

### 3.1 Campo +0x14

O dword em `+0x14` apresenta agrupamento por classe:
- Labels: `001F12B0`;
- Frames: `001F12C0`;
- TextBoxes: `001F12D0`;
- OptionButtons: `001F12E0`;
- Form: `001F12F0`;
- CommandButton: `001F1300`.

A repetição é confirmada nas entradas. A hipótese de que seja um identificador/tipo de estrutura auxiliar da classe é plausível, mas não se atribui significado de interface COM ou slot sem rastrear os consumidores.

### 3.2 Campo +0x10

O campo `+0x10` contém ponteiros distintos por entrada, por exemplo:
- `optLoto`: `004035A0`;
- `optLotoMania`: `00403788`;
- `txtUsuario`: `00403604`;
- `txtSenha`: `0040367C`;
- `cmdOk`: `00403864`.

Isso demonstra estruturas auxiliares individualizadas por controle. Seus layouts e consumidores permanecem pendentes.

### 3.3 Campo +0x24

Nas entradas 0 a 23, o campo `+0x24` percorre valores de `0x60` a `0xBC`, em passos de quatro bytes. O último registro (`txt`) tem um valor de ponteiro nessa posição, e não o mesmo padrão numérico.

A sequência sugere deslocamentos de armazenamento associados às entradas do formulário, mas não há prova suficiente para nomeá-los como offsets de campos VB ou como índices de accessor. Não confundir com os slots COM `+0x300` e `+0x304`.

## 4. Identificadores compostos

O campo `+0x04` repete o mesmo valor no campo `+0x1C` em quase todas as entradas. Exemplos:
- `optLoto`: `0x00030002`;
- `optLotoMania`: `0x00030001`;
- `txtUsuario`: `0x00030012`;
- `cmdOk`: `0x0003000F`.

A repetição entre `+0x04` e `+0x1C` é confirmada. A decomposição semântica dos bits ainda não foi estabelecida. Não usar os valores como índice de vtable sem uma rotina consumidora que demonstre essa interpretação.

## 5. Consequência para +0x300/+0x304

A tabela agora prova:
- os OptionButtons têm descritor de classe comum;
- cada um tem estrutura auxiliar individual;
- seus registros são entradas 10 e 14 da tabela;
- seus identificadores compostos são diferentes.

Ela ainda não prova qual slot de accessor retorna cada objeto. O fluxo funcional de `+0x300` continua associado ao controle cujo `Value` escolhe o perfil, e a associação nominal a `optLotoMania` continua inferência de alta confiança. `+0x304 → optLoto` permanece inferência.

## 6. Matriz de evidência

| Achado | Estado |
|---|---|
| Seis descritores/classes presentes | Confirmado por ponteiros e nomes |
| `+0x14` agrupado por classe | Confirmado como padrão de valores; semântica pendente |
| `+0x10` individualizado por controle | Confirmado como ponteiros distintos |
| `+0x04 = +0x1C` na maioria das entradas | Confirmado |
| Decomposição dos identificadores compostos | Pendente |
| `+0x24` como deslocamento de armazenamento | Inferência |
| `+0x300/+0x304` mapeados nominalmente | Pendente |

## 7. Próximo marco — REV32-Y

1. Inspecionar os blocos apontados por `+0x10` para OptionButtons, TextBoxes e CommandButton, comparando layout e referências cruzadas.
2. Rastrear o uso dos valores `001F12B0`–`001F1300` e determinar se são descritores de eventos, tipos de dados ou estruturas de binding.
3. Identificar consumidores dos campos `+0x24` e dos identificadores compostos sem presumir sua semântica.
4. Retomar a análise de `00404534` e dos slots COM de `Form_Load`; manter a coclass como pendente até evidência nominal.
5. Prosseguir na reconstrução dos procedimentos restantes e preservar `modPersistencia.bas`.
