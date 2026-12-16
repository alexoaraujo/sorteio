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

## Execução paralela por arquivo — 15/12/2026

13 frentes (6 P0, 7 P1); 5 lotes A–E (3/9/28/80/22 rotinas, 142 no total). A: frmFundo/frmImgBola; B: frmDtIniSorteio/frmSelecConfig. Preparação estática independente do Marco 05; dependências locais e ambiente VB6 licenciado são gates de compilação e testes. Marcos 09 e 10 elevados a P0. 23 DSX e objetivos originais 6/7 permanecem abertos; 0/1470 avaliações executadas e zero rotinas certificadas. Workflow51: PASS_STATIC_PLAN — 49675790435, 5/5 jobs; 142/142 routine assignments, 0 certified. Logs and artifact metadata verified; ZIP contents not independently extracted. Nenhuma fonte histórica substituída.

[Plano](../42_PARALLEL_MILESTONES/PLANO_EXECUCAO_PARALELA.md) · [Fila e gates](../42_PARALLEL_MILESTONES/execution_plan_v1.json).

## Compilador alternativo — twinBASIC x86

Workflow52 publicado em 12cdcfc26431a2977f1730bec66be0c6e9b69502; PENDING_READBACK. Projeto isolado: três funções parciais do Lote A, 12 verificações novas, não pertencentes às 1470 avaliações VB6. Compilação e execução exigem evidência de PE x86 e marcas de teste, não apenas exit code. Sem alteração de fontes históricas, autorização, banco ou produção. Marco06/10 BLOCKED para equivalência original; objetivos 6/7 e 23 DSX permanecem abertos. Plano: decompiler/42_PARALLEL_MILESTONES/twinbasic/README.md.

## VB6 native continuation

Workflow52 49677090914 FAILED_BOOTSTRAP: BETA1062 downloaded, IDE debug port unavailable; compilation skipped; 0 checks. Artifact 16944106856 metadata/log reviewed. Native isolated VB6 project and local runner added under decompiler/42_PARALLEL_MILESTONES/vb6_native; Workflow53 49680318166 PASS_NATIVE_PREPARATION; 3 helpers/12 planned/0 executed. Logs and artifact metadata checked, ZIP not independently extracted. Native installation and entitlement not verified; no product identifiers stored. Marco06/10 remain BLOCKED for original equivalence, 0/1470 evaluations and 0 certified files; Marco05 unchanged (23 DSX, objectives 6/7 OPEN).

## Mídia candidata VB6 Professional ENU

VBP600ENU1.iso (outubro de 1998), indicada pelo usuário; página do catálogo conferida, autenticidade e licença não verificadas. Workflow54 e49c933c3475512f4db664a66226db91db2fa2e4: download temporário, SHA-256, cabeçalho ISO9660, diretório raiz e presença de SETUP.EXE; somente metadados publicados, sem executar instalador ou armazenar IDs. PENDING_READBACK. Instalar somente em VM isolada com licença autorizada e mídia de procedência verificada; depois executar vb6_native/run_native.ps1. Marco06/10 bloqueados para equivalência; 0/1470 avaliações, 0 certificados, Marco05 23 DSX e objetivos 6/7 abertos.

## Continuidade — laboratório VB6 e Lote B

Workflow54 49681287553 ainda em execução na última consulta; ISO sem hash/autenticidade comprovados. Workflow55 manual para runner Windows isolado com label `sorteio-vb6-lab` e variável local `SORTEIO_VB6_EXE` criada; runner/instalação não verificados e execução não iniciada. Não registrar chaves ou credenciais. Se workflow_dispatch ainda não estiver disponível na branch padrão, utilizar o script local ou publicar o workflow mediante revisão autorizada. Lote B preparado com 11 helpers, 9 rotinas de origem e 20 verificações escalares planejadas, sem executar COM/SQL. Workflow53 ampliado: primeira configuração YAML inválida (49681632070); corrigida em eda485a72b011c822725558abac4fdc7721f65bb; readback pendente. Total A+B: 32 testes experimentais previstos, zero executados; 0/1470 avaliações originais; 0 arquivos certificados. Marco05 e objetivos 6/7 permanecem abertos, 23 DSX pendentes.

Readback final: Workflow54 PASS ISO9660_READ_ONLY_CHECK (49681287553/153030986711/16946403289), 530132992 bytes, SHA256 af73d4e17ece7cce90d694f9f5d742135bc4e2857c5cdbf2f2c7b684580251bc, volume VBP600ENU1, root SETUP.EXE e VB98 presentes. Não comprova autenticidade/licença. Workflow53 corrigido PASS (49681678221/153032358706), artefatos A 16946681399 e B 16946566536, 32 verificações planejadas, zero executadas. Logs/metadados conferidos, ZIPs não reextraídos. Workflow55 aguarda runner autorizado. Nenhuma instalação ou promoção semântica.

## Native A/B Windows preflight

Unified run_native.ps1 now supports A/B, strict ordered markers, PE32 checks, UTF-8 runner env and non-reserved argument variable. Workflow55 supports both independently but remains unexecuted; public repo/default main, prefer isolated local VM rather than persistent self-hosted runner. Workflow56 PASS 49682336427 / job 153034672985 / artifact 16946652224: PowerShell parse and A/B source preparation on Windows, 32 planned, 0 executed. Logs and artifact metadata checked; ZIP not independently extracted. VB6 not installed/verified; no original evaluations or certifications, Marco06/10 still blocked; 23 DSX pending and original objectives6/7 OPEN.

## Native C1 extension

Lote C: 28 VAs reconciled by logical owner; eight isolated scalar/string helpers selected from five BAS source files, 24 planned checks, no SQL execution, COM, authorization or original application. A+B+C1 = 20 VAs represented, 56 planned checks, zero executed. Workflow55 accepts A/B/C; Workflow56 revision 250154c77f4e8b6ab2e248a6dfe0fac0f6489e21 run 49683860502 pending readback. Main VBP not consolidated; VB6 installation not verified, 0/1470 original evaluations and 0 certified files. Marco05 unchanged, 23 DSX pending, objectives 6/7 OPEN. Lote C residual 20 VAs plus basCONST declarations.

Workflow56 A/B/C1 readback: PASS_WINDOWS_ABC_PREFLIGHT, run 49683860502, job 153039997531, artifact 16946948077. 28 C VAs reconciled, 8 selected, 24 C checks planned; total 56 planned, 0 executed. Logs and artifact metadata checked, ZIP not independently extracted. Native compiler installation remains unverified; no main VBP consolidation or certification.

## VBP consolidation — verified static linkage

Workflow57 49686487685 / job 153048993307 / artifact 16948256299 PASS_STATIC_VBP_LINK_CONSOLIDATION. Separate SorteioEquivalencia.consolidado.vbp adds 7 existing modules/18 VAs (69 BAS + 8 CLS, 132/142 source refs linked vs 114/142). No cross-module public procedure-name collision detected by lexical census. Historical projects preserved. Ten VAs remain without source ref: 00489B40, 0048D1E0, 0048D730, 0048DDD0, 0048F4B0, 0048F850, 0048FEA0, 00490700, 004902C0, 00490AB0. No native compiler or runtime verification, no original evaluations, no certification, no DSX promotion. Logs and artifact metadata checked, ZIP not independently extracted. Next: C remaining ADO mock contracts, basCONST declarations from evidence, native compilation and differential tests when authorized environment available; Marco05 23 DSX and objectives6/7 open.

## Lote C2 — mock-only ADO binder probes

Seven VAs selected: 004A11E0, 004AA570, 004AAF50, 004AB930, 004A3EE0, 004A3230, 004A9530; 56 checks planned (8 per case), existing mock classes, no SQL execution or provider activation. A+B+C1+C2: 27 distinct VAs represented, 112 experimental checks planned, zero executed. Workflow55 supports C2, native local isolated authorized environment still required. Workflow56 revision c8d569814b8baedcac8c475906a8bd29cbaee525 run 49686952351 pending final readback. C2 covers 7 of remaining 20 C VAs, leaving 13 outside these native probes and basCONST declarations pending. No changes to original 1470-check harness, no new DSX or certifications. VBP consolidated static link coverage remains 132/142.

C2 readback: PASS_WINDOWS_ABC_C2_PREFLIGHT, run 49686952351, job 153050614073, artifact 16949485878. Four lots staged, 112 checks planned, 0 executed. Logs and artifact metadata verified; ZIP not independently extracted. Native VB6 remains unverified; no functional certification or DSX promotion.


## Lote C3 — inventário residual e revisão de contratos

Releitura do Workflow56 run 49686952351: job 153050614073 PASS, artifact 16949485878 (327 bytes; SHA-256 sha256:291d86373e39a887f3d5ba1674a67b58232dafcda7782452f492a614963c1608). Logs confirmam parse PowerShell e preparação/hash dos bundles A, B, C1 e C2 em Windows; 112 verificações planejadas, zero executadas. Não houve compilação VB6. ZIP não foi extraído independentemente.

Auditoria do inventário lógico de Lote C: 28/28 endereços. C1 representa 8 VAs e C2 representa 7; os 13 restantes foram inventariados em `vb6_native/lote_c3/manifest.json` (2 rotinas basRotinasBingo, 7 ADO adicionais, Main e CRIPTO). C3 está em `INVENTORIED_REQUIRES_CONTRACT_REVIEW`, com zero testes planejados até revisar os corpos e contratos. Atenção: ADO C3 inclui consultas/Recordsets e copybacks; não simular sem antes documentar parâmetros, ownership, Null/EOF, direção ByRef e erros. CRIPTO não terá chave adivinhada nem bypass.

Total atual A+B+C1+C2: 27 VAs representados e 112 verificações planejadas, zero executadas. VBP consolidado mantém 132/142 vínculos estáticos, sem compilação. VB6.EXE/instalação SP6 não verificados; Workflow55 depende de runner self-hosted dedicado `sorteio-vb6-lab`, ainda não comprovado disponível. Arquivos certificados 0/18; avaliações originais 0/1470; Marco05 mantém 23 DSX pendentes e objetivos 6/7 abertos. Nenhuma promoção de evidência funcional.


C3 inventory follow-up readback: Workflow56 run 49690285362 / job 153061945956 PASS; artifact 16950790805 (326 bytes; SHA-256 sha256:db1993d92e10bade0b5f53234a54967da1531c2e44ffad3aba01ae7db252f5c6). Windows logs reconfirmed preparation/hash of A/B/C1/C2 only. C3 is an inventory/review backlog and is not compiled or included in that run. 112 planned, 0 executed; VB6 compile false; certification 0. ZIP not independently extracted.
