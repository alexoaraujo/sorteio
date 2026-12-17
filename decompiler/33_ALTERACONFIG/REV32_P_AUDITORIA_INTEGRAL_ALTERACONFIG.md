# REV32-P — Auditoria integral de AlteraConfig e seus artefatos

Data: 2026-12-17  
Branch auditada: `decompiler`  
HEAD de referência antes deste relatório: `a03413d662344a5d888c912f107c9a5e9c97da4f`

## 1. Escopo e proveniência

A revisão foi refeita por leitura dos arquivos diretamente na branch `decompiler`. O diretório `decompiler/33_ALTERACONFIG/` contém 99 entradas no momento da consulta (arquivos, subdiretórios e artefatos de checkpoint). A pasta de referência do projeto VB6 contém:

| Arquivo | Blob SHA | Tamanho informado pelo GitHub |
|---|---|---:|
| `ANALISE_FORENSE.md` | `65e5557350f47b47d3ff6a0e2a27872ca8ab3179` | 74.169 |
| `AlteraConfig.exe` | `4d85f6841e39be69c224c310b01ce9cf9d3063e3` | 65.536 |
| `Project.vbp` | `1edd3935a3a442cb3a3f575dd63c378fe303012c` | 922 |
| `frmConfigura.frm` | `e65476180c7f320999b7c5a81c7363555dad4e5c` | 258.205 |
| `frmVBGuard.frm` | `956c78b07974fe5f0e9faf6148a45c2225641834` | 75.460 |
| `frmVBGuard.frx` | `b5b9a45f31f86ac6a9b80b0f0b50ee1e8e1ea6ab` | 5.327 |
| `meta.ini` | `dd300053626fd2281cff3b78ef2963f7396226c4` | 307 |
| `modVBGuard.bas` | `862d056714fb7763a702cd33d4c6be1be7e79b4a` | 68.610 |

Também foram relidos `VB6_METADATA.json` (blob `f71b45955b68c32209b996fd480a0b328f66fdd7`) e `reconstruido/modPersistencia.bas` (blob `717a8fc31d516a1c0c6c4211429faf1485afc80c`).

**Limite de proveniência:** os arquivos `.frm` e `.bas` contêm listagens de desassemblagem x86 com rótulos `loc_0040...`, não o fonte VB6 original em sintaxe de alto nível. São referências de engenharia reversa; não demonstram, por si, que o projeto possa ser recompilado sem reconstrução adicional. O `.frx` é binário de recursos do formulário e não foi reinterpretado nesta revisão.

## 2. Identidade e composição do projeto

Confirmado em `Project.vbp`:
- Projeto executável VB6: `Type=Exe`, nome `AlteraConfig`, versão 1.04.0.
- Startup: `frmConfigura`.
- Componentes declarados: `frmConfigura.frm`, `modVBGuard.bas`, `frmVBGuard.frm`.
- Referência externa explicitamente declarada: OLE Automation / `stdole2.tlb`.
- Executável configurado: `AlteraConfig.exe`.

O arquivo de projeto não declara uma typelib privada adicional. Isso não exclui interfaces de runtime, objetos auxiliares ou contratos internos criados pelo compilador VB6.

## 3. Inventário funcional dos fontes desassemblados

### 3.1 `frmConfigura.frm`

Procedimentos localizados:
- `optLoto_Click` — VA inicial `0040AB30`.
- `Form_Load` — `00408430`.
- `optLotoMania_Click` — `0040AE30`.
- `cmdOk_Click` — `004071F0`.
- `CRIPTO` — função pública, `0040A5B0`.
- `Proc_0_5_408BA0` — `00408BA0`, reconstruída funcionalmente como `RecuperaRegistro`.
- `Proc_0_6_40B130` — `0040B130`.

Controles relevantes confirmados no cabeçalho do formulário:
- opções `optLoto` e `optLotoMania`;
- campos `txtNm_Server`, `txtNm_Database`;
- campos de usuário e senha;
- `txtEMailFromName`, `txtEMailFromAddress`, `txtEMailRemoteHost`;
- `txtHTM` e `txt` (campo TXT, sem nome mais descritivo no artefato);
- botão de confirmação associado a `cmdOk_Click).

### 3.2 `frmVBGuard.frm`

Procedimentos localizados:
- `cmdAcao_Click(Index As Integer)` — `0040D200`.
- `cmdEmail_Click` — `0040C730`.
- `Form_Load` — `0040D5C0`.
- `cmdImprimir_Click` — `0040D530`.
- `SetProgrammerData(data)` — `0040D330`.
- `Proc_2_6_40CE80` — `0040CE80`.

O formulário contém controles para exibir detalhes e contexto do erro, imprimir e-mail e três ações de recuperação. Os índices do botão `cmdAcao` são consistentes com os retornos observados: índice 0 = 3 (sair/encerrar), índice 1 = 5 (ignorar/continuar), índice 2 = 4 (tentar novamente). A relação entre texto exibido e código de retorno é confirmada pelos caminhos de gravação e leitura do índice.

### 3.3 `modVBGuard.bas`

Procedimentos localizados:
- `Proc_1_0_40B5D0` — `0040B5D0`.
- `Proc_1_1_40C150` — `0040C150`.
- `Proc_1_2_40C2C0` — `0040C2C0`.

A rotina `0040B5D0` é o caminho auxiliar de diagnóstico/encaminhamento de erro: coleta estado do objeto `Err`, contexto da aplicação/rotina e procedimento, prepara detalhes para a interface de erro e retorna código de ação. Não deve ser descrita apenas como logger.

## 4. Persistência e contrato de Registro

### 4.1 Gravação em `cmdOk_Click`

A sequência estática contém 18 sites `rtcSaveSetting`, distribuídos em três grupos. O caminho normal seleciona um ramo META e executa 14 gravações: cinco Conexao, quatro META e cinco EMail.

| AppName | Seção | Chaves | Operação observada |
|---|---|---|---|
| perfil `LOTO` ou `LOTOMANIA` | `Conexao` | `Nm_Server`, `Nm_Database`, `User`, `Password`, `StrConexao` | gravação |
| literal `META.INI` | `LOTO` | `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema` | gravação, em ramos alternativos |
| perfil `LOTO` ou `LOTOMANIA` | `EMail` | `FromName`, `FromAddress`, `RemoteHost`, `HTM`, `TXT` | gravação |

A API chamada é `rtcSaveSetting`, e a ordem lógica é `AppName, Section, Key, Setting`; a ordem física de `push` no x86 é inversa. Portanto, `META.INI` é o argumento `AppName` da função VB6 `SaveSetting`, não prova de gravação em um arquivo INI físico.

### 4.2 Origem dos valores

- `User`, `Password` e `StrConexao` são lidos dos campos internos do formulário em `arg_8+0x3C`, `arg_8+0x40` e `arg_8+0x44`.
- Os dois primeiros campos, `Nm_Server` e `Nm_Database`, são obtidos por getters de controles, seguidos da leitura da propriedade `Text`, antes de `rtcSaveSetting`. Os controles homônimos `txtNm_Server` e `txtNm_Database` estão declarados no formulário. A associação de cada getter ao respectivo controle é de alta confiança pelo layout/ordem, mas deve continuar marcada como inferência até o mapeamento integral do descritor de controles.
- Os cinco valores EMail são lidos dos controles correspondentes antes da gravação.
- `Cd_Cliente` é convertido para string a partir de valores inteiros distintos nos dois ramos; a conversão usa `__vbaStrI2`. O fluxo atual demonstra os valores numéricos 1 e 0, não uma leitura direta de um identificador arbitrário.
- Os valores das chaves de cliente, copyright e sistema são literais no código. Os valores sensíveis e defaults de infraestrutura foram deliberadamente omitidos deste relatório.

### 4.3 Leitura em `RecuperaRegistro`

A rotina `Proc_0_5_408BA0` lê as cinco chaves Conexao e as cinco chaves EMail, escolhendo `LOTO`/ `LOTOMANIA` como AppName para esses dois grupos. Lê ainda `Cd_Cliente` de `META.INI`, seção `LOTO`, converte para inteiro de 16 bits e armazena no campo de estado do formulário identificado em `arg_8+0x58`.

Matriz de simetria:
- Conexao: 5/5 chaves gravadas e lidas.
- EMail: 5/5 chaves gravadas e lidas.
- META: `Cd_Cliente` gravado e lido; `Cliente`, `CopyRight` e `Sistema` são gravados no procedimento, sem leitura correspondente demonstrada nesse fluxo.

## 5. Inicialização e seleção de perfil

Em `Form_Load`:
1. configura o tratamento de erro VB;
2. verifica e, se necessário, cria a referência global;
3. consulta propriedades de objeto/controles via dispatch;
4. constrói o título do formulário e o atribui;
5. executa a chamada indireta `[edx+0x704]` em `004088F2`;
6. no caminho de erro, chama `0040B5D0` com os contextos `Form_Load` e `frmConfigura`, interpretando os retornos 3/4/5.

Os handlers `optLoto_Click` e `optLotoMania_Click` executam a mesma chamada indireta `+0x704` em `0040ABAB` e `0040AEAB`, respectivamente, e possuem tratamento de erro equivalente. O slot permanece sem identidade/assinatura comprovada.

## 6. CRIPTO e transformação dos campos

A função pública `CRIPTO` está identificada em `0040A5B0`. A auditoria anterior documenta a transformação e seu uso nos campos User/Password, mas a equivalência de uma implementação externa deve ser validada byte a byte quanto a:
- codificação de caracteres VB6/ANSI;
- largura e sinal dos tipos;
- ordem das operações e truncamentos;
- tratamento de entrada vazia, nula e caracteres fora do ASCII;
- conversão de retorno e uso no ciclo de leitura/gravação.

Não se deve presumir que a função seja criptografia forte; o nome do procedimento não prova propriedades criptográficas.

## 7. Slot indireto `+0x704`: resultado da revisão

Quatro sites de chamada são confirmados:
- `004088F2` — `Form_Load`, base em EDX.
- `0040ABAB` — `optLoto_Click`, base em EAX.
- `0040AEAB` — `optLotoMania_Click`, base em EAX.
- `0040D299` — `frmVBGuard.cmdAcao_Click`, base em EAX.

Os três primeiros passam o objeto do formulário como argumento. O quarto tem preparação de argumento diferente. O offset `0x704` não pode ser convertido automaticamente em índice 449 de uma vtable: essa divisão por quatro é apenas aritmética, não prova da organização do objeto. Os descritores estáticos VB6 e suas contagens de métodos públicos não identificam esse membro.

**Estado:** callsites e bytes confirmados nos relatórios binários anteriores; identidade do ponteiro, interface, destino, assinatura e relação entre os quatro usos permanecem pendentes de captura dinâmica somente leitura (base do objeto, DWORD em `base+0x704`, destino, stack e identidade do objeto em cada callsite).

## 8. Revisão de `modPersistencia.bas`

O módulo reconstruído é uma camada wrapper de `GetSetting`/`SaveSetting`; não contém acesso direto ao Registro nem abre conexão com banco. Seu conteúdo atual inclui validação de perfil e rotinas de leitura/gravação de preferências, Conexao e EMail.

**Não é uma substituição comprovadamente equivalente ao executável original.** A validação de perfil, a normalização `UCase$/Trim$`, os parâmetros tipados como `String`, o default explícito e a organização das rotinas são decisões da reconstrução. O binário usa Variants/BSTR e coerções do runtime em pontos específicos. Antes de declarar equivalência, comparar:
- aceitação de perfil e estado inicial dos OptionButtons;
- ordem exata dos getters, transformações e gravações;
- valores default e comportamento quando a chave não existe;
- coercões Variant/BSTR/I2;
- ramos de META e tratamento de erros;
- efeitos de `CRIPTO` nos campos User/Password.

Por isso, este marco não modifica `modPersistencia.bas`.

## 9. Registro de metadados e consistência estática

`VB6_METADATA.json` aponta:
- `frmConfigura`: descriptor `00403CE8`, ObjectInfo `00402D80`, contagem declarada 7; método nomeado `CRIPTO` no índice 3.
- `modVBGuard`: descriptor `00403D18`, ObjectInfo `004022A8`, contagem declarada 5.
- `frmVBGuard`: descriptor `00403D48`, ObjectInfo `004026E0`, contagem declarada 21; métodos nomeados `SetProgrammerData` e `ErrDetails).

As contagens são metadados, não quantidade de corpos de função provados. Os contextos de evento `cmdOk_Click`, `Form_Load` e `RecuperaRegistro` continuam com owner unresolved no JSON; nomes de contexto copiados para o auxiliar não provam sozinhos o mapeamento do entry point.

## 10. Achados, classificação e pendências

### Confirmado por artefato/código
- identidade e composição declaradas em `Project.vbp`;
- presença e hashes dos arquivos de referência listados neste relatório;
- procedimentos e endereços listados;
- chamadas a `rtcSaveSetting`/`rtcGetSetting`, nomes das chaves e grupos;
- ordem lógica dos argumentos das APIs VB6 e ordem física de pushes já documentada;
- origem de User/Password/StrConexao nos campos internos do formulário;
- leitura de controles Text antes da gravação de Nm_Server/Nm_Database e EMail;
- caminhos de erro e códigos de ação 3/4/5;
- quatro callsites `+0x704`.

### Inferido, com base estrutural
- associação dos getters de controles aos controles `txtNm_Server` e `txtNm_Database`, pendente de fechamento do descritor de controles;
- interpretação funcional de `Proc_0_5_408BA0` como `RecuperaRegistro`, sustentada pelo corpo e contexto de erro;
- relação dos registros auxiliares e stubs de metadados com o mecanismo de objetos VB6.

### Pendente de prova
- destino/assinatura/interface de `+0x704`;
- captura dinâmica de objetos e vtables;
- semântica completa dos registros auxiliares e do helper de dispatch;
- protótipos exatos do runtime para coerções e defaults;
- equivalência comportamental integral de `modPersistencia.bas`;
- validação diferencial de `CRIPTO` com casos de borda e encoding;
- leitura/reconstrução sem perdas dos recursos binários `.frx`.

## 11. Segurança e dados omitidos

O arquivo `meta.ini` contém valores persistidos da seção Conexao. Nenhum valor de servidor, banco, usuário, senha, endereço ou default sensível é reproduzido aqui. Para documentação pública, manter apenas nomes de chaves e placeholders.

## 12. Próxima sequência técnica

1. Resolver o mapeamento de controle `+0x340`/`+0x33C` com a tabela de controles e os descriptors.
2. Desmontar a rotina auxiliar de dispatch e os stubs relacionados, sem assumir que sejam vtable.
3. Capturar dinamicamente `base+0x704` nos quatro callsites, em modo somente leitura.
4. Fechar a cadeia de `Cd_Cliente`, coerções e defaults sem expor valores sensíveis.
5. Executar testes diferenciais da função `CRIPTO` (incluindo ANSI, bytes altos, vazio e limites).
6. Só então revisar `modPersistencia.bas` para equivalência, mantendo a fonte original preservada.

**Conclusão:** o módulo AlteraConfig está bem caracterizado em persistência, seleção de perfil, tratamento de erros, formulário e principais rotinas. A recuperação integral ainda não está concluída: o slot `+0x704`, alguns contratos de dispatch/controle e a equivalência exata da camada reconstruída são bloqueadores objetivos.
