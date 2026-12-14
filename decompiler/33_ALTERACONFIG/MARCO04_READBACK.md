# Marco 04 — descritores VB6 e grafo candidato
Marco 03: CI 49374092759/job 151954535763 PASS; artefato 16800562688 verificado externamente por SHA-256, SQLite integrity_check ok, 3588 registros, 29 chamadas; SQLite da CI idêntico byte a byte ao local. Marco 04: execução local do grafo PASS, CI pendente. 

## Metadados
Entry 00401D68: push 00402404; call 00401D62 (ThunRTMain). Cadeia VBHeader 00402404 -> ProjectInfo 004024A4 -> ObjectTable 00403C94 -> array 00403CE8. Três registros de 48 bytes: frmConfigura (7 slots), modVBGuard (5), frmVBGuard (21). Métodos nominais: CRIPTO, SetProgrammerData, ErrDetails. Ver VB6_METADATA.json; não são 33 funções recuperadas. O rótulo Form1 anterior não substitui o nome de objeto frmVBGuard. 
Os três literais de evento em 81A7/8905/A327 são usados em instruções mov edx, imm32 e chamadas __vbaStrCopy em 81AE/890C/A32E; não são entradas de método. Continuam sem proprietário Ghidra nesses pontos.

## Grafo
297 transferências indiretas (260 CALL, 37 JMP); 198 com proprietário único e concordância objdump (192 CALL, 6 JMP). 99 sem proprietário único. Das 192 chamadas: 110 operandos de memória base+offset e 82 registradores; nenhum receptor COM confirmado. Slots mais frequentes: A0 (17), 04 (11), A4 (10), 14 (8), 6F8 (7), 30C (5), 344 (4), 704 (4), 6FC (1). Não compartilhar identidade com MethodLinks do Sorteio apenas pelo offset. 
O indexador usa o artefato fixado e exporta CSV/JSON; execução local com 297 registros e sem valores de credenciais. 

## Persistência
29 chamadas GetSetting/SaveSetting anteriores permanecem confirmadas. Os dois rótulos de chave adicionais de EMail são HTM (004043C0) e TXT (004043CC), presentes em leitura e gravação no pseudocódigo. Não declarar valores padrão ou caminho de Registro sem resolver argumentos. Nenhuma chamada SQL adicional confirmada; não houve acesso ao banco ativo nem execução do EXE. 

## Próximo
Resolver receptores +A0/+A4 e +6F8/+6FC, seguir os stubs/descritores de evento, recuperar corpos de 00408430 e 0040A5B0, separar IDispatch/COM de chamadas indiretas comuns. Não promover semântica sem prova.
