# AUD-427 — Identificação da consulta GetVersion e dos ramos de compatibilidade

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Evidência estática

A IAT da cópia original `MSVBVM60.DLL` (versão/hash registrados em AUD-375) identifica:

- VA `0x660011A0`: `KERNEL32!GetVersion`.
- VA `0x6600119C`: `KERNEL32!TlsAlloc`.
- VA `0x660011A4`: `KERNEL32!CompareStringW`.

O bloco iniciado em `0x66004F1D` zera os DWORDs globais `0x6610ED3C` e `0x6610ED40`, chama `GetVersion` e seleciona ramos com base no retorno:

```asm
0x66004F1D  and dword ptr [0x6610ED3C], 0
0x66004F24  and dword ptr [0x6610ED40], 0
0x66004F2B  call dword ptr [0x660011A0] ; GetVersion
0x66004F31  xor ecx, ecx
0x66004F33  cmp eax, 0x80000000
0x66004F38  mov ch, al
0x66004F3A  mov cl, ah
0x66004F3C  jae 0x66020352
0x66004F42  cmp cx, 0x333
0x66004F47  jbe 0x66020363
0x66004F4D  mov dword ptr [0x6610ED40], 1
0x66004F57  ret
0x66020352  cmp al, 4
0x66020354  jb 0x66020363
0x66020356  push 1
0x66020358  pop eax
0x66020359  mov dword ptr [0x6610ED3C], eax
0x6602035E  mov dword ptr [0x6610ED40], eax
0x66020363  ret
```

## Interpretação limitada

Pelo contrato Win32 de `GetVersion`, o DWORD retornado codifica versão do Windows. O código testa o bit alto (caminho histórico Win32s) e, no caminho sem esse bit, compara `CX` construído como `(AL << 8) | AH` com `0x0333`. Se a comparação for maior, define apenas `0x6610ED40=1`. No caminho do bit alto, compara `AL` com 4 e, se AL for pelo menos 4, define ambos os globais como 1.

Assim, os dois globais são inicializados por uma rotina de seleção de compatibilidade baseada na versão retornada por `GetVersion`. Isso dá contexto ao seletor observado em AUD-426, mas ainda não estabelece o significado preciso de cada flag, nem por que a lógica usa esses limiares históricos. Não renomear os globais como modo específico sem rastrear todos os consumidores.

## Limites de xref

Uma varredura Capstone de CALLs diretos na seção executável não encontrou CALL imediato para `0x66004F1D`, `0x66020348` ou `0x66020352`. Isso não exclui invocação indireta, referência por tabela, entrada de inicialização ou outra forma de transferência de controle. O endereço `0x66020348` é um bloco de erro/retorno vizinho e não foi demonstrado como parte do fluxo normal deste teste.

## Próxima prioridade

1. Encontrar referências de dados/tabelas e transferências indiretas para `0x66004F1D`.
2. Identificar quem lê `0x6610ED40` e `0x6610ED3C`, além do callback de VirtualProtect.
3. Correlacionar a rotina de compatibilidade com os caminhos de inicialização TLS e proteção de pilha sem presumir equivalência.

## Segurança

Análise estática somente. Nenhum executável ou DLL foi carregado ou executado; nenhum banco acessado; nenhum SQL/DML executado; nenhuma alteração em `main`, merge ou promoção.
