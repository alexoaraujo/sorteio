# Recuperação paralela — snapshot verificado

[Workflow 45](https://github.com/alexoaraujo/sorteio/actions/runs/49593242378) — 2/2 jobs PASS; auditoria estática.

| Marco | Estado | Evidência |
| --- | --- | --- |
| 01 — Auditoria | PASS | Estado histórico preservado |
| 02 — Desmontagem | PASS | Estado histórico preservado |
| 03 — Base de conhecimento | PASS | Estado histórico preservado |
| 04 — COM | PASS | Estado histórico preservado |
| 05 — DSX | PARTIAL | TLS selector conditional static chain 66003125/6600313C/6600313E -> 660034BE -> TlsAlloc -> 660034CA writes selector+4; actual thread index and receiver not observed, 23 DSX pending. |
| 06 — VB6 | BLOCKED | 8/8 required OCX files identified by Git blob; license, registration and compilation unverified. |
| 07 — Tradução | PARTIAL | 142 mapped routines; 132 existing source references, 114 mapped into equivalence VBP; 10 no existing source reference; no semantic promotion. |
| 08 — Visual | PARTIAL | Name-only comparison: 42/43, 68/69, 9/10 catalog names matched for frmProgramacao, frmSorteioRandomico and frmVBGuard, unmatched literal form; 6 forms lack catalog rows in this CSV. Dynamic unverified. |
| 09 — SQL | PARTIAL | Historical snapshots agree on 177 tables/1279 columns; no restore. |
| 10 — Equivalência | BLOCKED | 31 suite entry/count pairs match harness and manifest; 1470 planned, zero executed. |
| 11 — Sincronização | PARTIAL | 18 pairs, 2 equal/16 distinct; both preserved. |
| 12 — Dashboard | PARTIAL | Parallel workflow emits TLS and contract JSON metrics; dashboard updated from verified result. |

[Readback](parallel_readback.json).


## Continuidade paralela — 15/12/2026

Workflow45 [49600507735](https://github.com/alexoaraujo/sorteio/actions/runs/49600507735), 4/4 jobs PASS. 11: 16 divergent VB source pairs audited by declaration inventory: 116 shared occurrences, 21 only in each variant; both preserved, no source changes. 12: Four parallel jobs PASS, new JSON readback synchronized. 05: 11 exact FF15 IAT TlsSetValue encodings in executable sections; predecessor boundaries and runtime context unproven; 23 DSX pending. 07: 10 routine entries without source references remain traced without translation; no semantic promotion.

Próxima fronteira: 66003835 e demais candidatos TlsSetValue; confirmar origem dos argumentos e campo +2C. ZIPs não reextraídos, sem execução original, sem alteração de status semântico, sem provisionamento AWS.


## TLS argumentos e metadados visuais — 15/12/2026

[Workflow46 49602776442](https://github.com/alexoaraujo/sorteio/actions/runs/49602776442), 2/2 jobs PASS. 05: Workflow46 PASS: 11/11 bounded local TLS argument sequences, 66003810 CFG 23/22/0, three raw direct caller candidates, bounded restore sequence 66072D52/66072D5D/66072D66. Actual index, context+2C writer and receiver unproven; 23 DSX pending. 08: Workflow46 PASS: three Form/-1 rows with FFFFFFFF raw_0c and no getter slot classified separately; 119/119 unique named controls matched in three catalog-covered forms; six forms not covered; no dynamic equivalence.

Próxima fronteira: 660036BE, 66072A50, 66072D5D; separar os índices globais TLS; resolver escritor +2C. Sem execução original, sem equivalência certificada; ZIPs não reextraídos independentemente. Readback: decompiler/43_P0_TLS_ARGUMENTS/readback.json.


## Chamadores TLS e catálogo visual completo em nomes — 15/12/2026

[Workflow47 49603686041](https://github.com/alexoaraujo/sorteio/actions/runs/49603686041), 2/2 jobs PASS. 12: Workflow47 two jobs approved; dashboard/readback updated. 05: Workflow47 PASS: 3 local direct-caller argument contracts and 3 distinct global TlsAlloc writes and reset cells; actual selector identity and context+2C writer unproven, 23 DSX pending. 08: Workflow47 PASS: all nine FRM now have original ControlInfo evidence, 179 records including 9 form-self and 170 named controls; 170/170 name matches; 57 additional records, 122 revalidated. Getter slot is a candidate; dynamic visual equivalence unverified.

Próxima fronteira: definições anteriores dos registradores nos três chamadores; escritor TLS+2C e receptor COM. Marco08 prossegue para tipos, propriedades, arrays e execução. Sem certificação dinâmica, ZIPs não reextraídos. Readback: decompiler/44_P0_TLS_CALLERS/readback.json.


## Proveniência TLS e hierarquia declarativa — 15/12/2026

[Workflow48 49605376366](https://github.com/alexoaraujo/sorteio/actions/runs/49605376366), 2/2 jobs PASS. 12: Workflow48 two jobs approved; dashboard/readback updated. 05: Workflow48 PASS: three bounded wrapper paths share direct constructor 660036F0; startup literal selector 6610E470 at 660035CB reaches wrapper call 660035D3; five decoded windows have no +2C write candidate. Conditional local provenance only, actual context writer/receiver unproven, 23 DSX pending. 08: Workflow48 PASS: nine recovered FRM cross-joined to 170 original names; 266 declared instances, 18 designer types, 3 array names/97 indexed instances, 158 nested instances, 2319 declared property assignments. Two designer-only lines; 20 opaque descriptor prefix groups, none mapped to multiple declared types. Not original serialized-property or runtime equivalence.

Próxima fronteira: CFG integral de 660036F0, inicialização 660036AB, chamadores 66093AB4/66072E1C, escritor +2C com prova de alias; Marco08 validar recursos serializados, tipos de descritor e eventos sem confundir FRM recuperado com binário. Sem certificação dinâmica; ZIPs não reextraídos. Readback: decompiler/45_P0_TLS_PROVENANCE/readback.json.


## Escritor TLS e âncoras de recursos — 15/12/2026

[Workflow49 49609097777](https://github.com/alexoaraujo/sorteio/actions/runs/49609097777), 2/2 jobs PASS após correção do hash FRX. 12: Workflow49 corrected FRX hashing error; rerun 2/2 jobs approved and readback synchronized. 05: Workflow49 PASS: constructor 660036F0 CFG 37/37/0, initializer 660037A6 CFG 30/31 with cold stop 6601E684. HeapAlloc at 660037CF, local store 660037FA to [ESI+2C], conditional startup path to TLS publication and read. Actual COM instance unobserved, 23 DSX pending. 08: Workflow49 PASS: 184 referenced FRX offset intervals hashed, 104 original MethodLink native jump anchors match manifest targets and objects, 50 name-based event candidates. Serialized values and dynamic event dispatch not verified.

Próxima fronteira: ramo frio 6601E684; callee 6600377F; consumidores da alocação +2C, receptor COM, MethodLinks/IStream e DSX. Sem certificação dinâmica; ZIPs não reextraídos. Readback: decompiler/46_P0_TLS_CONTEXT_WRITER/readback.json.


## Auditoria integral estrutural — 15/12/2026

Workflow 50 [49613544736](https://github.com/alexoaraujo/sorteio/actions/runs/49613544736): 2.041/2.041 caminhos, 1.279 blobs, 6/6 testes, cinco alertas (dois CSV e três vazios), sem promoção semântica. Correções de inventário COM propostas em PR #5; validação pós-correção pendente. [Readback](../47_INTEGRAL_AUDIT/readback.json).


[Workflow 50 — pós-correção](https://github.com/alexoaraujo/sorteio/actions/runs/49613814806), job 152790090847 PASS: 2.046/2.046 caminhos do commit 407f3a24aec8b8c5ef2f87c4570eed01ebca7122; 1.284 blobs únicos, 82.187.917 bytes, 31/31 entradas COM com tamanho/hash corretos, duas cópias idênticas, zero alertas CSV; três arquivos vazios preservados. Artefato 16914682728, metadados e logs verificados, ZIP não reextraído. Não certifica compilação ou equivalência.


## Fronteiras TLS — workflow 51 (15/12/2026)

[49614110211](https://github.com/alexoaraujo/sorteio/actions/runs/49614110211) PASS, job 152791166479: 6601E684 `xor eax,eax`; 6601E686 `jmp 660037FA`, convergindo para escrita `[ESI+2C]` com zero. Inicializador 660037A6: 32 instruções / 33 arestas / 0 stops. Callee 6600377F: 12/12/1, ramo frio 6601B84E pendente, chamada 66002E3D em 66003791, escrita da tabela 66019508 em 6600379A. Sem prova de receptor efetivo ou equivalência. 23 DSX pendentes. Próxima revisão: ampliar 6601B84E e analisar 66002E3D, mantendo fronteiras explícitas. Readback de logs, sem reextração independente do ZIP.


## Fronteiras TLS — workflow 51 revisão 2 (15/12/2026)

[49614328951](https://github.com/alexoaraujo/sorteio/actions/runs/49614328951) PASS, job 152791942446. 6600377F CFG ampliado 14 instruções / 14 arestas / 0 stops; ramo frio 6601B84E escreve tabela 660289B8 em [ESI+4], retorna por JMP 6601B855 -> 6600378D. Helper 66002E3D 7/7/0, retorno 66002E57 `ret 4`; ECX -> EAX, escrita condicional 66019368 em +4 quando argumento não zero, zera +8 e instala 66019340 em +0. Chamada observada 66003791 precedida por push 0; portanto escrita condicional do helper não ocorre nessa chamada. Inicializador 660037A6 mantém 32/33/0. Fechamento estrutural dos destinos, não certificação de valor em runtime. Próxima fronteira: consumidores da alocação HeapAlloc e campo +2C, chamadores 66093AB4/66072E1C e identidade do receptor; MethodLinks, IStream e 23 DSX pendentes. Artefato 16913713971; ZIP não reextraído independentemente.


## Alocação TLS — workflow 52 (15/12/2026)

[49615144793](https://github.com/alexoaraujo/sorteio/actions/runs/49615144793) PASS, job 152794903776. HeapAlloc 660037CF: heap [6610E6C8], flags 8, tamanho EC4h; escreve handle em bloco+0, soma 4, escreve ESI em payload+0, zera payload+A8/C4 e publica payload em objeto+2C (660037FA); ramo frio publica zero. Reader 66005887 usa TlsGetValue em 66005890, lê +2C em 6600589E e escreve ponteiro de saída 660058A3. 206 candidatos rel32 ao reader (não todos comprovados). Três alocações de objeto de 104h em startup 66003671, wrapper A 660729EA e B 66072CF3, distintas do bloco EC4h. CFGs initializer 32/33/0, startup 62/67/4, A 70/78/0, B 68/71/1, setter 23/22/0. A chama 660724AD, B chama 660723CA, ambos não confundidos com inicializador de startup. Próximas fronteiras: quatro destinos frios startup 6601E9DB/E2/E9/EA2D, extensão B 66072D88, helpers 660724AD/660723CA/660034EB. Receptor COM e identidade TLS global não provados; 23 DSX pendentes. Artefato 16915787559; readback de logs/metadados, sem reextração ZIP.


## Alocação TLS — workflow 52 revisão 2 (15/12/2026)

[49615364610](https://github.com/alexoaraujo/sorteio/actions/runs/49615364610) PASS, job 152795710820: três produtores locais do payload EC4h: 660037A6 (tag +30=1, writer 660037FA), 660724AD (+30=3, writer 660724F9), 660723CA (+30=2, writer 66072488). Todos usam cabeçalho de heap e backlink, zeros payload+A8/C4; tag 2 também prepara recursos antes de alocar. Semântica dos tags não nomeada. Startup 90/98/0 e wrapper B 75/79/0; A 70/78/0; helpers A 32/33/0, B 90/98/0; getter 660034EB 27/28/1 (6601EB7A), reader 19/20/0. Reader retorna 1 e publica +2C se contexto TLS não nulo, senão retorna 0 e zera out; isso não garante +2C não nulo. B publica EDI no out em 66072D93 após sucesso; caminho local não demonstra identidade de COM. Próxima fronteira: ramo 6601EB7A, cleanup 6600EDD0/6600EE63, consumidores do reader e alias entre registro de threads/TLS. 23 DSX pendentes; MethodLinks/IStream/receptor não resolvidos. Artefato 16916102094, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 3 (15/12/2026)

[49615622147](https://github.com/alexoaraujo/sorteio/actions/runs/49615622147) PASS, job 152796634490. Getter 660034EB CFG 30/31/0; ramo 6601EB7A carrega [ESI] em EAX, ECX=ESI e retorna ao dispatch slot+10 em 6600350C (nova busca se thread diverge). Cleanup 6600EE63 confirma leitura de +2C em 6600EEAD, subtração de 4 em 6600EEB4, HeapFree( [payload-4], 0, payload-4 ) em 6600EEBB, zeragem +2C em 6600EEC1, +28 em 6600EEC5 e +30 em 6600EEC8. Cleanup 6600EDD0 compara valor TLS com EDI (6600EE37) e zera TLS condicionalmente em 6600EE3F. Ambas rotinas leem tag +30; tratamento especial tag2 ainda incompleto. CFG cleanup A 55/61/3, B 42/46/3; 206/206 candidatos rel32 do reader são bytes E8 (CALL), fronteiras/owners não provados. Nove CFGs anteriores sem stops; total do lote 558 instruções/599 arestas/6 stops. Próximas fronteiras 6601EB83/6601EB8B/6601EBCC e 6601E68B/6601E695/6601E6F0; classificar consumidores do reader e rastrear alias até 6606E525/+EBC e 6604B0C1. 23 DSX pendentes, COM/MethodLinks/IStream não resolvidos. Artefato 16916680258, sem reextração ZIP independente.


## Alocação TLS — workflow 52 revisão 4 (15/12/2026)

[49616445697](https://github.com/alexoaraujo/sorteio/actions/runs/49616445697) PASS, job 152799591911. Seis ramos frios de cleanup recuperados: 6601EB83/6601EB8B/6601EBCC e 6601E68B/6601E695/6601E6F0. Cleanup A 87/98/0, B 78/86/0; tag 2 tem tratamento condicional de evento e liberação de recursos. Total 13 CFGs, 794 instruções/857 arestas/0 stops (escopo estrutural, exclui corpos de callee não analisados). Reader: 206 candidatos E8, 147 alcançados por CFG (2 em raízes já revisadas, 145 apenas raízes candidatas), 59 sem hit, 547 raízes candidatas examinadas; ownership não provado. Payload EC0h, campo EBC ocupa últimos 4 bytes; factory 6606E517 -> reader e 6606E525 store; accessor 6606E551 -> reader e 6606E55D load, ambos seletor 6610E470. Aresta direta 6604B0C1 -> 6606E544 validada; identidade do objeto efetivo não comprovada. Próxima fronteira: função proprietária do chamador 6604B0C1, 6606E581, 66044F4B, raízes residuais e alias. MethodLinks/IStream/23 DSX ainda pendentes. Artefato 16916626625, logs e metadados; ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 5 (15/12/2026)

[49616722173](https://github.com/alexoaraujo/sorteio/actions/runs/49616722173) PASS, job 152800583786. Entrada candidata 6604B0AA (célula alinhada, 23/23/0) alcança 6604B0C1 e 6604B0C8; out em objeto+128h, fallback 66044F4B se out nulo. 6606E581 20/21/0, chama reader com seletor 6610E470, limpa payload+EBC e chama slot+8 do ponteiro anterior se não nulo. Factory GUID 660307C0 IClassFactory2 e 6601A0F0 IUnknown. Fallback 92/103/4 ainda parcial (66045049, 6604504F, 660450C5, 6604511C). Reader 147/206 alcançados estruturalmente, agora 3 em raízes do lote, 59 sem hit. Arestas brutas factory 66068F65, followup 6604B0C8/6606E3C6. Receptor COM efetivo, alias global, MethodLinks, IStream e 23 DSX não resolvidos. Artefato 16916216583; ZIP não reextraído independentemente. Próxima fronteira: ampliar fallback, localizar células do owner e rastrear chamador da fábrica.


## Alocação TLS — workflow 52 revisão 6 (15/12/2026)

[49616967606](https://github.com/alexoaraujo/sorteio/actions/runs/49616967606) PASS, job 152801470488. Fallback 66044F4B ampliado 175 instruções/195 arestas/0 stops, retorno 660450C4; lookup 6600C165 e chamada 6606FF18, criação condicional com IUnknown, out +128h, publicação opcional no cache e release. Célula alinhada 660288FC = 6604B0AA; vizinhança de ponteiros registrada, vtable/instalador/identidade ainda não demonstrados. Factory call 66068F65 -> 6606E3BC, root candidata 66068EFE com 101/107/0, preparação local arg/out EBP-4, slot +4 em 66068F74, chamada 660099B4 em 66068F27. 32 novos candidatos reader entre 59 residuais, 179/206 com hit estrutural, 27 sem hit; 373 entradas adicionais avaliadas. 15 CFGs do lote 989 instruções/1073 arestas/0 stops, excluindo CFGs de roots candidatas. Não comprova igualdade de instâncias, receiver COM efetivo, MethodLinks ou IStream; 23 DSX pendentes. Artefato 16917160678, conferido por logs/metadados, ZIP não reextraído. Próxima fronteira: tabela/célula 660288FC, instalador e receptor, origem 66068EFE e 660099B4, 27 candidatos restantes; preservar estados semânticos.


## Alocação TLS — workflow 52 revisão 7 (15/12/2026)

[49618010851](https://github.com/alexoaraujo/sorteio/actions/runs/49618010851) PASS, job 152805214188. Run contíguo 66028858–660289AC: 86 ponteiros para região executável, não equivale a uma única vtable. Cinco MOV mem,imm alcançados a partir da raiz candidata 6604A263 (20 instruções, 0 stops): 6604A275 [ESI]=660288A0; 6604A27B [ESI+4]=66028890; 6604A282 [ESI+C]=66028880; 6604A289 [ESI+10]=66028870; 6604A290 [ESI+14]=66028858. Para base principal 660288A0, célula 660288FC é slot+5C, destino 6604B0AA. Limite lógico e instância efetiva ainda não demonstrados. Revalidação de associação: host 66068EFE 101/107/0; alocador 660099B4 141/162/0; ctor tipo20 6604DE99 13/12/0; init 6604F2D3 19/19/0. São evidências anteriores da etapa 36, não novas identidades. Busca ampliada de 27 sites sem novos hits (179/206 mantidos). Próxima fronteira: chamador de 6604A263, tipo do descritor, limites de tabela, consumidores +5C e fragmentos residuais. 23 DSX pendentes. Artefato 16918290252, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 8 (15/12/2026)

[49618298902](https://github.com/alexoaraujo/sorteio/actions/runs/49618298902) PASS, job 152806253453. Ctor 6604A263 20/19/0, ECX->ESI, chama 66044389 em 6604A26E, instala dez tabelas (as cinco da rev7 e +18=66028840, +1C=66028830, +20=66028820, +D0=66028800, +D4=660287E8), chama 6604A218 em 6604A2C0 e retorna ESI, RET 8. A única referência rel32 bruta é 6604A313; raiz candidata 6604A2DC 34/37/0 alcançada, com células 6610E3E4 e 6610E424. HeapAlloc 1A0h em 6604A2F9, flags8, cabeçalho heap, ECX=alocação+4, chama ctor e publica out em 6604A32E; E_OUTOFMEMORY no caminho nulo. Nenhum hit em CFGs de associação tipo20 anteriores, não confundir alocadores. 27 sites residuais: 22 alcançáveis a partir de fragmentos candidatos com seeds de branches brutos, 5 sem fragmento; cobertura por raízes de função candidatas continua 179/206. 660 seeds de fragmentos avaliadas. Próximo: células 6610E3E4/E424, seu contexto e consumidores, helpers 66044389/6604A218. Receptor/alias/MethodLinks/IStream/23 DSX continuam abertos. Artefato 16917567335, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 9 (15/12/2026)

[49618592785](https://github.com/alexoaraujo/sorteio/actions/runs/49618592785) PASS, job 152807310199. Alocador 6604A2DC revalidado 34/37/0, publicação out 6604A32E, alocação 1A0h com cabeçalho. Células 6610E3E4 e 6610E424 contêm 6604A2DC; hipótese de registros de 40h com bases 6610E3D0/E410, callback+14h e referências literais às bases 6605B94C/6605B93D; referências 66002D2E/66002D39 a campos +38h. Em ambas as janelas +10=6604A455, +14=6604A2DC, +18=6604A334, +2C=0500019C. Os primeiros 16 bytes NÃO coincidem com CLSID DE, e não há prova de que sejam GUIDs. Layout/dispatch não certificados. Helper base 66044389: 27/26/0, chama 660693AC, 66044423, 66044324; instala tabela principal 66028318 em 660443D4 antes da substituição pelo derivado 660288A0. Helper derivado 6604A218: 22/21/0, zera +174..+180, +188/+18C/+194, modifica flags +184/+24 (sem atribuir significado funcional). Próxima fronteira: 6605B93D/6605B94C, 66002D2E/66002D39, 6604A455/6604A334 e consumidores do callback +14; confirmar ligação condicional ao descritor sem inventar identidade. Cobertura de roots 179/206, 22/27 residuais com fragmentos candidatos, 5 sem fragmento. Receptor COM efetivo, MethodLinks, IStream e 23 DSX continuam pendentes. Artefato 16916312706; logs/metadados conferidos, ZIP não reextraído independentemente. Nenhum binário executado ou modificado.


## Alocação TLS — workflow 52 revisão 10 (15/12/2026)

[49620538490](https://github.com/alexoaraujo/sorteio/actions/runs/49620538490) PASS, job 152814288770. Raiz candidata 6605B922 (15 instruções, 0 stops) lê WORD [[arg1]+84h], testa bit11 e seleciona 6610E410 se setado ou 6610E3D0 caso contrário, ambos convergem a CALL 6600811E em 6605B943, com cinco argumentos físicos. 66002D28 copia DWORD 6610E3C8->6610E408; 66002D33 copia 6610E3CC->6610E448; raízes referenciadas por 6610C730/C734, descartar decode alternativo WORD sem raiz. Callback +10 6604A455 318/377/3, selector arg3, RET 14h, fallback 6605D24D; APIs User32 corroboram tratamento de janelas, sem identidade nominal. Callback +18 6604A334 5/4/0, encaminha três argumentos a 6604A348, RET 0Ch. Tabela indexada 6601A2C0[26h]=6610DCB8, nenhum dos outros três registros nessa tabela de 43 células. 6600811E recebe registro, não prova dispatch +14. Cinco candidatos TLS sem fragmento: 66033C3D,66061D25,6606F6A9,660B75F3,660BC145. Próxima revisão: fechar três stops do dispatcher, 6604A348, 6600811E e chamador de 6605B922; prova de consumidor +14 segue aberta. 23 DSX pendentes; artefato 16918610920, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 11 (15/12/2026)

[49620794843](https://github.com/alexoaraujo/sorteio/actions/runs/49620794843) PASS, job 152815201117. Dispatcher 6604A455 ampliado 369/437/3 (6604A8FF boundary, 6604A909/931 outside). Callback 6604A348 86/101/0: usa flags objeto+184h, testa +84h, calcula duas máscaras e escreve nos ponteiros arg2/arg3 em 6604A40C/411; não confundir com alocador. Selector 6605B922 15/15/0; única referência rel32 bruta 6601F88E, owner ainda sem hit. Builder 6600811E 639/716/7, destinos frios 6601C675/689/6A6/6B5/6BD/6C9/6DC. Loads/stores +14h do objeto em 66008770/660088AA não demonstram consumo de callback do registro. Próxima revisão amplia dispatcher, regiões frias do builder e fragmento do chamador. 23 DSX pendentes. Artefato 16916863699, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 12 (15/12/2026)

[49621010820](https://github.com/alexoaraujo/sorteio/actions/runs/49621010820) PASS, job 152815971033. Builder 6600811E 676/758/0; sete destinos frios anteriores fechados estruturalmente, incluindo leitura bit15 de WORD +88h em 6601C675, HeapFree condicional em 6601C699, erro/cleanup 6601C6B5, valor FF em +3Ch, WORD +38h=1/2 conforme AX==200h e decremento condicional de WORD +32h. Selector caller 6601F88E CALL 6605B922, dois fragmentos candidatos 6601F86C/870, convergem para 66008D93/DB8; bit7 de byte +86h escolhe 6605B922 ou 6605B909, depois associação 66008A7E em 6601F89B. Fragmentos não comprovam owner. Dispatcher 6604A455 446/529/4; novos stops 6604A9FB (boundary), 6604AB0B/AB18/AB32 (outside); não afirmar fechamento. 6604A348 86/101/0, 6605B922 15/15/0. Próximo: localizar função proprietária do fragmento pelo hot path 66008D98, resolver alternativa 6605B909 e origem 660C6334, ampliar dispatcher e provar consumidor +14h. 179/206 candidatos alcançados por roots, 22 fragmentos adicionais, 5 sem caminho. Receptor COM, MethodLinks, IStream e 23 DSX continuam pendentes; nenhuma execução original. Artefato 16918556437, ZIP não reextraído independentemente.


## Alocação TLS — workflow 52 revisão 13 (15/12/2026)

[49621770865](https://github.com/alexoaraujo/sorteio/actions/runs/49621770865) PASS, job 152818736734. Dispatcher 6604A455 570/668/0, quatro stops da rev12 fechados; chamadas indiretas ainda sem resolução geral. Entre 15 sementes, raiz 66008D68 (já referida na etapa 33) alcança 66008D98 -> 6601F86C e ambas alternativas: 61/67/2, destinos 6601F8C0/950 pendentes. Selector alternativo 6605B909 7/6/0, literal 6610F600 e CALL 6600811E, RET8. Metadata source 660C6334 118/127/0: zera 13 DWORDs de out, aloca tamanho [arg2], copia bytes e normaliza campos, out+30h recebe alocação; não prova identidade de instância. Association 66008A7E prefix 49/52/3, três stops já recuperados na etapa36; reconciliar ranges. Próximo: fechar 66008D68, comparar 6610F600, verificar argumento de registro e referências a +14. 23 DSX pendentes. Artefato 16916499887; logs/metadados, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 14 (15/12/2026)

[49622065408](https://github.com/alexoaraujo/sorteio/actions/runs/49622065408) PASS, job 152819747300. Startup 66008D68 120/137/0, única referência CALL bruta 66007C00 (cadeia já comprovada na etapa35); fecha destinos 6601F8C0 e 6601F950, laço descritores, seleção tipo6/7, chamada 6606DAF0, dispatch +30h em 6601F900, associação 6606D972, avanço pelo tamanho do registro 6601F91C, cleanup condicional +20h em 6601F96B. Não contabilizar cadeia de tipo6 já documentada como nova identidade. Association 66008A7E 59/63/0 com ranges da etapa36. Builder 6600811E 676/758/0, selector alternativo 6605B909 7/6/0, metadata source 660C6334 118/127/0, dispatcher 6604A455 570/668/0. Registro alternativo 6610F600: +10h=660498A6, +14h=660444E9, +18h=0, +2Ch=0500016C, distinto de E3D0/E410. Leitura de logs confirma MOV ESI,[EBP+0Ch] em 66008157/66008232, MOV [EBX],ESI em 66008239, retorno de EBX em EAX 66008833 e CALL associação 6601F89B após teste de EAX e PUSH EAX. Contrato local de armazenamento/retorno e repasse condicional de metadados; não prova dispatch do callback+14 nem alias global. 179/206 roots, 22 fragmentos adicionais, cinco sem caminho. Próximo: seguir retorno de metadados e registro+0 por 66008AF9/6600899A, helper 6605BADB, comparar factory alternativa 660444E9 e callback+14 por def-use. COM efetivo, MethodLinks, IStream e 23 DSX continuam abertos. Artefato 16919385413, logs/metadados; ZIP não reextraído. Nenhum original executado ou alterado.


## Alocação TLS — workflow 52 revisão 15 (15/12/2026)

[49625635329](https://github.com/alexoaraujo/sorteio/actions/runs/49625635329) PASS, job 152832524891. Revalidado store de registro 66008239 e retorno 66008833; 66008AF9 24/24/0 chama 66008B38 e em sucesso grava campos +10h/+0Ch e bit2 de +14h (campo de flags, não callback comprovado), RET18h. 6600899A 67/71/0, revalidação da inserção histórica e HeapReAlloc/HeapAlloc. 6605BADB 109/111/0 copia blocos de 16 bytes do descritor para metadados+84h/+50h/+60h/+9Ch, entre outros, e importa OLEAUT32 ordinal150; não identificar nome sem cruzar export original. 660444E9 27/29/0, callback alternativo em 6610F614, HeapAlloc 170h (368 bytes incluindo cabeçalho), chama 66044389 em 66044515, publica out em 6604452F, RET0Ch, erro 8007000E. Distinto de 1A0h/6604A2DC. Quatro CFGs 227/235/0. Nenhuma resolução efetiva do callback+14 ou COM/MethodLinks/IStream; 23 DSX pendentes. Próximo: 66008B38, rastrear publicação de registro em coleção e consumidores de [[metadata]+0]+14h por def-use. Artefato 16919697657; logs/metadados, ZIP não reextraído. Auditoria separada da branch ci/sorteio-codex-aws no PR #6 (não misturar históricos).


## Workflow 52 revisão 16

[49629754434](https://github.com/alexoaraujo/sorteio/actions/runs/49629754434) PASS, job 152847302375. 66008B38 65/70/4 (6601DA1E/2B/3C/4B). Store metadados+4 em 66008BA0, contexto+8 em 66008BAE e publicação 66008BC0. Campo +14h do nó é flags, não callback. Scan conservador de CALL [reg+14h]: 253 codificações brutas, 244 alcançadas por raízes candidatas, 222 expressões com >=2 loads. Nenhuma identidade de callback demonstrada. Inclui muitos slots COM genéricos e não cobre todas as formas de dispatch. 23 DSX pendentes. Artefato 16922567064 por logs/metadados, sem extração ZIP independente.


## Workflow 52 revisão 17 — produtor de registros e chaves

[49630011265](https://github.com/alexoaraujo/sorteio/actions/runs/49630011265) PASS, job 152848216733. 66008B38 82/88/0; os quatro destinos frios foram fechados. Corrige a interpretação de +4h: chave arg2, não necessariamente metadados. Arg3 não nulo: 15h bytes alocados, +4h recebe arg2; arg3 zero: 6601DA2E lstrlenA(arg2), tamanho comprimento+16h, 6601DA52 lstrcpyA(node+15h,arg2), +4h recebe node+15h. 66008BAE grava contexto em +8h, 66008BB8 modifica os dois bits inferiores de +14h, 66008BC0 publica nó. 6601DA1E trata saída do percurso de colisões; 6601DA3C libera guard e retorna zero na falha. 66008BF0 9/8/0, reduz o retorno de callback global 6610EC38 por XOR dos quatro bytes a índice de 8 bits. 66008D09 6/6/1, destino 6601E610 pendente; 66008C0A 32/35/1, destino 6601C1B0 pendente. Segunda chamada direta 6607B4FC: raiz candidata 6607B370 162/176/0, célula 6602A5CC. Passa arg3=0, chave de [EBP-4], contexto [arg1+14h], grava resultado auxiliar em nó+0Ch em 6607B50F; ramo textual não comprova relação com registro de metadados de 6600811E. Busca de slot14 permanece 253/244/222 candidatos; não prova callback. Contagens por rotina não equivalem a instruções globais únicas. Próximo: 6601E610/6601C1B0, resolver identidade do callback global 6610EC38, distinguir chaves textuais e metadados via 66008A7E e buscar loads de +14h seguidos de CALL reg; preservar 23 DSX e pendências COM/MethodLinks/IStream. Artefato 16920799514, logs/metadados conferidos, sem extração ZIP independente. PR #6 permanece separado, sem alteração de export ou lógica de autorização.


## Workflow 52 revisão 18 — comparador, resolver e callback global

[49634030222](https://github.com/alexoaraujo/sorteio/actions/runs/49634030222) PASS, job 152862665454. Comparador 66008D09 17/17/0, ramo 6601E610 CompareStringA com LCID WORD[6610E9BC], flags 30001h, retorno menos dois; outro ramo lstrcmpiA. Resolver 66008C0A 34/37/0, 6601C1B0 retorna zero. Global 6610EC38 inicial 0, dois MOV mem,imm alcançados pela raiz candidata 66004838: 6600487B=66063D9D e 66004887=6600490E. Valor em execução não provado. Global 6610E738 tem stores 660034A3/660040FE. Associação 66008AC8: context=[this+24h], key=[metadata+24h], value=metadata, mode=1; confirmação de bytes, não alias global. Busca MOV reg,[base+14] seguida em até 48 bytes de CALL reg: 1133 loads brutos, 53 calls próximas, zero expressões alcançadas no filtro; não conclui ausência global. 253/244/222 do scan memória permanecem. 23 DSX e COM/MethodLinks/IStream pendentes. Artefato 16924013724 por logs/metadados, ZIP não reextraído.


## Workflow 52 revisão 19 — inicialização e hash textual

[49634281271](https://github.com/alexoaraujo/sorteio/actions/runs/49634281271) PASS, job 152863533222. Instalador 66004838 79/86/0; fecha 6601DB5D/71/8B/A5. Guard 6610EC3C; se zero, GetUserDefaultLCID, máscara 3FFh, IDs de idioma primário 4/11h/12h levam a caminhos com helper 66063D28; erro não nulo retorna antes da instalação. No caminho de sucesso, escreve 66063D9D em 6600487B e substitui por 6600490E em 66004887 quando EBX=0. Guard publicado em 66004891; sete chamadas por 6610EC38 calculam valores para 6610EC1C/20/30/34/24/2C/28. 66063D9D 27/30/0 (normaliza bytes, tratamento de pares via 661108B4/661106B0 e tabela 66019738, ROL2+ADD); 6600490E 14/15/0 (normalização por 66019738, ROL2+ADD); ambos RET4. Não confundir hash textual com callback de construção +14h; escolha em execução não medida. Única referência rel32 candidata ao instalador 66003D32. 120 instruções/131 arestas nos três CFGs, zero stops. Próximo: helper 66063D28 e origem das tabelas, verificar chamador 66003D32; retomar proveniência dos registros estáticos, restringir scan de +14h por receptor e cruzar MethodLinks/IStream. 23 DSX continuam pendentes. Artefato 16924772594, logs/metadados, ZIP não reextraído. Nenhum original executado/modificado.


## Workflow 52 revisão 20 — inicialização regional (ordem 1–5)

[49635525103](https://github.com/alexoaraujo/sorteio/actions/runs/49635525103) PASS. 66063D28 39/41/0; LCMapStringA flags 600100h, cada chamada bem-sucedida escreve um byte por índice no laço de 256 iterações, incrementa contador 661108B8; falha passa por 66051F7A/6605170F. 66003D32 chama 66004838, alcançada da raiz candidata 66003A8C 229/274/20; 20 destinos frios não impedem a prova local do CALL, mas CFG completo pendente. 66063D39 escreve byte de arg2 em 661108B4+contador; 66063D6F escreve 661106B0+contador*256+índice. As tabelas de 2/512 bytes no arquivo estão zeradas, preenchimento depende de LCMapStringA em execução. 66019738: leitura MOVSX e acesso indexado, janela de 256 bytes inclui região anterior à base; não atribuir todo o intervalo a uma tabela de normalização nem tratar bytes negativos como ASCII. Próximo: confirmar intervalos, mapeamento ASCII e callers; em seguida registros 6610DCB8/DCF8. 23 DSX pendentes. Artefato 16925365356; logs/metadados, ZIP não reextraído.


## Workflow 52 revisão 21 — contratos regionais e registros específicos

[49635877733](https://github.com/alexoaraujo/sorteio/actions/runs/49635877733) PASS. 66003A8C 304/351/0, CALL 66003D32->66004838 confirmado. 66063D28 39/41/0, stores 66063D39/66063D6F e contador 66063D7F comprovados. 661106B0 duas linhas de 256 bytes no arquivo zeradas; preenchimento por LCMapStringA depende de execução. 66019738: 128 bytes de índices não negativos extraídos, letras A-Z -> a-z, a-z identidade; modelo sintético ABC/abc=2043, vazio=0; não representa equivalência nativa, nem tabela negativa/DBCS. Objetivos 1–5 contratos estáticos recuperados, valores regionais vivos não medidos. Objetivo 6: ambos registros têm +10=6608526D e +14=66085131; única referência literal encontrada a 6610DCB8 é 6601A358, índice 26h; nenhuma literal ao segundo ou às células de callbacks. Cache 66008097 31/37/3, wrapper 66008109 8/7/0, getter 6604430A 7/7/0 com caller 6605B598, fábrica 66085131 27/29/0, alocação F8h, chamada 660850C6, out 66085177. Dados revalidados, não identidade efetiva. A fila de 23 DSX permanece intacta. Próximo: fechar cache e rastrear caller do getter, investigar formas calculadas de selecionar 6610DCF8. Artefato 16925360672 por logs/metadados; ZIP não reextraído.


## Workflow 52 revisão 22 — objetivo 6, cache e lookup específico

[49636103688](https://github.com/alexoaraujo/sorteio/actions/runs/49636103688) PASS. Fragmento 66008097 incluindo 66008091/6601B6BE/D2: 51/58/0. Root do cache 66008035 identificado pelas referências indexadas. Getter caller 6605B589 (79/85/0), lê byte de arg2, chama 6604430A em 6605B598; fallback 66062D15 e valor [node+0Ch], publica out em 6605B5BA. Ambos registros compartilham dispatcher/factory mas só primeiro aparece na tabela 6601A2C0, segunda janela 6610DCF8 difere nos campos +4/+8/+1C/+20/+24/+34. Não assumir stride por adjacência. Cinco sites indexados de tabela/cache alcançados: 66008097, 660080B9, 660080DD, 6600D6AA, 66044316. Não demonstrada seleção efetiva de 6610DCF8. Próximo: fechar raiz 66008035, conferir os 3 chamadores do lookup e examinar refs a campos internos e à vizinhança. Objetivo 6 parcial; 7–12 não certificados. Artefato 16925506108, logs/metadados, ZIP não reextraído.


## Workflow 52 revisões 23–25 — prova do dispatch genérico de fábrica

- [49636338214](https://github.com/alexoaraujo/sorteio/actions/runs/49636338214) PASS: cache 66008035 82/93/0; três chamadores de 6605B589, dois com raiz alcançável. Referências internas dos dois registros em +38h (operandos 66002B29/66002B34). Artefato 16923653974.
- [49636610436](https://github.com/alexoaraujo/sorteio/actions/runs/49636610436) PASS: 66002B23/28 copia DWORD 6610DCB0->6610DCF0; 66002B2E/33 copia 6610DCB4->6610DD30. Células 6610C674/678 apontam para os inicializadores; CFGs 3/2/0 cada. Ativação 6605A11F 254/286/0; caller 660325B2 191/211/0; descriptor lookup 660327D8 48/49/0; dois fragmentos candidatos para 6601F2DA. Artefato 16925082956.
- [49636905375](https://github.com/alexoaraujo/sorteio/actions/runs/49636905375) PASS: análise de definições alcançáveis prova que EAX no load 6605A166 vem exclusivamente de 6605A15B (arg5 [EBP+18h]), e EDX no CALL 6605A310 vem exclusivamente de 6605A166. Alvo = DWORD[DWORD[DWORD[EBP+18h]]+14h]. Pushs 6605A30D/30E/30F formam três argumentos físicos em ordem inversa: metadados, EBX/contexto, out &arg3. Destinos condicionais conforme registro: DCB8/DCF8->66085131; E3D0/E410->6604A2DC; F600->660444E9. Prova do dispatch genérico, não da instância DE efetiva. Artefato 16925651037.

Sequência solicitada: 1–5 recuperados no escopo estático (tabelas regionais em execução e equivalência não medidas); 6 parcial (6610DCB8 indexado em 26h e inicializadores dos dois registros, seleção específica de 6610DCF8 e alias vivo não demonstrados); 7 dispatch genérico comprovado com destino condicional, receptor efetivo pendente; 8–12 não certificados. Nenhum dos 23 DSX promovido. Próximo: provar identidade do argumento de metadados em 6605A425/6605A11F no caminho concreto do descritor 0040D8FC; reconciliar registro e receptor, só então MethodLinks/IStream/DSX e tradução VB6. Artefatos conferidos por logs/metadados, sem reextração independente de ZIP. Nenhum original executado ou alterado.
