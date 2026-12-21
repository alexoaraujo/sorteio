# Grafo de dependências — frmSenhaMes / basSenhaMes / RotinasSQL / DBBINGO

## Visão geral

```mermaid
flowchart TD
  subgraph UI["frmSenhaMes.frm — interface"]
    FL["Form_Load (00490700)"]
    OK["cmdOK_Click (004902C0)"]
    GUARD["VBGuard — objeto global compartilhado 004DCB20"]
    T["Tentativa (public Integer)"]
    TXT["txtSenha.Text"]
    FL --> T
    TXT --> OK
  end

  subgraph MOD["basSenhaMes.bas — módulo de senha"]
    P0["Proc_8_0 (00489B40)"]
    P1["Proc_8_1 (0048D1E0)"]
    P2["Proc_8_2 (0048D730)"]
    P3["Proc_8_3 (0048DDD0)"]
    P4["Proc_8_4 (0048F4B0)"]
    P5["Proc_8_5 (0048F850)"]
    P6["Proc_8_6 (0048FEA0)"]
    SQL["ADO/Recordset — late-bound calls"]
    TAB["_TabCod"]
    KEY["Chave = Cd_Meta"]
    LAST["ULTIMO"]
    P0 --> P6
    P0 --> P1
    P0 --> P4
    P0 --> P2
    P2 --> P3
    P3 --> P5
    P0 --> SQL
    SQL --> TAB
    TAB --> KEY
    TAB --> LAST
  end

  subgraph ROT["RotinasSQL.bas — módulo de suporte distinto"]
    R0["Proc_3_0 (00481A90)"]
    R1["Proc_3_1 (004833F0)"]
    R2["Proc_3_2 (00483880)"]
    DE["DataEnvironment / controles / ISGDATA"]
    FORMAT["FormataData / formatos de data-hora"]
    VER["META.INI / META_SISTEMAS / Versao"]
    R0 --> DE
    R1 --> FORMAT
    R2 --> VER
  end

  subgraph DB["DBBINGO — evidência de catálogo"]
    MDF["dbBingo.mdf — metadata-only audit"]
    CAT["177 tabelas / 1.279 colunas"]
    UNKNOWN["_TabCod: DDL confirma CHAVE varchar(50) NOT NULL e ULTIMO varchar(50) NULL; catálogo nativo independente pendente"]
    MDF --> CAT
    CAT -.-> UNKNOWN
  end

  OK -. "BSTR transferida para 004DC180; consumidor estático identificado" .-> P2
  OK -. "VB6.VBGlobal::Unload(Me), contrato confirmado" .-> GUARD
  GUARD -. "mesmo global/descritor; vtable +0x14" .-> ROT
  SQL -. "consulta observada no código; execução/conexão não observada" .-> DB
  ROT -. "nenhuma chamada direta cruzada demonstrada" .-> MOD
```

## Arestas e nível de confiança

| Origem | Destino | Evidência | Classificação |
|---|---|---|---|
| `Form_Load` | `Tentativa` | leitura do campo do objeto Form em offset `+34h`; título condicional | Alta, estrutura |
| `cmdOK_Click` | `txtSenha.Text` | getter no controle e movimentação da BSTR | Alta, instrução |
| `cmdOK_Click` | global `004DC180` | `__vbaStrMove` recebe a BSTR obtida do controle | Alta, instrução |
| `Proc_8_0` | `Proc_8_6` | CALL direto em `0048FEA0` | Confirmada, fluxo estático |
| `Proc_8_0` | `Proc_8_1` | CALL direto em `0048D1E0` | Confirmada, fluxo estático |
| `Proc_8_0` | `Proc_8_4` | CALL direto em `0048F4B0` | Confirmada, fluxo estático |
| `Proc_8_0` | `Proc_8_2` | CALL direto em `0048D730` | Confirmada, fluxo estático |
| `Proc_8_2` | `Proc_8_3` | CALL direto em `0048DDD0` | Confirmada, fluxo estático |
| `Proc_8_3` | `Proc_8_5` | CALL direto em `0048F850` | Confirmada, fluxo estático |
| `Proc_8_0` | `_TabCod` | literais `SELECT * FROM `, `_TabCod`, `WHERE Chave = 'Cd_Meta'` | Alta, evidência estática |
| `Proc_8_0` | `Chave`, `ULTIMO` | descritores/strings de campo em operações Variant/ADO | Alta, evidência estática |
| `Proc_3_0` | DataEnvironment/controles | enumeração de coleção, acesso a `Tag`, filtro `ISGDATA`, nomes de propriedades visuais | Alta, estrutura |
| `Proc_3_1` | formatação | literais `hhmmss`, `mm/dd/yyyy hh:mm:ss`, `mm/dd/yyyy`, `FormataData` | Alta, strings de código |
| `Proc_3_2` | controle de versão | literais `META.INI`, `META_SISTEMAS`, consulta à tabela `Versao`, mensagens de versão | Alta, strings de código |
| `RotinasSQL` | `basSenhaMes` | nenhum CALL direto nos procedimentos analisados | Não demonstrada |
| `basSenhaMes` | DBBINGO físico | query e nomes de campos observados; sem trace dinâmico/ligação de conexão comprovada | Hipótese de integração |

## Fronteira COM do formulário (xref refinado)

O fluxo de `cmdOK_Click` foi refinado com base na listagem original de `frmSenhaMes.frm`:

- leitura da propriedade do controle de senha por chamada virtual no slot `+00A0h`;
- transferência do BSTR para a global `004DC180`;
- teste/inicialização do objeto global `004DCB20` via `__vbaNew2` (metadado associado a `00419C8C`);
- chamada virtual no slot `+0010h` do objeto global, preparando o objeto do formulário como argumento.

O descritor COMDEF `00419C8C` referencia diretamente o CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5` e o IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`; a instância é VB6 Global / `VB6.VBGlobal`. O membro `+0x10` é `Unload([in] IDispatch* object)` e recebe `Me`; isso é ciclo de vida do formulário, não validação. Não desenhar aresta `004DC180 → método` como consumo: o consumidor de dados confirmado é `basSenhaMes.Proc_8_2`. Detalhes em [COM_CALL_CONTRACT.md](COM_CALL_CONTRACT.md).

## Xref COM compartilhado com VBGuard

A global `004DCB20`, inicializada pelo descritor COMDEF `00419C8C`, referencia a coclasse VB6 Global e a interface `VB6.VBGlobal`; CLSID/IID foram confirmados por readback direto dos bytes do PE. Em `frmSenhaMes.cmdOK_Click`, o slot `+0x10` é `VB6.VBGlobal::Unload([in] IDispatch* object)` e recebe `Me`. Em VBGuard, o slot `+0x14` é `App()/get_App`. As duas chamadas têm contratos distintos. `Unload(Me)` é ciclo de vida do formulário, não validação. Ver [COM_CALL_CONTRACT.md](COM_CALL_CONTRACT.md).

## Cobertura real da tradução

O inventário `COBERTURA_ARQUIVOS.csv` registra 7/7 procedimentos de `basSenhaMes.bas` e 3/3 de `frmSenhaMes.frm` como sem tradução (0% de cobertura traduzida). As listagens de assembly e o scaffold mock não alteram esse status. A reconstrução funcional continua não certificada.

## Limites
- As arestas CALL são estáticas e não provam que um caminho foi executado.
- Chamadas por vtable/IDispatch não foram convertidas em nomes de métodos sem TypeInfo/contrato correspondente.
- O consumidor estático de `004DC180` está localizado em `basSenhaMes.Proc_8_2`; a ordem temporal completa de todos os acessos ainda não foi reconstruída.
- `RotinasSQL.bas` não é irrelevante ao programa: contém rotinas de DataEnvironment, formatação e controle de versão. Porém, não há evidência direta de que seus três procedimentos sejam chamados pelos sete procedimentos `Proc_8_*` de senha.
- Não desenhar aresta direta RotinasSQL → basSenhaMes enquanto não houver CALL, xref de global ou contrato runtime comprovado.


## Confirmação do esquema fornecida pelo responsável

O responsável confirmou a tabela `_TabCod` e os campos `CHAVE` e `ULTIMO`, com a chave `Cd_Meta` e conteúdo mascarado (`***`). O grafo passa a tratar tabela/campos como confirmados por declaração; tipos, comprimento, nulabilidade e validação independente do catálogo permanecem pendentes. Nenhum valor real de `ULTIMO` foi consultado ou reproduzido.

## Revisão da aresta COM de cmdOK_Click

O inventário COM resolve 00419C7C como IID de VB6.VBGlobal; 00419C8C é um descritor COMDEF, não IID. O slot +0014h em modVBGuard é VB6.VBGlobal.get_App, conforme COM_VTABLE_SLOT_MAP_FORM_FLOW.csv.

A chamada de frmSenhaMes.cmdOK_Click usa a mesma instância no slot +0010h e passa Me como argumento. Isso é fortemente compatível com VB6.VBGlobal.Unload(Object), embora a TypeLib completa não esteja versionada para confirmação direta. O grafo deve classificar a aresta como VBGlobal+0x10 (provável Unload(Me)), não como validação/autenticação. A BSTR transferida para 004DC180 tem consumidor estático localizado em basSenhaMes.Proc_8_2; a evidência absoluta e os limites de cobertura estão registrados no CROSS_AUDIT_CHECKPOINT.md.


O DDL SQL Server dbBingo.sql disponível no Library confirma `dbo._TabCod` com `CHAVE varchar(50) NOT NULL` e `ULTIMO varchar(50) NULL`. A versão convertida dbBingo_postgresql18.sql preserva a mesma estrutura. A validação contra sys.tables/sys.columns do MDF anexado ainda não foi reproduzida; ver SCHEMA_AND_SQL_EVIDENCE.md.

## Nova aresta de dados: `004DC180` → `basSenhaMes.Proc_8_2`

O mapa `PE_MAP_A_2.txt` registra:
- `frmSenhaMes.cmdOK_Click` (`004902C0)), `004903C2): endereço `004DC180) carregado como destino do helper de transferência da BSTR.
- `basSenhaMes.Proc_8_2` (`0048D730)), `0048D7E2): referência à mesma global.
- `Proc_8_2), `0048D9B3): leitura de `[004DC180]`, seguida de chamada interna em `0048D9BE`.

A aresta `frmSenhaMes.cmdOK_Click → 004DC180 → basSenhaMes.Proc_8_2` passa a ser **confirmada como fluxo estático de dados**. Isso identifica um consumidor, mas não revela nem autoriza reconstruir a semântica de credenciais da rotina. O nó da rotina permanece opaco no grafo; os detalhes internos de transformação/validação ficam deliberadamente fora do pacote.


## Confirmação independente por REA + Ghidra (20/12/2026)

O workflow REA/Ghidra 12.2 reconheceu as seis entradas de função já catalogadas e corroborou os xrefs do grafo:
- `0048A9D9`, `0048B806`, `0048C437`: chamadas de `Proc_8_0` para `Proc_8_2`.
- `0048D794`: chamada de `Proc_8_2` para `Proc_8_3`.
- `004903C2`, `0048D7E2`, `0048D9B3`: as três referências observadas à global `004DC180`, com origem/destino coerentes com o fluxo de dados já registrado.

O Ghidra acrescenta uma chamada de entrada para `Proc_8_0` em `004AD7B5`, originada na função auto-nomeada `FUN_004acc40`. Adicionar como dependência externa confirmada por referência estática, sem atribuir semântica funcional à função chamadora.

O Ghidra também apresenta uma referência de entrada para `frmSenhaMes.cmdOK_Click` em `0040D88A`, classificada pelo gerenciador de referências como `UNCONDITIONAL_CALL`, embora a instrução de origem seja `JMP`. É uma aresta anômala candidata a thunk/transferência; não classificá-la como chamada convencional até revisão adicional.

A global `004DCB20` apresenta um conjunto amplo de referências em outras funções do executável, incluindo `00483880`, `004ACC40`, `004B4F50`, `004B6F90`, `004CD2C0`, `004CDC20` e `004D89D0`, além de `frmSenhaMes.cmdOK_Click`. Isso amplia o cluster de referências compartilhadas, mas não identifica por si só propriedade, identidade COM ou semântica dos métodos. `VBGlobal+0x10) permanece sem assinatura formal confirmada.

Evidência detalhada, hashes e limitações: `REA_GHIDRA_READBACK_2026-12-20.md`.

## Consolidação quantitativa da global compartilhada `004DCB20` — REA/Ghidra

A leitura linha a linha do artefato Ghidra identificou 115 referências de entrada à global em 14 funções. Entre elas:
- `RotinasSQL.Proc_3_2` (`00483880`): 30 referências.
- `frmSenhaMes.cmdOK_Click` (`004902C0`): 5 referências.
- `modVBGuard.Proc_16_0_4D89D0` (`004D89D0`): 5 referências.
- `FUN_004ACC40` (`004ACC40`): 5 referências, além da chamada direta para `Proc_8_0` em `004AD7B5`.

O achado liga estaticamente `RotinasSQL.Proc_3_2` ao cluster de referências da global usada também pelo formulário e pelo VBGuard. Isso **não** demonstra chamada de `RotinasSQL` a `basSenhaMes`, nem identifica semântica COM, ownership ou comportamento da instância. A contagem por função está documentada no relatório `REA_GHIDRA_READBACK_2026-12-20.md`.


## Refinamento Ghidra: caller externo e stubs de entrada

A segunda execução REA/Ghidra confirmou uma aresta adicional de entrada:

- `FUN_004ACC40` (corpo `004ACC40–004ADCF4`) → `basSenhaMes.Proc_8_0` por `CALL` em `004AD7B5` (bytes `E886C3FDFF`).

A entrada de `frmSenhaMes.cmdOK_Click` em `004902C0` recebe transferência a partir de `0040D88A`, bytes `E9312A0800`, decodificada como `JMP 0x004902C0`, flow type `CALL_TERMINATOR`, sem fall-through e sem função proprietária reconhecida. O mesmo padrão de transferência aparece em `0040D897 → 00490700` e `0040D8A4 → 00490AB0`. Classificar as três origens como **stubs de transferência por JMP / thunks candidatos**, não como chamadas convencionais. A estrutura completa do dispatch ainda não foi provada.

A nova evidência não muda o fluxo de dados de `004DC180`, nem atribui semântica à função `FUN_004ACC40`. O relatório de execução e bytes está em `REA_GHIDRA_READBACK_2026-12-20.md`.


## Contexto de instruções do cluster 004DCB20

A segunda saída Ghidra contém contexto para todos os 115 endereços de origem (115/115). Dez funções repetem um grupo de cinco referências: CMP [004DCB20],0; PUSH 004DCB20; duas cópias MOV do endereço global para armazenamento local; e uma leitura indireta MOV por registrador. Quatro outras funções têm três ou seis referências e variantes do mesmo padrão.

A leitura permite classificar o cluster como padrão compartilhado de acesso/referência a objeto ou estado global. Não permite nomear a classe, identificar a instância COM concreta ou atribuir função de autenticação. O fluxo 004DC180 foi também precisado: 004903C2 e 0048D7E2 carregam o endereço global; 0048D9B3 lê o conteúdo global. basSenhaMes.Proc_8_2 é o consumidor estático confirmado.


## Cruzamento nominal das funções do cluster 004DCB20

O mapa `decompiler/vb decompiler/MAPA_PROCEDIMENTOS_142.csv` foi consultado por VA exata. As dez funções previamente rotuladas `FUN_...` no relatório Ghidra possuem correspondência explícita no inventário:

| VA | Módulo/objeto | Nome lógico | Estado no mapa |
|---|---|---|---|
| `0047D3E0` | `frmConfigGeralRodada` | `cmdFechar_UnknownEvent_9` | `contrato_slot` |
| `00494A40` | `frmProgramacao` | `cmdFechar_Click` | `contrato_slot` |
| `004B4F50` | `frmSorteioRandomico` | `Form_Load` | `parcial` |
| `004B6F90` | `frmSorteioRandomico` | `Form_Unload` | `parcial` |
| `004CD2C0` | `frmSorteioRandomico` | `FinalizarVenda` | `parcial` |
| `004CDC20` | `frmSorteioRandomico` | `IniciarJogo` | `parcial` |
| `004D96F0` | `modVBGuard` | `Proc_16_2_4D96F0` | `parcial` |
| `004D9B60` | `frmVBGuard` | `cmdEmail_Click` | `parcial` |
| `004DA2B0` | `frmVBGuard` | `Proc_17_6_4DA2B0` | `parcial` |
| `004DA630` | `frmVBGuard` | `cmdAcao_Click` | `parcial` |

A associação é por VA exata no CSV; não é inferida pelo padrão de instruções. Os estados `parcial` e `contrato_slot` foram preservados. Assim, os rótulos `FUN_...` podem ser substituídos por esses nomes de inventário em relatórios de xref, mas não se deve declarar implementação integral nem atribuir semântica adicional aos consumidores de `004DCB20`.

Fonte de mapeamento: `decompiler/vb decompiler/MAPA_PROCEDIMENTOS_142.csv`, branch `decompiler`, coluna `va` cruzada com `objeto_export`, `declaracao_export`, `arquivo_vb`, `nome_logico` e `status`.


## Inventário completo das 14 funções com xrefs de entrada para `004DCB20`

O universo das 14 funções Ghidra foi cruzado integralmente por VA com `MAPA_PROCEDIMENTOS_142.csv`. O resultado completo é:

| VA | Módulo/objeto | Nome lógico | Status do mapa | Observação de xref |
|---|---|---|---|---|
| `0047D3E0` | `frmConfigGeralRodada` | `cmdFechar_UnknownEvent_9` | `contrato_slot` | grupo recorrente de cinco refs |
| `00483880` | `RotinasSQL` | `VersaoModulo` (`Proc_3_2_483880`) | `parcial` | 30 refs; maior cluster |
| `004902C0` | `frmSenhaMes` | `cmdOK_Click` | `rastreado_sem_traducao` | grupo recorrente de cinco refs |
| `00494A40` | `frmProgramacao` | `cmdFechar_Click` | `contrato_slot` | grupo recorrente de cinco refs |
| `004ACC40` | `Rotinas` / `INICIALIZACAO` | `Main` (`Proc_14_13_4ACC40`) | `parcial` | caller com CALL para `Proc_8_0` em `004AD7B5` |
| `004B4F50` | `frmSorteioRandomico` | `Form_Load` | `parcial` | grupo recorrente de cinco refs |
| `004B6F90` | `frmSorteioRandomico` | `Form_Unload` | `parcial` | grupo recorrente de cinco refs |
| `004CD2C0` | `frmSorteioRandomico` | `FinalizarVenda` | `parcial` | grupo recorrente de cinco refs |
| `004CDC20` | `frmSorteioRandomico` | `IniciarJogo` | `parcial` | grupo recorrente de cinco refs |
| `004D89D0` | `modVBGuard` | `Proc_16_0_4D89D0` | `parcial` | grupo recorrente de cinco refs |
| `004D96F0` | `modVBGuard` | `Proc_16_2_4D96F0` | `parcial` | seis refs |
| `004D9B60` | `frmVBGuard` | `cmdEmail_Click` | `parcial` | três refs |
| `004DA2B0` | `frmVBGuard` | `Proc_17_6_4DA2B0` | `parcial` | três refs |
| `004DA630` | `frmVBGuard` | `cmdAcao_Click` | `parcial` | três refs |

### Fechamento do cruzamento

- 14/14 VAs do conjunto de funções com referências a `004DCB20` possuem linha correspondente no mapa nominal.
- `00483880` é o maior cluster (30 referências) e está mapeado a `RotinasSQL.Proc_3_2` / `VersaoModulo`.
- `004ACC40` está mapeado a `Rotinas.Proc_14_13_4ACC40` / `Main`; a chamada `CALL` para `basSenhaMes.Proc_8_0` em `004AD7B5` continua sendo evidência independente de callgraph.
- `004902C0` está mapeado a `frmSenhaMes.cmdOK_Click`, mas seu status no inventário permanece `rastreado_sem_traducao`.
- Os nomes e status são metadados do inventário. Não atribuem finalidade específica a `004DCB20`, não provam relação de autenticação e não promovem procedimentos parciais a reconstruídos.



## Etapa seguinte — separar dependências de dados e chamadas (20/12/2026)

A recontagem do artefato Ghidra `50665467642` confirma que o readback anterior foi direcionado a dez alvos, e não a todos os 14 consumidores da global. Para os 14 procedimentos nomeados, esse artefato fornece o inventário de referências a `004DCB20`, mas não uma matriz completa de chamadas de entrada entre os 14: ausência de linha em `references.tsv` para um endereço não pode ser interpretada como ausência de chamada, pois o endereço não integrava `TARGETS`.

O readback anterior ainda comprova separadamente estas chamadas internas/externas:

- `Rotinas.Proc_14_13_4ACC40` → `basSenhaMes.Proc_8_0` em `004AD7B5` (`CALL`).
- `basSenhaMes.Proc_8_0` → `Proc_8_2` em `0048A9D9`, `0048B806` e `0048C437` (`CALL`).
- `basSenhaMes.Proc_8_2` → `Proc_8_3` em `0048D794` (`CALL`).
- `0040D88A`, `0040D897` e `0040D8A4` transferem por `JMP` para entradas do formulário; não são chamadas convencionais de função identificadas.

Foi ampliado `SenhaMesXrefReadback.java` na branch `decompiler`, commit `7b02b4d58719e17df8169797b570a89f20ddfc1f`, para incluir como alvos as 12 VAs restantes do cluster `004DCB20`, além dos alvos originais. O script já exporta, para cada função-alvo, referências IN e chamadas/jumps OUT; a nova execução deverá permitir construir matriz de chamadas observadas entre os 14 endereços e identificar as lacunas reais. Até o momento, não foi localizado run REA/Ghidra concluído para esse commit, portanto nenhum resultado de callgraph ampliado é afirmado neste checkpoint.

Critério de leitura: distinguir `CALL`/`COMPUTED_CALL`, `JMP`, referência de dados e padrão de acesso à global. A presença da global em duas funções é relação de estado compartilhado, não prova de chamada ou dependência funcional direta.

## Readback ampliado de chamadas — REA/Ghidra run 50669245552

O readback ampliado executou o script contra as 14 VAs do cluster 004DCB20, as três entradas principais de basSenhaMes, os três procedimentos de frmSenhaMes e os alvos auxiliares. O artefato rea-ghidra-senhames-50669245552 contém functions.tsv, references.tsv e instruction-context.tsv. Foram exportadas 2.178 referências no total (257 IN e 1.921 OUT). O PE manteve SHA-256 idêntico antes/depois: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.

### Chamadas diretas observadas entre as funções-alvo

| Origem | Callsite | Destino | Tipo Ghidra |
|---|---:|---|---|
| basSenhaMes.Proc_8_0 | 0048A9D9 | basSenhaMes.Proc_8_2 | UNCONDITIONAL_CALL |
| basSenhaMes.Proc_8_0 | 0048B806 | basSenhaMes.Proc_8_2 | UNCONDITIONAL_CALL |
| basSenhaMes.Proc_8_0 | 0048C437 | basSenhaMes.Proc_8_2 | UNCONDITIONAL_CALL |
| basSenhaMes.Proc_8_2 | 0048D794 | basSenhaMes.Proc_8_3 | UNCONDITIONAL_CALL |
| Rotinas.Proc_14_13_4ACC40 / Main | 004AD7B5 | basSenhaMes.Proc_8_0 | UNCONDITIONAL_CALL |
| Rotinas.Proc_14_13_4ACC40 / Main | 004AD874 | RotinasSQL.Proc_3_2 / VersaoModulo | UNCONDITIONAL_CALL |
| modVBGuard.Proc_16_0_4D89D0 | 004D9018 | modVBGuard.Proc_16_2_4D96F0 | UNCONDITIONAL_CALL |

A nova chamada 004AD874 é evidência direta de Main → RotinasSQL.Proc_3_2. Ela não demonstra uma chamada de RotinasSQL para o módulo de senha. A aresta Main → Proc_8_0 em 004AD7B5 foi reproduzida na mesma execução.

### Limites do grafo ampliado

- As sete linhas acima são as chamadas/jumps resolvidas cujo destino coincide com uma das VAs de função-alvo neste readback.
- O conjunto de saídas inclui 1.133 referências COMPUTED_CALL; seus destinos indiretos não foram convertidos em nomes de métodos ou funções sem resolução independente. Não as contar como chamadas confirmadas entre módulos.
- A cobertura de descoberta do REA continua indicada como desconhecida. Ausência de aresta neste recorte não prova ausência de chamada no programa inteiro.
- Referências de dados à global 004DCB20 permanecem separadas das arestas CALL. A global compartilhada não deve ser usada como substituto de uma relação de chamada.
- Os stubs JMP em 0040D88A, 0040D897 e 0040D8A4 continuam classificados como transferências candidatas, não como chamadas convencionais.

O artefato preserva somente metadados de endereços, referências e contexto de instrução; não exporta pseudocódigo nem descreve lógica de credenciais. Ver também REA_GHIDRA_READBACK_2026-12-20.md.

## Classificação provisória de chamadas indiretas

A execução 50669245552 contém 1.133 referências `COMPUTED_CALL`, distribuídas por 22 funções-alvo. Os destinos foram serializados como identificadores `EXTERNAL:xxxxxxxx`. Até que a resolução via ExternalManager, imports/relocations ou vtables produza símbolos independentes, esses destinos permanecem opacos: não os rotular como métodos COM, IDispatch ou funções VB6 específicas.

A instrumentação Ghidra foi atualizada no commit `bc8bba69724a04759a06e98c1f62c2b9daaf5c50` da branch `decompiler` para exportar contexto de cada callsite e metadados ExternalLocation em `computed-call-targets.tsv`. Aguardando nova execução para validar o script e classificar apenas os destinos com símbolo recuperado.


## Atualização — resolução dos destinos indiretos pelo runtime VB6

A execução [50672360388](https://github.com/alexoaraujo/sorteio/actions/runs/50672360388) validou a correção da API ExternalManager e concluiu com sucesso. O artefato `rea-ghidra-senhames-50672360388` resolve 1.133/1.133 `COMPUTED_CALL` para `MSVBVM60.DLL`; o contexto cobre 1.133/1.133 callsites e todos são instruções `CALL`. Há 91 rótulos externos distintos: 1.028 referências com rótulos simbólicos e 105 referências `Ordinal_N` (22 ordinais distintos). O campo `original_import_name` está vazio em todas as linhas.

Os nomes resolvidos incluem auxiliares de runtime Visual Basic 6 (`__vba*`). Portanto, o recorte agora identifica dependências externas do runtime, não 1.133 chamadas entre funções do projeto nem 1.133 métodos COM. Os 105 ordinais permanecem sem nome e sem interpretação. As sete arestas diretas entre funções-alvo continuam independentes e inalteradas; cobertura global REA permanece desconhecida. Integridade do PE confirmada pelo SHA-256 idêntico antes/depois. Ver seção 26 de `REA_GHIDRA_READBACK_2026-12-20.md`.


## Atualização — nomes PE dos 22 ordinais MSVBVM60

A tabela PE da DLL versionada foi lida sem executar a DLL. SHA-256 fixado e conferido: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`. O ImageBase é `0x66000000`; o diretório contém 635 exports. Os 22 ordinais que correspondiam às 105 referências sem nome no readback anterior foram resolvidos por correspondência direta na tabela de exportações. A distribuição completa ordinal → exportação → contagem/callers está na seção 27 de `REA_GHIDRA_READBACK_2026-12-20.md`.

O total de 105 referências permanece inalterado; apenas a identificação dos destinos externos foi refinada. Arestas para `MSVBVM60.DLL!rtc*` continuam dependências externas do runtime, nunca chamadas internas do projeto. A cobertura global REA continua desconhecida. A extração é reproduzível pelo script `extract_msvbvm60_exports.py` e workflow `REA-Sorteio-MSVBVM60-Exports.yml`.


## Reconciliação final das chamadas externas — 1.133/1.133

O cruzamento dos labels de `computed-call-targets.tsv` com a tabela PE do runtime fixado confirma 91/91 labels distintos: 69 nomes simbólicos já apresentados pelo ExternalManager existem literalmente na tabela de exports e 22 ordinais foram resolvidos por ordinal. Assim, todas as 1.133 referências COMPUTED_CALL deste recorte têm export correspondente em `MSVBVM60.DLL`; nenhuma permanece sem correspondência. O campo `original_import_name` vazio continua sendo uma limitação documental. Ver seções 27 e 28 de `REA_GHIDRA_READBACK_2026-12-20.md`.

Esta é uma reconciliação nominal do conjunto de chamadas externas, não prova de comportamento funcional nem de cobertura global do executável. Não altera o grafo de sete chamadas internas confirmadas.


## Censo RTC por procedimento

O relatório REA, seção 29, agora discrimina os exports `rtc*` por caller. No cluster `basSenhaMes`: `Proc_8_0` tem 21 chamadas RTC, `Proc_8_2` tem 3 e `Proc_8_3` tem 35; `frmSenhaMes.Proc_9_2` tem uma chamada a `rtcArray`. `cmdOK_Click` e `Form_Load` não têm chamadas aos 22 ordinais RTC neste recorte. `RotinasSQL.Proc_3_2` tem 22 chamadas RTC, incluindo uma referência a `rtcGetSetting`. É apenas inventário de dependências externas; não interpreta dados, parâmetros ou lógica de credenciais.


## Contrato COM confirmado — VB6.VBGlobal

O callsite de `frmSenhaMes.cmdOK_Click` em `vtable+0x10` está agora identificado formalmente como `VB6.VBGlobal::Unload([in] IDispatch* object)`, com argumento Form. A IDL de VB6.OLB confirma IID `FCFB3D22-A0FA-1068-A738-08002B3371B5` e ordem `Load`, `Unload`, `App`; o layout publicado da vtable confirma offsets `+0x0C`, `+0x10`, `+0x14`. O slot `+0x14` usado por VBGuard é `App()` / `get_App`. Fontes e limite sobre a atribuição do CLSID ao descritor `00419C8C`: seção 30 do relatório REA e `COM_CALL_CONTRACT.md`.

Isso fecha o nome/assinatura do membro COM, não sua ligação com a lógica de credenciais. `Unload(Me)` não prova validação de senha; a BSTR em `004DC180` continua tendo consumidor estático em `basSenhaMes.Proc_8_2`, sem interpretação de conteúdo.


## Identidade COM consolidada — descritor 00419C8C

A leitura estática de `00419C60–00419CAF` no run Ghidra [50675145364](https://github.com/alexoaraujo/sorteio/actions/runs/50675145364) confirma que o descritor COMDEF em `00419C8C` referencia dois GUIDs: CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5` (ponteiro em `00419C90` para `00419C6C`) e IID `FCFB3D22-A0FA-1068-A738-08002B3371B5` (ponteiro em `00419C94` para `00419C7C`). O objeto global é, portanto, a coclasse VB6 Global implementando `VB6.VBGlobal`. A aresta de `frmSenhaMes.cmdOK_Click` no slot `+0x10` é `Unload(Me)`; em VBGuard, `+0x14` é `App()`. Classificar como ciclo de vida do formulário, não como autenticação. Esta identificação não altera o fluxo estático de dados de `004DC180` nem o status opaco das rotinas de credenciais.


## Fidelidade estrutural da interface — atualização

A fonte exportada de frmSenhaMes foi cruzada campo a campo com o scaffold. A reconstrução preserva as propriedades do Form (ScaleMode, AutoRedraw, FontTransparent, BorderStyle, LinkTopic, ClientLeft/Top/Width/Height, ShowInTaskbar, StartUpPosition), geometria e TabIndex dos controles, botão Default e o comportamento de apresentação de Form_Load: não zera Tentativa; se Tentativa > 1, altera o Caption para incluir o número da tentativa. O evento cmdOK_Click continua deliberadamente conectado apenas ao mock sem autenticação. Matriz e detalhes em README.md e TEST_MATRIX.md.


## Global Variant compartilhada 004DC038 — evidência de referência

O readback Ghidra 12.2 [50679288655](https://github.com/alexoaraujo/sorteio/actions/runs/50679288655) identifica nove referências de dados IN a `004DC038`, distribuídas entre nove funções/formulários. Cada referência é uma instrução `MOV ECX,0x4dc038` (bytes `B938C04D00`). O conjunto nominal é: `frmDtIniSorteio.Proc_0_3`, `envJogoBingo.Proc_1_1`, `frmConfigGeralRodada.Proc_2_11`, `frmFundo.Proc_4_0`, `frmSelecConfig.Proc_6_4`, `frmImgBola.Proc_7_1`, `frmSenhaMes.Proc_9_2`, `frmProgramacao.Proc_10_18` e `frmSorteioRandomico.Proc_15_48`.

O readback adjacente [50680040704](https://github.com/alexoaraujo/sorteio/actions/runs/50680040704) confirmou que os nove MOVs são seguidos pelo mesmo CALL a `MSVBVM60.DLL!__vbaVarMove`. O readback ampliado [50682668273](https://github.com/alexoaraujo/sorteio/actions/runs/50682668273) também confirmou a instrução imediatamente anterior: todos os nove callsites executam `LEA EDX,[EBP - n]`, depois `MOV ECX,0x4dc038`, e em seguida `__vbaVarMove`. Os offsets locais são `-0x20` (seis callsites), `-0x24`, `-0x28` e `-0x30` (um cada). Isso fecha o padrão estrutural adjacente 9/9, sem identificar conteúdo, direção semântica, finalidade ou ciclo de vida da global. Não ler nem exportar seu conteúdo.


### Contexto de origem — 9/9 callsites

| Procedimento | VA do `LEA` | Slot local em EDX | VA do MOV global | VA do CALL |
|---|---:|---:|---:|---:|
| `frmDtIniSorteio.Proc_0_3` | `0047AC8D` | `EBP-0x20` | `0047AC90` | `0047AC95` |
| `envJogoBingo.Proc_1_1` | `0047B91D` | `EBP-0x20` | `0047B920` | `0047B925` |
| `frmConfigGeralRodada.Proc_2_11` | `00481A4D` | `EBP-0x20` | `00481A50` | `00481A55` |
| `frmFundo.Proc_4_0` | `00485D8D` | `EBP-0x20` | `00485D90` | `00485D95` |
| `frmSelecConfig.Proc_6_4` | `00489730` | `EBP-0x24` | `00489733` | `00489738` |
| `frmImgBola.Proc_7_1` | `00489AFD` | `EBP-0x20` | `00489B00` | `00489B05` |
| `frmSenhaMes.Proc_9_2` | `00490B6D` | `EBP-0x20` | `00490B70` | `00490B75` |
| `frmProgramacao.Proc_10_18` | `0049EEA7` | `EBP-0x28` | `0049EEAA` | `0049EEAF` |
| `frmSorteioRandomico.Proc_15_48` | `004D8954` | `EBP-0x30` | `004D8957` | `004D895C` |

O padrão é compatível com a preparação de um endereço local e a movimentação de Variant por helper runtime. A classificação acima permanece estritamente instrucional: não declara que os nove locais representem a mesma propriedade, persistência ou estado lógico.


## Correção de estado documental

A chamada `frmSenhaMes.cmdOK_Click` → `VB6.VBGlobal+0x10` está confirmada como `Unload(Me)` pela IDL/vtable e pelo readback local do descritor COMDEF. A ressalva histórica que dizia que a assinatura permanecia pendente foi superada. O slot `+0x14` em VBGuard é `App()/get_App` e permanece separado. A BSTR transferida para `004DC180` tem consumidor estático em `basSenhaMes.Proc_8_2`; não atribuir semântica ao conteúdo nem às operações posteriores.

O inventário da global `004DCB20` totaliza 115 referências em 14 funções. São referências de dados/instruções, não 115 chamadas. O relatório Ghidra identifica, entre outras, `RotinasSQL.Proc_3_2` (30 referências), `frmSenhaMes.cmdOK_Click` (5), `modVBGuard.Proc_16_0_4D89D0` (5), `FUN_004ACC40` (5) e `modVBGuard.Proc_16_2_4D96F0` (6). O restante do mapa nominal consta no `CROSS_AUDIT_CHECKPOINT.md`. Não converter xrefs de dados em arestas CALL; cobertura de descoberta permanece desconhecida.


## Call contracts COM observados fora de frmSenhaMes

A auditoria dos callsites da global `004DCB20` confirmou que o mesmo objeto `VB6.VBGlobal` é utilizado em vários procedimentos. Os membros identificados por slot são `+0x10 = Unload(IDispatch*)` e `+0x14 = App()/get_App`. Os procedimentos `frmSorteioRandomico.FinalizarVenda` e `IniciarJogo` invocam `+0x18`, cujo membro permanece sem nome/contrato confirmado; não inferir a partir da posição do slot.

A matriz de callsites, endereços e limites de evidência está em [SHARED_VBGLOBAL_CALLSITE_AUDIT.md](SHARED_VBGLOBAL_CALLSITE_AUDIT.md). Manter arestas COM separadas das referências de dados a `004DCB20` e das chamadas internas entre procedimentos. Nenhuma dessas observações estabelece lógica de autenticação ou semântica de credenciais.

A correlação adicional em `frmSorteioRandomico.Form_Load` liga `VBGlobal.App()` (`+0x14`) a consultas de `VB6._App.get_Major/get_Minor/get_Revision` nos endereços `004B50F0`, `004B51E7` e `004B52DE`. Essa evidência de consulta de versão é específica desse evento; não generalizar para os demais callsites `App()`.


### Refinamento de VBGlobal+0x18 — objeto retornado

O readback dos quatro CALLs em `frmSorteioRandomico.FinalizarVenda` e `IniciarJogo` mostra que `VBGlobal+0x18` recebe um ponteiro de saída e retorna uma referência de objeto. O código usa imediatamente essa referência em um membro de slot `+0x7C`, com IID de verificação `0041E08C); os operandos imediatos observados são `0x0B` e `0x00`. Os nomes/contratos dos dois membros continuam desconhecidos. Registrar como aresta COM produtor → objeto retornado → chamada COM subsequente, sem atribuir finalidade funcional. Endereços exatos e ressalvas em `SHARED_VBGLOBAL_CALLSITE_AUDIT.md`.


### VBGlobal.get_Screen e cursor global

O slot `+0x18` da interface `VB6.VBGlobal` foi identificado como `get_Screen()` pela vtable pública de `MSVBVM60.CVBApplication` para a mesma CLSID/IID. Nos quatro callsites de `FinalizarVenda` e `IniciarJogo`, o objeto Screen retornado recebe imediatamente uma chamada no slot `+0x7C` com valores alternados `0x0B` e `0x00`. Como esses valores correspondem a `vbHourglass` e `vbDefault`, a sequência é fortemente compatível com `Screen.MousePointer` sendo ativado e restaurado. Manter `_Screen+0x7C = put_MousePointer` como correlação de alta confiança até obter TypeInfo/IDL local e confirmar o GUID no descritor `0041E08C`.