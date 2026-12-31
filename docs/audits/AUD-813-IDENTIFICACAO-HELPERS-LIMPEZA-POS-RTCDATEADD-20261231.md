# AUD-813 — Identificação dos helpers após rtcDateAdd — 2026-12-31

## Objetivo

Resolver os símbolos dos slots IAT chamados imediatamente após `rtcDateAdd` no fluxo `cmdProcessar`, usando a tabela de importação do próprio `Sorteio.exe`. Distinguir identidade do import de ABI/semântica do helper.

## Fontes e integridade

- Repositório: `alexoaraujo/sorteio`.
- Branch: `reconstruction/vb6-source-parser-20261230`.
- Executável: `Sorteio/Sorteio.exe`, Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- Runtime preservado: `Sorteio/MSVBVM60.DLL`, Git blob `794c35890febf980e4d86402a72bb58d83139110`.
- Fonte de desmontagem: `audit/dbbingo-origem-2004-20261215/decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`.
- A desmontagem e os imports foram consultados como texto/bytes. Nenhum binário foi executado, carregado ou ativado.

## 1. Identidades IAT confirmadas

A tabela PE Import Directory/FirstThunk e o inventário de 237 imports identificam:

| Slot IAT VA | Símbolo importado | Confirmação |
|---|---|---|
| `004013AC` | `__vbaFreeObj` | Nome presente no import table do executável |
| `0040104C` | `__vbaFreeVarList` | Nome presente no import table do executável |

A associação do nome ao slot é direta pela Import Directory do PE, não inferida pelo padrão do callsite. A auditoria AUD-300 já documenta os mesmos slots/nome no inventário integral. Esta auditoria não declara ordinal ou RVA da cópia runtime atual: esse cruzamento específico com a export directory ainda precisa ser feito.

## 2. Callsite de `004013AC`

Trecho em `PE_MAP_A_3.txt`:

```asm
00496350  DD5DC8                 fstp qword ptr [ebp-0x38]
00496353  8D4DBC                 lea ecx, [ebp-0x44]
00496356  FF15AC134000           call dword ptr [004013AC] ; __vbaFreeObj
```

O slot chamado é `__vbaFreeObj`. O endereço local `[ebp-0x44]` é passado em ECX imediatamente antes da chamada. Isto é compatível com um helper de limpeza/liberação de referência de objeto, mas a convenção completa do wrapper (registro/stack, limpeza do local, comportamento quando nulo e efeitos de referência) permanece pendente até desmontagem do export exato.

Não inferir que `[ebp-0x44]` é um objeto de negócio específico nem atribuir interface/CLSID com base apenas nesse callsite.

## 3. Callsite de `0040104C`

Trecho em `PE_MAP_A_3.txt`:

```asm
0049635C  8D4598                 lea eax, [ebp-0x68]
0049635F  50                     push eax
00496360  8D4DA8                 lea ecx, [ebp-0x58]
00496363  51                     push ecx
00496364  6A02                   push 2
00496366  FF154C104000           call dword ptr [0040104C] ; __vbaFreeVarList
0049636C  83C40C                 add esp, 0x0C
```

O import é `__vbaFreeVarList`. O callsite empilha dois endereços locais e o literal `2`, e o chamador recupera 12 bytes com `add esp,0x0C`. A observação é apenas a forma física do callsite: não se assume ainda a ordem interna da lista, o tratamento de flags, nem quais VARIANTs são efetivamente limpos até a análise do export.

## 4. Reconciliação com AUD-811/AUD-812

A sequência anterior continua válida:

- `004010A0` → ordinal 661 → `rtcDateAdd` (AUD-812).
- `00401278` → `__vbaDateVar` conforme inventário IAT.
- `004013AC` → `__vbaFreeObj`.
- `0040104C` → `__vbaFreeVarList`.

A cadeia de chamadas após `rtcDateAdd` deixa de ter dois slots sem nome no nível da Import Directory. A identidade dos imports está confirmada; contratos ABI completos ainda não.

## 5. Pendências técnicas

1. Resolver `__vbaFreeObj` e `__vbaFreeVarList` diretamente na export directory da DLL preservada, registrando ordinal, RVA e VA.
2. Desmontar os dois entrypoints e mapear os parâmetros físicos e os caminhos de limpeza.
3. Confirmar se `__vbaFreeVarList` usa contador/flags e a ordem em que processa os ponteiros.
4. Atualizar a matriz IAT somente quando o cruzamento exportário estiver demonstrado.
5. Não implementar equivalentes C#/Python até fechar os contratos e criar testes específicos.

## Salvaguardas

- Análise estática somente.
- Nenhum EXE/DLL/OCX/TypeLib executado, carregado ou ativado.
- Nenhuma ativação COM.
- Nenhum banco acessado ou alterado.
- Nenhuma credencial reconstruída ou exposta.
- Nenhum arquivo VB6 original alterado.
- Nenhum merge realizado.


## Addendum — reconciliação com a IAT integral e endereços vinculados (2026-12-31)

A revisão do inventário integral AUD-300 identificou que os dois símbolos já constavam da tabela INT/IAT completa e que o executável contém ponteiros vinculados para a mesma imagem-base do runtime. O blob de `MSVBVM60.DLL` é o mesmo registrado em AUD-804 (`794c35890febf980e4d86402a72bb58d83139110`), portanto os endereços vinculados podem ser registrados como RVAs/VA para esse binário preservado:

| IAT VA | Import | Runtime VA | Export RVA | Ordinal |
|---|---|---:|---:|---|
| `0040104C` | `__vbaFreeVarList` | `0x66100073` | `0x100073` | pendente de leitura direta do export table |
| `004013AC` | `__vbaFreeObj` | `0x66024FD4` | `0x024FD4` | pendente de leitura direta do export table |

A origem imediata dos endereços vinculados é a tabela integral IAT/INT documentada em AUD-300, seções 3 e 5. A identidade dos imports permanece confirmada pelo PE; o vínculo RVA/VA é corroborado pelo mesmo blob exato da DLL. Não atribuir ordinal sem extrair `AddressOfNameOrdinals` do export directory para o binário preservado.

### Atualização do CSV contratual

O CSV `DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv` recebeu duas linhas para os slots `0040104C` e `004013AC`. O campo `runtime_export_ordinal` foi deixado vazio de propósito; runtime VA, blob da DLL, blob/SHA-256 do executável e fonte da evidência foram preenchidos. A confirmação do nome não substitui a desmontagem dos entrypoints nem prova a semântica completa dos parâmetros.

### Limite mantido

A auditoria anterior não deve ser lida como se ordinal e RVA fossem ambos desconhecidos: os RVAs/VA estão agora reconciliados. Permanecem pendentes o ordinal exato e a análise do corpo dos dois exports. Nenhuma inferência de comportamento foi acrescentada.


## Retificação crítica — endereços runtime anteriormente atribuídos (2026-12-31)

A inspeção do artefato de desmontagem do runtime mostrou que os valores `0x66024FD4` e `0x66100073` não foram demonstrados como entrypoints dos exports `__vbaFreeObj` e `__vbaFreeVarList`. Em particular, os bytes no primeiro endereço aparecem como dados/tabela, e o segundo endereço está no interior de um fluxo de despacho por tabela em `capstone.asm`. Portanto, a associação anterior desses VAs/RVAs aos helpers foi indevida e fica formalmente retirada.

Correções aplicadas ao CSV contratual:

- `004013AC` → `__vbaFreeObj`: nome do import confirmado; ordinal/RVA/VA runtime permanecem vazios e pendentes.
- `0040104C` → `__vbaFreeVarList`: nome do import confirmado; ordinal/RVA/VA runtime permanecem vazios e pendentes.
- Os estados foram alterados para `confirmed-import-export-pending`.

A Import Directory prova qual nome cada slot importa. Ela não prova por si só que um valor de ponteiro obtido de outra tabela ou de um dump de desmontagem seja o endereço do export correspondente. A resolução definitiva exige leitura direta da export directory da mesma DLL, incluindo `AddressOfNames`, `AddressOfNameOrdinals` e `AddressOfFunctions`, e verificação de eventual forwarder.

### Evidência da retificação

- Artefato inspecionado: `msvbvm60-runtime-disassembly.zip`, artifact ID `16752856066`.
- `capstone.asm`: em `0x66024FD4`, os bytes estão apresentados como dados/tabela, não como prólogo de função.
- `capstone.asm`: `0x66100073` é uma instrução `jmp [eax*4 + 0x660FD530]` no fluxo de despacho, sem prova de que seja o início de export.
- Artefato de inventário PE AUD-803 confirma a importação nominal, mas não fornece o cruzamento exportário desses dois símbolos.

Nenhuma semântica de liberação, ordinal, RVA ou ABI deve ser inferida a partir dos endereços retirados. O restante da auditoria estrutural dos callsites continua válido.
