# AC-TOOL-EVAL-01 — Matriz de avaliação de ferramentas externas

Data: 2026-12-19  
Branch: `decompiler`  
Escopo: avaliação isolada; não altera o executável original.

## Integridade do alvo

- Arquivo: `decompiler/utilitários/AlteraConfig.exe`
- SHA-256 esperado: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`
- Tamanho conhecido: 65.536 bytes
- Tipo: PE32 x86
- Regra: cada workflow confere o hash antes/depois; qualquer divergência falha a verificação.
- Nenhuma etapa executa o EXE alvo.

## Workflows criados

| Ferramenta | Workflow | Ambiente | Teste previsto | Limite |
|---|---|---|---|---|
| VBDecompiler | [REA-AC-VBDecompiler.yml](../../.github/workflows/REA-AC-VBDecompiler.yml) | Ubuntu 24.04 | build Zig/CMake CLI e tentativa de análise read-only | projeto upstream declara fase Foundation; resultados precisam ser comparados ao Ghidra |
| visualbasic-rs | [REA-AC-visualbasic-rs.yml](../../.github/workflows/REA-AC-visualbasic-rs.yml) | Ubuntu 24.04 | build Rust e parser/dump VB6 | parser é experimental; não assumir semântica sem validação |
| OleView.NET | [REA-AC-OleViewNET.yml](../../.github/workflows/REA-AC-OleViewNET.yml) | Windows Server 2022 | build .NET/solution com submódulos | não registra OCX, instancia COM nem executa ActiveX |
| Ghidra CLI | [REA-AC-GhidraCLI.yml](../../.github/workflows/REA-AC-GhidraCLI.yml) | Ubuntu 24.04 + JDK 21 | build Rust e smoke test da CLI | não substitui workflow oficial Ghidra; análise completa exige distribuição Ghidra compatível |

## Segurança e reprodutibilidade

- Cada execução registra o commit exato da ferramenta upstream no artefato.
- O ref upstream é selecionável por `workflow_dispatch`; padrão `main` ou `master`, conforme o projeto.
- O workflow baixa código-fonte de terceiros e o compila. Revisar/licenciar/pinar um commit validado antes de usar em produção.
- Nenhum OCX é instalado ou registrado. A inspeção de typelib/registro COM e ativação ActiveX fica reservada a VM Windows descartável, snapshot e sem dados reais.
- Artefatos de avaliação retidos por 30 dias.
- O PE original é somente entrada de leitura e seu hash deve permanecer idêntico.

## Estado inicial

- [x] Quatro workflows adicionados à branch `decompiler`.
- [x] Removido setup de CMake redundante; runner Ubuntu já fornece CMake.
- [x] Primeira execução de visualbasic-rs concluída com build e parsing bem-sucedidos; ver [AC-TOOL-EVAL-02](AC-TOOL-EVAL-02_VISUALBASIC_RS_2026-12-19.md).
- [x] SHA-256 do alvo conferido antes/depois em visualbasic-rs, OleView.NET e Ghidra CLI: sem alteração.
- [x] Corrigidos os workflows de VBDecompiler/Ghidra CLI para buscar fonte com actions/checkout; adicionado setup-msbuild ao OleView.NET.
- [x] OleView.NET e Ghidra CLI compilaram com sucesso; detalhes em [AC-TOOL-EVAL-03](AC-TOOL-EVAL-03_CONSOLIDACAO_2026-12-19.md).
- [x] visualbasic-rs reexecutado com comparador: 6/6 Click coincidentes; 2 Load classificados como candidatos pendentes.
- [x] VBDecompiler atualizado para distinguir rate limit HTTP 403 de upstream 404; clone ainda precisa ser validado.
- [x] Adicionado ACReadback53.java ao workflow oficial Ghidra para confirmar os dois Load por xrefs e disassembly.
- [x] AC-R53 concluído; artefato Ghidra inspecionado e dois handlers Form.Load confirmados.
- [x] Nova tentativa VBDecompiler concluída: API REST retornou 404; upstream não acessível publicamente neste momento.
- [x] Run duplicado AC-R53 também terminou success.
- [x] Integrados os dois destinos Form.Load corroborados pelo Ghidra; sem inferir semântica COM além dos bytes/xrefs.

## Execuções observadas

| Ferramenta | Run | Resultado observado |
|---|---:|---|
| VBDecompiler — tentativa inicial | [50463158738](https://github.com/alexoaraujo/sorteio/actions/runs/50463158738) | falha no setup do job; tentativa seguinte em execução |
| VBDecompiler — rodada intermediária | [50463256623](https://github.com/alexoaraujo/sorteio/actions/runs/50463256623) | checkout da fonte falhou; substituído por clone raso com branch explícita |
| VBDecompiler — rodada de clone | [50463379923](https://github.com/alexoaraujo/sorteio/actions/runs/50463379923) | falha no clone antes do build; hash preservado |
| VBDecompiler — preflight | [50463711356](https://github.com/alexoaraujo/sorteio/actions/runs/50463711356) | HTTP 403 rate limit; build ignorado |
| VBDecompiler — tentativa com distinção de status | [50463802128](https://github.com/alexoaraujo/sorteio/actions/runs/50463802128) | HTTP 404 confirmado; upstream indisponível publicamente; hash preservado |
| visualbasic-rs | [50463162223](https://github.com/alexoaraujo/sorteio/actions/runs/50463162223) | sucesso; build e parser completaram; artefato 17299454052 |
| OleView.NET — primeira rodada | [50463165970](https://github.com/alexoaraujo/sorteio/actions/runs/50463165970) | build falhou; hash do PE preservado; adicionada preparação explícita do MSBuild |
| OleView.NET — rodada com MSBuild | [50463264298](https://github.com/alexoaraujo/sorteio/actions/runs/50463264298) | build falhou por ausência do targeting pack .NET 4.6.1 e restore NuGet incompleto |
| OleView.NET — rodada atual | [50463356084](https://github.com/alexoaraujo/sorteio/actions/runs/50463356084) | instalação do targeting pack em andamento |
| Ghidra CLI — primeira rodada | [50463169774](https://github.com/alexoaraujo/sorteio/actions/runs/50463169774) | falha na obtenção/build da fonte; hash do PE preservado |
| Ghidra CLI — rodada intermediária | [50463260444](https://github.com/alexoaraujo/sorteio/actions/runs/50463260444) | branch `main` incorreta para o upstream; checkout falhou |
| Ghidra CLI | [50463353209](https://github.com/alexoaraujo/sorteio/actions/runs/50463353209) | build + `--help` sucesso; 3 warnings de dependências não usadas |
| Ghidra AC-R53 | [50463775450](https://github.com/alexoaraujo/sorteio/actions/runs/50463775450) | Ghidra 12.2/provider saudáveis; análise nativa em andamento |

As falhas iniciais não são classificadas como incompatibilidade com o PE: ocorreram antes de uma análise válida do executável ou durante a preparação do ambiente.

## Critério de compatibilidade

1. **Build**: ferramenta compila no runner.
2. **Reconhecimento**: identifica PE32 e estrutura VB6 sem erro fatal.
3. **Extração**: fornece estruturas/controles/forms/COM ou dump útil, com offsets verificáveis.
4. **Corroboração**: cada dado novo é comparado com bytes, referências e análise Ghidra.
5. **Conclusão**: sucesso no build não equivale a sucesso na análise; falha de parsing não invalida evidência já obtida.



## Achado parser já consolidado

O relatório [AC-TOOL-EVAL-02](AC-TOOL-EVAL-02_VISUALBASIC_RS_2026-12-19.md) registra o inventário inicial e a coincidência dos seis destinos Click com REV32-AD, além de dois handlers Load candidatos pendentes de confirmação.


## Comparação automatizada visualbasic-rs

Execução [50463698722](https://github.com/alexoaraujo/sorteio/actions/runs/50463698722), artefato `17300390287`:
- 8 sinks extraídos.
- 6 Click: 6 MATCH, zero divergências.
- 2 Load: candidatos pendentes de confirmação independente.
- 0 sinks inesperados.
- Conclusão: `CLICK_BASELINE_MATCH`.

Script: `compare_vb6_event_sinks.py`. Script Ghidra de confirmação: `ACReadback53.java`.


## Checkpoint documental consolidado

- [AC-TOOL-EVAL-03 — Consolidação](AC-TOOL-EVAL-03_CONSOLIDACAO_2026-12-19.md)
- [Comparador de sinks](compare_vb6_event_sinks.py)
- [Readback Ghidra AC-R53](ACReadback53.java)
- Workflow Ghidra inclui o AC-R53 para confirmar os handlers Load.


## Inventário de Forms

- [AC-TOOL-EVAL-04 — Inventário de Forms/controles](AC-TOOL-EVAL-04_FORM_INVENTORY_2026-12-19.md)
- Extrator: `extract_vb6_form_inventory.py`.
- O formdata contém 24 registros em frmConfigura e 11 em frmVBGuard; os três cmdAcao(index) são membros de um único controle array, totalizando 33 controles distintos e 35 células incluindo as duas Forms.
- O workflow visualbasic-rs foi atualizado para publicar TSV/JSON do inventário. Execução atual: [50463927399](https://github.com/alexoaraujo/sorteio/actions/runs/50463927399).

## Readback Ghidra

- Script `ACReadback53.java` e etapa AC-R53 foram adicionados ao workflow oficial.
- Run Ghidra [50463775450](https://github.com/alexoaraujo/sorteio/actions/runs/50463775450) já passou instalação/verificação Ghidra 12.2, readiness do provider, import PE e análises R48/R49; ainda está processando R50 antes de R53.


## Inventário automatizado publicado

- Parser run [50463927399](https://github.com/alexoaraujo/sorteio/actions/runs/50463927399): sucesso.
- Artefato 17300092417 contém form-controls.tsv/json.
- 35 linhas formdata, 33 controles distintos; frmConfigura 24 controles, frmVBGuard 9 nomes-base (incluindo cmdAcao como array indexado).
- Documento: [AC-TOOL-EVAL-04](AC-TOOL-EVAL-04_FORM_INVENTORY_2026-12-19.md).

## Situação AC-R53

- Primeira tentativa [50463775450](https://github.com/alexoaraujo/sorteio/actions/runs/50463775450) falhou na compilação do script (assinatura errada de getInstructionAfter); R48/R49/R50 concluíram.
- Corrigido ACReadback53.java para passar ins.getAddress().
- Reruns: [50463998447](https://github.com/alexoaraujo/sorteio/actions/runs/50463998447) e [50464019549](https://github.com/alexoaraujo/sorteio/actions/runs/50464019549), ambos success; artefato do primeiro inspecionado.
- Confirmados: `00403C45 → 00403C4D JMP 00408430` e `00402D72 → 00402D7A JMP 0040D5C0`.


## Análise preliminar dos destinos Load

- [AC-R53-PRELIM](AC-R53_PRELIM_LOAD_TARGETS_2026-12-19.md) registra os corpos decompilados de 00408430 e 0040D5C0 no artefato Ghidra anterior.
- 0040D5C0 contém as referências textuais WIN.INI / MAPI / MAIL e chamadas de métodos COM por vtable; é compatível com rotina de inicialização/configuração, mas não confirma a ligação da célula Load.
- Os xrefs de 00403C45 e 00402D72 continuam pendentes do AC-R53 corrigido.


## AC-R53 readback executado

Run [50463998447](https://github.com/alexoaraujo/sorteio/actions/runs/50463998447):
- Ghidra 12.2/provider, PE import, overview, decompile-all e AC-R48/R49/R50 concluídos.
- AC-R53 concluído com sucesso após correção do iterator.
- Os três outputs load-candidates.tsv, load-xrefs.tsv e load-disassembly.tsv foram criados e passaram os testes de existência do workflow.
- O job ainda estava capturando os dossiers finais quando este checkpoint foi atualizado; aguardar artifact para interpretar xrefs e disassembly.


## AC-R53 — concluído e reconciliado (2026-12-19)

- [x] Run Ghidra [50463998447](https://github.com/alexoaraujo/sorteio/actions/runs/50463998447) terminou success; job `ghidra-analysis` e etapas AC-R48/R49/R50/R53 concluídos.
- [x] Artefato ID `17300326461`, SHA-256 ZIP `58fe30dfdea4c5ae754a81ec4925b3c5292f15e7b03c96cd46b518c514e8d952` inspecionado.
- [x] `00403C45 → 00403C4D (JMP 00408430) → FUN_00408430` confirmado.
- [x] `00402D72 → 00402D7A (JMP 0040D5C0) → FUN_0040D5C0` confirmado.
- [x] Run duplicado [50464019549](https://github.com/alexoaraujo/sorteio/actions/runs/50464019549) também terminou success.
- [x] Hash do PE permaneceu `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.
- [x] VBDecompiler [50464075327](https://github.com/alexoaraujo/sorteio/actions/runs/50464075327) terminou success no job de avaliação; preflight retornou HTTP 404 e build/análise foram corretamente skipped. Isso não é incompatibilidade do PE.

**Próximo foco técnico:** rastrear consumidores e produtores de `0040E038`/Variant e fechar a interpretação do array criado por `rtcArray`; em paralelo, avançar a extração de recursos FRX e typelibs/OCX sem registro ou ativação no runner. Binder runtime permanece uma trilha independente.
