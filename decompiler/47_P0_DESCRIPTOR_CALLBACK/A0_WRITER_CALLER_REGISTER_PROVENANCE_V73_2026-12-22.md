# Proveniência de registradores nos chamadores dos escritores +A0h — v73

Data: 2026-12-22  
PR: #22 — Draft

A revisão v73 expande os CFGs dos chamadores recuperados em v72 para incluir as instruções desde o prólogo até cada callsite. O objetivo é rastrear os registradores usados como primeiro argumento dos candidatos +A0h e compará-los com a origem do argumento 4 de `66032196`.

Funções analisadas:
- Chamadores de `66098C85`: `660736FA`, `66073A5C`, `6607415D`, `660745A7`, `6608526D), `660BEC66`.
- Chamadores de `6609CF3D` e `6609CFBE`: `660C02D0`.
- Chamador de `66068595`: `660687A4`.

A análise registra as leituras/escritas em +30h, +34h, +A0h e +28h e os pushes no callsite. Igualdade de offsets não será tratada como alias. O vínculo só será aceito se houver uma cadeia contínua de definições e encaminhamentos do mesmo receptor.

## Resultado reproduzível do CI v73

- Run: [51210298659](https://github.com/alexoaraujo/sorteio/actions/runs/51210298659) — sucesso.
- Os seis callsites de `66098C85` foram alcançados por CFGs completos dos chamadores.
- Nos callsites recuperados, a sequência final é `push 1`, `push receptor`, `call 66098C85`. A função lê o segundo argumento e grava seu valor em `[arg1+A0h]`; nesses caminhos, o valor é o literal `1`. Isso caracteriza uma atualização escalar/flag nesses usos, não uma origem demonstrada para o ponteiro do descritor.
- `6609CF3D` e `6609CFBE` são chamados por `660C02D0). Seus stores atingem `[[arg1+30h]+34h]+A0h`, não diretamente `[arg1+30h]+A0h`; não há equivalência com o objeto do descritor provada.
- O chamador recuperado de `66068595` é `660687A4`: `ESI=[EBP+8]-14h), `ECX=ESI), seguido de `CALL 66068595`. Isso amplia a origem do receptor pai, cujo campo `+30h` fornece o argumento 4.

A pista prioritária passa a ser a escrita `660331D7: MOV [ESI+A0h], EBX`, próxima da região do parser de descritores, ainda sem prólogo CFG alcançável. Também permanecem `66021582` e `6605B78C) sem função proprietária recuperada. A próxima auditoria examinará seus bytes, xrefs e referências de ponteiro.
