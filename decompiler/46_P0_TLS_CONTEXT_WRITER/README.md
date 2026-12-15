# Contexto TLS e recursos visuais

Auditoria do construtor, inicializador e escrita +2C no caminho condicional de startup; mantém fronteiras frias do CFG e distingue prova estática de execução. FRX: hashes de intervalos delimitados por referências (não decodificação de payload). MethodLinks: células e saltos originais, não prova de evento em execução. Sem execução original, AWS ou alteração de fontes históricas.


## Escritor TLS e âncoras de recursos — 15/12/2026

[Workflow49 49609097777](https://github.com/alexoaraujo/sorteio/actions/runs/49609097777), 2/2 jobs PASS após correção do hash FRX. 12: Workflow49 corrected FRX hashing error; rerun 2/2 jobs approved and readback synchronized. 05: Workflow49 PASS: constructor 660036F0 CFG 37/37/0, initializer 660037A6 CFG 30/31 with cold stop 6601E684. HeapAlloc at 660037CF, local store 660037FA to [ESI+2C], conditional startup path to TLS publication and read. Actual COM instance unobserved, 23 DSX pending. 08: Workflow49 PASS: 184 referenced FRX offset intervals hashed, 104 original MethodLink native jump anchors match manifest targets and objects, 50 name-based event candidates. Serialized values and dynamic event dispatch not verified.

Próxima fronteira: ramo frio 6601E684; callee 6600377F; consumidores da alocação +2C, receptor COM, MethodLinks/IStream e DSX. Sem certificação dinâmica; ZIPs não reextraídos. Readback: decompiler/46_P0_TLS_CONTEXT_WRITER/readback.json.
