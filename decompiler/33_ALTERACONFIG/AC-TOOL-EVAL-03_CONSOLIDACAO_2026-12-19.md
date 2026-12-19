# AC-TOOL-EVAL-03 — Consolidação das ferramentas e comparação de eventos

Data: 2026-12-19  
Alvo: `decompiler/utilitários/AlteraConfig.exe`  
SHA-256 verificado em todos os workflows concluídos: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`  
Tamanho: 65.536 bytes. Nenhum workflow executou ou modificou o PE.

## 1. Resultados validados

| Ferramenta | Run | Commit upstream | Resultado |
|---|---|---|---|
| visualbasic-rs | [50463162223](https://github.com/alexoaraujo/sorteio/actions/runs/50463162223) | `638ab384fa2ed395b2eb827ae89adfd4e6417e49` | Build e parsing VB6 concluídos |
| OleView.NET | [50463356084](https://github.com/alexoaraujo/sorteio/actions/runs/50463356084) | `7e9aa884e013b6773ef578ad391dbad9b30c11da` | Build Windows concluído; 0 warnings / 0 errors |
| Ghidra CLI | [50463353209](https://github.com/alexoaraujo/sorteio/actions/runs/50463353209) | `61fa901013f70e5af816e9f1e9e31fc4b1461cbe` | Build Rust e `--help` concluídos; três warnings de dependências não usadas |
| VBDecompiler (DaCodeChick) | [50463379923](https://github.com/alexoaraujo/sorteio/actions/runs/50463379923) | — | Falhou ao buscar upstream; nenhum teste do PE foi feito |

### 1.1 OleView.NET

O log MSBuild registra `Build succeeded`, `0 Warning(s)`, `0 Error(s)`. O build cobre a solução, incluindo OleViewDotNet, OleViewDotNetPS e OleViewDotNet32.

Limite: foi apenas compilação. O workflow não registrou OCXs, não ativou COM, não instanciou ActiveX e não inspecionou typelibs instaladas no sistema.

### 1.2 Ghidra CLI

O binário compilou e `ghidra-cli --help` apresentou os comandos project/program/function/xref/type/decompile/analysis etc. O log do Cargo tem três warnings por dependências declaradas e não usadas: `chrono`, `env_logger` e `tabled`.

Limite: não houve análise do PE por essa CLI, pois a execução completa exige uma instalação compatível do Ghidra e configuração de `GHIDRA_INSTALL_DIR`/bridge. O workflow oficial headless Ghidra continua sendo a fonte autoritativa.

### 1.3 VBDecompiler (DaCodeChick)

A execução falhou antes do build: o clone Git terminou com `fatal: could not read Username for 'https://github.com': No such device or address`. O artefato confirma apenas a integridade do PE. A consulta REST anônima intermediária retornou HTTP 403 por rate limit. O workflow foi corrigido para tentar o clone sob rate limit e distinguir 403 de 404. A execução seguinte [50463802128](https://github.com/alexoaraujo/sorteio/actions/runs/50463802128) retornou HTTP 404 no endpoint REST do repositório. Isso confirma que o repositório não está publicamente acessível pela API sem autenticação neste momento (pode estar privado, removido ou renomeado); não é uma incompatibilidade de parsing com o PE. A falha anterior é de obtenção da fonte, não incompatibilidade do parser com o executável.

O workflow foi ajustado para registrar separadamente HTTP 404, HTTP 403/rate limit e falha de clone. A nova tentativa após esse ajuste concluiu com HTTP 404. A ferramenta fica classificada como indisponível para este pipeline até que seja indicado um URL/ref acessível ou credenciais autorizadas.

## 2. Parsing visualbasic-rs — dados do artefato

O parser identificou:
- VB6 nativo, runtime reportado `9782.10`, LCID `0x0409`.
- Projeto `AlteraConfig`, UUID `2E37E642-40D0-45DB-88FE-63BFB9672229`.
- VBHeader VA `00402404`; ProjectData VA `004024A4`; ObjectTable VA `00403C94`; ObjectArray VA `00403CE8`.
- Faixa de código reportada `004071E0–0040D7A0`; 233 thunks.
- Dois recursos Form: `frmConfigura` (25 controles; formdata `00401DB8`, size `0x4EE`) e `frmVBGuard` (10 controles; formdata `0040566C`, size `0x1847`).
- Um Module `modVBGuard`, com cinco métodos reportados.
- O objeto `frmConfigura` reporta sete method links, mas o parser não preenche VA de Methods; o método CRIPTO aparece com assinatura e corpo vazio.
- `frmVBGuard` reporta 21 métodos, alguns com endereços nativos e outros sem corpo reconstruído.

Cuidado com a contagem de externos: o cabeçalho `.assembly` imprime `.externals 0`, enquanto o corpo contém declarações `.extern` de APIs e objeto global. Não tratar o número de declarações como quantidade de external objects VB sem esclarecer a semântica do parser.

## 3. Reconciliação dos oito sinks

O dump bruto contém oito sinks. Os seis Click coincidem em célula e destino com a baseline já documentada em REV32-AD:

| Objeto | Controle | Célula | Destino | Estado |
|---|---|---:|---:|---|
| frmConfigura | optLoto | 00403C6C | 0040AB30 | MATCH |
| frmConfigura | optLotoMania | 00403C79 | 0040AE30 | MATCH |
| frmConfigura | cmdOk | 00403C38 | 004071F0 | MATCH |
| frmVBGuard | cmdAcao | 00402D3E | 0040D200 | MATCH |
| frmVBGuard | cmdEmail | 00402D24 | 0040C730 | MATCH |
| frmVBGuard | cmdImprimir | 00402D65 | 0040D530 | MATCH |

Dois sinks Load foram encontrados:
- `frmConfigura.Form`: célula `00403C45`, destino `00408430`.
- `frmVBGuard.Form`: célula `00402D72`, destino `0040D5C0`.

Eles permanecem como candidatos. O parser mostra a associação controle/evento, mas a confirmação independente requer xrefs, bytes do thunk e fluxo de chamada no Ghidra. Não foram promovidos a fatos consolidados neste checkpoint.

O texto `Events: 0` nos descritores dos objetos não significa ausência de handlers: os sinks estão emitidos separadamente sob cada `.control`.

## 4. Comparador automatizado adicionado

Arquivo: [compare_vb6_event_sinks.py](compare_vb6_event_sinks.py)

O script:
- lê o texto de dump do visualbasic-rs, sem abrir ou executar o PE;
- compara os seis Click contra a baseline documentada;
- classifica os dois Load como `CANDIDATE_PENDING_GHIDRA`;
- registra eventos inesperados, ausentes ou divergentes em TSV e JSON;
- falha se algum dos seis Click divergir ou estiver ausente.

O workflow visualbasic-rs foi atualizado e executou em [50463698722](https://github.com/alexoaraujo/sorteio/actions/runs/50463698722), com build, parsing e comparação concluídos. O artefato `17300390287` contém `event-comparison.tsv` e `event-comparison.json`: exatamente oito sinks (seis Click e dois Load), seis Click MATCH, zero divergências, dois Load pendentes e zero sinks inesperados. A saída confirma `CLICK_BASELINE_MATCH`.

## 5. Próximos passos

1. Rodar a versão atualizada do workflow visualbasic-rs e guardar o TSV/JSON.
2. Confirmar no Ghidra os dois Load candidatos, incluindo instruções de thunk, referências e função destino.
3. Configurar uma instalação Ghidra compatível para avaliar integração real do Ghidra CLI, sem substituir o pipeline oficial.
4. Preparar uma VM Windows descartável com os OCXs de dependência e typelibs para OleView.NET; começar por inspeção estática/registro, sem executar AlteraConfig.
5. Manter VBDecompiler como indisponível até que o upstream possa ser obtido e o projeto compilado.

## 6. Integridade

Todos os artefatos baixados e inspecionados registram o SHA-256 original antes/depois. O executável não foi alterado, executado ou substituído. Nenhuma saída experimental foi usada para reescrever o PE ou os artefatos-base de Ghidra.


## 7. Execuções adicionais e automação

- Parser + comparador: [run 50463698722](https://github.com/alexoaraujo/sorteio/actions/runs/50463698722), sucesso; artefato `17300390287`.
- VBDecompiler preflight: [run 50463711356](https://github.com/alexoaraujo/sorteio/actions/runs/50463711356), sucesso operacional, mas a API respondeu 403 por rate limit; build e análise foram corretamente ignorados.
- Ghidra AC-R53: [run 50463775450](https://github.com/alexoaraujo/sorteio/actions/runs/50463775450), em execução no momento deste checkpoint.
- Novo script de comparação: `compare_vb6_event_sinks.py`.
- Novo script Ghidra: `ACReadback53.java`, integrado ao workflow oficial para ler as células Load e consultar xrefs/desassemblagem dos destinos em memória executável.


## 8. Confirmação do upstream VBDecompiler

A execução [50463802128](https://github.com/alexoaraujo/sorteio/actions/runs/50463802128) produziu o artefato `17300111420`, com:
- `tool-status.txt = UPSTREAM_NOT_FOUND_HTTP_404`;
- resposta REST `{"message":"Not Found","status":404}`;
- SHA-256 do PE inalterado antes/depois.

Conclusão limitada: o endereço upstream configurado não é acessível publicamente pela API no ambiente atual. Não se pode distinguir, apenas pelo 404, se o repositório foi removido, renomeado ou tornado privado. O build foi corretamente ignorado.

## 9. Execução de confirmação Ghidra

- [Run 50463775450](https://github.com/alexoaraujo/sorteio/actions/runs/50463775450): Ghidra 12.2 instalado/verificado, provider REA saudável e metadados PE coletados; o workflow avançou para a análise nativa.
- A etapa AC-R53 está incluída para exportar as duas células Load, xrefs e disassembly de destino. Resultado final ainda depende do artefato desse run.


## 10. AC-R53 — primeira tentativa e correção

A primeira execução do readback Ghidra [50463775450](https://github.com/alexoaraujo/sorteio/actions/runs/50463775450) completou R48/R49/R50, mas falhou ao compilar ACReadback53.java: a API Listing.getInstructionAfter recebe Address, não Instruction. O erro é do script novo, não do PE nem dos sinks.

Correção aplicada em ACReadback53.java: getInstructionAfter(ins.getAddress()). A nova execução está em andamento:
- [50463998447](https://github.com/alexoaraujo/sorteio/actions/runs/50463998447)
- [50464019549](https://github.com/alexoaraujo/sorteio/actions/runs/50464019549)

O resultado dos dois Load continua pendente até um desses runs concluir e o artefato load-candidates.tsv/load-xrefs.tsv/load-disassembly.tsv ser examinado.


## Atualização AC-TOOL-EVAL — confirmação independente dos dois Form.Load

O run Ghidra [50463998447](https://github.com/alexoaraujo/sorteio/actions/runs/50463998447) terminou com sucesso e seu artefato (ID `17300326461`) foi inspecionado. O AC-R53 confirma:

| Form | Célula | Thunk | Destino |
|---|---:|---|---:|
| frmConfigura.Form | `00403C45` | `00403C4D: JMP 00408430` | `FUN_00408430` |
| frmVBGuard.Form | `00402D72` | `00402D7A: JMP 0040D5C0` | `FUN_0040D5C0` |

A evidência combina `load-candidates.tsv`, `load-xrefs.tsv` e `load-disassembly.tsv`; os dois destinos estão em blocos executáveis e reconhecidos como funções. Run duplicado [50464019549](https://github.com/alexoaraujo/sorteio/actions/runs/50464019549) também terminou success.

O run [50464075327](https://github.com/alexoaraujo/sorteio/actions/runs/50464075327) do VBDecompiler também terminou success como workflow de avaliação, mas a consulta upstream resultou em HTTP 404; build e análise foram skipped. Não classificar isso como incompatibilidade do PE.

A identidade do PE permaneceu inalterada: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`. A confirmação dos handlers não fecha os nomes dos métodos COM nem o binder runtime/cookies.
