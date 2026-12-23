# Correlação dos escritores +A0h com as funções de descritor — v71

Data: 2026-12-22  
PR: #22 — Draft  
Base: `MSVBVM60.DLL`, identidade de blob fixada pelo validador

A revisão v71 amplia a validação CFG dos candidatos v70 e compara, em funções separadas, as referências a +A0h, +28h e +74h. Inclui o descritor `66032196`, parser `660329D1`, normalizador `6605B589`, método pai `66068595`, candidatos de escritor +A0h e helper `66032876`.

Para candidatos sem prólogo alcançável no raio curto, a busca de prólogos é ampliada. A saída mantém separados os endereços de escrita, os chamadores diretos e as janelas dos callsites. Nenhuma equivalência de receptor é presumida.

A pergunta pendente continua sendo: qual escritor inicializa o objeto que é lido em `[arg4+A0h]), e qual rotina preenche o campo `+28h) desse mesmo objeto? A próxima decisão será guiada por CFG e proveniência de registradores, não apenas por offsets iguais.
