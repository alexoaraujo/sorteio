# AUD-848 — Probe da chamada vtable nativa em cmdImprimir_Click

## Evidência observada
A disassembly do executável (AUD-846) no VA `004DA9A3` contém:

```asm
004da9a3: ff 92 b8 02 00 00  call DWORD PTR [edx+0x2b8]
004da9a9: 85 c0              test eax,eax
004da9ab: db e2              fnclex
004da9ad: 7d 12              jge 0x4da9c1
```

O corpo termina com `ret 0x4`. O deslocamento `0x2B8` equivale ao índice 174 se a tabela usar entradas de quatro bytes.

## Interpretação
- Confirmado: chamada indireta em registrador-base + deslocamento `0x2B8`.
- Confirmado: verificação de HRESULT após a chamada.
- Não resolvido: interface/identidade da vtable e nome do membro.
- Não demonstrado: que o alvo seja efetivamente `Form.PrintForm`, embora o listing VB Decompiler rotule a operação como `Me.PrintForm`.
- Não inferido: assinatura, parâmetros de origem ou contrato de HRESULT.

O índice 174 é uma conversão aritmética do deslocamento, não um identificador de método. A ausência de correspondência nos inventários TypeLib examinados não prova que a interface não exista; pode não estar no corpus disponível.

## Artefatos
O CI gera `AUD-848-NATIVE-VTABLE-CALL-PROBE.json` a partir da disassembly AUD-846. O relatório é corroborativo e não promove o candidato AUD-845 a código-fonte semanticamente validado.
