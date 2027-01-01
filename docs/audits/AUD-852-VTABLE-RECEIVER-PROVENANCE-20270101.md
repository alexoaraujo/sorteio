# AUD-852 — Proveniência do receiver e da pilha no callsite 0x2B8

## Objetivo
Documentar a cadeia de dados observada no código nativo em torno de `004DA9A3`, sem atribuir identidade COM ou nome de membro.

## Evidência estática
O script `tools/vb6_vtable_receiver_provenance.py` valida instruções específicas do disassembly AUD-846:

- `004DA989: mov esi,DWORD PTR [ebp+0x8]`
- `004DA9A0: mov edx,DWORD PTR [esi]`
- `004DA9A2: push esi`
- `004DA9A3: call DWORD PTR [edx+0x2b8]`
- `004DA9A9: test eax,eax`
- `004DA9AB: fnclex`
- `004DA9AD: jge 0x4da9c1`
- `004DA9E4: ret 0x4`

Cadeia observada: `[EBP+0x8] -> ESI`, `[ESI] -> EDX`, depois chamada indireta por `[EDX+0x2B8]`. O valor de ESI também é empilhado imediatamente antes da chamada.

## Interpretação e limites
O fluxo é compatível com um argumento de pilha que fornece o endereço-base de uma estrutura cujo primeiro ponteiro é usado como base da chamada indireta. A análise descreve somente os loads, registradores e instruções observados. Não prova que o argumento seja um objeto COM, não identifica interface ou membro, e não determina assinatura, tipos, semântica ou ABI. O teste de EAX e o salto condicional são observações, não prova de contrato HRESULT. `ret 0x4` é apenas o epílogo observado do procedimento.

## Artefatos
- `AUD-852-VTABLE-RECEIVER-PROVENANCE.json`

## Validação
A execução GitHub Actions é registrada após a primeira execução integral bem-sucedida.
