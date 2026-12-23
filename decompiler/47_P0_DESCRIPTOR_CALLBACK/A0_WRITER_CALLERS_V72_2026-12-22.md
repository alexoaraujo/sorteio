# Recuperação dos chamadores dos escritores +A0h — v72

Data: 2026-12-22  
PR: #22 — Draft

A revisão v72 recupera CFGs dos chamadores diretos dos candidatos +A0h identificados em v70/v71, além dos chamadores do método pai `66068595`. O objetivo é verificar se a preparação de argumentos fornece o mesmo objeto usado como argumento 4 em `66032196`.

O validador aceita um chamador candidato somente quando um CFG intraprocedural, iniciado em prólogo próximo, alcança o callsite direto. As últimas instruções do CFG são preservadas para revisar os pushes e as definições de registradores.

Não há inferência automática de alias entre o objeto passado a `66098C85), os subobjetos de `6609CF3D/6609CFBE) e o argumento 4 do descritor. A correlação depende de demonstrar a origem do receptor em cada chamador.
