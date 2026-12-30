# AUD-425 — Reconstrução dos argumentos VirtualProtect no callback de retomada

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Função e contexto

A decodificação contínua da região `0x660E3FD3–0x660E4037` confirma que `0x660E3FD3` é o callback passado pelos helpers `0x660E4038` e `0x660E4063` ao dispatcher `0x66103DAC`.

## Leitura do campo TLS

```asm
660E3FD8: mov esi, dword ptr [0x660010b8]
660E3FDE: push dword ptr [0x6610ee7c]
660E3FE4: call esi
660E3FE6: mov ecx, dword ptr [eax + 0x44]
660E3FE9: mov eax, ecx
660E3FEB: and ax, 0xf000
660E3FEF: add eax, 0xfff
660E3FF4: test ecx, ecx
660E3FF6: je  0x660e4035
660E3FF8: lea edx, [ebp - 4]
660E3FFB: sub edx, eax
660E3FFD: cmp edx, 0x600
660E4003: jle 0x660e4035
660E4005: lea eax, [ebp - 4]
660E4008: push eax
660E4009: mov eax, dword ptr [0x6610ed3c]
660E400E: neg eax
660E4010: sbb eax, eax
660E4012: and ax, 0xfefd
660E4016: add eax, 0x104
660E401B: push eax
660E401C: push 1
660E401E: push ecx
660E401F: call dword ptr [0x66001148]
```

O callback obtém o bloco TLS pelo seletor `0x6610EE7C` e lê o DWORD em `[TLS+0x44]`. Se o DWORD for zero, sai. Também compara um endereço calculado a partir do frame local com o limite `0x600`; se a condição não for satisfeita, não chama a API.

## Argumentos de VirtualProtect

A chamada usa a convenção Win32 de quatro argumentos, empilhados da direita para a esquerda:

- `lpAddress = ECX`, valor lido de `[TLS+0x44]`;
- `dwSize = EAX`, calculado a partir de `[TLS+0xED3C]` por seleção mascarada e soma `0x104`;
- `flNewProtect = 1`, valor correspondente a `PAGE_NOACCESS`;
- `lpflOldProtect = &local`, endereço `[EBP-4]`.

O retorno em EAX é testado. Se for diferente de zero, o callback consulta novamente o bloco TLS e zera `[TLS+0x44]`. Se falhar, o campo não é limpo nesse trecho.

## Interpretação e limites

A evidência mostra que o callback tenta aplicar `PAGE_NOACCESS` a uma região cujo endereço inicial vem de `TLS+0x44`, com tamanho derivado do global `0x6610ED3C`. A operação só ocorre quando a checagem de distância em relação ao frame local supera `0x600`.

Esse padrão é compatível com uma proteção de limite/guarda relacionada à pilha, mas este relatório não afirma que a região seja definitivamente uma stack guard page: ainda falta identificar quem escreve `TLS+0x44`, o significado de `0x6610ED3C` e o ciclo de vida do endereço protegido. Também não se atribui à chamada o papel de selecionar destinos da tabela Resume; o dispatcher fornece o callback, mas isso não torna a região protegida a própria tabela.

## Próximos passos

1. Localizar escritores e leitores de `TLS+0x44` no domínio `0x6610EE7C`.
2. Identificar origem e semântica de `0x6610ED3C`.
3. Reconstruir a função que contém o segundo callsite `0x66004A9F` para comparar o mecanismo de proteção.
4. Manter a separação entre região protegida, bloco ErrorInfo e tabela de destinos Resume até evidência estrutural adicional.

## Segurança

Análise estática de bytes PE e desassemblagem; nenhum binário foi executado ou carregado. Nenhum banco, SQL ou DML. Nenhuma alteração em `main`, merge ou promoção.
