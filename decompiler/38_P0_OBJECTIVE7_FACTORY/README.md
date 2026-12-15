# Marco 05 — P0 objetivo 7: fábrica COM

Este pacote verifica por bytes originais e CFG estático a cadeia condicional:
66068EFE -> 66068F65 -> 6606E3BC.

O validador cruza:
- o gate de tag 20h; bit 1 seleciona argumento externo, não é gate necessário para a chamada;
- CoGetClassObject em 6606FF18, importado de ole32!CoGetClassObject;
- CLSID obtido de metadata+84h ou alias+84h, selecionados independentemente da chave de cache;
- IID_IClassFactory solicitado e os caminhos CreateInstance / CreateInstanceLic;
- a entrada estática correspondente no class table original de MSDERUN.DLL;
- publicação do objeto em context+0EBCh.

Limite: comprova o contrato estático e a implementação de classe presente no MSDERUN.DLL original. Não comprova que o Windows resolveu a CLSID para esse arquivo em execução, nem que o processo Sorteio chegou à chamada. O objetivo 6 permanece aberto; o objetivo 7 fica parcialmente avançado, sem liberar o objetivo 8.

## Revisão de ramos — 15/12/2026

[Run 49580824581](https://github.com/alexoaraujo/sorteio/actions/runs/49580824581), job 152671415849, 5/5 testes anteriores. A auditoria original mostra 66068F58 JE 66068F7C; bit set lê [EBX+0Ch], bit clear zera EAX, ambos convergem em 66068F5D e CALL 66068F65. O walk tem saídas fora da janela (66068F1A/66068F46), não prova viabilidade global. 6606E3D9 consulta cache por alias ou registro; CLSID selecionado pelo campo de metadata separadamente. Cache hit em 6606E3F9 salta a 6606E499, sem CoGetClassObject nem LockServer nesse caminho. CFG fábrica 142/154/0. [Readback](factory_branch_readback.json) transcreve logs e metadados; ZIP não reextraído. Nenhuma ativação real comprovada. Objetivo 6 continua primeiro aberto, 23 DSX pendentes.
