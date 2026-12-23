# Recuperação dos chamadores dos escritores +A0h — v72

Data: 2026-12-22  
PR: #22 — Draft

A revisão v72 recupera CFGs dos chamadores diretos dos candidatos +A0h identificados em v70/v71, além dos chamadores do método pai `66068595`. O objetivo é verificar se a preparação de argumentos fornece o mesmo objeto usado como argumento 4 em `66032196`.

O validador aceita um chamador candidato somente quando um CFG intraprocedural, iniciado em prólogo próximo, alcança o callsite direto. As últimas instruções do CFG são preservadas para revisar os pushes e as definições de registradores.

Não há inferência automática de alias entre o objeto passado a `66098C85), os subobjetos de `6609CF3D/6609CFBE) e o argumento 4 do descritor. A correlação depende de demonstrar a origem do receptor em cada chamador.

## Resultado reproduzível do CI v72

- Run: [51209937115](https://github.com/alexoaraujo/sorteio/actions/runs/51209937115) — sucesso.
- Artefato: `sorteio-descriptor-provenance-v72`, ID `17611301930`.
- SHA-256: `9fae5508fea267c598577e256d290c11d8ae2def239db6d92d9785fd734ebbfc`.

Achados:
- Os seis callsites de `66098C85` foram correlacionados a candidatos de função chamadora em cinco dos seis casos; o callsite `66074897` também foi alcançado por `660745A7).
- `6609CF3D` e `6609CFBE` são chamados pela mesma função candidata `660C02D0`, nos callsites `660C0482` e `660C0348`.
- O chamador direto de `66068595` foi recuperado para o callsite `660687B0`, com função candidata `660687A4`; os outros três callsites não tiveram CFG de prólogo alcançável no raio usado.
- Os callsites de `6600AB41` não tiveram CFG de chamador recuperado no raio de 0x1800.

Esses resultados melhoram a proveniência dos callsites, mas ainda não conectam o primeiro argumento de `66098C85` ao argumento 4 de `66032196`. A próxima revisão amplia os CFGs completos dos chamadores para rastrear os registradores de receptor.
