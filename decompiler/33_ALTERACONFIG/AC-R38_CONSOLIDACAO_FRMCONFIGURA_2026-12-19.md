# AC-R38 — consolidação funcional de frmConfigura

Data: 2026-12-19  
Branch: decompiler  
Projeto VB6: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/Project.vbp`  
Fonte principal: `frmConfigura.frm`  
Fonte complementar: `frmVBGuard.frm`, `modVBGuard.bas`, `ANALISE_FORENSE.md`  
PE: 65.536 bytes, PE32 x86, Git blob `4d85f6841e39be69c224c310b01ce9cf9d3063e3`.

## 1. Identidade e composição do projeto

O arquivo `Project.vbp` identifica:
- executável `AlteraConfig.exe`;
- projeto `AlteraConfig`, versão 1.04.0;
- formulário inicial `frmConfigura`;
- formulários `frmConfigura` e `frmVBGuard`;
- módulo `modVBGuard.bas`;
- referência OLE Automation `stdole2.tlb`.

O projeto é VB6; os rótulos `Proc_0_5_408BA0` e `Proc_0_6_40B130` são rótulos de recuperação por endereço e não nomes originais certificados.

## 2. Mapa de métodos de frmConfigura

A tabela de slots customizados recuperada associa:

| Slot | Método/corpo | VA |
|---:|---|---:|
| +0x6F8 | CRIPTO | 0x0040A5B0 |
| +0x6FC | cmdOk_Click | 0x004071F0 |
| +0x700 | Form_Load | 0x00408430 |
| +0x704 | Proc_0_5_408BA0 / RecuperaRegistro | 0x00408BA0 |
| +0x708 | optLoto_Click | 0x0040AB30 |
| +0x70C | optLotoMania_Click | 0x0040AE30 |
| +0x710 | Proc_0_6_40B130 | 0x0040B130 |

As chamadas observadas a `frmConfigura+0x704` partem de Form_Load, optLoto_Click e optLotoMania_Click. O slot +0x710 está resolvido estaticamente como corpo produtor do mapa de propriedades; o chamador concreto que solicita esse membro ainda não foi identificado.

## 3. Fluxo funcional de persistência confirmado

### Gravação

`cmdOk_Click` usa `rtcSaveSetting` para gravar as cinco chaves de conexão na seção `Conexao`:
- Nm_Server
- Nm_Database
- User
- Password
- StrConexao

O AppName varia entre `LOTO` e `LOTOMANIA`, conforme a opção de produto. As chaves EMail também usam a variável de AppName selecionada.

Outras chamadas usam o literal `META.INI` como AppName de SaveSetting, com seções como LOTO, Cliente, CopyRight e Sistema. Isso representa armazenamento no Registro VB6, não prova de abertura do arquivo físico `meta.ini`.

### Leitura e composição da conexão

A rotina em `0x00408BA0` lê as cinco chaves de conexão via `rtcGetSetting`, seleciona AppName LOTO/LOTOMANIA, aplica defaults e trata os marcadores do modelo `StrConexao` (`[Nm_Server]`, `[Nm_Database]`, `[User]`, `[Password]`). O modelo pode ser personalizado e recomposto com os valores lidos.

A análise estática demonstra as chamadas de Registro, não consulta o Registro da máquina nem confirma valores atualmente instalados. O arquivo físico `meta.ini` versionado no projeto também não prova que o executável o abra.

## 4. CRIPTO

O método CRIPTO está associado ao slot +0x6F8 e ao corpo `0x0040A5B0`. A reconstrução estática documentada descreve XOR repetido com chave opcional padrão `CCLSW`. A equivalência para ANSI estendido/code pages e bytes acima de 0x7F continua pendente de teste runtime.

## 5. Mapa global de configuração (slot +0x710)

O método em `0x0040B130` constrói SAFEARRAY/Variant com 20 elementos, índices 0–19, em dez pares nome/referência ByRef. Publica o Variant em `0x0040E038` por `__vbaVarMove` em `0x0040B58E`.

| Nome | Offset no objeto | Descritor |
|---|---:|---:|
| Nm_Server | +0x34 | 0x4008 |
| Nm_Database | +0x38 | 0x4008 |
| User | +0x3C | 0x4008 |
| Password | +0x40 | 0x4008 |
| StrConexao | +0x44 | 0x4008 |
| AbreDialogoImpressao | +0x48 | 0x4008 |
| ImprimeNotaAbaixoColorida | +0x4C | 0x4008 |
| PathFotos | +0x50 | 0x4008 |
| LayOutPlano | +0x54 | 0x4008 |
| Cd_Cliente | +0x58 | 0x4002 |

Os quatro parâmetros adicionais +0x48/+0x4C/+0x50/+0x54 aparecem no construtor como ByRef BSTR. Os caminhos locais `cmdOk_Click` e `RecuperaRegistro` não os persistem nem os recuperam; não foram encontrados usos funcionais locais desses quatro campos. Os nomes sugerem finalidade, mas não comprovam semântica de booleano, caminho ou comportamento de impressão.

## 6. Separação dos subsistemas

Não fundir os seguintes caminhos:
1. Persistência de conexão/EMail via Registro VB6.
2. Mapa Variant de frmConfigura publicado em `0x0040E038`.
3. Global `0x0040E054`, usado como referência de objeto frmVBGuard.
4. Array local construído em `modVBGuard` e passado a `frmVBGuard.SetProgrammerData` no slot +0x6F8.
5. EVENT_SINK/runtime e seus caminhos de connection point.

A análise de SetProgrammerData documenta que o método recebe array local e não lê `0x0040E038`. REV32-AC/AD também não provam que o binder dos eventos Click esteja conectado aos quatro parâmetros adicionais.

## 7. Grafo indireto e limite do consumidor

A análise forense correlaciona o artefato de conhecimento estático com 2.380 arestas lineares, 1.038 fluxos Ghidra e 17 focos; o grafo indireto derivado contém 297 arestas candidatas (192 chamadas indiretas), com 198 concordâncias de proprietário/objdump, mas zero receptores confirmados.

As chamadas indiretas internas ao construtor em `0x0040B20E`, `0x0040B268`, `0x0040B2B3`, `0x0040B30D`, `0x0040B366`, `0x0040B3C3`, `0x0040B420`, `0x0040B47D`, `0x0040B4DA` e `0x0040B537` são operações auxiliares de cópia/zero de elementos Variant. Não são evidência de consumidor do global.

A busca de DWORD absoluto encontrou uma referência a `0x0040E038`, a publicação no produtor. Consumidor indireto/runtime permanece pendente. Zero receptores confirmados no grafo não é prova de que não exista receptor; indica que nenhum foi confirmado no escopo e método documentados.

## 8. Estado consolidado

| Área | Estado |
|---|---|
| Identidade do projeto/formulários/módulo | Confirmada |
| Slots customizados frmConfigura +0x6F8..+0x710 | Resolvidos estaticamente |
| Leitura/gravação de conexão via Registro VB6 | Confirmada estaticamente |
| Montagem do modelo StrConexao | Confirmada estaticamente |
| CRIPTO XOR | Reconstruída estaticamente; ANSI runtime pendente |
| Mapa Variant 20 elementos | Confirmado |
| Slot +0x710 → produtor 0x0040B130 | Resolvido estaticamente |
| Consumidor global 0x0040E038 | Pendente |
| Chamador concreto do slot +0x710 | Pendente |
| Uso funcional dos quatro parâmetros adicionais | Pendente |
| Binder/eventos Click e cookies runtime | Pendente |
| Compilação/execução e equivalência | Não certificadas |

Estado do marco: `PARTIAL`.

## 9. Próximas etapas

AC-R39:
1. retomar o grafo de chamadas indiretas e investigar receptores ainda sem proprietário;
2. seguir dispatch genérico VB6 e metadados de classe para descobrir o chamador do slot +0x710;
3. investigar se algum componente externo consome o mapa Variant, sem assumir Sorteio.exe, frmVBGuard ou EVENT_SINK;
4. manter separado o canal de Registro, cuja integração de conexão já está demonstrada.

AC-R40:
- reconstruir o binder de eventos e a associação dos controles, sem promover o caminho IPropertyNotifySink a Click sem evidência.

Preservação: análise documental/estática. Nenhum EXE/DLL foi modificado, executado ou compilado; Registro do Windows não foi acessado.
