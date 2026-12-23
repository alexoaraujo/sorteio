# Correlação dos escritores +A0h com as funções de descritor — v71

Data: 2026-12-22  
PR: #22 — Draft  
Base: `MSVBVM60.DLL`, identidade de blob fixada pelo validador

A revisão v71 amplia a validação CFG dos candidatos v70 e compara, em funções separadas, as referências a +A0h, +28h e +74h. Inclui o descritor `66032196`, parser `660329D1`, normalizador `6605B589`, método pai `66068595`, candidatos de escritor +A0h e helper `66032876`.

Para candidatos sem prólogo alcançável no raio curto, a busca de prólogos é ampliada. A saída mantém separados os endereços de escrita, os chamadores diretos e as janelas dos callsites. Nenhuma equivalência de receptor é presumida.

A pergunta pendente continua sendo: qual escritor inicializa o objeto que é lido em `[arg4+A0h]), e qual rotina preenche o campo `+28h) desse mesmo objeto? A próxima decisão será guiada por CFG e proveniência de registradores, não apenas por offsets iguais.

## Resultado reproduzível do CI v71

- Run: [51209605840](https://github.com/alexoaraujo/sorteio/actions/runs/51209605840) — sucesso.
- Artefato: `sorteio-descriptor-provenance-v71`, ID `17610992359`.
- SHA-256 do artefato: `a29c781b598aaf18c96d5da870db8e094488433c8afc9cde2a80c279757b28ab`.

A auditoria CFG confirmou que as funções candidatas `6600AB41`, `66098C85`, `6609CF3D` e `6609CFBE` contêm as escritas +A0h registradas na v70. Em `66098C85`, o fluxo escreve `[ESI+A0h]` e também lê `[ESI+2Ch]` seguido de `[EAX+28h]`; isso é uma pista para a análise de receptor, mas não demonstra que ESI seja o argumento 4 do descritor.

As chamadas diretas recuperadas para `66098C85` incluem `66073888`, `66073C9C`, `66074338`, `66074897`, `66085676` e `660BEE21`. As escritas +A0h em `6609CF3D` e `6609CFBE` ocorrem em subobjetos derivados de `[ESI+30h]) e `[EAX+34h]), respectivamente; não há ligação comprovada com o argumento 4 do descritor.

Nenhuma escrita +28h foi correlacionada ao mesmo receptor em CFGs dessas funções. Os candidatos `66021582`, `660331D7` e `6605B78C` continuaram sem prólogo alcançável no raio ampliado. Isso mantém a origem do ponteiro em `[EDI+28h]` aberta.
