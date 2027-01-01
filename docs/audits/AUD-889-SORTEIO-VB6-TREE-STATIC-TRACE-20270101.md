# AUD-889 — Rastreamento estático de reconstruction/sorteio_vb6
Date: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Baseline HEAD: `d88b3065addb8d56e52623bc4650e11614ee229d`

## 1. Escopo e método

Inspeção estática da árvore `reconstruction/sorteio_vb6/`, dos arquivos-fonte decompilados versionados e de candidatos locais em `D:\Ghidra_Loto`. Foram levantados tamanhos, SHA-256, declarações de procedimentos, endereços VA, controles `Begin`, referências a FRX e caminhos do VBP. Nenhum IDE VB6, ActiveX/OCX, DLL ou executável foi carregado; nenhum binário foi executado.

Fonte principal: `Sorteio/decompile/Sorteio.bas`, 976.972 bytes, SHA-256 `8f6bc205b6d02dc3fc08b7c4c94d8c929619da1794e6e32469ca6dee3fa72b7f`. O blob Git documentado no TRACEABILITY é `633dd994a7db6d281533b3d517be53262a5ba8e3`.

## 2. Estado Git da árvore-alvo

No baseline, apenas estes seis arquivos da pasta estavam rastreados: `OBJECT_INVENTORY.md`, `README.md`, `SorteioReconstrucao.vbp`, `TRACEABILITY.md`, `cSorteioRandomicoState.cls) e `frmMain.frm`. Os arquivos `Form1.frm/.frx`, `Project1.vbp/.vbw`, os quatro formulários recuperados e seus FRX associados, além de `frmSorteioRandomico.frm`, estavam não rastreados. Nenhum desses artefatos não rastreados foi alterado, movido, removido ou adicionado ao stage nesta auditoria.

`SorteioReconstrucao.vbp` é o projeto mínimo deliberado: startup `frmMain`, classe DTO parcial e nenhuma referência COM/OCX. Não confundir com `Project1.vbp`, que é outro artefato, não rastreado e dependente de ActiveX.

## 3. Cobertura dos formulários locais

| Formulário | Procedimentos no arquivo | Controles (sem Form) | Labels loc_ | Linhas asm | FRX refs |
|---|---:|---:|---:|---:|---:|
| `Form1.frm` | 1 | 6 | 0 | 0 | 15 |
| `frmConfigGeralRodada.frm` | 12 | 20 | 6.598 | 5.224 | 48 |
| `frmDtIniSorteio.frm` | 4 | 2 | 837 | 652 | 8 |
| `frmProgramacao.frm` | 19 | 34 | 14.982 | 12.245 | 67 |
| `frmSelecConfig.frm` | 5 | 1 | 1.830 | 1.460 | 0 |
| `frmSorteioRandomico.frm` | 9 | 42 | 5.141 | 4.133 | 0 |
| `frmMain.frm` | 0 | 0 | 0 | 0 | 0 |

Os cinco formulários com labels `loc_*` contêm listagem de baixo nível (labels, registradores e bytes/opcodes) dentro de arquivos com extensão `.frm`. Eles não são fonte VB6 compilável por simples inclusão no VBP. A presença de designer e de nomes de controles não transforma os blocos de disassembly em procedimentos VB6 válidos.

As referências FRX dos arquivos locais que as possuem estão dentro dos limites de tamanho dos respectivos arquivos: `Form1.frx` 19.514 bytes; `frmConfigGeralRodada.frx` 3.052; `frmDtIniSorteio.frx` 780; `frmProgramacao.frx` 5.108. Isso valida apenas os offsets lexicais e limites, não o tipo/semântica dos payloads.

## 4. Lacuna crítica de frmSorteioRandomico

O bloco de `frmSorteioRandomico` em `Sorteio.bas` contém 49 declarações de procedimentos. O arquivo local contém apenas 9: `cmdProgramacao`, `cmdProgramaDia`, os quatro timers, os dois eventos de `cboProgramacao` e `Form_Load`. Faltam 40 declarações, incluindo `Form_Unload`, `cmdCancelar`, `cmdVerVenda`, `cmdPause`, `cmdDt`, `cmdPlay`, `cmdConfRodada`, `AchaJogoRodadaAtual`, `AtuInfoRodada` e `Proc_15_18` a `Proc_15_48`.

Também há divergência de designer: o arquivo local tem 43 blocos `Begin` (formulário incluído), não referencia FRX e não possui `frmSorteioRandomico.frx`. O candidato completo em `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm` tem 72 blocos `Begin`, 49 procedimentos, 29 referências a `frmSorteioRandomico.frx` e inclui os controles ausentes (entre eles `cmdPause`, `cmdPlay`, `cmdCancelar`, `cmdConfRodada`, `cmdVerVenda`, `cmdDt`, `cmdProgramacao` e `cmdProgramaDia`). Portanto, a diferença não é apenas código: o designer local também está incompleto em relação a esse candidato.

O corpo local de `Form_Load` tambem esta truncado: contem 661 de 2.022 instrucoes e termina em `004B59F5`. A instrucao seguinte (`004B59FB`) e o alvo `004B59FD` do branch em `004B59D8` nao aparecem no arquivo local. Os outros oito procedimentos presentes localmente tem todos os seus instruction rows no candidato completo; as 1.361 instrucoes omitidas dentro dos procedimentos comuns pertencem somente ao final de `Form_Load`.

## 5. Candidatos externos e proveniência

Foram encontrados dois candidatos externos com cobertura completa de 49 procedimentos e 72 blocos `Begin`:
- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`: 2.348.666 bytes, SHA-256 `5fb0bfc4b3b8c3f9922cda27bce5f36c3bda3efa913dd837e31081497a6d9169`; FRX associado 14.949 bytes, SHA-256 `5fbe2ea18aff813ec24045970e10d1a621479fcd2ad5fd5ea593e4944226c239`.
- `D:\Ghidra_Loto\_analysis_sql_serialization_20261223\decompiler\02_CODIGO_RECUPERADO\frmSorteioRandomico.frm`: 1.440.238 bytes, SHA-256 `a22c07dfdff1aa4adedf433912efe8e05ffcd9dee904cfcca42a31f8b8546038`; o FRX associado possui o mesmo SHA-256 e tamanho de 14.949 bytes.

Os dois candidatos externos têm a mesma lista ordenada de 49 nomes de procedimentos e os mesmos 72 nomes de controles, mas os blocos de designer não são byte-idênticos. As 29 referências FRX do candidato `Nova pasta` apontam para offsets dentro do arquivo FRX. Os cabeçalhos dos 49 procedimentos correspondem, em nome e ordem, às 49 declarações do objeto em `Sorteio.bas`. Isso confirma maior cobertura nominal/estrutural, não equivalência integral do designer, versão ou semântica do código. Não selecionar um candidato canônico nem substituir o arquivo local sem diff por propriedade, payload FRX e correlação de VA com o PE.

## 6. Outros formulários e diferenças entre projetos

- `frmConfigGeralRodada.frm`: 12 procedimentos locais correspondem às 12 declarações do objeto na listagem (10 cabeçalhos com comentário VA e dois helpers identificados pelo nome/VA).
- `frmProgramacao.frm`: 19 procedimentos locais correspondem às 19 declarações da listagem (16 cabeçalhos com comentário VA e três helpers). Treze nomes de evento no arquivo local são mais específicos (`Click`, `KeyPress`), enquanto a listagem usa `UnknownEvent`; os VAs coincidem, mas o sufixo de evento deve continuar classificado como reconstruído até validação independente.
- `frmDtIniSorteio.frm`: quatro procedimentos, incluindo helper adicional `Proc_0_3_47ABD0`; três declarações da listagem têm comentários VA.
- `frmSelecConfig.frm`: cinco procedimentos, incluindo dois helpers `Proc_6_3` e `Proc_6_4`; três declarações da listagem têm comentários VA.
- A cópia `reconstruction/gerencial/frmProgramacao.frm` é outro objeto/build: 26 procedimentos com VAs na faixa `73xxxx–74xxxx`, enquanto o formulário de Sorteio usa VAs `49xxxx`. Não substituir por igualdade de nome.

`Project1.vbp` (não rastreado) aponta para `Form1.frm`, lista dez entradas `Object=` ActiveX e referencia três formulários em `..\..\Ghidra_Loto\Nova pasta\`. A resolução relativa a partir do repositório não encontra esses caminhos. Existem arquivos com os mesmos nomes em `reconstruction/gerencial/`, mas seus hashes diferem dos arquivos correspondentes de `Nova pasta`:
- `frmFundo.frm`: Nova pasta `cb6377d2...`; gerencial `2df78155...`.
- `frmImgBola.frm`: Nova pasta `3f5e7247...`; gerencial `195bf73c...`.
- `frmSenhaMes.frm`: Nova pasta `b03bf0b4...`; gerencial `c16f50fc...`.

O projeto externo `D:\Ghidra_Loto\Nova pasta\Project.vbp` é distinto de `Project1.vbp`: chama-se `Sorteio`, usa `Startup="Sub Main"`, inclui `Designer=envJogoBingo.dsr` e módulos/forms adicionais. Não corrigir caminhos de `Project1.vbp` apontando para cópias de `gerencial` sem reconciliação de hashes, interfaces e projeto de origem.

## 7. Conclusões e ações seguras

**Confirmado:** a árvore local mistura um shell mínimo versionado com artefatos de formulário não rastreados; os arquivos `.frm` recuperados contêm disassembly/pseudocódigo não compilável; `frmSorteioRandomico.frm` local tem cobertura 9/49 e designer 43/72 em relação ao candidato externo mais completo; o VBP não rastreado tem referências externas não resolvidas.

**Não confirmado:** qual dos dois candidatos externos é a versão exata do designer do executável analisado; semântica dos 29 controles adicionais; validade funcional dos FRX; compatibilidade das referências OCX; compilabilidade de qualquer projeto completo.

Próximas ações:
1. Concluir o diff propriedade a propriedade dos dois designers e decodificar o conteudo interno dos 29 blobs FRX; a segmentacao externa ja foi validada.
2. Mapear os 72 controles para referencias de acesso no binario e metadados VDD; os 49 procedimentos ja possuem validacao de bytes contra o executavel.
3. Reconciliar `Project.vbp`, `Project1.vbp` e `SorteioReconstrucao.vbp` sem fundir projetos distintos nem carregar OCX.
4. Só depois criar um arquivo reconstruído versionado separado, mantendo o artefato decompilado e o designer recuperado como evidências distintas.

Nenhum arquivo recuperado não rastreado foi modificado ou staged nesta auditoria. Nenhum teste de compilação foi executado.
## 8. Validação byte a byte contra Sorteio.exe

Foi localizado o executável-alvo em cinco cópias independentes. Todas têm 909.312 bytes e o mesmo SHA-256: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`. A imagem é PE32/i386 com ImageBase `0x00400000`.

O candidato `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm` contém 40.998 linhas de instrução com endereço VA e coluna de bytes de máquina. Cada VA foi convertido em RVA/offset no PE e comparado com os bytes do executável:
- linhas de instrução analisadas: 40.998;
- endereços mapeados no PE: 40.998;
- sequências de bytes idênticas: 40.998;
- divergências: 0;
- endereços fora do mapeamento: 0.

Isso valida, para todas as linhas de instrução presentes nesse formulário, a correspondência byte a byte entre o disassembly do candidato e o `Sorteio.exe` identificado pelo hash acima. É uma prova forte de que os corpos de procedimentos do candidato representam o código de máquina desse executável, não apenas uma listagem nominal semelhante.

O candidato em `02_CODIGO_RECUPERADO` contém os mesmos 40.998 endereços e, após remover a coluna de bytes e comentários laterais, a mesma instrução normalizada em todos os endereços (40.998/40.998). Ele é uma representação textual normalizada; o candidato de `Nova pasta` preserva também os bytes de máquina. Os dois têm a mesma lista de 49 procedimentos, os mesmos 72 blocos de controles e as mesmas 29 referências FRX; o FRX tem SHA-256 idêntico.

**Limite:** a validação PE comprova o disassembly/código de máquina, não prova sozinha que todos os valores do designer, captions, offsets de designer ou payloads FRX sejam os originais da mesma compilação. Os dois designers diferem em comentários `Offset` e em codificação de algumas strings; o candidato `Nova pasta` preserva os offsets e bytes, enquanto `02_CODIGO_RECUPERADO` apresenta strings portuguesas legíveis, sem esses comentários. Preservar ambos como evidência, sem fundir ou sobrescrever o arquivo local.
## 9. Estrutura interna do FRX do formulário

O designer completo referencia 29 offsets distintos em `frmSorteioRandomico.frx`; todos são propriedades `OleObjectBlob`. A inspeção binária do arquivo de 14.949 bytes identificou, em cada offset referenciado:
- assinatura de quatro bytes `4C 42 09 00`;
- DWORD little-endian no offset `+4), interpretado como tamanho do payload;
- limite do registro calculado como `offset + 24 + payload_size).

Para os 29 registros, o limite calculado coincide exatamente com o próximo offset referenciado; no último registro, coincide com o EOF `0x3A65` (14.949). Resultado: 29/29 cabeçalhos válidos, 29/29 limites contíguos, sem lacunas, sobreposições ou offsets inválidos. O FRX dos dois candidatos tem o mesmo SHA-256.

Isso valida a segmentação externa dos 29 blobs e sua cobertura integral do arquivo. Ainda não decodifica o conteúdo interno dos OLE blobs nem identifica seus CLSIDs, interfaces ou recursos visuais; não assumir que o payload seja imagem ou controle específico sem análise adicional.
## 10. Crosswalk com AUD-728 — controles e accessors

A tabela `docs/audits/AUD-728-ACCESSOR-CALLSITES-306.csv` contém 193 registros para `frmSorteioRandomico): 192 com evidência de receiver `arg8_pattern` e um `offset_only_candidate`. Os 193 callsites estão validados como instruções `call` dentro dos intervalos de procedimento, conforme AUD-728.

Esses registros apontam para 34 nomes distintos de controle e nove tipos de designer. Todos os 34 nomes e seus tipos coincidem exatamente com controles/tipos do designer completo `Nova pasta` (34/34). No designer local, apenas 24/34 estão presentes; faltam exatamente dez candidatos accessor: `Bilhete`, `Painel`, `cboProgramacao`, `chkEnviarEmail`, `cmdCancelar`, `cmdDt`, `cmdPause`, `cmdPlay`, `cmdProgramacao` e `cmdVerVenda`.

O designer completo tem 68 nomes únicos de controles filhos; o local tem 39. A diferença é de 29 nomes únicos, dos quais dez são referenciados na matriz AUD-728 e 19 ainda não aparecem como `control_candidate` nesses 193 accessors. Os 19 restantes incluem containers, painéis e labels; não inferir que sejam inúteis ou não usados. `cmdConfRodada` e `cmdProgramaDia` também estão no designer completo e ausentes no local, mas não aparecem como candidatos nessa matriz de accessors.

Essa correlação independente reforça a incompletude do designer local e a compatibilidade nominal/tipológica do candidato completo com a matriz PE. O limite de AUD-728 permanece: `arg8_pattern` é evidência de receiver, não prova final de IID, slot ou semântica COM; o registro `offset_only_candidate` exige confirmação adicional.
## 11. Validação ampliada dos cinco formulários e lacunas de designer

A mesma comparação de bytes foi executada para os cinco formulários completos da pasta `D:\Ghidra_Loto\Nova pasta`, sempre contra o mesmo `Sorteio.exe` PE32:
| Formulário externo | Linhas de instrução com bytes | Bytes iguais ao PE | Procedimentos | Blocos Begin |
|---|---:|---:|---:|---:|
| `frmConfigGeralRodada` | 6.598 | 6.598 | 12 | 37 |
| `frmDtIniSorteio` | 837 | 837 | 4 | 6 |
| `frmProgramacao` | 14.982 | 14.982 | 19 | 45 |
| `frmSelecConfig` | 1.830 | 1.830 | 5 | 6 |
| `frmSorteioRandomico` | 40.998 | 40.998 | 49 | 72 |
| **Total** | **65.245** | **65.245** | **89** | **166** |

Os cinco arquivos locais têm 29.388/29.388 linhas de instrução com bytes iguais ao mesmo PE, 49 procedimentos no total e 104 blocos `Begin`. Assim, os corpos de disassembly presentes nos arquivos locais são exatos para os bytes que contêm, mas a coleção externa preserva mais 40 procedimentos (todos em `frmSorteioRandomico`) e mais 62 blocos de designer distribuídos pelos cinco formulários.

Diferenças de nomes de controles entre designer externo e local:
- `frmConfigGeralRodada`: 16 entradas ausentes localmente — `SSPanel1`, `SSPanel2`, `cboTipoRodada`, `cboTipoSerie`, `chkHabilitarPreVenda`, `cmdAtualizar`, `cmdFechar`, e os painéis `pnlQtBolaMaxima`, `pnlQt_CartJogador`, `pnlTipoSerie`, `pnlVlAcumulado`, `pnlVlBingo`, `pnlVlCartela`, `pnlVlLinha`, `pnlVlSerie`, `pnlVlSuperBingo`.
- `frmDtIniSorteio`: três ausentes — `cmdCancelar`, `cmdOk`, `pnlFundo`.
- `frmProgramacao`: dez ausentes — `SSPanel1`, `cboTipoRodada`, `cboTipoSerie`, `cmdApagar`, `cmdAtualizar`, `cmdChecaInconsistencia`, `cmdFechar`, `cmdProcessar`, `cmdVisualizar`, `grd`.
- `frmSelecConfig`: quatro ausentes — `cmdCancelar`, `cmdConfirmar`, `grd`, `pnlFundo`.
- `frmSorteioRandomico`: 29 ausentes, listados na seção 5.

A lacuna é verificável diretamente em vários casos: os arquivos locais contêm handlers para `cmdAtualizar`/`cmdFechar` em `frmConfigGeralRodada`, `cmdOK`/`cmdCancelar` em `frmDtIniSorteio), `cmdApagar`/`cmdProcessar`/`cmdAtualizar`/`cmdFechar` em `frmProgramacao) e `cmdConfirmar`/`cmdCancelar` em `frmSelecConfig`, mas os controles correspondentes não aparecem no designer local. Eles aparecem nos candidatos completos externos.

O inventário FRX também diverge entre variantes: local/external refs são 48/26 (`frmConfigGeralRodada`), 8/5 (`frmDtIniSorteio`), 67/25 (`frmProgramacao`), 0/4 (`frmSelecConfig`) e 0/29 (`frmSorteioRandomico`). Os arquivos FRX externos têm hashes próprios e tamanhos distintos dos locais. Não interpretar contagem maior de referências como maior completude; as variantes usam serializações/propriedades diferentes. Apenas o FRX externo de `frmSorteioRandomico` teve seu framing integral validado na seção 9.

## 12. Confirmação adicional por AUD-728 para frmProgramacao

AUD-728 registra 113 callsites para `frmProgramacao`, todos com evidência `arg8_pattern`, apontando para 25 nomes distintos de controles. Os 25/25 nomes e tipos correspondem exatamente ao designer externo `Nova pasta`; apenas 17/25 aparecem no designer local. Os oito candidatos ausentes localmente são `cboTipoRodada`, `cboTipoSerie`, `cmdApagar`, `cmdAtualizar`, `cmdChecaInconsistencia`, `cmdProcessar`, `cmdVisualizar` e `grd`.

Com o resultado da seção 10 para `frmSorteioRandomico`, os dois formulários cobertos por AUD-728 confirmam independentemente 59/59 correspondências de nome/tipo entre a matriz de accessors e os designers externos completos; 18 controles candidatos da matriz estão ausentes nos designers locais (8 em Programacao e 10 em SorteioRandomico). A evidência de receiver continua sendo a classificação AUD-728, não uma prova final de IID/semântica COM.
## 13. Integridade dos três arquivos VBP

### Projeto externo `D:\Ghidra_Loto\Nova pasta\Project.vbp`

O VBP declara 18 entradas (forms, módulos e designer); todos os arquivos referenciados existem na pasta. Entretanto:
- `Startup="Sub Main"`, mas não foi encontrada declaração `Sub Main` nos arquivos `.bas`, `.frm` ou `.cls` presentes na pasta;
- `basCONST.bas`, `basSORTEIO.bas` e `Rotinas.bas` têm zero bytes;
- as oito entradas `Object=` de OCX usam CLSID zerado `{00000000-0000-0000-0000-000000000000}`;
- `envJogoBingo.dsr` existe (47.865 bytes) e `envJogoBingo.dsx` também existe (15.356 bytes), mas seus contratos/runtime não foram carregados nem validados.

Portanto, apesar de os caminhos de arquivo estarem presentes, esse VBP não está demonstrado como projeto compilável/acionável. A ausência de `Sub Main` e os módulos vazios são lacunas concretas da recuperação/exportação; não inventar entrypoint ou conteúdo de módulo.


### Projeto local não rastreado `reconstruction/sorteio_vb6/Project1.vbp`

Declara nove formulários, dez entradas ActiveX e startup `Form1`. Três caminhos relativos para `frmFundo.frm`, `frmImgBola.frm` e `frmSenhaMes.frm` não resolvem a partir do repositório. Cópias com esses nomes existem em `reconstruction/gerencial/`, mas os SHA-256 diferem das versões referenciadas em `Nova pasta`; não redirecionar sem reconciliação. O `Form1.frm` associado possui seis controles ActiveX e 15 referências FRX, portanto não é o shell neutro sem dependências.

### Projeto rastreado `SorteioReconstrucao.vbp`

Declara somente `frmMain.frm` e `cSorteioRandomicoState.cls`, com startup `frmMain` e sem referências COM/OCX. É o único dos três que está deliberadamente isolado e coerente como shell mínimo; não representa o aplicativo legado funcional.

**Decisão:** manter os três projetos separados. Não substituir `SorteioReconstrucao.vbp` pelo `Project1.vbp` nem pelo `Project.vbp` externo. Uma futura reconstrução compilável deve ter um VBP novo e versionado, com entrypoint, módulos e referências validados individualmente.## 14. Metricas de cobertura da arvore local

Tomando os cinco candidatos externos completos de `Nova pasta` como referencia estrutural, os arquivos locais representam:
- 49/89 cabecalhos de procedimento = 55,06%;
- 48/89 corpos de procedimento completos = 53,93%; um corpo (`Form_Load`) esta parcial;
- 29.388/65.245 linhas de instrucao = 45,04%;
- 104/166 blocos `Begin` de designer = 62,65%.

Em `frmSorteioRandomico` isoladamente:
- 9/49 cabecalhos = 18,37%; oito corpos estao completos (8/49 = 16,33%) e `Form_Load` esta parcial;
- 5.141/40.998 linhas de instrucao = 12,54%;
- 43/72 blocos `Begin` = 59,72%.

As 35.857 linhas de instrucao ausentes dividem-se em 34.496 linhas dos 40 procedimentos ausentes e 1.361 linhas omitidas no final do `Form_Load` parcial. As 62 entradas de designer ausentes distribuem-se pelos cinco formularios, conforme secao 11.

Essas razoes medem cobertura dos artefatos decompilados/designer comparados, nao porcentagem de codigo-fonte VB6 original recuperado, compilabilidade, cobertura do executavel inteiro ou equivalencia funcional. Todas as linhas de instrucao presentes localmente foram validadas byte a byte contra o PE; isso nao compensa procedimentos/designer ausentes.

## 15. Matriz por procedimento de frmSorteioRandomico

O CSV `docs/audits/AUD-889-FRMSORTEIORANDOMICO-PROCEDURE-COVERAGE.csv` registra os 49 procedimentos do candidato completo, VA de entrada, quantidade de instrucoes no candidato/local, instrucoes ausentes, primeiro/ultimo VA ausente e status. Resultado: oito procedimentos completos, um parcial (`Form_Load`) e 40 ausentes. Total: 40.998 instrucoes no candidato, 5.141 no arquivo local e 35.857 ausentes; todas as 5.141 sequencias de bytes locais coincidem com o candidato/PE, sem extras nem divergencias. O CSV permite retomar a reconstrucao por procedimento sem recalcular a cobertura.
## 16. Crosswalk com AUD-726 e AUD-728 por procedimento

A tabela `AUD-726-FORM-METHODLINKS-VA-122.csv` contém 55 entradas para `frmSorteioRandomico`: 49 `native_jmp` e seis thunks de campo (três `GetMem2` e três `PutMem2`). Os 49 `target_va` nativos coincidem, um a um, com as 49 entradas de procedimento do candidato completo; todos têm `target_entry_match=SIM` e `basis=anchored_base`.

A correspondência de nome é diferente da correspondência de VA: nove linhas têm `name_match_status=EXATO` e 40 têm `DIVERGENTE`. Os nomes `manifest_name` divergentes (por exemplo, `CancelarRodada`, `IniciaRodada`, `LimpaTela`, `SortearBola`, `FinalizarRodada`, `CalcValoresPadraoComIR`) são aliases/candidatos de MethodLinks associados a entradas de procedimento confirmadas por VA, mas não devem substituir os nomes `Proc_15_*` ou `UnknownEvent_*` sem validação adicional. A matriz CSV foi ampliada com `methodlink_manifest_name`, status de nome, base, validação de entrada e accessors por procedimento.

AUD-728 acrescenta 193 callsites de accessor em `frmSorteioRandomico), distribuídos por 27 procedimentos. O CSV atualizado contém a contagem e os nomes/tipos candidatos de controles por procedimento. Entre os procedimentos ausentes com mais referências estão `Proc_15_21_4BCDF0` (manifest candidate `LimpaTela`, 27 accessors), `Proc_15_19_4BA3C0` (`IniciaRodada`, 25), `Proc_15_38_4D0750` (`SortearBola`, 18), `Proc_15_40_4D1D50` (`FinalizarRodada`, 14) e `Proc_15_18_4B0730` (`CancelarRodada`, 11). Esses candidatos oferecem uma ordem de prioridade para rastreamento, não uma renomeação aprovada.

A correspondência de VA é forte e completa; a correspondência de nome permanece explicitamente divergente em 40/49. Os seis thunks de campo não são procedimentos e permanecem fora da matriz de corpos.
