# AUD-788 — Def-Use dos argumentos anteriores aos callsites LateId em cmdProcessar — 2026-12-31

## Objetivo

Refinar AUD-784/AUD-785/AUD-782 usando as instruções nativas do PE_MAP_A_3, distinguindo argumentos de chamadas indiretas intermediárias dos argumentos efetivamente entregues ao helper `__vbaLateIdCallLd`.

## Fontes

- Branch de evidência: `audit/dbbingo-origem-2004-20261215`, commit `676640f6769edf5c572ab3751fb934d3bc69eaf7`.
- `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`, blob `9ba3bf684baa6ad6703d36af49556887785a3179`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_LATE_HELPERS_RUNTIME.csv`, blob `4aa584b1316c23b5acc3541e60ca01005d1fe8ac`.
- AUD-782, AUD-784 e AUD-785.
- Binário de referência `Sorteio/Sorteio.exe`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`; somente identidade/hash e listing estático foram usados nesta etapa.

## 1. Padrão nativo observado

Nos callsites de `cmdProcessar`, o endereço da chamada late-bound é a instrução `FF 15 D4 11 40 00` (IAT `004011D4`). A preparação anterior contém uma chamada indireta diferente, que lê um ponteiro de vtable do objeto e chama um offset específico da interface. Depois dessa chamada intermediária, o fluxo passa por `FF 15 FC 10 40 00` e só então chega ao helper `004011D4`.

A distinção é essencial: os valores empilhados imediatamente antes da chamada de vtable não podem ser automaticamente tratados como parâmetros diretos de `__vbaLateIdCallLd`.

## 2. Os três combos e o literal 0x2E

| Callsite LateId | Controle | Preparação observada antes da chamada intermediária | Chamada intermediária |
|---|---|---|---|
| `004950B0` | cboTipoRodada | `push 0`; `push 0x2E`; `push eax` (receptor) | `call [edx+0x36C]` |
| `00495D5C` | cboTipoSerie | `push 0`; `push 0x2E`; `push eax` (receptor) | `call [edx+0x370]` |
| `00495F60` | cboTipoRodada | `push 0`; `push 0x2E`; `push eax` (receptor) | `call [edx+0x36C]` |

Após cada chamada intermediária, o fluxo executa a preparação de temporários e a chamada `FF 15 FC 10 40 00`; em seguida, prepara os endereços locais e chama `FF 15 D4 11 40 00`.

**Conclusão:** o imediato `0x2E` é demonstravelmente consumido pela chamada indireta de vtable anterior (offsets `0x36C`/`0x370`), e não é diretamente empilhado como argumento da chamada IAT `004011D4`. Isso enfraquece a interpretação anterior de que a simples presença desse literal seria indício de DISPID de `_DSSDBCombo.Value`. O DISPID `0x2E` continua existindo na TypeLib, mas a relação com esses callsites permanece não demonstrada.

## 3. Controles numéricos e data/hora

O mesmo formato ocorre nos outros callsites: um imediato `0` é empilhado antes da chamada de vtable no offset associado ao controle; a chamada de vtable ocorre antes do helper de movimentação/conversão e antes de `__vbaLateIdCallLd`.

Exemplos de offsets de vtable observados:
- datas: `0x39C` e `0x3A0`;
- horas: `0x384` e `0x388`;
- números: `0x35C`, `0x364`, `0x368`, `0x374`, `0x360`, `0x378`, `0x380`.

Os imediatos `0` não devem ser rotulados como DISPIDs dos getters. São argumentos da chamada indireta anterior no fluxo observado. A assinatura semântica desses métodos de vtable ainda precisa ser recuperada.

## 4. Temporários de string

O PE_MAP mostra estruturas locais preparadas com ponteiros para endereços constantes (por exemplo, `00419D84`, `00419DC0`, `00419DF4`, `00419E0C`, `00419E64`, `00419EB4`, `00419E90`) e comprimentos associados antes de determinadas chamadas. A etapa atual não decodificou nem demonstrou o papel de cada constante na ABI do helper; elas permanecem registradas como dados de preparação, sem classificação automática como nome de membro.

A constante `0041961C` foi identificada em AUD-781 como BSTR `dd/mm/yyyy`; continua sendo máscara de data, não nome de propriedade.

## 5. Prefixo do helper e limite restante

O inventário de runtime fornece o prefixo:

`558BECFF75088D4518FF7514506A03FF7510FF750CE8A3EDFFFF8B4508`

O prefixo revela que o wrapper constrói uma chamada interna com vários parâmetros, um endereço local e o literal `3`. Ele não fornece, isoladamente, a semântica dos parâmetros nem o contrato completo da rotina interna. Não é seguro inferir o parâmetro DISPID ou o nome de membro sem o corpo/ABI integral.

## 6. Estado atualizado

- 15/15 callsites LateId continuam correlacionados a controles e slots.
- 3/3 callsites de combo mostram `0x2E` antes da chamada indireta de vtable, não como argumento diretamente empilhado para a chamada IAT LateId.
- Imediatos `0` nos demais grupos também pertencem à preparação da chamada intermediária.
- 0/15 propriedades promovidas a confirmação.
- `Value` continua candidato TypeLib, não conclusão por callsite.
- InvKind permanece pendente para todos os callsites.
- Não houve execução, carregamento de binários, ativação COM, acesso a banco ou merge.

## 7. Próxima etapa

1. Recuperar, em fonte estática disponível, a assinatura/corpo completo do wrapper `__vbaLateIdCallLd` e da rotina interna chamada.
2. Recuperar o contrato das funções chamadas pelos offsets de vtable dos controles (incluindo parâmetros e valores retornados), sem inferir nomes a partir apenas do offset.
3. Rastrear os temporários de string e VARIANT através das chamadas `004010FC` e `004011D4`.
4. Somente depois atribuir nome, DISPID e invkind individualmente.

Nenhuma semântica de membro foi inventada nesta auditoria.


## Aditivo supersedente — AUD-797

AUD-797 correction: The two values staged before the virtual call survive as LateId wrapper arguments 3 and 4. The third value is forwarded by 66108B65 to 66107922 and then as the DISPID argument to IDispatch::Invoke. The 0x2E values in combo callsites are therefore LateId DISPIDs, not arguments consumed by the preceding virtual call. See AUD-797 for the stack-balance proof and TypeLib correlation.
