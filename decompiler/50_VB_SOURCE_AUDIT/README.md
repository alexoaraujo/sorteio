# Auditoria integral VB Decompiler

Base ci/sorteio-codex-aws 6f0ce763e6bb5e262810179ea97729c87166cc92. Corrige exclusivamente caminhos VBP STDOLE2/MSDERUN e sincroniza dez blobs do espelho 15_SORTEIO_EXE com o canônico desta branch. Preserva HISTORICO e exports ativos. Auditoria de bytes, estrutura de procedimentos, marcadores não traduzidos e offsets de recursos; não é compilador VB6. Não executa originais, COM, SQL ou autorização. CI pendente de readback.


## Readback — primeira execução

[49625327829](https://github.com/alexoaraujo/sorteio/actions/runs/49625327829) PASS: 787/787 originais, 795/795 pós-correção, 18 fontes, 31.244 linhas, 142 procedimentos e 142 correspondências de nomes/VA, 1.165 linhas Unknown_VTable_Call, 37 declarações de evento provisório, 0 Option Explicit/18 e ausência de declaração Main. 110 referências FRX/DSX dentro dos limites (não valida formato ou interpretação). 32/32 históricos preservados, 63/63 e 664/664 espelhos idênticos. 2 vazios, 3 alertas heurísticos de blocos, 1 CSV largura variável. Artefato 16920061891 conferido por logs/metadados, ZIP não reextraído. Corrigir inventário COM pelo blob previamente revisado no PR #5, confirmado contra original desta branch; detalhar alertas por arquivo. Não alterar pseudocódigo nem licenciamento. A compilação/execução e equivalência continuam não certificadas.
