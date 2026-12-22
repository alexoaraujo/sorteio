# P0 — proveniência obrigatória 0040D8FC / callback +14h

Base analisada: 6f1de6166558d813a173a4df6fe8de579a16b157.
Originais lidos por GitHub, em base64: MSVBVM60.DLL blob 794c35890febf980e4d86402a72bb58d83139110; Sorteio.exe blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Mapeamento PE32 das seções, busca bruta de operandos e desmontagem i386 Intel por objdump dos recortes. Nenhum executável original executado. Não é certificação dinâmica ou novo CI.

## Prova local de encaminhamento

| VA | Bytes | Contrato |
|---|---|---|
| 6605A428 | 8d4518 | endereço da célula arg5 |
| 6605A432 | e852110000 | 6605B589 recebe arg1, arg5 e &arg5 |
| 6605A437 | 85c0 | resultado do helper |
| 6605A439 | 7520 | somente zero segue ao encaminhamento |
| 6605A456 | e8c4fcffff | 6605A11F; nove argumentos empilhados de +28h a +8h |
| 6605A45C | c22400 | RET 24h |
| 6605A129 | 8b5d10 | EBX = arg3 original |
| 6605A15B | 8b4518 | EAX = arg5 efetivo |
| 6605A15E | 83651000 | zera célula arg3, reutilizada como saída local |
| 6605A166 | 8b10 | EDX = [arg5] |
| 6605A168 | 8b4358 | EAX = [arg3 original+58h] |
| 6605A16B | 8955f4 | guarda EDX em local -0Ch |
| 6605A17B | 8b8be8000000 | tabela local [arg3 original+E8h] |
| 6605A184 | 8d7c8110 | registro de 36 bytes, base+10h |
| 6605A1B6 | 0f844b010000 | saída local nula -> 6605A307 |
| 6605A307 | 8b7518 | ESI = arg5 efetivo |
| 6605A30A | 8d4510 | &célula de saída |
| 6605A30D | 505356 | push &out, EBX, ESI |
| 6605A310 | ff5214 | chamada indireta [EDX+14h] |
| 6605A313 | 85c0 | testa resultado |
| 6605A315 | 7d0f | não negativo -> 6605A326 |
| 6605A31A | e8fe73ffff | helper 6605171D no ramo negativo |
| 6605A323 | c22400 | RET 24h |

No caminho local de 6605A15B a 6605A307 pelo ramo de saída nula, EDX mantém [arg5 efetivo]; o primeiro argumento empilhado por último é a mesma instância arg5. O ramo alternativo de saída não nula chama slot +3Ch em 6605A1D9, não o callback +14h. 6605B589 pode substituir arg5 via ponteiro de saída; não equiparar entrada e saída. 6605A310 é uma instrução interna, não entrada de função. Não atribuir IID, nome de método ou ownership global por deslocamento.

## Proveniência global ainda aberta

35_P0_STARTUP_STORAGE/README.md já ancora o startup: header 0040CEAC -> tabela 0040D8AC, dez registros de 50h -> índice 1 = 0040D8FC, tipo 6, CLSID 3D5C6BF2-69A3-11D0-B393-00A0C9055D8E, +48h aponta 004283EC. Os bytes desse registro foram relidos no original. A análise de formato do stream não equivale à prova de que o objeto arg5 efetivo deriva desse descritor.

Varredura bruta E8/E9 rel32 em seções executáveis originais (candidatos, não CFG validado):
- 6605A425: 66032935, 6605A483, 6605AEB8, 66067598.
- 6605A11F: 6605A456, 6605AC87.
- 6605A310: nenhum candidato rel32 (o acesso é interno e indireto).

A busca bruta de DWORD 0040D8FC nas seções mapeadas de Sorteio.exe não encontrou ocorrência literal; isso não exclui endereços calculados, indiretos ou relocados. Não extrapolar ausência de referência literal para ausência de uso.

Próxima fronteira obrigatória: validar os limites das instruções e CFG dos chamadores acima, recuperar produtores de arg3 e arg5 antes/depois de 6605B589, unir ao registro concreto 0040D8FC via descritor+20h/child+74h e provar a identidade do receptor e o destino do slot +14h. Depois provar o vínculo do recurso +48h ao produtor IStream e à instância MSDERUN. Sem essa cadeia, nenhuma promoção dos objetivos 6/7.

Estado conservador: objetivo6 OPEN, objetivo7 OPEN (prova local não basta), Marco05 PARTIAL, DSX 11/34 históricos; 0/23 novos certificados, 23 pendentes. Não altera contratos VB6, MethodLinks, equivalência funcional nem contagens históricas.


## Revisão 07 — GUID, callback e IStream

A revisão 07 ampliou a proveniência do descritor `0040D8FC`: `6606E054` consulta `6606DA5B` pelo CLSID, recebe um nó com GUID em `+84h`, publica-o em `child+74h` e o encaminha a `66008A7E`. Também recuperou o cache textual GUID (`66052D43`), o caminho alternativo por BSTR (`6606796A -> 6605AA98 -> 6605C3AC`) e o adaptador HGLOBAL→IStream (`6607CD99 -> 6607CBDE -> 6607CA7D`).

Esses resultados não provam que a instância do nó é o argumento 5 de `6605A425`, nem resolvem o alvo concreto de `record+14h` em `6605A310`. O HGLOBAL/IStream também não foi ligado ao recurso `004283EC`. Objetivos 6/7/8/10 permanecem parciais; MethodLinks, 23 DSX e integração VB Decompiler permanecem abertos.

Relatório completo: [`REVISAO_07.md`](REVISAO_07.md). Evidência estruturada: [`evidence_v7.json`](evidence_v7.json). Readback independente: [`ci_readback_v7.json`](ci_readback_v7.json).


## Revisão v37 — seletor da função hash em runtime (22/12/2026)

A auditoria do slot `0x6610EC38` em `MSVBVM60.DLL` encontrou DWORD inicial zero no PE, 19 referências absolutas (duas escritas e 17 chamadas indiretas) e duas implementações candidatas selecionadas durante a inicialização. O bloco em `0x66004879` testa EBX: EBX zero seleciona `0x6600490E`; EBX não zero seleciona `0x66063D9D`. Ambas as variantes consultam dados em `0x66019738` e usam rotação/soma, mas a variante B contém ramo adicional. A origem semântica de EBX e o comportamento em uma sessão concreta continuam desconhecidos.

Relatório: [RUNTIME_HASH_SELECTOR_AUDIT_2026-12-22.md](RUNTIME_HASH_SELECTOR_AUDIT_2026-12-22.md). Validador: `validate_v37.py`; workflow revision 37. O gate herda v36 e acrescenta bytes, referências, contagens e listagens Capstone limitadas. O resultado é estático; não executa DLL/COM/EXE nem prova semântica runtime. Objetivos P0 e 23 DSX permanecem abertos; PR continua Draft.

A revisão v37 foi refinada para incluir o ramo especial da variante B: comparação por dois bytes endereçados com displacement `0x661108B4` e transformação via tabela em `0x661106B0`. Uma referência usa base ECX e a outra ESI; o alias não foi presumido. O validador inclui agora o caminho de branch e os dois contextos de referência. A proveniência dos registradores-base permanece pendente.


Refinamento da proveniência do seletor: o fragmento `66004838` começa com `PUSH EBX; XOR EBX,EBX`; o teste é em `66004879`. A única chamada entre ambos é a IAT `660011E8`, mapeada pela auditoria v36 para `GetUserDefaultLCID`, cujo ABI x86 preserva EBX. Quando o fluxo alcança o teste em `66004879`, EBX já foi zerado e a variante A é selecionada. Guardas condicionais anteriores (`66004844`, `6600485B`, `66004864`, `6600486B` e `66004873`) podem desviar antes do seletor; portanto, a seleção não é incondicional para toda invocação. Foi encontrado um chamador rel32 direto para `66004838` em `66003D32`, dentro do owner CFG `66003A8C`; o callsite não empilha argumentos. O readback do run `51009725203` confirmou a aresta e a sequência `PUSH EBX; XOR EBX,EBX`. Invocação indireta/alcance alternativo permanecem abertos. A variante B não deve ser descrita como runtime-observada.


### Readback v37 — produtores do argumento 5

O artefato do run 51110734107 confirma os tails de 66032935 → 6605A425, 66067598 → 6605A425 e 6605AC87 → 6605A11F. As janelas lineares iniciadas em 660328DC e 6606752A alcançam os respectivos callsites; a janela iniciada em 6605AA98 não alcança linearmente 6605AC87. O terceiro tail confirma a chamada, mas a conectividade exige CFG próprio. Não inferir inalcançabilidade nem identidade do receptor com child+74h a partir dessa evidência limitada.

### Revisão v38 — CFG intraprocedural dos produtores de arg5

O validador validate_v37.py agora inclui bounded_cfg_listing: percorre instruções alcançáveis em uma janela limitada, resolve destinos imediatos de branches, mantém o fall-through de branches condicionais, trata CALL como continuação no chamador (sem seguir o destino) e interrompe em RET ou no orçamento de instruções. O relatório registra instruções, arestas e se o callsite foi alcançado. Isso é um CFG intraprocedural limitado, não uma análise interprocedural nem prova de alias.

Readback do CI 51113070100 (success), artefato sorteio-descriptor-provenance-v37:
- 660328DC → 66032935 → 6605A425: CFG alcança o callsite (36 instruções).
- 6605AA98 → 6605AC87 → 6605A11F: CFG alcança o callsite (157 instruções), embora a desmontagem linear não o alcançasse.
- 6606752A → 66067598 → 6605A425: CFG alcança o callsite (52 instruções).

A conectividade local dos três callsites está agora sustentada pelo grafo limitado. Permanecem abertas a recuperação dos registradores/argumentos imediatamente antes dos calls, a proveniência semântica de arg5, a identidade do receptor, a cadeia descritor/child+74h e o destino concreto do slot +14h. Não promover objetivos P0/DSX com base apenas nessa revisão.

### Revisão v39 — origem imediata de arg5 nos três callsites

O readback do relatório v36 preservado no artefato v38/v39 fornece os slices dos argumentos lógicos para os três callsites. O quinto argumento é: `66032935`: `PUSH [EBP-8]` em `6603292A`; `6605AC87`: `PUSH EBX` em `6605AC7B`; `66067598`: `PUSH [ECX+24h]` em `6606758A`. O validador v37 agora preserva esses slices em `arg5_source_evidence`, vinculando a proveniência imediata de pilha ao CFG limitado. Isso não prova o conteúdo/identidade semântica dos valores: o próximo passo é rastrear a escrita do local `[EBP-8]`, a definição de EBX no segundo chamador e a origem do objeto-base ECX no terceiro, mantendo separados os contextos e sem inferir alias.

### Revisão v40 — cadeia imediata dos três produtores de arg5

A revisão v40 acrescenta ao relatório `arg5_provenance_chains` e fixa os bytes das instruções que suportam cada ligação:

- `66032935`: o chamador reserva `[EBP-8]`, passa seu endereço ao helper `660327D8` junto de `[EAX+7Ch]` obtido a partir de `[ESI+58h]`, e depois empilha o conteúdo de `[EBP-8]` como arg5. O valor é saída de helper; não foi atribuído tipo/identidade ao objeto retornado.
- `6605AC87`: o arg5 é EBX. No caminho principal, EBX recebe `[EAX+0Ch]` após a consulta `66062D15`; no caminho alternativo, o código pode obter `[EBP-0Ch]` por `6605C240`/`6605C3AC` e carregar EBX de `[EAX+0Ch]`. A origem é sensível ao ramo e ainda não prova equivalência entre os resultados.
- `66067598`: o chamador carrega `ECX=[ESI+20h]` e empilha `[ECX+24h]` como arg5. A proveniência do objeto-base `[ESI+20h]` permanece por resolver.

O script agora verifica os bytes dessas instruções antes de emitir as cadeias. A análise é local e estática; não segue o interior dos helpers nem afirma que os valores são `child+74h`, descritores equivalentes ou o receptor do callback `+14h`.

### Revisão v41 — significado estrutural do primeiro arg5 e lookup do segundo

O helper serializado `660327D8` foi rastreado em suas instruções internas. Ele lê o cursor `[ESI+14h]` e o buffer `[ESI+4]`, copia um registro de cinco bytes para o buffer de saída e lê um byte seletor subsequente. No caminho em que o seletor não é `0xFF`, calcula `0x66031F20 + 2*seletor` e grava esse endereço pelo quinto argumento do helper — o local `[EBP-8]` do chamador `660328DC`. Assim, o primeiro arg5 é um ponteiro para entrada da tabela estática, selecionada por byte do fluxo serializado. A semântica da entrada da tabela não foi estabelecida.

O lookup `66062D15` do segundo chamador usa hash (`66008BF0`), seleciona bucket e compara chaves (`66008D09`), seguindo a cadeia de nós até retornar nó correspondente ou nulo. O chamador carrega EBX do campo `+0Ch` do nó encontrado. No caminho alternativo, EBX é carregado do campo `+0Ch` do objeto colocado em `[EBP-0Ch]` por helpers. O tipo semântico do payload e a equivalência dos caminhos permanecem desconhecidos.

Os novos bytes são validados pelo script antes de emitir o relatório. Isso aproxima a origem dos valores, mas não os identifica como descritor `child+74h` nem prova o receptor do callback `+14h`.

### Revisão v42 — readback bruto inicial da região seletora (corrigido na v43)

A primeira extração de 512 bytes em `0x66031F20` foi deliberadamente exploratória, mas não pode ser descrita como uma tabela de 256 WORDs: o intervalo atravessa dados adjacentes. O relatório v42 preserva essa janela bruta e não deve ser usado para afirmar a extensão da tabela. A revisão seguinte separa o prefixo de dados do código adjacente e testa a hipótese de limite.

### Revisão v43 — limite candidato da tabela seletora e código adjacente

O readback dos bytes de `0x66031F20` revelou um prefixo de 44 WORDs little-endian com valores exatamente `0..43`. Em seguida há um byte zero e, no endereço `0x66031F79`, os bytes `55 8B EC 51 8B 45 0C`, compatíveis com início de prólogo x86 (`PUSH EBP; MOV EBP,ESP; PUSH ECX; MOV EAX,[EBP+0Ch]`). O validador foi corrigido para não contar os 512 bytes como uma tabela: agora fixa por asserts os 44 WORDs, o byte separador e o prefixo de código, e registra uma listagem limitada e referências de chamada diretas ao candidato de código.

**Conclusão limitada:** a extensão de 44 entradas é uma hipótese estrutural fortemente apoiada pela sequência ordinal seguida de prólogo, mas ainda requer comprovar o domínio dos seletores no fluxo serializado. O helper observado testa apenas `selector != 0xFF` antes de calcular `0x66031F20 + 2*selector`; não foi provado neste passo que os valores `0x2C..0xFE` sejam rejeitados antes do lookup. Portanto, não usar o resultado como prova de segurança de bounds nem como semântica de callback/descriptor.

### Revisão v44 — referência direta ao código adjacente

A revisão v43 foi ampliada com CFG intraprocedural limitado do prólogo candidato em `0x66031F79` e janela do callsite direto. O readback do artefato v43 identificou uma referência de chamada direta em `0x660321FB`; a listagem da rotina mostra prólogo x86 e retorno `ret 0Ch` em `0x66031FF7`. O validador agora preserva CFG, bytes do CALL e contexto local desse chamador, com assert de opcode `E8`.

Essa ligação confirma que `0x66031F79` é alvo de chamada direta, mas não resolve o significado dos 44 valores, nem prova o limite máximo do seletor recebido por `660327D8`. A próxima verificação é seguir o produtor do byte seletor e os limites do fluxo serializado até o helper, sem assumir que o byte está sempre em `0..43`.

Readback v44: run `51124150057` passou no commit do analisador `4064de87ba4239678596ba68a828aa97aff057d1`; artefato `17574961534`, SHA-256 `19a44847a95a5d9c24078bda97631504cea667a09fa6346f510b8ad3cd5b7f64`, foi baixado e inspecionado. O CFG limitado do código candidato contém 61 instruções e 68 arestas, alcançando o `RET 0Ch` em `66031FF7`. O único xref CALL direto encontrado é `660321FB`, com bytes `E8 79 FD FF FF`; a janela confirma os três argumentos empilhados imediatamente antes da chamada. Isso confirma o alvo de chamada, não o significado funcional dos dados seletor.

### Revisão v45 — todos os callsites do leitor serializado

O CFG limitado de `660327D8` foi ampliado com asserts dos bytes do teste seletor. O helper lê `CL` do buffer, incrementa o cursor, compara somente `CL` com `0xFF` e, no caminho diferente do sentinela, faz `MOVZX` e calcula `0x66031F20 + 2*CL`. No recorte do helper não aparece comparação superior com `0x2B`; a validação anterior do domínio do byte, se existir, ainda precisa ser localizada no fluxo produtor.

Foram recuperados três CALLs diretos ao helper: `6603263D`, `66032735` e `660328FF`. Os dois primeiros passam o objeto de estado em EBX e o endereço `[ESI+7Ch]` como primeiro argumento; o terceiro passa o objeto em `[EBP+14h]` e o campo `[EAX+7Ch]` de `[ESI+58h]`. A função auxiliar `66032855` lê um WORD no buffer e atualiza o cursor por `cursor + WORD + 3`; o readback encontrou nove CALLs diretos para esse auxiliar no módulo, sem provar que todos compartilham a mesma instância do objeto de estado.

O script agora preserva os três contextos de chamada, o CFG limitado do leitor, os bytes do sentinela e a listagem/xrefs de `66032855`. Isso delimita melhor o caminho de parsing, mas ainda não prova o intervalo permitido para o byte seletor nem a semântica dos valores 0..43.

Readback v45: run `51124961809` passou no commit do analisador `64d6273a8ab4d2bb00365147da1e41d312560ed7`; artefato `17575229162`, SHA-256 `285e514aecba22f8da6ebc7621f2ef22872d449700b5af88e73cedf388882611`, foi baixado e inspecionado. O JSON confirma os três CALLs ao leitor, os nove CALLs ao auxiliar `66032855`, 48 instruções/49 arestas no CFG limitado e a guarda seletora observada (`CMP CL,0xFF` / `JE`). Não há comparação superior com `0x2B` no CFG do leitor. O relatório não conclui que valores acima de 43 sejam alcançáveis ou usados: isso depende da validação upstream ainda não localizada.


### Revisão v42 — CFG do produtor de EBX

O validador amplia o segundo produtor de arg5 com CFG limitado do chamador 6605AA98, xrefs/callsite contexts de 66062D15, 6605C240 e 6605C3AC, e slices byte-backed em 6605ABC5, 6605AC15, 6605AC18 e 6605AC7B. O resultado preserva os ramos de lookup e alternativo sem afirmar equivalência dos payloads. A conclusão aguarda CI e permanece sem identidade semântica ou alias com child+74h.


### Revisão v43 — lookup e caminhos alternativos por referência

O CFG limitado do chamador 6605AA98 confirma a chamada ao lookup 66062D15, o armazenamento do retorno em [EBP-0Ch], o load EBX=[EAX+0Ch] no ramo de lookup e os caminhos alternativos que passam o endereço de [EBP-0Ch] aos helpers 6605C240/6605C3AC. O retorno do segundo helper volta a ser lido do local e seu campo +0Ch é carregado em EBX antes do encaminhamento como arg5. Os contratos dos helpers e a equivalência dos payloads continuam não resolvidos. Ver RUNTIME_HASH_SELECTOR_AUDIT_2026-12-22.md, revisão v43; CI run 51136421333 aprovou a revisão v42 do analisador.
