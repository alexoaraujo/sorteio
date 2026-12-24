# RELATÓRIO MESTRE DE RECONSTRUÇÃO 100% — SORTEIO
**Versão:** 1.0 — baseline de evidências  
**Data:** 24/12/2026  
**Status:** EM RECONSTRUÇÃO — NÃO LIBERADO

> Este relatório distingue fonte VB6 original, listagens de assembly/decompilador, reconstrução nova e equivalência funcional. Não atribui 100% sem artefato e teste verificáveis.

## 1. Resumo executivo

A inspeção física foi realizada em `C:\loto` e `D:\Ghidra_Loto`, no dispositivo Windows conectado.

- `C:\loto` contém, no nível raiz examinado, `Sorteio.exe` e `asas.rpt`.
- `Sorteio.exe`: 909.312 bytes; SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- `D:\Ghidra_Loto\Nova pasta`: 30 arquivos; 8 BAS, 9 FRM, 8 FRX, 1 VBP, 2 artefatos DataEnvironment e 2 arquivos texto.
- A segunda pasta `Nova pasta (2)` contém 24 arquivos e é uma variante/cópia de extração, não um conjunto independente de módulos.
- Os BAS preenchidos examinados contêm instruções x86 e rótulos `Proc_...`; não são fonte VB6 idiomático. Três dos oito BAS estão vazios.
- `Project.vbp` declara 6 módulos, 9 formulários e o DataEnvironment.
- O bundle SQL contém 31 definições de triggers, todas marcadas com definição disponível e hash.
- Sete triggers relacionadas ao sorteio têm cobertura comportamental registrada, mas a validação informa `sql_execution_performed=false`.
- A análise estática do runtime recuperou estrutura de dispatch; semântica ainda parcial.
- A evidência de `basSenhaMes` recupera estrutura de fluxo e caminhos de atualização, sem valores de autorização.

### Percentuais publicáveis

| Indicador | Resultado defensável | Escopo |
|---|---:|---|
| Definições SQL de triggers extraídas | **31/31 (100%)** | Somente as triggers do manifesto |
| Triggers do sorteio com cobertura comportamental registrada | **7/7** | Sem execução SQL no banco |
| Fonte VB6 original comprovadamente recuperado | **N/D** | Nenhum fonte VB6 nativo validado |
| Código novo reconstruído e aprovado | **0 arquivos comprovados** | Nenhuma implementação final aprovada nesta inspeção |
| Arquivos 100% equivalentes ao legado | **0 comprovados** | Sem pacote de equivalência aprovado |

**Progresso global: NÃO CALCULÁVEL.** O denominador completo do sistema e a matriz de aceite ainda não foram fechados. A estimativa anterior de 30–40% era planejamento, não medição auditável, e não deve ser publicada como percentual oficial.

## 2. Inventário de artefatos da pasta de decompilação

Caminho: `D:\Ghidra_Loto\Nova pasta`

| Arquivo | Bytes | Estado |
|---|---:|---|
| basCONST.bas | 0 | Vazio |
| basRotinasBingo.bas | 110.068 | Assembly/decompilado |
| basSenhaMes.bas | 353.773 | Assembly/decompilado; 6.277 linhas |
| basSORTEIO.bas | 0 | Vazio |
| modVBGuard.bas | 69.127 | Assembly/decompilado |
| qryBINGO.bas | 1.211.913 | Assembly/decompilado |
| Rotinas.bas | 0 | Vazio; não consta no VBP |
| RotinasSQL.bas | 232.490 | Assembly/decompilado; não consta no VBP |
| frmConfigGeralRodada.frm | 39.285 | Formulário reconstruído |
| frmDtIniSorteio.frm | 5.874 | Formulário reconstruído |
| frmFundo.frm | 4.674 | Formulário reconstruído |
| frmImgBola.frm | 33.510 | Formulário reconstruído |
| frmProgramacao.frm | 862.726 | Formulário reconstruído |
| frmSelecConfig.frm | 106.355 | Formulário reconstruído |
| frmSenhaMes.frm | 35.783 | Formulário reconstruído; eventos a validar |
| frmSorteioRandomico.frm | 2.349.026 | Formulário reconstruído |
| frmVBGuard.frm | 75.442 | Formulário reconstruído |
| frmConfigGeralRodada.frx | 6.176 | Recurso binário |
| frmDtIniSorteio.frx | 1.578 | Recurso binário |
| frmFundo.frx | 19.426 | Recurso binário |
| frmImgBola.frx | 211.078 | Recurso binário |
| frmProgramacao.frx | 39.269 | Recurso binário |
| frmSelecConfig.frx | 22.216 | Recurso binário |
| frmSorteioRandomico.frx | 14.949 | Recurso binário |
| frmVBGuard.frx | 5.327 | Recurso binário |
| envJogoBingo.dsr | 2.912 | DataEnvironment |
| envJogoBingo.dsx | 15.356 | Recursos DataEnvironment |
| Project.vbp | 1.883 | Descritor de projeto recuperado |
| Erros.txt | 10.707 | Log/listagem de erros |
| Sorteio_strings.txt | 61.247 | Strings extraídas |

Dos 8 BAS, 5 têm conteúdo e 3 estão vazios. Os 5 preenchidos examinados são listagens de instruções, não código-fonte VB6 original.

### 2.1 Projeto VBP

Módulos declarados: `basRotinasBingo`, `basSenhaMes`, `qryBINGO`, `basCONST`, `basSORTEIO`, `modVBGuard`.

Formulários declarados: `frmDtIniSorteio`, `frmConfigGeralRodada`, `frmFundo`, `frmSelecConfig`, `frmImgBola`, `frmSenhaMes`, `frmProgramacao`, `frmSorteioRandomico`, `frmVBGuard`.

Também declara `envJogoBingo.dsr`. Divergências: `Rotinas.bas` e `RotinasSQL.bas` aparecem na pasta, mas não no VBP; dois módulos declarados estão vazios na saída. A compilabilidade do projeto não está demonstrada.

### 2.2 Segunda extração

`Nova pasta (2)`: 24 arquivos (8 BAS, 9 FRM, 5 FRX, 1 VBP, 1 DSR). O `basSenhaMes.bas` desta pasta tem SHA-256 diferente da pasta principal; comparar proveniência e conteúdo antes de mesclar.

## 3. Binários e runtime

| Artefato | Evidência |
|---|---|
| `C:\loto\Sorteio.exe` | 909.312 bytes; SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` |
| `MSVBVM60.DLL` | 1.386.496 bytes; SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`; caminho físico original não confirmado |
| Projeto Ghidra | `MSVBVM60_Original_Export_20261223_R1.gpr` e projeto targeted R2 |
| Dump de strings | `Sorteio_strings.txt` |
| CAB extraído | `_receiver_exe_cab_extract_20261223\Sorteio.exe`; comparar hash antes de usar |

### 3.1 Runtime VB6

Evidência `_msvbvm60_engine_cfg_20261223\summary.json`:
- 256 entradas de opcode na tabela principal; 252 handlers únicos.
- 6 tabelas de dispatch verificadas, 1.351 entradas no total.
- 53.504 arestas de dispatch no CFG do engine.
- 140 registros de chamadas no grafo; 25 pontos de chamada indireta.
- Estado semântico: `STRUCTURE_RECOVERED_SEMANTICS_PARTIAL`.

Isso comprova recuperação estrutural estática, não semântica completa dos opcodes nem equivalência de runtime.

## 4. Matriz de recuperação por arquivo

| Componente | Artefato | Fonte original | Reconstrução aprovada | Observação |
|---|---|---:|---:|---|
| basSenhaMes.bas | ASM/DECOMP | N/D | 0% aprovado | Fluxo estrutural analisado |
| basRotinasBingo.bas | ASM/DECOMP | N/D | 0% aprovado | Instruções x86 |
| qryBINGO.bas | ASM/DECOMP | N/D | 0% aprovado | SQL/contratos ainda sem rastreabilidade integral |
| modVBGuard.bas | ASM/DECOMP | N/D | 0% aprovado | Instruções x86 |
| RotinasSQL.bas | ASM/DECOMP | N/D | 0% aprovado | Não consta no VBP |
| basCONST.bas | Vazio | N/D | 0% aprovado | Sem conteúdo |
| basSORTEIO.bas | Vazio | N/D | 0% aprovado | Sem conteúdo |
| Rotinas.bas | Vazio | N/D | 0% aprovado | Não consta no VBP |
| 9 FRM | Formulários | N/D | 0% aprovado | Layout recuperado; eventos e comportamento por validar |
| 8 FRX | Recursos | N/A | N/A | Integridade/associação a validar |
| DSR/DSX | DataEnvironment | N/D | 0% aprovado | Conexão e comportamento por validar |
| Project.vbp | Descritor | N/D | N/A | Divergências com os artefatos |

**Fonte VB6 original comprovadamente recuperado: nenhum arquivo.**  
**Reconstrução funcional equivalente comprovada: nenhum arquivo.**

## 5. basSenhaMes — avaliação detalhada

Arquivo: `D:\Ghidra_Loto\Nova pasta\basSenhaMes.bas`
- 6.277 linhas; 353.773 bytes.
- SHA-256 `92caed55e8045fa91b78a396617c31eb873f6d4ca52839caf03d56f2942a12be`.
- Conteúdo inicia com `Proc_8_0_489B40` e instruções x86; é dump decompilado, não fonte VB6.
- Inventário de fluxo de erro: 7 procedimentos, 7 registros On Error, 14 Resume, 79 verificações HRESULT e 1 VBA End.
- Validação `PASS_VERSIONED_ERROR_FLOW_EVIDENCE_INTEGRITY`, mas registra que não refez a análise e que o dump original de baixo nível não está no repositório.
- CFG da rotina principal: 3.329 linhas de instrução, 3.139 alcançáveis e 151 desvios.
- Três caminhos mutuamente exclusivos chegam a chamadas de atualização em 0048B406, 0048C233 e 0048CE64.
- Receiver COM rastreado até `var_19C` nos três caminhos.
- Status semântico: `STRUCTURE_ONLY_NO_AUTHORIZATION_VALUES`.

| Dimensão | Situação |
|---|---|
| Dump decompilado | Presente |
| Fluxo de erro | 7 procedimentos inventariados |
| Caminhos de atualização | 3 identificados |
| Regras de negócio integralmente interpretadas | Não comprovado |
| Fonte VB6 original | Não recuperado/comprovado |
| Implementação nova integral | Não comprovada |
| Equivalência com o legado | Não aprovada |

**Conclusão:** basSenhaMes está em engenharia reversa estrutural, não em reconstrução integral. Próximos passos: recuperar semântica de variáveis/argumentos/consultas/efeitos persistentes, documentar regras de mês/competência com casos de referência e executar testes diferenciais. Não inferir nem reproduzir valores sensíveis de autenticação dos dumps.

## 6. Banco de dados e SQL

Bundle `_sql_trigger_dump_20261223`:
- Fonte declarada: `dbBingo_Origem_2004`.
- 31 definições de trigger, todas com definição disponível e hash.
- 7 relacionadas ao sorteio: `tr_AtualizaVendidas`, `tr_CartelasAUX`, `tr_CompraMeta`, `tr_NovaRodada`, `tr_Premiacao`, `tr_Qt_BolasTotal`, `tr_SacaPremiacao`.
- 6 triggers referenciam banco externo `dbvideobingo`.
- Validação: `PASS_TRIGGER_SOURCE_AND_COVERAGE_BUNDLE_INTEGRITY`.
- 7 triggers de sorteio com teste comportamental registrado; `sql_execution_performed=false`.

**100% de extração somente das 31 definições listadas no manifesto.** Não equivale a 100% do banco, nem a equivalência funcional ou execução validada.

Pendências SQL:
1. Inventariar tabelas, views, procedures, functions, jobs, constraints, índices, synonyms e dependências.
2. Comparar dump com catálogo real do banco.
3. Executar testes em cópia isolada/restaurável, nunca diretamente em produção.
4. Validar transações, concorrência, rollback, idempotência e recuperação.
5. Confirmar dependências de `dbvideobingo`.
6. Remover segredos de dumps/logs e rotacionar credenciais possivelmente expostas. Este relatório não replica valores sensíveis.

## 7. Mapa de dependências conhecido

```text
Sorteio.exe (VB6)
  ├── MSVBVM60.DLL (runtime VB6)
  │    ├── dispatch/opcodes e helpers
  │    └── COM/Automation
  ├── Project.vbp
  │    ├── 6 módulos BAS declarados
  │    ├── 9 formulários FRM
  │    ├── envJogoBingo.dsr/.dsx
  │    └── OCX/controles ActiveX referenciados
  ├── DataEnvironment / ADO / OLE DB
  │    └── SQL Server
  │         ├── dbBingo_Origem_2004 (triggers extraídas)
  │         └── dbvideobingo (referência em 6 triggers)
  └── auxiliares: FRX, Erros.txt, Sorteio_strings.txt, asas.rpt
```

Mapa parcial, não grafo completo de chamadas; dependências COM e carregadas dinamicamente ainda precisam de confirmação em execução controlada.

## 8. Pendências de engenharia reversa

| ID | Pendência | Prioridade | Critério de encerramento |
|---|---|---|---|
| REV-001 | Proveniência do argumento `[ESP+14h]` na região associada a 6605B680 | Crítica | Caller/callee e teste confirmam argumento |
| REV-002 | Checkpoint de decompilation ausente de MSVBVM60.DLL | Alta | Checkpoint recuperado ou reanálise reproduzível |
| REV-003 | Identidade do receiver/instância no runtime | Alta | Identidade confirmada, não só inferida |
| REV-004 | Semântica dos 256 opcodes/handlers | Alta | Matriz opcode→handler→semântica→teste |
| REV-005 | Divergências VBP/BAS/FRM | Alta | Inventário canônico e proveniência fechados |
| REV-006 | Eventos e lógica dos formulários | Alta | Matriz evento/procedimento/efeito persistente |
| REV-007 | Semântica completa de basSenhaMes | Crítica | Regras, implementação e testes diferenciais |
| REV-008 | Inventário completo do banco e dependências | Alta | Catálogo comparado |
| REV-009 | Baseline de testes do legado | Crítica | Casos reproduzíveis com entradas/saídas |
| REV-010 | Novo sistema e equivalência | Crítica | CI, regressão, integração e aceite aprovados |

## 9. Critérios para declarar arquivo 100%

Exigir: origem/identidade, hashes, escopo de procedimentos/eventos/recursos, dependências fechadas, regras documentadas, implementação compilável, testes unitários e de integração, testes diferenciais contra o legado, cenários de erro/concorrência/recuperação, revisão e documentação.

Estados: **NÃO LOCALIZADO**, **LOCALIZADO**, **DECOMPILADO**, **ESTRUTURA MAPEADA**, **RECONSTRUÇÃO PARCIAL**, **IMPLEMENTADO**, **TESTADO**, **EQUIVALENTE**, **100% APROVADO**. Ausência de erro do decompiler não é aprovação semântica.

## 10. Cálculo do progresso global

Pesos propostos:
- Inventário/proveniência: 10%
- Recuperação/engenharia reversa: 20%
- Reconstrução de módulos/interfaces: 25%
- Equivalência funcional: 20%
- Banco/persistência: 15%
- Segurança/operação/release: 10%

Fórmula: soma do peso de cada dimensão multiplicado pela cobertura aprovada (0–1). Itens sem evidência recebem zero aprovado. Componentes excluídos exigem decisão documentada.

**Baseline: NÃO CALCULÁVEL** até congelar o escopo e preencher a matriz de aceite. Não atribuir um percentual geral sem denominador verificável.

## 11. Gate de release

- [ ] Inventário fechado com proveniência e hashes.
- [ ] Módulos, formulários e recursos mapeados ou formalmente excluídos.
- [ ] Regras críticas documentadas e aprovadas.
- [ ] basSenhaMes reconstruído e aprovado em testes diferenciais.
- [ ] SQL validado em ambiente isolado.
- [ ] Transações, concorrência, idempotência e rollback testados.
- [ ] Segredos removidos e credenciais expostas rotacionadas.
- [ ] Testes unitários, integração, regressão e recuperação aprovados.
- [ ] Build reproduzível e CI verde.
- [ ] Backup, migração, rollback e observabilidade documentados.
- [ ] Aceite funcional e técnico registrado.

**Decisão atual: BLOCKED / NÃO LIBERAR.**

## 12. Próximas ações

1. Inventário recursivo e hashes em `C:\loto`, `D:\Ghidra_Loto` e diretórios de repositório.
2. Cópia imutável dos binários/projetos Ghidra com manifesto SHA-256.
3. Resolver divergências do VBP, BAS vazios e arquivos extras.
4. Converter dump de basSenhaMes em especificação por procedimento sem tratá-lo como fonte.
5. Montar matriz de dependências e casos de referência do legado.
6. Implementar em branch isolada, com CI e testes automatizados.
7. Atualizar este relatório por evidência, recalculando percentuais só com escopo e denominador fechados.

## 13. Evidências consultadas

- `C:\loto\Sorteio.exe` — tamanho e SHA-256.
- `D:\Ghidra_Loto\Nova pasta\Project.vbp`.
- `D:\Ghidra_Loto\Nova pasta\basSenhaMes.bas`.
- `_bassenhames_update_cfg_20261223\summary.json`.
- `_bassenhames_error_flow_validation_20261223\validation.json`.
- `_msvbvm60_engine_cfg_20261223\summary.json`.
- `_msvbvm60_call_target_audit_final_20261223\summary.json`.
- `_receiver_instance_audit_20261223\summary.json`.
- `_receiver_cross_module_audit_fixed_20261223\summary.json`.
- `_sql_trigger_dump_20261223\manifest-v2.json`.
- `_trigger_bundle_validation_final2_20261223\validation.json`.

**Limitações:** inspeção dirigida, não inventário recursivo integral de todos os discos; nem todos os 30 artefatos foram lidos integralmente; não houve restauração de banco nem execução do sistema legado. Este documento é baseline verificável, não substitui auditoria integral.


## 14. Atualização de evidências — continuação técnica de 24/12/2026

Leitura direta do `Project.vbp` no workspace reconstruído confirmou a referência OLE Automation, a referência DataEnvironment Runtime `MSDERUN.DLL` pelo caminho legado `C:\\Arquivos de programas\\Arquivos comuns\\Designer\\MSDERUN.DLL`, e oito controles OCX. Os oito arquivos OCX foram localizados em `C:\\Windows\\SysWOW64`, mas registro COM, versões registradas e licenças de design-time não foram comprovados. A busca dirigida por `VB6.EXE` nos diretórios pesquisados não encontrou o compilador; a busca não foi exaustiva em todos os volumes.

Leitura parcial do export `basSORTEIO.bas` encontrou a consulta `Select getDate() as Dt_Atual` e referência a `Dt_Servidor` por meio de `qryBINGO`. Trata-se de indício de lógica envolvendo data local/servidor, não de reconstrução integral. O trecho de `Rotinas.bas` lido permanece em formato de instruções de baixo nível; a referência textual a `padZero` não basta para estabelecer contrato ou semântica.

Nenhum arquivo original foi sobrescrito, nenhum registro COM foi alterado e nenhum banco foi modificado. Compilação, testes SQL isolados e equivalência diferencial continuam pendentes. **O status geral permanece BLOCKED / NÃO LIBERAR; progresso global não calculável.**


## 15. Inventário estático dos procedimentos recuperados — 24/12/2026

Leitura integral dos exports disponíveis encontrou 1 procedimento em `basCONST.bas`, 1 em `basSORTEIO.bas` e 18 em `Rotinas.bas`. No conjunto, foram extraídos 863 ramos de fluxo (`GoTo loc_`) e 281 chamadas COM de vtable. Esses números descrevem apenas os exports examinados e não equivalem a percentual de recuperação ou cobertura funcional.

Em `basSORTEIO`, foi localizado `Select getDate() as Dt_Atual`. Em `Rotinas`, quatro procedimentos contêm literais SQL: leitura de rodada pausada com apelido do usuário (`Rodadas_Pausadas LEFT JOIN Usuarios`), seleção de até oito registros de programação com data/hora formatada, contagem distinta de `Cd_Jogador` em `Cartelas`, e seleção de um registro de rodada com campos de identificação/data/tipo. São hipóteses semânticas parciais; parâmetros, filtros completos, destinos e efeitos laterais ainda precisam ser rastreados.

O relatório técnico detalha os 18 cabeçalhos e a evidência por procedimento. Os exports permanecem em baixo nível e não foram copiados como fonte VB6. A reconstrução semântica, compilação e equivalência permanecem pendentes. **Não atribuir percentual global de recuperação a partir dessa contagem.**


## 16. Confirmação do compilador VB6 e resultado de build isolado — 24/12/2026

A instalação do Microsoft Visual Basic 6.0 Professional Edition foi confirmada no Registro do Windows. O diretório `D:\\Program Files (x86)\\Microsoft Visual Studio\\VB98` contém `VB6.EXE`. Assim, a indicação anterior de que o compilador não estava instalado/localizado fica substituída por evidência positiva de instalação.

O VBP efetivamente usado na tentativa declara **8 módulos**, 9 formulários e o designer DataEnvironment: `RotinasSQL`, `basRotinasBingo`, `basSenhaMes`, `qryBINGO`, `basCONST`, `basSORTEIO`, `Rotinas` e `modVBGuard`. A contagem anterior de seis módulos estava incompleta e foi corrigida para este descritor.

Build de diagnóstico foi executado em cópia isolada `D:\\Ghidra_Loto\\_build_validation_20261224\\project`, sem incluir o executável legado. O primeiro `VB6.EXE /make` falhou (exit code 1) porque o caminho legado da referência `MSDERUN.DLL` não existe. A DLL foi encontrada no workspace de análise (136.192 bytes, versão 6.00.8804, SHA-256 `B49A5BDD1FD88DE34D807D68A8E18068EF906844D925D3A486F5BEA4A031EE84`, PE x86). Após ajustar **somente o VBP de staging** para esse caminho, o VB6 ainda não conseguiu carregar a referência `DERuntime` e voltou a encerrar com código 1.

Não houve registro/desregistro de COM, alteração de DLLs do sistema, modificação do VBP original ou sobrescrita de `C:\\loto\\Sorteio.exe`. Nenhum executável novo foi aprovado. O próximo bloqueio técnico é identificar a origem/registro correto da biblioteca DataEnvironment e confirmar licenças/registro dos controles ActiveX, sem fazer mudanças globais não planejadas. **Build VB6: FAIL/BLOCKED. Equivalência funcional: não executada. Status de release: BLOCKED / NÃO LIBERAR.**


## 17. Diagnóstico dirigido do DataEnvironment e correção de inventário

O arquivo `envJogoBingo.dsr` declara o designer CLSID `{C0E45035-5775-11D0-B388-00A0C9055D8E}` e referencia o recurso `envJogoBingo.dsx`. O export contém propriedades típicas de conexão de dados (Data Source, Initial Catalog, User ID e Password); nenhum valor de conexão ou credencial é publicado neste relatório. A consulta dirigida ao Registro não encontrou a chave desse CLSID em `HKCR\\CLSID` nem as subchaves `InprocServer32`/TypeLib consultadas. Isso reforça o diagnóstico de componente DataEnvironment ausente/não registrado, mas não substitui a identificação do instalador oficial compatível.

A cópia `MSDERUN.DLL` localizada no workspace tem assinatura Authenticode ausente. Ela não foi instalada nem registrada; foi usada apenas para testar o carregamento a partir de staging isolado, e o VB6 continuou sem carregar `DERuntime`. A correção segura exige obter e validar o pacote oficial do componente, sem registrar binários de proveniência incerta.

**Correção de inventário:** o VBP em `D:\\Ghidra_Loto\\_analysis_sql_serialization_20261223\\sorteio\\Project.vbp` declara oito módulos, incluindo `RotinasSQL` e `Rotinas`, mais nove formulários e o designer. Trechos anteriores do relatório que indicavam seis módulos ou ausência desses dois módulos referem-se a outro snapshot ou estavam incompletos; a contagem correta deve sempre ser vinculada ao caminho do VBP. Não misturar snapshots na matriz de recuperação.

O gate de compilação continua FAIL/BLOCKED, nenhum build novo aprovado, nenhuma alteração de Registro/COM realizada e o executável legado permanece preservado. Release permanece BLOCKED / NÃO LIBERAR.


## 18. Estado de reconciliação do módulo Rotinas e revalidação automatizada

O mapa de 142 procedimentos foi filtrado para `Rotinas.bas`: há 18 entradas rastreadas por endereço virtual. Quatorze têm adaptadores documentados de caminho normal e quatro permanecem parciais (`sp_AtuInfoRodada_Config`, `sp_CompraCartelas`, `Main`, `CRIPTO`). Os adaptadores estão separados em artefatos de teste e não foram reintegrados como fonte original compilável ao módulo vazio. A reconstrução de `CRIPTO` permanece incompleta e não deve ser usada para autenticação/credenciais. O corpo SQL de servidor, transações e efeitos completos de persistência também não são demonstrados pelos adaptadores.

A suíte Python foi reexecutada: **34 testes passaram**; `compileall` concluiu com código 0. Os testes SQL Server foram excluídos do comando por dependerem de ambiente SQL/driver específico. Os caches Python gerados foram removidos e o repositório local não reportou alterações. Esses resultados não alteram o gate VB6: a compilação continua bloqueada por `DERuntime`, e a equivalência funcional completa não foi executada. Status geral: **BLOCKED / NÃO LIBERAR**.


## 19. Pacote MDAC 2.5 não resolve a dependência DataEnvironment

O instalador legado `MDAC_TYP.EXE` foi identificado como versão 2.50.4403.12, com assinatura Authenticode válida e hash registrado no relatório técnico. A inspeção estática de seu CAB e sub-CABs não encontrou `MSDERUN.DLL` nem arquivos DataEnvironment. Nenhum instalador foi executado. Portanto, esse pacote MDAC não resolve a referência `DERuntime`; a DLL avulsa localizada continua sem assinatura e não foi registrada. A origem compatível do DataEnvironment Designer/Runtime ainda precisa ser obtida de mídia oficial confiável. O build permanece bloqueado.
