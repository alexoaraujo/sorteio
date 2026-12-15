# Marco 05 — P0 objetivo 7: fábrica COM

Este pacote verifica por bytes originais e CFG estático a cadeia condicional:
66068EFE -> 66068F65 -> 6606E3BC.

O validador cruza:
- o gate de tag 20h e bit 1 do request;
- CoGetClassObject em 6606FF18, importado de ole32!CoGetClassObject;
- CLSID obtido do registro selecionado em +84h;
- IID_IClassFactory solicitado e os caminhos CreateInstance / CreateInstanceLic;
- a entrada estática correspondente no class table original de MSDERUN.DLL;
- publicação do objeto em context+0EBCh.

Limite: comprova o contrato estático e a implementação de classe presente no MSDERUN.DLL original. Não comprova que o Windows resolveu a CLSID para esse arquivo em execução, nem que o processo Sorteio chegou à chamada. O objetivo 6 permanece aberto; o objetivo 7 fica parcialmente avançado, sem liberar o objetivo 8.
