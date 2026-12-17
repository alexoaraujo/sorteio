# REV32-Q — resolução de +0x704, mapa de controles, CRIPTO e metadados

Data: 2026-12-17  
Branch: decompiler  
Fonte binária: AlteraConfig.exe, Git blob 4d85f6841e39be69c224c310b01ce9cf9d3063e3  
Listagem: frmConfigura.frm, blob e65476180c7f320999b7c5a81c7363555dad4e5c  
Mapa de vtables: MARCO05_REV8_VTABLES.json, blob 120746ef4ca366516a8710ae873927d043bffc7c  
Mapa de controles: REV30_E_MAPA_CONTROLES_PROPRIEDADES.md, blob 4e70353fae7ed9771ebd0e0d6dfa4ff91b45fe10

## 1. Resultado principal — +0x704 resolvido por classe

A revisão do mapa de vtables e do binário resolve a pendência de +0x704. A conclusão do REV32-P de que o slot permanecia sem identidade em frmConfigura fica superada.

O valor decimal 1796 do slot corresponde ao deslocamento hexadecimal 0x704. O JSON de vtables registra o destino estático por tabela/classe:

| Classe/objeto | Slot | RVA do corpo | VA do corpo | Método/procedimento |
|---|---:|---:|---:|---|
| frmConfigura | +0x704 | 35744 | 00408BA0 | Proc_0_5_408BA0, funcionalmente RecuperaRegistro |
| frmVBGuard | +0x704 | 52864 | 0040CE80 | Proc_2_6_40CE80 |

A resolução não é global: o mesmo deslocamento em classes distintas leva a métodos distintos. Não aplicar a identidade de frmConfigura à instância frmVBGuard.

### Call-sites

| VA | Proprietário | Base/forma | Destino estático |
|---:|---|---|---|
| 004088F2 | frmConfigura.Form_Load | [edx+704h], self | 00408BA0 |
| 0040ABAB | frmConfigura.optLoto_Click | [eax+704h], self | 00408BA0 |
| 0040AEAB | frmConfigura.optLotoMania_Click | [eax+704h], self | 00408BA0 |
| 0040D299 | frmVBGuard.cmdAcao_Click | [eax+704h], self | 0040CE80 |

MARCO05_REV8_VTABLES.json contém classe da tabela, slot, bytes da chamada, RVA do corpo e destino estático. Para frmConfigura, os três call-sites têm static_target_rva=35744; para frmVBGuard, o call-site de cmdAcao_Click tem static_target_rva=52864.

**Conclusão confirmada estaticamente:** os três eventos de frmConfigura chamam RecuperaRegistro; o evento de ação do frmVBGuard chama Proc_2_6_40CE80. Captura dinâmica ainda pode validar identidade dos objetos e execução real, mas já não é bloqueadora para identificar esses destinos nesta build.

## 2. Mapa de métodos da classe frmConfigura

| Slot | Método | VA |
|---:|---|---:|
| +0x6F8 | CRIPTO | 0040A5B0 |
| +0x6FC | cmdOk_Click | 004071F0 |
| +0x700 | Form_Load | 00408430 |
| +0x704 | RecuperaRegistro | 00408BA0 |
| +0x708 | optLoto_Click | 0040AB30 |
| +0x70C | optLotoMania_Click | 0040AE30 |
| +0x710 | Proc_0_6_40B130, nome original não resolvido | 0040B130 |

A sequência +0x6F8 a +0x710 é específica da tabela frmConfigura. O método +0x710 continua sendo o produtor do array Variant de dez pares nome/referência a campo, publicado em 0040E038; nenhum consumidor direto foi confirmado na varredura estática.

## 3. Mapa bidirecional dos controles de conexão

Os slots +0xA0 e +0xA4 são getter/setter da propriedade Text do objeto de controle retornado; não pertencem à vtable principal do formulário.

| Getter no frmConfigura | Call-site cmdOk_Click | Campo interno | Chave | Controle visual | Transformação |
|---:|---:|---:|---|---|---|
| +0x340 | 0040746D | +0x3C | User | txtUsuario | CRIPTO antes de gravar |
| +0x33C | 004075A6 | +0x40 | Password | txtSenha | CRIPTO antes de gravar |
| +0x344 | 004076D1 | +0x34 | Nm_Server | txtNm_Server | Text direto |
| +0x348 | 004077A3 | +0x38 | Nm_Database | txtNm_Database | Text direto |

A sequência em cmdOk_Click é:
1. obtém o controle pelo getter de formulário;
2. lê Text pelo slot +0xA0 do controle;
3. para User e Password, chama CRIPTO via método de formulário +0x6F8;
4. grava o resultado no campo interno +0x3C ou +0x40;
5. usa esses campos na construção/substituição dos marcadores e nas chamadas rtcSaveSetting.

Para Nm_Server e Nm_Database, os getters +0x344 e +0x348 leem Text e armazenam nos campos +0x34 e +0x38, usados nas substituições [Nm_Server] e [Nm_Database] da string de conexão e na persistência.

### Controles EMail

| Getter | VA | Chave | Controle |
|---:|---:|---|---|
| +0x320 | 00407DAD | FromName | txtEMailFromName |
| +0x31C | 00407E58 | FromAddress | txtEMailFromAddress |
| +0x324 | 00407F03 | RemoteHost | txtEMailRemoteHost |
| +0x308 | 00407FAE | HTM | txtHTM |
| +0x30C | 00408059 | TXT | txt |

O nome de controle recuperado para o campo TXT é literalmente txt; não renomear no fonte reconstruído sem preservar alias compatível.

### Identidade do getter +0x300

O getter +0x300 consulta o estado booleano de um OptionButton para escolher o AppName LOTO/LOTOMANIA. A identidade individual do controle servido por esse slot ainda deve ser conferida com a tabela completa de membros. O recurso do formulário mostra optLoto.Value=255 como estado inicial; isso não basta, isoladamente, para provar o nome associado ao getter.

## 4. CRIPTO — chamadas e contrato funcional

A função CRIPTO tem corpo em 0040A5B0 e está publicada no slot +0x6F8 de frmConfigura. O cruzamento da tabela de métodos com os call-sites identifica seis invocações:

| VA | Procedimento | Uso |
|---:|---|---|
| 00407512 | cmdOk_Click | transformação de User antes de armazenar em +0x3C |
| 0040764B | cmdOk_Click | transformação de Password antes de armazenar em +0x40 |
| 00408E63 | RecuperaRegistro | prepara default de User para GetSetting |
| 00408F73 | RecuperaRegistro | prepara default de Password para GetSetting |
| 00409C24 | RecuperaRegistro | transforma User recuperado antes de preencher Text |
| 00409D28 | RecuperaRegistro | transforma Password recuperado antes de preencher Text |

O corpo mostra:
- se o segundo argumento opcional estiver ausente, copia a chave padrão interna CCLSW;
- obtém o comprimento da entrada por __vbaLenBstr, convertido para I2;
- percorre a entrada com índice de 16 bits iniciado em 1;
- extrai cada caractere da entrada e da chave por rtcMidCharBstr;
- converte ambos por rtcAnsiValueBstr;
- aplica XOR (xor si, ax);
- converte o resultado ANSI em Variant/string e concatena à saída;
- avança o índice da chave e reinicia no início quando alcança o comprimento da chave.

**Interpretação:** transformação XOR repetida por chave, reversível quando a mesma chave e a mesma codificação ANSI são usadas. É ofuscação, não criptografia moderna.

### Limites de equivalência de cripto_compat.py

O módulo Python existente declara que modela o caminho ANSI para code pages de byte único e não certifica equivalência MSVBVM60 para DBCS ou Unicode não representável. Os testes versionados cobrem:
- simetria do XOR em ASCII;
- round-trip de acentos CP1252;
- alguns slots CP1252 indefinidos tratados como bytes C1;
- entrada/saída hexadecimal.

Esses testes são uma suíte escrita, não evidência de que tenham sido executados nesta revisão nem de comparação diferencial com o runtime original. Permanecem pendentes: ANSI code page efetiva do sistema original, comportamento DBCS, caracteres não representáveis, Variant/Null/Empty, strings vazias e limites de comprimento/overflow do índice I2.

## 5. META.INI / Cd_Cliente — fechamento parcial

O fluxo em cmdOk_Click grava por rtcSaveSetting:
- AppName literal META.INI;
- Section literal LOTO;
- Key Cd_Cliente;
- valor convertido para string por __vbaStrI2.

Há dois ramos mutuamente exclusivos:
- ramo verdadeiro: valor I2 1, convertido por __vbaStrI2;
- ramo alternativo: valor I2 0, convertido por __vbaStrI2.

As demais chaves de cada ramo são Cliente, CopyRight e Sistema, com literais distintos para o nome do cliente e literais comuns de copyright/sistema. Os valores de identificação do cliente não são reproduzidos além dos nomes das chaves.

A condição do ramo é derivada de uma leitura de controle e comparação com constante embutida, após preparação/normalização textual. O campo é obtido por getter de controle, e a condição decide o valor booleano convertido para I2. Não é uma leitura do Registro. META.INI é o AppName de SaveSetting, isto é, namespace do Registro do Windows; esse fluxo não comprova acesso ao arquivo físico meta.ini.

A rotina RecuperaRegistro lê Cd_Cliente de META.INI, seção LOTO, recebe a string de rtcGetSetting, converte para I2 e armazena em arg_8+0x58. Assim, gravação e leitura estão conectadas para esta chave.

## 6. Reavaliação da hipótese 00401B40

A listagem atual de modVBGuard.bas contém os corpos 0040B5D0, 0040C150 e 0040C2C0; não contém rótulo loc_00401B40 nem corpo de procedimento nesse endereço. O endereço 00401B40 não pode ser tratado, com os artefatos textuais conferidos, como o helper que implementa o dispatch dos registros 00404E20–004051E0.

A hipótese precisa ser revalidada diretamente no PE com mapeamento RVA/VA e xrefs, sem confundir endereço absoluto VA, RVA, ponteiro para stub, entrada de tabela e helper do runtime VB6. Até obter bytes e fluxo de controle independentes para 00401B40, sua função permanece não classificada. Não usar esse endereço como base para nomear descriptors ou eventos.

## 7. Correções em relação a marcos anteriores

1. REV32-P classificou +0x704 como pendente. REV32-Q corrige: destinos estáticos resolvidos por classe no MARCO05_REV8_VTABLES.json.
2. +0x704 em frmConfigura aponta para RecuperaRegistro; o mesmo deslocamento em frmVBGuard aponta para Proc_2_6_40CE80.
3. User/Password vêm de Text dos controles txtUsuario/txtSenha, com CRIPTO antes da persistência. Nm_Server/Nm_Database vêm de Text dos controles txtNm_Server/txtNm_Database sem CRIPTO.
4. +0x6F8 é CRIPTO somente na tabela de frmConfigura; em frmVBGuard, o slot +0x6F8 tem outro destino.
5. +0x710 permanece identificado como produtor de array Variant; não há consumidor direto confirmado.

## 8. Estado consolidado

### Confirmado estaticamente
- +0x704 → RecuperaRegistro em frmConfigura.
- +0x704 → Proc_2_6_40CE80 em frmVBGuard.
- Métodos +0x6F8 a +0x710 na tabela frmConfigura.
- Mapa de getters dos quatro controles de conexão e dos cinco controles EMail.
- Seis call-sites para CRIPTO e sua função XOR ANSI.
- Gravação de Cd_Cliente como "1"/"0" no namespace META.INI/LOTO e leitura com conversão I2.
- Ausência de prova de acesso ao arquivo físico meta.ini por esse caminho de SaveSetting/GetSetting.

### Inferido
- Interpretação do nome funcional RecuperaRegistro para Proc_0_5_408BA0, sustentada pelo corpo de leitura e pelo literal de contexto de erro.
- Equivalência prática do XOR em code page single-byte quando entradas são representáveis.

### Pendente
- Identidade do OptionButton servido por +0x300.
- Semântica do endereço 00401B40 e correlação integral dos registros auxiliares.
- Consumidores indiretos do global 0040E038 produzido por +0x710.
- Equivalência MSVBVM60/ANSI de CRIPTO para DBCS, Unicode, Variant e casos extremos.
- Teste dinâmico em VM Windows isolada e equivalência semântica integral.
- Reconstrução compilável do projeto completo.

## 9. Integridade e preservação

Este marco não altera modPersistencia.bas, meta.ini, frmConfigura.frm, frmVBGuard.frm, modVBGuard.bas ou o executável original. Nenhum valor de servidor, banco, usuário, senha, string de conexão ou default de autenticação foi incluído.

## 10. Próximo marco — REV32-R

1. Reconstituir o caminho de seleção do perfil e resolver o getter +0x300.
2. Fechar a condição completa dos ramos META com tipos/Variant e procedência do controle consultado.
3. Desmontar o produtor/consumidor de descriptors de eventos e stubs do PE, verificando se 00401B40 é endereço de código, dado ou referência mal rotulada.
4. Inspecionar o uso indireto do global 0040E038.
5. Rodar testes de compatibilidade CRIPTO no ambiente disponível e distinguir testes unitários de validação diferencial com MSVBVM60.
6. Só após esses passos avaliar qualquer alteração em modPersistencia.bas.
