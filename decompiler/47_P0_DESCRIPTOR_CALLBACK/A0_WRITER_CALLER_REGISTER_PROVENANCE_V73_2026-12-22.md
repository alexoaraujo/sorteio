# Proveniência de registradores nos chamadores dos escritores +A0h — v73

Data: 2026-12-22  
PR: #22 — Draft

A revisão v73 expande os CFGs dos chamadores recuperados em v72 para incluir as instruções desde o prólogo até cada callsite. O objetivo é rastrear os registradores usados como primeiro argumento dos candidatos +A0h e compará-los com a origem do argumento 4 de `66032196`.

Funções analisadas:
- Chamadores de `66098C85`: `660736FA`, `66073A5C`, `6607415D`, `660745A7`, `6608526D), `660BEC66`.
- Chamadores de `6609CF3D` e `6609CFBE`: `660C02D0`.
- Chamador de `66068595`: `660687A4`.

A análise registra as leituras/escritas em +30h, +34h, +A0h e +28h e os pushes no callsite. Igualdade de offsets não será tratada como alias. O vínculo só será aceito se houver uma cadeia contínua de definições e encaminhamentos do mesmo receptor.
