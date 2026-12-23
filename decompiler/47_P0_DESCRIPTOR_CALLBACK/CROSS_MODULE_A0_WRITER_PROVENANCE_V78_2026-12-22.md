# Referências entre módulos e origem de ESI/EDI — v78

Data: 2026-12-22  
PR: #22 — Draft

A revisão v78 amplia a busca de referências para todos os PE arquivados em `decompiler/sorteio_original` (EXE, DLL e OCX). Para os endereços candidatos do bloco `6605B700..6605B78C` e do bloco de inicialização `66032FED..660331D7`, procura:

- referências absolutas de ponteiro;
- referências em forma de RVA relativa à base `0x66000000`;
- CALL/JMP/Jcc diretos em seções executáveis.

Também registra bytes anteriores a `6605B700` e CFGs até o store `6605B78C`, para localizar a origem de ESI e EDI. A ausência de referências estáticas não exclui ponteiros calculados em runtime.

## Resultado reproduzível do CI v78

- Run: [51212862738](https://github.com/alexoaraujo/sorteio/actions/runs/51212862738) — sucesso.
- Artefato: `sorteio-descriptor-provenance-v78`, ID `17612712278`.
- SHA-256: `eef97fd3f7b24ffbf2ce887f64f6f63248a96887e7f9ac5d448c25142faf593e`.

A busca por referências absolutas e RVA aos alvos `6605B700`, `6605B753`, `6605B75D`, `6605B78C), `660331D7), `66032FED), `66032FF6) e `660329D1) não encontrou referências em nenhum dos PE arquivados. As referências CALL/JMP/Jcc aos blocos examinados aparecem apenas dentro de `MSVBVM60.DLL`; nenhum EXE/DLL/OCX externo contém referência direta.

A janela anterior ao bloco revela uma origem estrutural relevante:

```asm
6605B680  MOV EDI,[ESP+14h]
6605B686  MOV ESI,[EDI+30h]
...
6605B753  MOV ECX,[EDI+2Ch]
6605B758  JE  6605B78C
6605B78C  MOV [ESI+A0h],ECX
```

Assim, no ramo tomado, o valor gravado em `[ESI+A0h]` é `[EDI+2Ch]`, e ESI é `[EDI+30h]`. A expressão fica:

```text
[ [EDI+30h] + A0h ] = [EDI+2Ch]
```

Isso é estruturalmente compatível com a cadeia do descritor, na qual o argumento 4 é obtido por `[EDI+30h]`. Ainda falta provar que o EDI carregado de `[ESP+14h]` em `6605B680` é o mesmo objeto pai usado em `66068595`, e recuperar a fronteira/entrada do bloco em `6605B680`.
