# AUD-424 — Call sites estáticos de VirtualProtect no MSVBVM60

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Resultado

A varredura das referências absolutas à IAT `0x66001148`, seguida de decodificação local, encontrou dois callsites executáveis na seção `.text` da DLL empacotada:

### Callsite 1 — VA 0x66004A9F

Instruções imediatamente anteriores:

```asm
66004A90: sub  esi, eax
66004A92: neg  ecx
66004A94: sbb  ecx, ecx
66004A96: and  ecx, 0x1c
66004A99: add  ecx, 4
66004A9C: push ecx
66004A9D: push esi
66004A9E: push eax
66004A9F: call dword ptr [0x66001148]
```

A instrução CALL referencia diretamente a IAT identificada como `KERNEL32!VirtualProtect`. Os três valores empilhados são, na ordem observada: ECX calculado, ESI calculado e EAX. Não se atribui ainda cada valor a um parâmetro formal, pois a convenção de chamada completa e o quarto argumento não foram reconstruídos neste relatório.

### Callsite 2 — VA 0x660E401F

```asm
660E4009: mov  eax, dword ptr [0x6610ed3c]
660E400E: neg  eax
660E4010: sbb  eax, eax
660E4012: and  ax, 0xfefd
660E4016: add  eax, 0x104
660E401B: push eax
660E401C: push 1
660E401E: push ecx
660E401F: call dword ptr [0x66001148]
660E4025: test eax, eax
660E4027: je   0x660e4035
660E4029: push dword ptr [0x6610ee7c]
660E402F: call esi
660E4031: and  dword ptr [eax + 0x44], 0
```

Também referencia diretamente `KERNEL32!VirtualProtect`. O trecho mostra três argumentos empilhados antes da chamada e teste do retorno em EAX. O fluxo de sucesso chama uma função indireta em ESI com o valor global `0x6610EE7C`, depois zera DWORD em `[EAX+0x44]`. A relação exata entre o valor em ECX, o bloco TLS e a região protegida requer reconstrução do prólogo e dos caminhos de entrada da função.

## Correção de escopo em relação à AUD-423

AUD-423 identificou corretamente o nome do import, mas deixou a ligação entre a API e o callback sem confirmação. AUD-424 confirma dois CALLs diretos para a IAT na seção executável. O callsite `0x660E401F` está no entorno do helper associado à retomada, mas ainda não se declara equivalência entre a região protegida e a tabela de destinos Resume.

## Próximos passos

1. Reconstruir o prólogo/epílogo e todos os caminhos de entrada da função que contém `0x660E401F`.
2. Resolver a origem de ECX e ESI e a disposição completa dos argumentos.
3. Inspecionar o callsite `0x66004A9F` e seus callers.
4. Identificar a região de memória protegida e seu ciclo de vida sem executar a DLL.

## Segurança

Somente leitura de bytes PE e desassemblagem estática. Nenhum EXE/DLL/OCX foi executado ou carregado; nenhum banco ou SQL foi acessado/executado; nenhum DML; nenhuma alteração em `main`, merge ou promoção.
