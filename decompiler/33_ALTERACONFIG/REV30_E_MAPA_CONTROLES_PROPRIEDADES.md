# REV30-E — mapa de getters de controles e propriedades Text

Data: 2026-12-17  
Branch: `decompiler`  
Fonte primária: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`  
Blob: `e65476180c7f320999b7c5a81c7363555dad4e5c`.

## 1. Resultado

Foi possível resolver os getters de controle utilizados por `cmdOk_Click` e `RecuperaRegistro`, correlacionando três evidências independentes:

1. getter virtual da instância `frmConfigura` (slot +0xNNN);
2. propriedade Text do objeto de controle retornado (getter +0xA0 / setter +0xA4);
3. chave literal usada pelo `rtcSaveSetting` ou `rtcGetSetting`, e/ou campo interno da instância alimentado.

A conclusão é válida para esta classe e esta build. Os slots não devem ser generalizados para outras classes.

## 2. Semântica dos slots de propriedade do controle

| Slot COM do controle | Operação | Evidência |
|---:|---|---|
| +0xA0 | Getter da propriedade Text | cmdOk_Click lê Text antes de rtcSaveSetting; RecuperaRegistro lê/usa Text no caminho de UI |
| +0xA4 | Setter da propriedade Text | RecuperaRegistro passa valor recuperado/ofuscado ao método +0xA4 |

Os offsets +0xA0 e +0xA4 pertencem à interface do objeto de controle retornado, não à vtable de frmConfigura.

## 3. Mapa resolvido — controles de conexão

| Getter frmConfigura | Call-site cmdOk_Click | Campo interno | Chave Registro | Controle visual | Operação |
|---:|---:|---:|---|---|---|
| +0x340 | 0040746D | +0x3C | User | txtUsuario | lê Text, aplica CRIPTO e persiste |
| +0x33C | 004075A6 | +0x40 | Password | txtSenha | lê Text, aplica CRIPTO e persiste |
| +0x344 | 004076D1 | +0x34 | Nm_Server | txtNm_Server | lê Text e usa na substituição/persistência |
| +0x348 | 004077A3 | +0x38 | Nm_Database | txtNm_Database | lê Text e usa na substituição/persistência |

Evidência de atribuição inversa em `RecuperaRegistro`:
- +0x344 recebe campo interno +0x34 via setter Text +0xA4 em `00409AFA`;
- +0x348 recebe +0x38 via setter Text +0xA4 em `00409B87`;
- +0x340 recebe o resultado CRIPTO do campo +0x3C via setter Text +0xA4 em `00409C79`;
- +0x33C recebe o resultado CRIPTO do campo +0x40 via setter Text +0xA4 em `00409D7D`.

Isso fecha o mapeamento bidirecional dos quatro controles de conexão.

## 4. Mapa resolvido — controles de e-mail

| Getter frmConfigura | Call-site cmdOk_Click | Chave Registro | Controle visual | Confirmação |
|---:|---:|---|---|---|
| +0x320 | 00407DAD | FromName | txtEMailFromName | getter + Text + SaveSetting |
| +0x31C | 00407E58 | FromAddress | txtEMailFromAddress | getter + Text + SaveSetting |
| +0x324 | 00407F03 | RemoteHost | txtEMailRemoteHost | getter + Text + SaveSetting |
| +0x308 | 00407FAE | HTM | txtHTM | getter + Text + SaveSetting |
| +0x30C | 00408059 | TXT | txt | getter + Text + SaveSetting |

O controle correspondente à chave TXT tem nome recuperado `txt`, não `txtTXT`. Não renomear no projeto reconstruído sem criar uma camada de alias que preserve a identidade original.

## 5. Slot de seleção e controles OptionButton

| Getter | Uso | Controle |
|---:|---|---|
| +0x300 | obtém objeto OptionButton; propriedade +0xE0 consultada para escolher AppName | seleção LOTO/LOTOMANIA |

A evidência disponível confirma a consulta de um objeto de seleção e a escolha de AppName. A correspondência individual do getter +0x300 com `optLoto` ou `optLotoMania` deve ser mantida com cautela: o objeto é usado para obter o estado booleano e a listagem do evento de seleção separa o clique, mas a tabela de membros ainda deve ser conferida para determinar qual OptionButton está diretamente exposto nesse slot. O estado visual inicial `optLoto.Value=255` é evidência separada do recurso do formulário.

## 6. Matriz consolidada de controle, campo e Registro

| Controle | Campo VB interno | Tipo runtime | AppName | Section | Key | Leitura | Gravação |
|---|---|---|---|---|---|---|---|
| txtNm_Server | +0x34 | BSTR | LOTO/LOTOMANIA | Conexao | Nm_Server | 00408D83 | 00407A30 |
| txtNm_Database | +0x38 | BSTR | LOTO/LOTOMANIA | Conexao | Nm_Database | 00408E03 | 00407ADB |
| txtUsuario | +0x3C | BSTR | LOTO/LOTOMANIA | Conexao | User | 00408EF6 | 00407B0F |
| txtSenha | +0x40 | BSTR | LOTO/LOTOMANIA | Conexao | Password | 00409006 | 00407B31 |
| StrConexao (sem TextBox) | +0x44 | BSTR | LOTO/LOTOMANIA | Conexao | StrConexao | 004090A3 | 00407B53 |
| txtEMailFromName | membro/controle | objeto COM | LOTO/LOTOMANIA | EMail | FromName | 00409E57 | 00407E30 |
| txtEMailFromAddress | membro/controle | objeto COM | LOTO/LOTOMANIA | EMail | FromAddress | 00409F49 | 00407EDB |
| txtEMailRemoteHost | membro/controle | objeto COM | LOTO/LOTOMANIA | EMail | RemoteHost | 0040A03B | 00407F86 |
| txtHTM | membro/controle | objeto COM | LOTO/LOTOMANIA | EMail | HTM | 0040A12D | 00408031 |
| txt | membro/controle | objeto COM | LOTO/LOTOMANIA | EMail | TXT | 0040A21F | 004080DC |

Os campos de e-mail são obtidos como objetos por getters da instância; não há evidência suficiente para atribuir-lhes offsets internos contíguos equivalentes a +0x34..+0x44. Por isso, a tabela não inventa offsets.

## 7. Limites e correções

- +0xA0 e +0xA4 são slots do objeto de controle; não slots de frmConfigura.
- +0x340 / +0x33C foram desambiguados pela sequência CRIPTO e pelos campos +0x3C / +0x40.
- +0x344 / +0x348 foram desambiguados pelos campos +0x34 / +0x38 e pelas substituições [Nm_Server] / [Nm_Database].
- Os cinco getters de e-mail foram ligados às chaves pelo bloco de SaveSetting e aos nomes visuais pelo recurso .frm.
- O getter +0x300 permanece com identidade individual do OptionButton não resolvida neste marco.
- A leitura de META.INI/Cd_Cliente não representa controle de entrada; é um dado de metadado.
- O mapa é reconstrução estática; não foi validado por instrumentação em runtime.

## 8. Estado

- REV30-E conexão: **RESOLVIDO ESTATICAMENTE**.
- REV30-E e-mail: **RESOLVIDO ESTATICAMENTE**.
- Propriedade Text COM: **GET/PUT MAPEADOS**.
- Slot +0x300 / identidade do OptionButton: **PENDENTE**.
- Equivalência runtime: **NÃO TESTADA**.

## 9. Próxima etapa

REV30-F: examinar o corpo em VA `0x0040B130` e determinar se é rotina de metadados, enumerador de membros/descritores, ou infraestrutura auxiliar. A identificação deve partir de seus chamadores, parâmetros, leituras de estrutura e efeitos observáveis, não do nome provisório.
