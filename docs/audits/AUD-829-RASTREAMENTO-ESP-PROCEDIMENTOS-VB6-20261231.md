# AUD-829 — Rastreamento estático de ESP nos procedimentos VB6

**Data:** 2026-12-31  
**Branch:** \`reconstruction/vb6-source-parser-20261230\`  
**Referência de comparação:** \`docs/aud-242-form-descriptor-20261228\`  
**Escopo:** rastrear prólogos, alocações por \`__vbaChkstk\`, chamadas intermediárias e ajustes do caller nos três callsites \`__vbaLateIdCallLd\` que usam \`ADD ESP, 0x20\`.

## 1. Fontes e integridade

A análise usa a desmontagem estática dos procedimentos completos produzida pelo workflow \`53045738851\` (run 87), artefato \`18362444971\`. Foram utilizados também os inventários PE de imports e exports do mesmo artefato.

- \`Sorteio.exe\`: SHA-256 \`73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3\`.
- \`MSVBVM60.DLL\`: SHA-256 \`3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e\`.
- Nenhum binário foi executado, carregado ou modificado.

## 2. Prólogues e reservas de frame

### 2.1. \`cmdChecaInconsistencia_UnknownEvent_9\`

Início em \`0x00493D60\`:

- \`00493D60: PUSH EBP\`
- \`00493D61: MOV EBP, ESP\`
- \`00493D63: SUB ESP, 0x18\`
- instalação do registro SEH por meio de \`PUSH 0x0040C696\`, leitura de \`FS:[0]\` e gravação do novo elo;
- \`00493D79: MOV EAX, 0xFC\`
- \`00493D7E: CALL 0x0040C690\` (thunk para \`MSVBVM60.DLL!__vbaChkstk\`);
- salvamento de EBX/ESI/EDI;
- \`00493D86: MOV [EBP-0x18], ESP\`.

O probe de prólogo solicita \`0xFC\` bytes. A reserva local não deve ser confundida com os probes de 16 bytes das sequências LateId.

### 2.2. \`grd_UnknownEvent_14\`

Início em \`0x0049A3F0\`:

- \`0049A3F0: PUSH EBP\`
- \`0049A3F1: MOV EBP, ESP\`
- \`0049A3F3: SUB ESP, 0x18\`
- instalação do registro SEH;
- \`0049A409: MOV EAX, 0xD0\`
- \`0049A40E: CALL 0x0040C690\`;
- salvamento de EBX/ESI/EDI;
- \`0049A416: MOV [EBP-0x18], ESP\`.

O probe de prólogo solicita \`0xD0\` bytes.

### 2.3. Outros quatro procedimentos mapeados em AUD-831

Os quatro procedimentos adicionais também têm prólogo VB6 com \`PUSH EBP; MOV EBP,ESP; SUB ESP,0x18\`, instalação SEH, probe de prólogo por \`__vbaChkstk\` e salvamento de EBX/ESI/EDI:

| Procedimento | Início | EAX do probe de prólogo |
|---|---:|---:|
| \`cmdProcessar_UnknownEvent_9\` | \`00494DD0\` | \`0x170\` |
| \`cmdVisualizar_UnknownEvent_9\` | \`00496850\` | \`0x1C8\` |
| \`Proc_10_16_49BB10\` | \`0049BB10\` | \`0x2A8\` |
| \`Proc_10_17_49E0A0\` | \`0049E0A0\` | \`0xC8\` |

Esses probes de prólogo são distintos das reservas temporárias de 16 bytes associadas a chamadas vtable específicas.

## 3. Três sequências LateId de 32 bytes

Em cada uma das três sequências, o procedimento:

1. empilha três DWORDs antes do probe (12 bytes);
2. solicita mais 16 bytes por \`MOV EAX,0x10; CALL 0x0040C690\`;
3. grava quatro DWORDs na área recém-reservada;
4. empilha seis DWORDs adicionais;
5. executa uma chamada indireta pela vtable em deslocamento \`0x38C\`;
6. passa por \`__vbaObjSet\`, \`__vbaLateIdCallLd\`, \`__vbaCastObjVar\` e outra chamada \`__vbaObjSet\`;
7. executa a segunda chamada \`__vbaLateIdCallLd\` e então \`ADD ESP,0x20\`.

| LateId alvo | Stack probe | Chamada indireta | Ajuste final |
|---|---|---|---|
| \`00494017\` | \`00493FA1\` | \`00493FE1: CALL [EAX+0x38C]\` | \`0049401D: ADD ESP,0x20\` |
| \`00494440\` | \`004943CA\` | \`0049440A: CALL [EAX+0x38C]\` | \`00494446: ADD ESP,0x20\` |
| \`0049A4EF\` | \`0049A482\` | \`0049A4B9: CALL [ECX+0x38C]\` | \`0049A4F5: ADD ESP,0x20\` |

Os três probes têm EAX igual a \`0x10\`. O export \`__vbaChkstk\` reserva 16 bytes por \`LEA ESP,[ECX-0x10]\` em \`0x660F5792\` e retorna sem imediato de limpeza em \`0x660F57C0\`. As quatro gravações posteriores confirmam o uso da área de 16 bytes como quatro slots DWORD.

A lista completa dos endereços de pushes, gravações, chamadas e ajustes está em \`AUD-829-STACK-PROBE-COM-CALL-CHAIN-20261231.csv\`.

## 4. Helpers com ABI conhecida

Os epílogos verificados em AUD-827/AUD-828 permitem aplicar somente estes efeitos:

| Helper | Epílogo | Efeito líquido de limpeza |
|---|---|---:|
| \`__vbaObjSet\` | \`RET 0x08\` | +8 bytes |
| \`__vbaCastObjVar\` | \`RET 0x08\` | +8 bytes |
| \`__vbaLateIdCallLd\` | \`RET\` | 0 bytes |
| \`__vbaLateIdStAd\` | \`RET\` | 0 bytes |
| \`__vbaLateIdSt\` | \`RET 0x18\` | +24 bytes |
| \`__vbaFreeObj\` | \`POP ESI; RET\` | 0 bytes |
| \`__vbaChkstk\` | \`RET\` simples; ajuste interno via EAX | reserva EAX bytes |

A chamada indireta pela vtable no deslocamento \`0x38C\` não é um dos imports identificados. Seu contrato de chamada e sua limpeza de pilha não podem ser inferidos apenas pelo número de pushes visíveis. Portanto, o efeito de ESP dessa chamada permanece **desconhecido**.

## 4.1. Varredura global da vtable `+0x38C`

A desmontagem estática de toda a seção `.text` encontrou **12 candidatos** de chamada indireta pelo deslocamento `+0x38C`. Os três callsites AUD-828 são parte desse conjunto; os outros nove estão registrados no CSV compacto. Em todos os 12 contextos, o registrador-base da vtable é carregado a partir de `[EBP+0x8]`, consistente com o parâmetro receptor oculto dos procedimentos VB6. Isso identifica a origem do ponteiro usado no despacho, mas não identifica o nome da interface nem a convenção de limpeza.

Os três alvos de 32 bytes apresentam seis instruções PUSH no contexto linear anterior de 12 instruções e possuem o probe de 16 bytes registrado. Os outros candidatos mostram contextos diferentes (2 a 5 PUSH no mesmo recorte) e ajustes posteriores variados ou ausentes no recorte de 12 instruções. Essa contagem é apenas uma janela local, não uma contagem de argumentos formais.

A varredura dos quatro OCX originais encontrou 930 membros TypeLib e **nenhum** com `vtable_offset=0x038C`. Assim, o método não está descrito pelos membros das quatro TypeLibs examinadas. A ausência não prova que a interface não exista: ela pode pertencer ao objeto VB6 receptor ou a uma interface interna não representada nesses OCX.

O inventário completo de candidatos e os contextos de 12 instruções antes/depois foram gerados no artefato CI `18363269583` (workflow `53047588248`). A CI posterior valida a origem comum `[EBP+0x8]` e a ausência do offset nas TypeLibs.

**Escopo ampliado posteriormente:** a contagem de quatro TypeLibs/930 membros acima era a primeira verificação limitada. A AUD-830 examinou 31 candidatos COM do repositório, parseou 16 recursos MSFT, extraiu dois recursos SLTG e comparou 37 campos `vtblpos`; não encontrou `0x038C` nos registros decodificados. O TypeLib SLTG do GTDate32 tem 39 TypeInfos, mas não emite `vtblpos`, mantendo essa ressalva. Consulte [AUD-830](https://github.com/alexoaraujo/sorteio/blob/reconstruction/vb6-source-parser-20261230/docs/audits/AUD-830-INVENTARIO-TYPELIB-COM-20261231.md).

## 4.2. Associação nominal dos 12 callsites

O inventário `Sorteio/decompile/Sorteio.txt` permite mapear os 12 candidatos a procedimentos de `frmProgramacao`. A associação foi validada pela CI usando o endereço inicial de cada procedimento e o início do próximo procedimento:

| Procedimento | Call sites `+0x38C` |
|---|---|
| `cmdChecaInconsistencia_UnknownEvent_9` | 6 |
| `cmdProcessar_UnknownEvent_9` | 2 |
| `cmdVisualizar_UnknownEvent_9` | 1 |
| `grd_UnknownEvent_14` | 1 |
| `Proc_10_16_49BB10` | 1 |
| `Proc_10_17_49E0A0` | 1 |

Todos os 12 continuam apontando para o parâmetro receptor `[EBP+0x8]`. Assim, o slot `+0x38C` não está distribuído entre vários formulários: os candidatos encontrados na seção `.text` pertencem a `frmProgramacao`.

Há uma correlação adicional importante: AUD-485 registrou uma chamada `+0x37C` em `0049E8A5`, dentro de `Proc_10_17_49E0A0`; o slot `+0x38C` aparece em `0049E90B`, no mesmo procedimento, 0x66 bytes depois. Isso justifica comparar os dois receivers no próximo passo, mas não prova que sejam o mesmo objeto nem que os slots compartilhem ABI.

O CSV [AUD-829 VTABLE 0x38C](https://github.com/alexoaraujo/sorteio/blob/reconstruction/vb6-source-parser-20261230/decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-829-VTABLE-38C-CALLSITES-20261231.csv) agora registra formulário, procedimento, início/fim do intervalo e parâmetro receptor. A CI valida essa associação contra o inventário nominal.

## 5. Correção da hipótese aritmética anterior

A hipótese anterior \`28 + 4 = 32\` foi retirada como explicação do ajuste final. É verdade que três pushes anteriores ao probe representam 12 bytes e que o probe solicita uma reserva de 16 bytes. Isso identifica 28 bytes de contexto criado nessa sequência, mas **não prova que os 28 bytes permaneçam pendentes até o ADD ESP final**.

Entre o probe e o ajuste de 32 bytes existe uma chamada indireta pela vtable \`[reg+0x38C]\`, além de chamadas auxiliares e um ajuste anterior de 16 bytes. Sem o ABI/epílogo do método indireto e sem a resolução dos demais efeitos de chamadas no caminho, não é correto transportar aritmeticamente os 28 bytes até o ajuste final.

O cálculo limitado à janela AUD-828 permanece válido apenas como cálculo local: cinco PUSH explícitos (20 bytes), menos 16 bytes limpos pelos dois helpers imediatamente anteriores ao LateId alvo, resultam em saldo local conhecido de 4 bytes. Isso não é o saldo integral do procedimento.

## 6. Ferramenta e artefatos

Foi adicionada \`tools/vb6_stack_trace_audit.py\`, que extrai instruções de pilha e chamadas das listagens objdump e resolve os IATs. A ferramenta:
- registra PUSH/POP, SUB/ADD ESP, LEA ESP, CALL, RET, LEAVE e desvios;
- aplica somente os efeitos dos helpers com ABI comprovada;
- reconhece o efeito de \`__vbaChkstk\` a partir do EAX imediatamente preparado;
- marca chamadas indiretas e helpers sem contrato comprovado como desconhecidos;
- rotula o acumulado como contabilidade linear, não como ESP real de execução;
- não executa o binário nem simula chamadas COM.

Testes: \`tools/tests/test_vb6_stack_trace_audit.py\`.

A CI gera ainda os artefatos detalhados \`AUD-829-ESP-STACK-TRACE-20261231.csv\` e \`AUD-829-ESP-STACK-TRACE-20261231.json\` no pacote do workflow.

### 6.1. Validação CI e contagens do extrator

A execução `53047229729` concluiu com sucesso e gerou o artefato `18363302195`. O CSV detalhado contém **589 registros** (419 do procedimento `cmdChecaInconsistencia` e 170 de `grd_UnknownEvent_14`). O JSON resume 11 probes e 78 chamadas sem ABI resolvida na listagem linear do primeiro procedimento, e 2 probes e 29 chamadas sem ABI resolvida no segundo. Esses números são contagens estáticas de toda a listagem, não contagens de chamadas em um caminho de execução.

A execução `53047432827` aprovou a validação do CSV compacto versionado, incluindo os três probes, as três chamadas indiretas em `+0x38C` e a sequência de helpers por callsite. O teste unitário do extrator também passou. Os artefatos detalhados permanecem no pacote Actions por 30 dias.

### 6.3. Rastreamento linear ampliado aos seis procedimentos

A execução [53055310853](https://github.com/alexoaraujo/sorteio/actions/runs/53055310853) terminou com sucesso no commit \`3e1419ff90ef8c5ad3483ae47f99397c9761f501\`; o artefato \`18367695252\` contém os disassemblies e os ledgers completos. O rastreador agora processa os seis intervalos de procedimentos de AUD-831 e aplica os oito contratos de helper já verificados.

| Procedimento | Registros do ledger | Stack probes | Chamadas vtable mapeadas | Chamadas sem ABI resolvida |
|---|---:|---:|---:|---:|
| \`cmdChecaInconsistencia_UnknownEvent_9\` | 419 | 11 | 6 | 69 |
| \`cmdProcessar_UnknownEvent_9\` | 717 | 31 | 2 | 139 |
| \`cmdVisualizar_UnknownEvent_9\` | 520 | 8 | 1 | 93 |
| \`grd_UnknownEvent_14\` | 170 | 2 | 1 | 29 |
| \`Proc_10_16_49BB10\` | 927 | 29 | 1 | 192 |
| \`Proc_10_17_49E0A0\` | 327 | 23 | 2 | 45 |
| **Total** | **3.080** | **104** | **13** | **567** |

Os efeitos de \`__vbaLateIdStAd\` (0 bytes), \`__vbaLateIdSt\` (24 bytes) e \`__vbaFreeObj\` (0 bytes) estão incluídos e validados. O acumulado linear de ESP no fim de cada listagem **não é ESP de execução**: os desvios, loops, exceções e junções não são simulados. Os 567 calls sem ABI conhecida continuam explicitamente desconhecidos; as 13 chamadas vtable foram localizadas, mas a limpeza do destino \`+0x38C\` permanece não comprovada.

### 6.2. Varredura global validada

A execução `53048041919` concluiu com sucesso no commit `0887d8052aaf28805d149f08d97b0a5dc44c944f`. A varredura de `.text` identificou 12 chamadas candidatas em `+0x38C`, incluindo os três alvos AUD-828. A validação confirmou em cada contexto a origem do ponteiro-base em `[EBP+0x8]`. A validação das quatro TypeLibs confirmou 930 membros e nenhum membro com `vtable_offset=0x038C`. Os testes unitários do extrator de contexto e do rastreador ESP passaram; o workflow completo terminou com sucesso.

A varredura inicial de quatro TypeLibs/930 membros foi ampliada pela AUD-830 para 31 candidatos COM: 16 recursos MSFT parseados localmente, um segundo recurso MSFT de `MSVBVM60.DLL` decodificado por fallback, dois SLTG e 275 campos de offset de vtable; nenhum corresponde a `0x38C`. A AUD-831 mapeou os 12 callsites a seis procedimentos de `frmProgramacao` e confirmou a mesma origem receptora `[EBP+0x8]`; em `Proc_10_17_49E0A0`, os slots `+0x37C` e `+0x38C` são chamados no mesmo receptor com forma estrutural semelhante. Consulte [AUD-830](https://github.com/alexoaraujo/sorteio/blob/reconstruction/vb6-source-parser-20261230/docs/audits/AUD-830-INVENTARIO-TYPELIB-COM-20261231.md) e [AUD-831](https://github.com/alexoaraujo/sorteio/blob/reconstruction/vb6-source-parser-20261230/docs/audits/AUD-831-RECEPTOR-FRM-PROGRAMACAO-VTABLE-SLOTS-20261231.md). A [AUD-832](https://github.com/alexoaraujo/sorteio/blob/reconstruction/vb6-source-parser-20261230/docs/audits/AUD-832-VTABLE-CALLER-FRAMES-20261231.md) classificou os 13 quadros, identificou oito reservas de 16 bytes entre as chamadas `+0x38C` e refinou a contabilidade dos três ajustes de 32 bytes. A [AUD-833](https://github.com/alexoaraujo/sorteio/blob/reconstruction/vb6-source-parser-20261230/docs/audits/AUD-833-ADJACENT-HELPER-ABI-20261231.md) confirmou os epílogos de `__vbaLateIdStAd` (0), `__vbaLateIdSt` (24) e `__vbaFreeObj` (0), ampliando a matriz para oito exports.

## 7. Pendências objetivas

1. Identificar a interface interna/dinâmica do receptor \`frmProgramacao\` e o contrato/epílogo do slot \`+0x38C\`; a busca ampliada de TypeLibs não o expôs.
2. Ampliar a ABI dos helpers ainda não resolvidos entre os 567 calls desconhecidos e validar suas limpezas por export; os oito helpers já conhecidos foram integrados.
3. Construir CFG com propagação de estados ESP por bloco básico, tratando desvios, loops, exceções e junções; a AUD-834 inicia essa etapa.
4. Reconciliar o saldo de ESP imediatamente antes e depois de cada \`ADD ESP,0x20\` e dos ajustes subsequentes de 16 bytes.
5. Só então classificar a região de 16 bytes e os argumentos ocultos como argumentos variádicos, temporários ou outra estrutura.

**Status AUD-829:** evidência estática dos prólogos, dos três probes de 16 bytes, dos slots preenchidos e das chamadas vtable foi registrada. O saldo integral de ESP continua **aberto** por falta do ABI da chamada indireta e de contratos de outros helpers. Não há conclusão artificial de “reconstrução integral” nesta etapa.

## Segurança

Somente análise estática de arquivos PE, inventários de imports/exports e desmontagem. Sem execução do aplicativo, sem carregamento de DLL, sem invocação COM/ActiveX, sem alteração de registro e sem modificação dos binários originais.
