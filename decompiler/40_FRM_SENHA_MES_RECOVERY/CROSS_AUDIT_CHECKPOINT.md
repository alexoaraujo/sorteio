# Checkpoint de auditoria cruzada — 20/12/2026

## 1. Fontes e integridade

Auditoria realizada sobre a branch `decompiler` do repositório `alexoaraujo/sorteio`.

| Fonte | SHA do blob | Uso |
|---|---|---|
| `frmSenhaMes.frm` | `e38dec5408b03b7ed44fd5655a95d02c7be34db7` | callsites do Form |
| `basSenhaMes.bas` | `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c` | chamadas diretas e strings |
| `frmVBGuard.frm` | `38554154dc710dffdeb9489585ce55276a343ea4` | xrefs de objeto global |
| `modVBGuard.bas` | `1499290c8f23caf28a52dd247a9e64f4748b3ef7` | xrefs de objeto global |
| `MODULOS.csv` | `19803528b1b4e0be86e81614e53fcb98c68f482c` | cobertura dos módulos |
| `PROCEDIMENTOS_A.csv` | `52a7a9b9708f34795bbad8a61f63a072fd056e0c` | spans e endereços |
| `INVENTARIO_ESTRUTURAL_SENHA.csv` | `77d9f7136176a43ccc7676994a3c8364c5a10e7a` | contagem de procedimentos |
| `COBERTURA_ARQUIVOS.csv` | `ddcdc4bdc831d0e4b75441a7bb05fd5bd8b939f2` | estado da tradução |
| `DBBINGO_MDF_SCHEMA_AUDIT.md` | `49f6b28f082aa5e4f768d902a1e8bf413b6622d0` | proveniência do catálogo |

## 2. Achado COM — objeto compartilhado

A global `004DCB20` e o descritor de inicialização `00419C8C` são usados não apenas em `frmSenhaMes.cmdOK_Click`, mas também em rotinas de `frmVBGuard.frm` e `modVBGuard.bas`.

- `frmSenhaMes.cmdOK_Click`: chamada no deslocamento de vtable `+0010h`.
- `frmVBGuard.frm` (`cmdEmail_Click`, `cmdAcao_Click`): chamadas da mesma global, incluindo deslocamento `+0014h`.
- `modVBGuard.bas` (`Proc_16_0_4D89D0`, `Proc_16_2_4D96F0`): mesma global/descritor, chamada `+0014h`.

Isso demonstra reuso do objeto global pelo subsistema VBGuard. Não identifica CLSID/IID nem os métodos. Não prova que a chamada de `cmdOK_Click` valide credenciais, nem que seja somente tratamento de erro. A BSTR em `004DC180` ainda não tem consumidor confirmado.

## 3. Cobertura de tradução — correção importante de status

O arquivo `COBERTURA_ARQUIVOS.csv` registra:

| Módulo | Procedimentos exportados | Sem tradução | Cobertura traduzida |
|---|---:|---:|---:|
| `basSenhaMes.bas` | 7 | 7 | 0% |
| `frmSenhaMes.frm` | 3 | 3 | 0% |

Logo, a listagem exportada contém assembly anotado, não uma reconstrução VB6 equivalente. O scaffold em `40_FRM_SENHA_MES_RECOVERY` é uma UI isolada com adaptador mock e não deve ser contabilizado como tradução do módulo original.

## 4. DBBINGO — o que a evidência prova

A auditoria do MDF identifica SQL Server 2008 R2, MDF de 2.359.296 bytes e SHA-256 `4a2c637219ac72d9d4e33d1a75d4602d83c129cdc56bf0642203f7117217a0af`. O catálogo recuperado reporta 177 tabelas e 1.279 colunas, sem exportação de linhas de usuário; o LDF separado não foi fornecido.

O arquivo de resumo contém métricas e fingerprints, mas não lista nomes de todas as tabelas. O JSON DSX é explicitamente um subset de 9 tabelas/109 colunas e não contém `_TabCod`. Portanto:
- não se pode concluir que `_TabCod` inexiste no MDF;
- não se pode afirmar que sua presença foi confirmada no catálogo completo;
- `_TabCod`, `Chave`, `Cd_Meta` e `ULTIMO` permanecem evidência de strings/código, não prova de linha ou valor;
- não consultar nem exportar o valor de `ULTIMO`.

A comparação read-only com Neon confirma correspondência de schema agregado (177 tabelas/1.279 colunas e fingerprint documentado), mas não substitui a listagem nominal do catálogo nem prova a existência de dados operacionais.

## 5. Próximos gates verificáveis

1. Obter o artefato nominal completo do catálogo MDF (somente nomes/colunas/tipos/nulabilidade) e testar especificamente a existência de `_TabCod`.
2. Obter TypeInfo/typelib/registro COM já autorizado, se existente, para resolver `00419C8C` e os métodos; sem inferir por nomes de strings.
3. Fazer xref completo das leituras/escritas de `004DC180`; manter consumidor como desconhecido até evidência.
4. Executar novamente o workflow estático e registrar o run associado ao novo head.
5. Fazer build VB6 somente em bancada isolada, sem conexão com DBBINGO e sem executar o PE original.

## 6. Limites

Nenhuma senha, linha de usuário, PII ou segredo foi consultado. Nenhuma escrita foi feita no banco. Não implementar rotina de geração/derivação/validação de senha nem contornar autorização. Não substituir o binário original.


## 7. Complemento de inventário COM/TypeLib — 20/12/2026

A inspeção dos diretórios completos de decompiler/15_SORTEIO_EXE identificou apenas um arquivo no diretório 04_TYPELIBS: MSDERUN_TYPELIB_1_1033.tlb. O contrato MSDERUN_TYPELIB_ORIGINAL.json descreve LIBID 3D5C6BF0-69A3-11D0-B393-00A0C9055D8E, versão 1.0, com interfaces da biblioteca MSDERUN. Essa biblioteca não foi correlacionada ao descritor 00419C8C; não deve ser usada para nomear o objeto global 004DCB20.

Também foram examinados DE_NEW2_INTERFACE_METADATA.json (objectinfo 0040EDDC, global_base 004DC05C e global_instance 004DC064), DE_NEW2_CREATION_SITES.csv, DE_NEW2_ALIAS_XREF.csv, COM_VTABLE_SLOT_MAP.csv, COM_VTABLE_CALLS_FORM_FLOW.csv, COM_VTABLE_CALLS_TIMERS_ADO.csv, FORM_METHODLINKS_V4.csv e XREF_REL32_B.csv. Esses artefatos tratam de outros objetos, de interfaces ADO/VB6 ou de chamadas/anchors de formulário; nenhum correlaciona os callsites de senha/VBGuard a uma interface nomeada.

**Resultado:** no inventário atualmente versionado, não foi encontrada TypeLib/TypeInfo correspondente ao objeto inicializado por __vbaNew2(00419C8C). Isso é ausência no conjunto inspecionado, não prova de inexistência no executável original, em registro COM externo ou em outro pacote ainda não fornecido.

## 8. CI — falha diagnosticada

A execução do workflow para o merge-ref do PR #19 foi 50657445812 (run 28), conclusão failure. Treze verificações passaram; uma falhou: COM call contract documents unresolved identity. O log mostra que o contrato contém a informação, mas o checker fazia comparação textual sensível a maiúsculas/minúsculas (não identificado versus Não identificado). O checker foi ajustado para normalizar o texto antes da comparação. A correção só será considerada validada após novo run concluído com sucesso.

## 9. Próximos gates

1. Aguardar/inspecionar novo run do workflow e preservar logs.
2. Fazer xref de dados global completo de 004DC180 e referências ao descritor 00419C8C em artefatos adicionais, sem inferir semântica de credenciais.
3. Obter catálogo nominal MDF (somente metadados) para resolver a existência de _TabCod; o resumo atual não basta.
4. Manter PR draft e não mesclar até aprovação técnica e gates de build/teste isolado.


## 10. CI run 32 — causa raiz e segunda correção

O run 32 (`50660911826`) terminou em failure. O log confirma 13 verificações aprovadas e uma falha em `COM call contract documents unresolved identity`. A comparação já estava normalizada para minúsculas, mas o checker ainda exigia a frase formatada exatamente como `slot +0010h`; esse formato é frágil diante de variações de Markdown. A asserção foi simplificada para exigir o token estrutural `+0010h`, além dos endereços e da declaração de identidade não identificada. A validação permanece pendente até novo run.


## 11. CI run 34 — aprovado

O run `50661620585` (run 34), para o commit `5ac2aff10c0f04435e9c98fa1211633486f95765`, concluiu com `success`. O job `static-scaffold-check` executou e aprovou as 15 verificações offline, incluindo a checagem do contrato COM. Isso valida somente o checker estático do scaffold; não representa compilação VB6 nem equivalência funcional com o executável original.

## 12. Proveniência do catálogo DBBINGO — ressalva refinada

A revisão adicional de `decompiler/11_SQL/RECONCILIACAO_CATALOGO_SQLSERVER_NEON_DBBINGO_20261215.md` mostra que o histórico documenta a recepção/análise de `catalago_dbBingo_AUDIT.rpt` e relata extração do catálogo nativo SQL Server (177 tabelas, 1.279 colunas). Porém, o arquivo bruto `.rpt` não está versionado no tree atual e o relatório publicado não contém a listagem nominal completa das 177 tabelas. O subset DSX também cobre apenas 9 tabelas/109 colunas. Portanto, não é correto afirmar que o catálogo nunca foi extraído; o que permanece sem prova reprodutível no repositório é a presença/ausência nominal de `_TabCod`. Solicitar ou recuperar o `catalago_dbBingo_AUDIT.rpt` original ou uma exportação metadata-only de `sys.tables`/ `sys.columns`, sem consultar valores de linhas.

## 13. Confirmação do esquema `_TabCod` pelo responsável — 20/12/2026

O responsável pelo projeto confirmou a existência da tabela `_TabCod` com os campos `CHAVE` e `ULTIMO`, e informou a chave/linha `Cd_Meta`, com o conteúdo mascarado como `***`.

Atualização de classificação:
- `_TabCod`: **confirmada pelo responsável**.
- `CHAVE` e `ULTIMO`: **campos confirmados pelo responsável**.
- `Cd_Meta`: chave informada; nenhum conteúdo sensível associado será lido ou reproduzido.
- Tipo, tamanho e nulabilidade dos campos: ainda não documentados.
- Catálogo nominal bruto: ainda não versionado, portanto a confirmação declarativa ainda não foi independentemente reproduzida por consulta a `sys.tables`/`sys.columns`.

Esta seção atualiza as ressalvas das seções 4 e 12: já não se deve reportar a existência da tabela como desconhecida. A pendência é a validação independente do catálogo e a obtenção de tipos/nulabilidade, sempre por metadados somente leitura. O valor real de `ULTIMO` permanece fora do escopo. Nenhuma consulta de linhas, escrita ou alteração de banco foi realizada.

## 14. Revisão COM do fluxo de frmSenhaMes — VBGlobal

A revisão dos artefatos COM existentes esclarece parcialmente a identidade antes classificada como desconhecida:

- 00419C7C é o IID FCFB3D22-A0FA-1068-A738-08002B3371B5, identificado como VB6.VBGlobal.
- 00419C8C é um descritor COMDEF passado a __vbaNew2, não um IID.
- A instância global 004DCB20 é chamada em modVBGuard.Proc_16_0_4D89D0 no slot +0014h; a verificação usa o IID 00419C7C. O inventário COM_VTABLE_SLOT_MAP_FORM_FLOW.csv resolve VB6.VBGlobal +0x14 como get_App.
- frmSenhaMes.cmdOK_Click (004902C0) chama a mesma instância no slot +0010h, passando o próprio Form (Me) como argumento e verificando HRESULT com o mesmo IID 00419C7C.

O slot +0010h é fortemente compatível com VB6.VBGlobal.Unload(Object): está entre Load (+000Ch) e get_App (+0014h), e recebe um objeto Form. A TypeLib completa de VB6.VBGlobal não está versionada neste pacote, então Unload fica como identificação de alta confiança, ainda pendente de confirmação direta da assinatura.

**Efeito no grafo:** a chamada cmdOK_Click → VBGlobal+0x10 não deve ser tratada como método de autenticação. A leitura de txtSenha.Text e sua transferência para 004DC180 são confirmadas; a chamada subsequente é compatível com descarregar o próprio formulário. O consumidor posterior da BSTR em 004DC180 continua desconhecido. A chamada VBGuard +0014h (get_App) é distinta.

Esta revisão substitui a afirmação ampla de que a classe receptora era totalmente desconhecida. Permanecem desconhecidos o consumidor de 004DC180 e a confirmação direta da assinatura de +0010h.

## 15. Refinamento do contrato VB6.VBGlobal e CI run 50 — 20/12/2026

A revisão de `REVISAO_COM_VBGUARD.md`, `VBGUARD_RECONSTRUCAO.md`, `COM_VTABLE_CALLS_FORM_FLOW.csv` e `COM_VTABLE_SLOT_MAP_FORM_FLOW.csv` esclareceu a interface compartilhada:

- IID `FCFB3D22-A0FA-1068-A738-08002B3371B5), endereço `00419C7C): `VB6.VBGlobal`.
- Endereço `00419C8C): descritor `COMDEF` passado a `__vbaNew2`; não é IID.
- `modVBGuard.Proc_16_0_4D89D0`: chamada `004DCB20 + 0x14`, HRESULT verificado contra `00419C7C`; o mapa de slots identifica `VB6.VBGlobal.get_App`.
- `frmSenhaMes.cmdOK_Click`: chamada na mesma instância, slot `+0010h`, passando o próprio Form (`Me`) e verificando HRESULT contra o mesmo IID.

O slot `+0010h) é fortemente compatível com `VB6.VBGlobal.Unload(Object)`: está entre `Load` (`+000Ch`) e `get_App` (`+0014h`) e recebe um objeto Form. Como a TypeLib completa de `VB6.VBGlobal` não está versionada no pacote, a identificação fica como **provável / alta confiança**, ainda pendente de confirmação direta da assinatura. Portanto, a chamada de `cmdOK_Click) não deve ser descrita como validação de senha. O consumidor posterior da BSTR movida para `004DC180` continua não localizado.

### CI run 50

O run `50663175087` (run 50), no head `74eaee21f38046ae5a7e3f72f565e945d62e6874`, concluiu com `success`. O job `static-scaffold-check` aprovou **16 verificações offline**, incluindo:
- distinção entre IID `VB6.VBGlobal` e descritor `COMDEF`;
- documentação de `get_App` e da hipótese `Unload(Me));
- manutenção do consumidor de `004DC180` como desconhecido;
- isolamento do scaffold sem ADO/provider/banco/rede.

O resultado valida documentação e scaffold estático. Não houve compilação VB6, execução do PE original, teste de autenticação ou equivalência funcional.


## 16. DDL SQL Server localizado — definição nominal e tipos de _TabCod

A busca nos arquivos do Library encontrou três versões de `dbBingo.sql` (DDL SQL Server). Todas apresentam a mesma definição de `dbo._TabCod` na linha 2917:

- `CHAVE varchar(50) NOT NULL`
- `ULTIMO varchar(50) NULL`

A conversão `dbBingo_postgresql18.sql` preserva esses tipos e a nulabilidade. O cabeçalho de uma versão do DDL declara banco `dbBingo`; outra declara `Projeto_Auditoria`; os cabeçalhos indicam script em 11/12/2026. O responsável já havia confirmado a tabela e os campos, com a chave `Cd_Meta` e conteúdo de `ULTIMO` mascarado como `***`.

**Estado consolidado:** existência, nomes, tipos e nulabilidade de `dbo._TabCod` estão confirmados pelo DDL SQL Server versionado no Library e pela declaração do responsável. A verificação independente contra o catálogo nativo `sys.tables`/`sys.columns` do MDF de origem ainda não foi reproduzida, pois o relatório bruto completo não está no repositório. Não consultar nem exportar valores de linhas; o marcador mascarado não é valor confirmado do banco.

## 17. Xref de dados da global 004DC180 — consumidor localizado

A inspeção direta do mapa PE `PE_MAP_A_2.txt` (branch `decompiler`) identificou:
- `frmSenhaMes.cmdOK_Click` (`004902C0)), instrução `004903C2): carrega `004DC180` como destino do helper de transferência da BSTR.
- `basSenhaMes.Proc_8_2` (`0048D730)), instrução `0048D7E2): referencia a mesma global.
- `Proc_8_2), instrução `0048D9B3): lê o conteúdo da global por `mov EDX,[004DC180]` e segue para chamada interna em `0048D9BE`.

**Resultado:** consumidor estático confirmado: `Proc_8_2). Atualizar o estado anterior “consumidor desconhecido” para “Proc_8_2 — consumidor estático localizado; sem interpretação semântica”. A análise não documenta o processamento interno nem revela lógica de credenciais. Os CSVs `XREF_REL32_A/B` não registram essa relação porque se trata de acesso absoluto a dado, não chamada relativa.

### CI run 63 — validação do xref localizado

O run `50663731429`, no commit `1f791bd4b7765ef77a45d7332757e41db6edbf6a`, concluiu com `success`. O job `static-scaffold-check` aprovou **18 verificações offline**, incluindo a nova asserção que exige o registro de `Proc_8_2` como consumidor estático de `004DC180`. Isso valida a consistência documental do pacote; não compila nem executa o VB6 e não testa autenticação.

### Matriz resumida do xref absoluto de `004DC180`

A busca por bytes little-endian `80 C1 4D 00` nos dez mapas PE A/B versionados encontrou três ocorrências, todas em `PE_MAP_A_2.txt`:

| Módulo/procedimento | VA | Operação estática | Leitura segura |
|---|---:|---|---|
| `frmSenhaMes.cmdOK_Click` | `004903C2` | carrega endereço global como destino de helper | transferência da BSTR já documentada |
| `basSenhaMes.Proc_8_2` | `0048D7E2` | carrega endereço global em ECX | referência ao mesmo destino/global |
| `basSenhaMes.Proc_8_2` | `0048D9B3` | carrega conteúdo de `[004DC180]` em EDX | leitura/consumo da global |

O mapa PE usa acesso absoluto a dados, não `call rel32`; por isso a relação não aparece nos CSVs `XREF_REL32_A/B`. A varredura é limitada aos dez mapas PE disponíveis, não prova ausência de referências em artefatos/binários ainda não incluídos.


## 18. Expansão do xref de chamadas diretas e revisão do inventário TypeLib — 20/12/2026

### Chamadores estáticos de `Proc_8_2` e cadeia local

A revisão dos CSVs versionados `XREF_REL32_A.csv` e `XREF_REL32_B.csv` confirma os seguintes registros direcionados à entrada `0048D730`:

| Origem | Endereço do call | Destino | Classificação |
|---|---:|---:|---|
| `basSenhaMes.Proc_8_0_489B40` | `0048A9D9` | `Proc_8_2 (0048D730)` | chamada relativa direta |
| `basSenhaMes.Proc_8_0_489B40` | `0048B806` | `Proc_8_2 (0048D730)` | chamada relativa direta |
| `basSenhaMes.Proc_8_0_489B40` | `0048C437` | `Proc_8_2 (0048D730)` | chamada relativa direta |

Dentro de `Proc_8_2`, o xref A registra chamada direta em `0048D794` para `Proc_8_3 (0048DDD0)`. Nenhuma chamada externa adicional para `0048D730` apareceu nos dois CSVs examinados. Esta conclusão é limitada à cobertura dos CSVs REL32 A/B versionados; não abrange chamadas indiretas, dispatch COM ou referências fora desses mapas.

### Inventário TypeLib e limite VBGlobal

O inventário `02_CODIGO_RECUPERADO/COM/TYPELIBS.md` lista bibliotecas recuperadas dos recursos PE e artefatos standalone (stdole, DERuntimeObjects, StdFormat, SASMTPLib, Scripting e controles), mas não lista uma TypeLib para `VB6.VBGlobal`. Portanto, a hipótese `VBGlobal+0x10 ≈ Unload(Object)` continua plausível pela ordem dos slots e argumento `Me`, mas não recebeu confirmação formal por TypeLib neste inventário. Não inferir CLSID para a instância compartilhada.

### Correção do grafo

O consumidor estático da global `004DC180` permanece `basSenhaMes.Proc_8_2`, confirmado pelo mapa PE absoluto. O grafo deve ser lido em conjunto com as três chamadas diretas de `Proc_8_0` acima. Nenhuma semântica interna de credenciais foi reconstruída ou registrada.


## 19. Execução REA + Ghidra 12.2 e validação dos xrefs — 20/12/2026

Workflow: `REA-Sorteio-SenhaMes-Ghidra.yml`; run `50664494123`; resultado `success`. Artifact `rea-ghidra-senhames-50664494123`.

### Integridade e reconhecimento de funções
- REA 7.1.0 e provedor Ghidra 12.2 verificados com sucesso.
- PE analisado: x86, base `0x400000), 909.312 bytes.
- SHA-256 antes/depois: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`; cópia de trabalho validada por `cmp`.
- Ghidra reconheceu as seis entradas de função solicitadas: `00489B40`, `0048D730`, `0048DDD0`, `004902C0`, `00490700) e `00490AB0`.
- Resumo REA: 5 segmentos, 317 funções definidas e 2.443 strings definidas. A cobertura de descoberta é explicitamente `unknown`; os totais não provam completude.

### Xrefs corroborados e novos
- Ghidra confirmou chamadas de `Proc_8_0` para `Proc_8_2` em `0048A9D9`, `0048B806) e `0048C437`.
- Confirmou `Proc_8_2 → Proc_8_3` em `0048D794`.
- Confirmou a referência de entrada adicional para `Proc_8_0) em `004AD7B5`, originada em `FUN_004acc40`. Trata-se de nova dependência externa estática, não presente no grafo local anterior.
- Uma referência para `frmSenhaMes.cmdOK_Click` em `0040D88A` foi classificada como `UNCONDITIONAL_CALL`, mas a instrução fonte é `JMP`. Permanece aresta anômala/candidata a thunk; não tratá-la como chamada convencional.
- As três referências à global `004DC180` foram reproduzidas exatamente: `004903C2` no handler do formulário, `0048D7E2` e `0048D9B3` em `Proc_8_2`. O fluxo de dados previamente documentado fica corroborado independentemente pelo Ghidra.
- `004DCB20` tem referências em diversas funções do executável (incluindo `00483880`, `004ACC40`, `004B4F50`, `004B6F90`, `004CD2C0`, `004CDC20), confirmando um cluster global mais amplo. Isso não determina identidade, ownership ou semântica COM; slot `VBGlobal+0x10` segue sem confirmação formal.

### Artefatos e limites
O relatório detalhado `REA_GHIDRA_READBACK_2026-12-20.md` registra os intervalos de função, referências, hash, limitações e classificação de evidência. O artifact contém `functions.tsv`, `references.tsv`, `rea-overview.json), `ghidra.log` e arquivos de integridade.

A análise foi estática. Não houve execução do programa, tentativa de autenticação, consulta SQL ou acesso a valores de `_TabCod.ULTIMO`. O executável original e o banco permaneceram inalterados. O inventário REA informa cobertura desconhecida; ausência de referência no relatório não prova ausência no PE.


## 20. Quantificação do cluster `004DCB20` e refinamento do JMP de entrada

A recontagem direta do `references.tsv` do run REA/Ghidra `50664494123` encontrou 115 referências à global `004DCB20` distribuídas em 14 funções. O maior grupo está em `RotinasSQL.Proc_3_2` (`00483880`), com 30 referências; `frmSenhaMes.cmdOK_Click` e `modVBGuard.Proc_16_0_4D89D0` têm cinco cada. `FUN_004ACC40` também tem cinco referências à global e contém a chamada direta para `Proc_8_0` em `004AD7B5`.

Isso estabelece uma ligação estática entre `RotinasSQL.Proc_3_2` e o cluster global compartilhado, sem provar uma chamada entre `RotinasSQL` e `basSenhaMes`.

A referência de entrada em `0040D88A` para `cmdOK_Click` tem instrução `JMP` e nenhum proprietário de função reconhecido no TSV original. Assim, a origem está fora de uma função identificada pelo Ghidra; permanece transferência/stub candidato, não chamada convencional confirmada.

Uma segunda execução REA/Ghidra foi preparada para ampliar o readback a `004ACC40` e `0040D88A`, exportando bytes, operandos, tipo de fluxo e fall-through em `instruction-context.tsv`. A execução está em andamento; os dados adicionais ainda não são considerados evidência até a conclusão e inspeção do artefato.


## 21. Segunda execução REA/Ghidra — instruções e transferências do formulário

O run `50665467642` (head `d5d43f5fc1500ea6d5f628f0e787abc734ced550`) concluiu com sucesso, incluindo o script de readback direcionado, a verificação de integridade do PE e o upload do artefato `rea-ghidra-senhames-50665467642`.

O arquivo `instruction-context.tsv` confirmou:

| Origem | Bytes | Instrução | Destino | Tipo de fluxo | Fall-through |
|---|---|---|---|---|---|
| `0040D88A` | `E9312A0800` | `JMP 004902C0` | `cmdOK_Click` | `CALL_TERMINATOR` | nenhum |
| `0040D897` | `E9642E0800` | `JMP 00490700` | `Form_Load` | `CALL_TERMINATOR` | nenhum |
| `0040D8A4` | `E907320800` | `JMP 00490AB0` | `Proc_9_2` | `CALL_TERMINATOR` | nenhum |

Nenhuma das três origens foi atribuída a função reconhecida. Portanto, a referência que o gerenciador havia classificado como chamada para `cmdOK_Click` é, em nível de instrução, uma transferência incondicional por JMP, sem retorno/fall-through na origem. As três são classificadas como stubs de transferência / thunks candidatos; não são callsites convencionais. “Thunk” permanece qualificação candidata até que a estrutura completa de dispatch seja demonstrada.

O mesmo artefato confirmou `FUN_004ACC40` com corpo `004ACC40–004ADCF4` e uma instrução `CALL` em `004AD7B5` para `00489B40`, adicionando a dependência externa `FUN_004ACC40 → basSenhaMes.Proc_8_0`.

### Integridade e CI

O SHA-256 do PE antes e depois da execução permaneceu `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` (909.312 bytes). A cópia temporária foi verificada; o arquivo original não foi alterado. O run anterior `50665378812` falhou na etapa direcionada, mas também concluiu a verificação de hash; a conclusão técnica usa o run subsequente bem-sucedido.

Os workflows estáticos do PR #19, runs `50665616827` e `50665611576`, concluíram com sucesso. A validação cobre o scaffold e a documentação estática, não compila VB6, não executa o PE e não comprova equivalência funcional. O PR permanece Draft e não mesclado.


## 22. Contexto individual dos xrefs de 004DCB20 e precisão do fluxo 004DC180

A inspeção do instruction-context.tsv do run 50665467642 cobriu os 115 endereços de origem das referências a 004DCB20 (115/115). Dez funções exibem o mesmo motivo de cinco referências: teste de nulidade CMP [004DCB20],0; passagem do endereço por PUSH 004DCB20; duas cópias do endereço por MOV para armazenamento local; e uma leitura indireta por registrador. As demais quatro funções exibem variantes com três ou seis referências.

Essa repetição sustenta a existência de um padrão compartilhado de acesso/referência a objeto ou estado global. Não prova a classe concreta, o CLSID, o ownership, o propósito funcional de cada função ou relação com autenticação. As 115 referências não devem ser interpretadas como 115 chamadas ou 115 consumidores semanticamente distintos.

O contexto de 004DC180 diferencia: 004903C2 contém MOV ECX,0x4dc180 em cmdOK_Click; 0048D7E2 contém MOV ECX,0x4dc180 em Proc_8_2; 0048D9B3 contém MOV EDX,[0x004dc180], leitura do conteúdo em Proc_8_2. Portanto, a global é passada por endereço em dois pontos e seu conteúdo é lido no terceiro. O consumidor estático permanece basSenhaMes.Proc_8_2; nenhuma semântica do conteúdo é inferida.


## 23. Resolução nominal das dez funções Ghidra do cluster 004DCB20

O cruzamento por VA exata com `decompiler/vb decompiler/MAPA_PROCEDIMENTOS_142.csv` resolveu os dez rótulos genéricos `FUN_...` anteriormente usados para as funções que referenciam a global:

| VA | Módulo/objeto | Nome lógico | Status preservado |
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

O mapeamento é documental e exato por VA; não é inferência semântica. Os estados originais permanecem. O resultado autoriza usar os nomes de inventário nos próximos relatórios de xref, mas não prova que os procedimentos estejam integralmente reconstruídos ou que `004DCB20` tenha um papel funcional específico em cada um.

Fonte: `decompiler/vb decompiler/MAPA_PROCEDIMENTOS_142.csv` (branch `decompiler`), colunas `va`, `objeto_export`, `declaracao_export`, `nome_logico` e `status`.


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

## 24. Readback ampliado do callgraph — 20/12/2026

A execução REA/Ghidra run 50669245552 concluiu com sucesso sobre o commit 7b02b4d58719e17df8169797b570a89f20ddfc1f da branch decompiler. O script ampliado incluiu as 14 funções do cluster 004DCB20, além dos alvos de basSenhaMes, frmSenhaMes e transferências auxiliares.

- Artefato: rea-ghidra-senhames-50669245552, ID 17383501835.
- references.tsv: 2.178 referências, 257 IN e 1.921 OUT.
- As 14 VAs do cluster foram reconhecidas como funções.
- Hash do PE antes/depois: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3, sem alteração.

### Arestas diretas resolvidas no conjunto-alvo

- Proc_8_0 → Proc_8_2: três callsites (0048A9D9, 0048B806, 0048C437).
- Proc_8_2 → Proc_8_3: 0048D794.
- Main (004ACC40) → Proc_8_0: 004AD7B5.
- Nova: Main (004ACC40) → RotinasSQL.Proc_3_2 / VersaoModulo: 004AD874.
- modVBGuard.Proc_16_0_4D89D0 → Proc_16_2_4D96F0: 004D9018.

Total: sete callsites resolvidos entre as funções-alvo. A chamada 004AD874 demonstra a relação de chamada de Main para RotinasSQL; não demonstra uma chamada de RotinasSQL para basSenhaMes.

O conjunto contém 1.133 referências COMPUTED_CALL, não resolvidas a destinos simbólicos nesta etapa. A cobertura REA é desconhecida, portanto o resultado é um recorte confirmado, não um grafo global completo. Relações de dados via 004DCB20 continuam separadas das chamadas.

O workflow estático do PR para o novo head deve ser consultado após a gravação deste checkpoint. Não alterar o estado Draft nem mesclar automaticamente.

## 25. Referências COMPUTED_CALL — instrumentação corrigida

A revisão do artefato 50669245552 mostrou que os 1.133 destinos COMPUTED_CALL aparecem como endereços EXTERNAL numéricos, não como símbolos legíveis. O readback anterior também não gravava o contexto de todos os callsites OUT. A documentação agora registra essas limitações e a distribuição por função no relatório REA.

O script Ghidra foi ampliado na branch decompiler (commit bc8bba69724a04759a06e98c1f62c2b9daaf5c50) para exportar contexto CALL/JMP OUT e um novo TSV com metadados ExternalLocation (biblioteca, label e nome importado original, quando resolvidos). A próxima execução deve validar a compatibilidade da API Ghidra e a utilidade dos metadados. Até lá, os IDs EXTERNAL permanecem sem atribuição semântica. Nenhuma lógica de credenciais foi reconstruída.


## 26. Fechamento da resolução ExternalLocation — 20/12/2026

A execução corrigida [50672360388](https://github.com/alexoaraujo/sorteio/actions/runs/50672360388) concluiu com sucesso. O erro anterior de tipo (`Address` em vez de `Symbol`) foi corrigido no commit `405033cd08c2da5ef63b00c2b23e900d2997e21a`. O artefato `rea-ghidra-senhames-50672360388` (ID `17384681986`) apresenta 1.133 destinos COMPUTED_CALL resolvidos para `MSVBVM60.DLL`, com 1.133/1.133 contextos de CALL. Foram observados 91 rótulos distintos; 1.028 referências possuem label simbólico e 105 estão identificadas apenas por ordinal (22 ordinais distintos). `original_import_name` está vazio em todas as linhas.

Conclusão: o conjunto de chamadas indiretas deste recorte é atribuído ao runtime VB6, não a 1.133 métodos COM ou chamadas internas do projeto. Ordinais permanecem sem atribuição semântica. As sete arestas diretas entre funções-alvo não mudam. PE preservado: 909.312 bytes e SHA-256 antes/depois `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`. Não houve leitura de dados SQL, pseudocódigo ou interpretação de credenciais.


## 27. Resolução nominal dos 22 ordinais externos — 20/12/2026

A tabela PE de exportações da DLL versionada `decompiler/utilitários/MSVBVM60.DLL` foi extraída estaticamente, sem carregamento. O SHA-256 foi validado contra `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`. ImageBase `0x66000000`; 635 exports no diretório. Resultado: 22/22 ordinais e 105/105 referências anteriormente sem nome foram associados a exportações nomeadas: `rtcTrimBstr`, `rtcUpperCaseBstr`, `rtcUpperCaseVar`, `rtcBeep`, `rtcGetMonthOfYear`, `rtcGetPresentDate`, `rtcGetYear`, `rtcIsNull`, `rtcR8ValFromBstr`, `rtcMsgBox`, `rtcArray`, `rtcGetErl`, `rtcStringVar`, `rtcVarBstrFromAnsi`, `rtcLeftCharVar`, `rtcRightCharVar`, `rtcMidCharVar`, `rtcFreeFile`, `rtcImmediateIf`, `rtcErrObj`, `rtcGetSetting` e `rtcSplit`.

Execução: [workflow 50674509164](https://github.com/alexoaraujo/sorteio/actions/runs/50674509164), sucesso; artefato ID `17385671919`. Script `extract_msvbvm60_exports.py` e workflow `REA-Sorteio-MSVBVM60-Exports.yml` adicionados à branch `decompiler`. A matriz completa de ordinal, export, contagem e callers está na seção 27 do relatório REA.

**Limite:** nomes de export resolvidos não demonstram por si só semântica funcional no chamador. As 1.133 referências continuam sendo chamadas externas ao runtime VB6, separadas das sete arestas internas confirmadas; cobertura global do REA permanece desconhecida. Nenhuma lógica de credenciais foi interpretada.


## 28. Reconciliação de todos os destinos externos — 20/12/2026

Comparação local entre os 1.133 registros `COMPUTED_CALL` e o diretório PE de exports da DLL com SHA-256 fixado confirmou 91/91 labels distintos. Os 69 nomes simbólicos do ExternalManager aparecem literalmente na tabela PE; os outros 22 labels ordinais foram resolvidos por ordinal e cobrem 105 referências. Resultado: 1.133/1.133 destinos externos deste recorte correspondem a exports de `MSVBVM60.DLL`; zero sem correspondência. `original_import_name` permanece vazio, e a cobertura global REA continua desconhecida. Não são novas chamadas internas do projeto nem prova de equivalência funcional. Ver seções 27–28 do relatório REA.


## 29. Censo de exports RTC por procedimento

Contagem estática dos exports RTC no artefato Ghidra: `basSenhaMes.Proc_8_0` = 21; `Proc_8_2` = 3; `Proc_8_3` = 35; `frmSenhaMes.Proc_9_2` = 1 (`rtcArray`); `cmdOK_Click` = 0; `Form_Load` = 0; `RotinasSQL.Proc_3_2` = 22. A distribuição por símbolo está no relatório REA, seção 29. Isso é somente censo de dependências externas e não interpretação de credenciais.


## 30. Contrato de VBGlobal.Unload confirmado — 20/12/2026

A IDL VB6.OLB identifica `VBGlobal : IUnknown`, IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`, métodos `Load(IDispatch*)`, `Unload(IDispatch*)`, `App(App**)`. Com os três slots IUnknown, `Unload` ocupa `+0x10` e `App` ocupa `+0x14`. Uma segunda fonte de layout de vtable confirma a mesma ordem. No Sorteio, `frmSenhaMes.cmdOK_Click` chama `+0x10` com o Form e confere HRESULT contra IID VBGlobal: contrato confirmado como `VB6.VBGlobal::Unload(Me)`. Fontes: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a e https://sandsprite.com/blogs/index.php?pid=498&uid=7&year=all.

A coclasse VB6 Global possui CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5`; ainda não foi demonstrado que esse seja o CLSID efetivamente referenciado pelo descritor `00419C8C` do Sorteio. Não inferir identidade concreta da instância sem ler o descritor. A chamada Unload não é validação de senha. O slot `+0x14` de VBGuard continua App/get_App.


## Checkpoint 31 — identidade COMDEF resolvida (20/12/2026)

O run Ghidra `50675145364` terminou com sucesso; artefato `17385154878`, commit de análise `c2ab6215e2de3d367916200b224f7a846ebb09fb`. O novo `data-windows.tsv` registra a janela `00419C60–00419CAF`. No descritor em `00419C8C`, o DWORD `2` é seguido pelos ponteiros `00419C6C` e `00419C7C`; estes contêm, respectivamente, CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5` e IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`. A ligação do descritor à coclasse VB6 Global / interface VB6.VBGlobal está confirmada diretamente pelo PE.

O contrato do callsite é consolidado: `frmSenhaMes.cmdOK_Click` chama `VB6.VBGlobal::Unload(Me)` no slot `+0x10`; o uso de `+0x14` em VBGuard é `App()`. Essa operação não é validação de senha. SHA-256 do PE antes/depois idêntico: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` (909.312 bytes). O escopo continua estático; não houve execução do binário, consulta a `ULTIMO`, nem reconstrução de rotinas de credenciais. Cobertura de tradução permanece 0% para 7/7 `Proc_8_*` e 3/3 procedimentos do formulário.


## 32. Metadados de estado de frmSenhaMes — Proc_9_2 (20/12/2026)

A fonte exportada `decompiler/02_CODIGO_RECUPERADO/frmSenhaMes.frm` (blob SHA-1 `e38dec5408b03b7ed44fd5655a95d02c7be34db7`) confirma em `00490AB0` o procedimento `Proc_9_2`. O literal `Tentativa` é gravado no descritor de nome BSTR; o descritor do valor referencia o campo da instância recebido em `arg_8 + 0x34` e usa o tipo Variant by-reference `0x4002`. Em seguida, `rtcArray` é chamado e `__vbaVarMove` transfere o resultado para a global `004DC038`. O mesmo deslocamento `+0x34` é consultado por `Form_Load`, consistente com a declaração pública `Tentativa As Integer` no formulário.

Esta é uma conclusão de estrutura e fluxo de dados, não interpretação do conteúdo da global nem prova de persistência externa. Não foi lido/exportado conteúdo de `004DC038`, nem valor real do campo. O scaffold não implementa essa rotina nem serialização. Detalhes e limites em `FORM_STATE_METADATA.md`.

**Nota de reconciliação:** a ressalva da seção 30 sobre a ligação do CLSID ao descritor `00419C8C` foi superada pelo readback direto da seção 31; prevalece a confirmação direta do PE documentada na seção 31 e em `COM_CALL_CONTRACT.md`.


## 33. Consolidação documental do contrato VB6.VBGlobal — 20/12/2026

O documento `COM_CALL_CONTRACT.md` foi reorganizado no commit `e55c92d2e9ac2e9bf3af547b00c19f8f293044c3` para apresentar primeiro o estado vigente e remover contradições cronológicas. A síntese consolidada preserva os fatos já demonstrados: descritor COMDEF `00419C8C` com CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5` e IID `FCFB3D22-A0FA-1068-A738-08002B3371B5` confirmados por readback direto do PE; slot `+0x10` = `VB6.VBGlobal::Unload(Me)`; slot `+0x14` em VBGuard = `App()/get_App`; fluxo de dados `004DC180` documentado separadamente.

A revisão é editorial e de rastreabilidade: não altera o scaffold, não modifica o executável, não adiciona interpretação de credenciais e não altera o estado do PR. A consulta de workflows associada ao novo SHA ainda não retornou execução; a aprovação do CI anterior não é atribuída a este commit. PR #19 permanece Draft, aberto e não mesclado.


## 34. Estado vigente consolidado — contrato COM e inventário 004DCB20

Esta seção e `COM_CALL_CONTRACT.md` consolidado prevalecem sobre as ressalvas históricas das seções 2, 5, 7, 14 e 15, que foram registradas antes dos readbacks conclusivos:

- O descritor COMDEF `00419C8C` referencia a coclasse VB6 Global, CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5`, e a interface `VB6.VBGlobal`, IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`; a confirmação veio do readback dos bytes do PE no run `50675145364`.
- `frmSenhaMes.cmdOK_Click` chama `VB6.VBGlobal::Unload([in] IDispatch* object)` no slot `+0x10`, passando `Me`. A assinatura é confirmada pela IDL e pela vtable, corroboradas pelo callsite e pelo IID.
- O slot `+0x14` nos callsites de VBGuard é `App()/get_App`. Não fundir os dois membros.
- `Unload(Me)` é ciclo de vida do formulário; não é validação de credenciais.
- A BSTR transferida para `004DC180` tem consumidor estático localizado em `basSenhaMes.Proc_8_2`; o conteúdo e a semântica do processamento subsequente não são inferidos.

### Referências à global compartilhada

O readback Ghidra contabiliza 115 referências de entrada em 14 funções, cruzadas com `MAPA_PROCEDIMENTOS_142.csv`:

| VA | Módulo/procedimento |
|---|---|
| `0047D3E0` | `frmConfigGeralRodada.cmdFechar_UnknownEvent_9` |
| `00483880` | `RotinasSQL.Proc_3_2` |
| `004902C0` | `frmSenhaMes.cmdOK_Click` |
| `00494A40` | `frmProgramacao.cmdFechar_Click` |
| `004ACC40` | `FUN_004ACC40` |
| `004B4F50` | `frmSorteioRandomico.Form_Load` |
| `004B6F90` | `frmSorteioRandomico.Form_Unload` |
| `004CD2C0` | `frmSorteioRandomico.FinalizarVenda` |
| `004CDC20` | `frmSorteioRandomico.IniciarJogo` |
| `004D89D0` | `modVBGuard.Proc_16_0_4D89D0` |
| `004D96F0` | `modVBGuard.Proc_16_2_4D96F0` |
| `004D9B60` | `frmVBGuard.cmdEmail_Click` |
| `004DA2B0` | `frmVBGuard.Proc_17_6_4DA2B0` |
| `004DA630` | `frmVBGuard.cmdAcao_Click` |

As referências não equivalem a chamadas nem a consumidores semanticamente distintos. Contagens individualmente confirmadas no readback: `RotinasSQL.Proc_3_2` 30; `frmSenhaMes.cmdOK_Click` 5; `modVBGuard.Proc_16_0_4D89D0` 5; `FUN_004ACC40` 5; `modVBGuard.Proc_16_2_4D96F0` 6. A cobertura de descoberta continua desconhecida, portanto o inventário é parcial e não prova completude global.

### Correção de arestas

- A aresta de dados `cmdOK_Click → 004DC180 → Proc_8_2` está confirmada em nível de instrução; não atribuir significado ao valor.
- A chamada COM `cmdOK_Click → VBGlobal.Unload(Me)` é uma aresta de ciclo de vida separada.
- A presença de `004DCB20` em `RotinasSQL.Proc_3_2` não prova chamada dessa rotina para `basSenhaMes`.
- A chamada direta `FUN_004ACC40 → Proc_8_0` permanece evidência independente.
- Não converter referências de dados, computed calls sem alvo resolvido ou JMPs de dispatch em chamadas diretas.

O `DEPENDENCY_GRAPH.md` foi atualizado para retirar as duas formulações antigas (assinatura de `+0x10` pendente e consumidor de `004DC180` desconhecido). Esta consolidação é documental; não altera PE, banco, scaffold ou comportamento executável.


## 35. Auditoria dos callsites da global VB6.VBGlobal — 20/12/2026

Foi feita leitura estática das fontes exportadas de `frmSorteioRandomico.frm`, `frmVBGuard.frm`, `modVBGuard.bas`, `frmConfigGeralRodada.frm`, `frmProgramacao.frm`, `RotinasSQL.bas` e `frmSenhaMes.frm`, cruzando os endereços com o cluster de referências a `004DCB20`.

O padrão recorrente é teste de nulidade de `004DCB20`, inicialização condicional por `__vbaNew2` com descritor `00419C8C`, obtenção da referência global e invocação de membro com IID `00419C7C`, seguida de verificação de HRESULT. A matriz de endereços está em `SHARED_VBGLOBAL_CALLSITE_AUDIT.md`.

Resumo dos callsites identificados no recorte:
- Slot `+0x10` (`VB6.VBGlobal::Unload(IDispatch*)`): seis callsites — `frmSenhaMes.cmdOK_Click` (`0049044C`), `frmConfigGeralRodada.cmdFechar_UnknownEvent_9` (`0047D4C1`), `frmProgramacao.cmdFechar_UnknownEvent_9` (`00494B21`), dois em `frmSorteioRandomico.Form_Unload` (`004B7211`, `004B72F1`) e `frmVBGuard.cmdAcao_Click` (`004DA70B`). Somente o callsite de `frmSenhaMes` foi aqui explicitamente verificado como passando o próprio Form; nos demais, os argumentos são encaminhados por locais e não se atribui identidade de objeto além do que foi diretamente rastreado.
- Slot `+0x14` (`VB6.VBGlobal::App()` / `get_App`): 14 callsites — três em `frmSorteioRandomico.Form_Load`; seis em `RotinasSQL.Proc_3_2`; um em `modVBGuard.Proc_16_0_4D89D0`; dois em `modVBGuard.Proc_16_2_4D96F0`; um em `frmVBGuard.cmdEmail_Click`; um em `frmVBGuard.Proc_17_6_4DA2B0`.
- Slot `+0x18`: quatro callsites — dois em `frmSorteioRandomico.FinalizarVenda` e dois em `frmSorteioRandomico.IniciarJogo`. O membro permanece **não identificado**; não inferir nome ou semântica pela posição.
- `FUN_004ACC40` continua com referências à global e chamada interna para `basSenhaMes.Proc_8_0`, mas nenhum callsite de membro COM foi classificado nesta rodada. Isso não prova ausência de outros callsites.

Contagem do recorte: 24 callsites de membros identificados por slot (6 em `+0x10`, 14 em `+0x14`, 4 em `+0x18`), distribuídos por 13 procedimentos; um 14º procedimento do inventário (`FUN_004ACC40`) permanece sem membro COM classificado. A contagem é local ao material exportado, não uma prova de cobertura global do PE.

A matriz diferencia referências de dados, inicialização COM e invocações de membros. `+0x10` e `+0x14` têm contrato confirmado por IDL/vtable; `+0x18` não. Não atribuir finalidade funcional uniforme aos procedimentos nem inferir lógica de autenticação. Nenhum valor sensível foi consultado; `_TabCod.ULTIMO` permaneceu fora do escopo.


## 36. Correlação de VBGlobal.App com VB6._App em Form_Load

O mapa `decompiler/15_SORTEIO_EXE/03_CONTRATOS/COM_VTABLE_SLOT_MAP_FORM_FLOW.csv` identifica, no mesmo fluxo de `frmSorteioRandomico.Form_Load`, três chamadas de `VB6._App`: `get_Major` em `004B50F0`, `get_Minor` em `004B51E7` e `get_Revision` em `004B52DE`, IID `33AD4F79-6699-11CF-B70C-00A0C9055D8E`. Em conjunto com os três callsites `VBGlobal.App()` no slot `+0x14` (`004B50A4`, `004B519B`, `004B5292`), isso corrobora o uso do objeto Application para consultar propriedades de versão neste `Form_Load`. Não generalizar essa finalidade aos outros callsites `+0x14` sem rastrear o objeto retornado em cada procedimento. A matriz principal e o limite estão em `SHARED_VBGLOBAL_CALLSITE_AUDIT.md`.



## 37. Readback de instruções dos quatro callsites VBGlobal +0x18

A leitura da exportação de `frmSorteioRandomico.frm` separou o endereço da instrução `CALL` do endereço da checagem HRESULT. Os CALLs efetivos são `004CD36B` e `004CD902` em `FinalizarVenda`, e `004CDCCB` e `004CDF97` em `IniciarJogo`. Os endereços anteriormente listados `004CD37F`, `004CD916`, `004CDCDF` e `004CDFAB` são os `PUSH 0x18` dos blocos de verificação HRESULT.

Nos quatro casos, a chamada é feita à instância global `004DCB20`, slot `+0x18`, com ponteiro de saída (`var_30` nos dois primeiros; `var_2C` nos dois últimos) e sem argumento explícito de entrada. O HRESULT é verificado contra IID `00419C7C` (`VB6.VBGlobal`). O objeto retornado é então usado por uma chamada de slot `+0x7C`, cujo HRESULT é verificado com IID `0041E08C`. Argumentos imediatos observados nessa chamada subsequente: `0x0B` em `004CD3C6` e `004CDD26`; `0x00` em `004CD95D` e `004CDFF2`.

Isso descreve somente a forma da chamada e a identidade de interface usada na verificação. Os membros `VBGlobal+0x18` e objeto retornado `+0x7C` permanecem sem identificação nominal/semântica independente. Não atribuir significado aos valores imediatos, nem inferir finalidade dos procedimentos. Detalhes e tabela completa em `SHARED_VBGLOBAL_CALLSITE_AUDIT.md`.


## 38. Identificação de VBGlobal+0x18 e correlação com Screen.MousePointer

A vtable pública de `MSVBVM60.CVBApplication` documenta, para a identidade VBGlobal com CLSID/IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`, `+0x14 = get_App` e `+0x18 = get_Screen`. Isso identifica nominalmente o membro chamado nos quatro callsites de `frmSorteioRandomico.FinalizarVenda` e `IniciarJogo`, cujo retorno objeto já havia sido observado no readback local.

Em cada procedimento, a chamada subsequente ao objeto retornado usa o slot `+0x7C). Os operandos observados nos quatro callsites são `0x0B` e `0x00`. Esses valores correspondem a `vbHourglass = 11` e `vbDefault = 0`; a documentação VB6 exemplifica precisamente `Screen.MousePointer = vbHourglass` e a restauração `Screen.MousePointer = vbDefault`. Assim, a sequência é fortemente compatível com alteração e restauração do cursor global por `Screen.MousePointer`.

**Limite:** o contrato nominal de `_Screen+0x7C` ainda não foi lido diretamente do IDL/TypeLib do VB6 nem confirmado pelo GUID armazenado no endereço `0041E08C`. Registrar `put_MousePointer` como correlação de alta confiança, não como slot nominal localmente provado. Fontes externas e endereços estão no `SHARED_VBGLOBAL_CALLSITE_AUDIT.md`.

## 39. Fechamento nominal de _Screen+0x7C — 21/12/2026

O readback do workflow [50710451078](https://github.com/alexoaraujo/sorteio/actions/runs/50710451078) leu a janela de 32 bytes em `0041E08C`. Os primeiros 16 bytes produzem o IID `33AD4F41-6699-11CF-B70C-00AA0060D393`, que a IDL pública de VB6 identifica como interface `_Screen`.

Na IDL, `MousePointer` propget ocupa o slot 30 e `MousePointer` propput o slot 31. O slot 31 corresponde a `31 × 4 = 0x7C`; a assinatura declarada é `MousePointer([in] short)`. Portanto, a chamada em `_Screen+0x7C` é nominalmente `put_MousePointer(short)`, não apenas uma correlação por valores imediatos.

Combinado aos quatro callsites locais, o contrato está fechado: `VBGlobal+0x18 = get_Screen()`; em seguida `_Screen+0x7C = put_MousePointer(short)`. Os argumentos observados são `0x0B` e `0x00`, compatíveis com `vbHourglass` e `vbDefault`. Fonte da IDL pública: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a (interface `_Screen`, IID e membros MousePointer). A interface é identificada pelo IID efetivamente lido no PE; a fonte pública fornece o mapeamento IID→nome e o layout nominal dos métodos.

O workflow terminou com sucesso e confirmou SHA-256 idêntico do PE antes/depois: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`. Nenhum código do executável foi executado. Não houve acesso a dados de credenciais ou a `_TabCod.ULTIMO`.
