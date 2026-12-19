# AUD-47 — AlteraConfig: consolidação dos marcos AC-R01 a AC-R05

Data: 2026-12-19  
Branch: `decompiler`  
Base verificada antes da gravação: `1bdc1b097db9005cabe85701355d4851caf38aeb`  
Escopo: engenharia reversa estática, auditoria de software legado e reconstrução documental.  
Preservação: binários originais, checkpoints, fontes reconstruídos e `modPersistencia.bas` não foram alterados.

## 1. Resultado executivo

Os marcos AC-R01 a AC-R05 foram reconciliados com os artefatos existentes. A cobertura documental e estática é substancial, mas o componente permanece **PARCIAL** e a equivalência semântica permanece **NÃO CERTIFICADA**.

| Marco | Resultado | Evidência principal | Limite que permanece |
|---|---|---|---|
| AC-R01 — identidade e imagem PE | **Fechado estaticamente por readback anterior** | SHA-256, tamanho, PE32/i386/GUI, ImageBase, entrypoint, seções, imports; REA 7.1.0/Ghidra 12.2; artefato Actions verificado | Esta continuidade confirmou o blob Git e releu o readback; não reexecutou o pipeline nem analisou o binário em runtime |
| AC-R02 — formulários, entrypoints e callbacks | **Parcial avançado** | Projeto VB6 com startup `frmConfigura`; 25 estruturas de `frmConfigura` e 10 de `frmVBGuard`; seis callbacks não nulos mapeados | Binder do runtime, IID de eventos, associação individual dos cookies e Unadvise dos mesmos seis callbacks não fechados |
| AC-R03 — DSX/ADO e chamadas reais | **Não atribuído ao utilitário** | PE importa diretamente `MSVBVM60.DLL`, sem import direto ADO/SQL; trilha DAO/ADO e DSX existe no programa principal e em componentes compartilhados | Nenhum callsite demonstra que os comandos DSX catalogados sejam invocados por `AlteraConfig.exe`; não transferir evidência do executável principal para o utilitário |
| AC-R04 — leitura/gravação de configuração | **Fluxo estático confirmado, parte do contexto parcial** | `rtcGetSetting`/ `rtcSaveSetting` (ordinais 689/690); 29 sites no checkpoint, 14 chaves únicas; perfis LOTO/LOTOMANIA; ciclo User/Password via CRIPTO | AppName dinâmico de Conexao/EMail depende dos registradores de entrada; não houve leitura ou escrita real do Registro |
| AC-R05 — contratos e equivalência | **Bloqueado** | Checkpoints estáticos e reconstruções derivadas preservados; testes de compatibilidade XOR existentes | Compilador VB6 licenciado e VM Windows isolada não verificados; nenhum smoke compile, execução original ou equivalência certificada |

## 2. AC-R01 — identidade, integridade e cobertura PE

O alvo presente na branch é `decompiler/utilitários/AlteraConfig.exe`, blob Git `4d85f6841e39be69c224c310b01ce9cf9d3063e3`, 65.536 bytes. O readback REA existente registra SHA-256 `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`, PE32/i386/GUI, ImageBase `0x00400000`, entry RVA `0x1D68`, timestamp PE 2004-06-02 18:32:49 UTC e seções `.text`, `.data`, `.rsrc`.

O readback de 2026-12-18 documenta REA 7.1.0, Ghidra 12.2, JDK 25 e workflow Actions #50217701090 com artefato ID 17191414752. Foram inventariadas 113 funções, 24 pseudocódigos e nove dossiers focados; os dossiers não reportaram truncamento de value-flow, mas mantiveram 73 chamadas não resolvidas. A cobertura é 24/113 do inventário bruto; não representa recuperação integral do fonte VB6.

A leitura independente nesta continuidade confirmou que o arquivo continua no caminho esperado e que o blob Git da branch é o registrado no readback. O fetch textual/base64 do repositório não foi tratado como substituto de uma nova análise PE local. O binário original não foi executado.

## 3. AC-R02 — formulários, entrypoints e callbacks

O `Project.vbp` identifica projeto VB6 executável, nome AlteraConfig, versão 1.04.0 e startup `frmConfigura`. Os formulários e procedimentos desassemblados existentes registram:

- `frmConfigura`: `Form_Load` em 00408430; `cmdOk_Click` em 004071F0; `optLoto_Click` em 0040AB30; `optLotoMania_Click` em 0040AE30; `CRIPTO` em 0040A5B0; rotina de recuperação em 00408BA0.
- `frmVBGuard`: `Form_Load` em 0040D5C0; `cmdAcao_Click` em 0040D200; `cmdEmail_Click` em 0040C730; `cmdImprimir_Click` em 0040D530.
- `modVBGuard.bas`: auxiliares de diagnóstico/encaminhamento de erro em 0040B5D0, 0040C150 e 0040C2C0.

A enumeração estática REV32-AA/AB confirma 25 registros de controle em `frmConfigura` e 10 em `frmVBGuard`. Os 35 cabeçalhos contêm os mesmos três thunks IUnknown para `EVENT_SINK_QueryInterface`, `EVENT_SINK_AddRef` e `EVENT_SINK_Release`. Seis campos `aux+0x18` não nulos apontam para os handlers documentados: cmdOk, optLoto, optLotoMania, cmdAcao, cmdEmail e cmdImprimir. Os outros 29 campos examinados são nulos.

**Não fechar como concluído:** o runtime contém implementação de connection points e há uma cadeia comprovada para `IID_IPropertyNotifySink`, mas isso não prova que seja o binder dos eventos Click. O binder dos seis callbacks, seus IIDs específicos, cookies e desconexão dos mesmos objetos continuam pendentes.

## 4. AC-R03 — DSX/ADO e limite de atribuição

O executável utilitário não importa diretamente `MSADO15.DLL`, `SQLOLEDB.DLL` nem outra biblioteca ADO/SQL. A importação direta identificada é `MSVBVM60.DLL`; objetos COM dinâmicos não são excluídos por essa observação.

A trilha ADO/DAO/SQL Server documentada em outros marcos pertence ao runtime e ao executável principal, e a recuperação DSX catalogou 34 comandos/79 parâmetros no conjunto de evidências. Entretanto, o inventário de recuperação não fornece procedimentos atribuídos ao SHA-256 do utilitário: as 142 procedures/componentes listadas pertencem ao binário principal. Portanto:

1. Não atribuir comandos DSX ao AlteraConfig por semelhança de nomes, presença de strings ou proximidade documental.
2. Manter como inconclusivas as relações entre comandos DSX candidatos de configuração e o utilitário enquanto não houver callsite ou receiver do mesmo binário.
3. Separar a função de configuração local (leitura/gravação de preferências e connection string) da efetiva abertura de conexão e execução de comandos no programa principal.
4. Nenhuma conexão COM/ADO/DAO, ODBC ou SQL Server foi ativada nesta auditoria.

O AC-R03 fica **aberto para atribuição**, não como falha do inventário: a evidência atual não autoriza concluir que o utilitário emita DSX ou execute consultas.

## 5. AC-R04 — contrato de persistência

A análise estática identifica chamadas VB6 `rtcGetSetting` e `rtcSaveSetting`, ordinais 689 e 690 de MSVBVM60.DLL. São APIs de persistência no Registro do Windows, sob a raiz `HKCU\\Software\\VB and VBA Program Settings`; o literal `META.INI` é um AppName da API, não prova de arquivo INI físico.

O checkpoint MARCO05 registra 29 sites de configuração e 14 chaves únicas. O contrato reconstruído é:

| AppName | Seção | Chaves |
|---|---|---|
| Perfil dinâmico `LOTO` ou `LOTOMANIA` | `Conexao` | `Nm_Server`, `Nm_Database`, `User`, `Password`, `StrConexao` |
| Perfil dinâmico `LOTO` ou `LOTOMANIA` | `EMail` | `FromName`, `FromAddress`, `RemoteHost`, `HTM`, `TXT` |
| Literal `META.INI` | `LOTO` | `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema` |

O fluxo estático de gravação parte dos controles e campos internos em `cmdOk_Click`; a recuperação ocorre em `RecuperaRegistro`. Para User e Password, o fluxo aplica `CRIPTO` antes de gravar e novamente após ler. A chave padrão identificada é `CCLSW`; a transformação documentada é XOR simétrico sobre caracteres ANSI, reversível e não equivalente a criptografia forte.

A origem exata do AppName usado em Conexao/EMail ainda depende de valores recebidos em registradores EBX/EDI; não fixar o perfil como LOTOMANIA em todos os caminhos. O arquivo de referência físico `meta.ini` não deve ser confundido com as chamadas GetSetting/SaveSetting.

**Limite operacional:** nenhuma leitura ou escrita foi feita no Registro do Windows. Os relatórios evitam reproduzir valores de conexão ou credenciais.

## 6. AC-R05 — contratos, compilação e equivalência

As reconstruções em `decompiler/33_ALTERACONFIG/reconstruido/` permanecem artefatos derivados, não fonte original VB6. Os testes de `cripto_compat.py` tratam uma parte delimitada do algoritmo, mas não certificam a equivalência de todo o projeto, do comportamento Variant/ANSI, dos eventos, nem das interações COM.

O checkpoint `MARCO06_CHECKPOINT.json` está `BLOCKED`:
- VM Windows isolada verificada: false;
- compilador VB6 licenciado verificado: false;
- runtime verificado: false;
- smoke compile executado: false;
- executável original executado: false;
- equivalência semântica: false.

Para reabrir AC-R05 são necessários, nesta ordem: atestação do operador e snapshot isolado; identificação/hash do compilador VB6 x86 licenciado e runtime compatível; smoke compile sem substituir os artefatos originais; validação independente de saídas; testes diferenciais com dados fictícios para Registro, Variant, ANSI/XOR, callbacks e tratamento de erros. Nenhuma dessas etapas deve modificar o binário original ou o checkpoint de referência.

## 7. Matriz de pendências imediatas

| ID | Pendência | Critério de fechamento |
|---|---|---|
| AC-R02-P1 | Binder dos seis callbacks | Mesmo objeto seguido de descritor/callback até conexão e cookie |
| AC-R02-P2 | IID de eventos por classe/controle | IID obtido do contrato real do publisher/connection point |
| AC-R02-P3 | Desconexão e lifetime | Unadvise/Release ligados aos mesmos objetos e cookies |
| AC-R03-P1 | Atribuição DSX ao utilitário | Callsite/receiver identificado no SHA do AlteraConfig, não no EXE principal |
| AC-R03-P2 | Limite de conexão ADO | Call chain estática do utilitário até ativação COM/provider, se existir |
| AC-R04-P1 | AppName dinâmico | Def-use dos valores EBX/EDI até as chamadas GetSetting/SaveSetting |
| AC-R04-P2 | Contrato de tipos/defaults | Tipos Variant, defaults e conversões validados sem expor dados reais |
| AC-R05-P1 | Ambiente VB6 isolado | Atestação, snapshot e hashes aprovados |
| AC-R05-P2 | Equivalência diferencial | Casos de teste independentes, saídas comparadas e relatório de divergências |

## 8. Fontes internas consultadas

- `decompiler/33_ALTERACONFIG/REA_PREFLIGHT_2026-12-18.md`
- `decompiler/33_ALTERACONFIG/REA_READBACK_2026-12-18.md`
- `decompiler/33_ALTERACONFIG/REV32_AA_ENUMERACAO_CALLBACKS_EVENT_SINKS.md`
- `decompiler/33_ALTERACONFIG/REV32_AB_RASTREAMENTO_ESTATICO_IUNKNOWN_E_LIMITES_RUNTIME.md`
- `decompiler/33_ALTERACONFIG/REV32_AC_ANALISE_MSVBVM60_RUNTIME_EVENT_SINK_E_CONNECTION_POINTS.md`
- `decompiler/33_ALTERACONFIG/REV32_AD_DESCRITORES_BINDER_COOKIES.md`
- `decompiler/33_ALTERACONFIG/FRMCONFIGURA_VBGUARD_READBACK_2026-12-18.md`
- `decompiler/33_ALTERACONFIG/REV32_B_LEITURA_PREFERENCIAS.md`
- `decompiler/33_ALTERACONFIG/REV32_BH_READBACK_2026-12-18.md`
- `decompiler/33_ALTERACONFIG/REV32_BI_READBACK_2026-12-18.md`
- `decompiler/33_ALTERACONFIG/REV32_BJ_READBACK_2026-12-18.md`
- `decompiler/33_ALTERACONFIG/MARCO05_CHECKPOINT.json`
- `decompiler/33_ALTERACONFIG/MARCO06_CHECKPOINT.json`
- `docs/audit/AUD-46-ALTERACONFIG-RECOVERY-DSX-PENDING-TRIAGE-20261219.md`

## 9. Conclusão

AC-R01 está fechado no plano de identidade e cobertura estática documentada. AC-R02 e AC-R04 estão avançados, porém com pendências explícitas de runtime/def-use. AC-R03 não pode ser atribuído ao utilitário com a evidência disponível. AC-R05 permanece bloqueado por ausência de ambiente VB6 licenciado e isolado.

**Estado global de AlteraConfig: PARCIAL. Equivalência funcional: NÃO CERTIFICADA.** Nenhum binário foi executado, nenhuma conexão COM/SQL foi aberta, nenhum Registro foi alterado e nenhum original/checkpoint foi modificado.
