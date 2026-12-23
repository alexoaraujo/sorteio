# Proveniência do valor gravado em +A0h e referências de ramificação — v77

Data: 2026-12-22  
PR: #22 — Draft

A revisão v77 verifica a hipótese derivada de v76: no ramo que chega a `6605B78C), `ECX` foi definido por `LEA ECX,[ESI+A4h]` em `6605B763), e o store `MOV [ESI+A0h],ECX` cria o alias `[ESI+A0h] = ESI+A4h).

O validador percorre referências de CALL/JMP/Jcc para os destinos relevantes e executa CFGs a partir de `6605B700), `6605B753) e `6605B75D). O alias só será considerado relacionado ao descritor se a origem de ESI for ligada ao argumento 4 de `66032196).

## Resultado reproduzível do CI v77

- Run: [51212155285](https://github.com/alexoaraujo/sorteio/actions/runs/51212155285) — sucesso.
- Artefato: `sorteio-descriptor-provenance-v77`, ID `17612830708`.
- SHA-256: `34efbfe438246a7f6ace37a99b2e6e521eb68ef4772484bde5bd652d76cb2ee1`.

A varredura de ramificações confirmou:
- `6605B758: JE 6605B78C`;
- `6605B763: LEA ECX,[ESI+A4h]`;
- `6605B78C: MOV [ESI+A0h],ECX).

O CFG iniciado em `6605B700) alcança `6605B78C` em 54 instruções; o CFG iniciado em `6605B753) também alcança o store. O caminho confirma o alias interno `[ESI+A0h]=ESI+A4h) no ramo em questão.

A varredura não encontrou CALL/JMP/Jcc externo para `6605B700`, nem referências absolutas diretas aos endereços examinados. Assim, `6605B700` continua sendo uma entrada/bloco candidato, não uma função com proprietário comprovado. O vínculo de ESI ao argumento 4 do descritor permanece a pendência central.

## Correção da hipótese de alias

O ramo que alcança `6605B78C` parte de `6605B758`, antes da instrução `LEA ECX,[ESI+A4h]`. Assim, ECX ainda é o valor carregado em `6605B753: MOV ECX,[EDI+2Ch]`. A conclusão correta é:

```asm
[ESI+A0h] = [EDI+2Ch]
```

O alias `[ESI+A0h]=ESI+A4h` foi descartado para esse caminho. O CFG confirma a aresta e o store, mas ainda não identifica se ESI é o argumento 4 do descritor.
