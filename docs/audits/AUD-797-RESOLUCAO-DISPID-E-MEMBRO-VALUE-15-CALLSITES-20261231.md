# AUD-797 — Resolução do DISPID e membro Value nos 15 callsites LateId — 2026-12-31

## Objetivo

Reavaliar a pilha de `cmdProcessar_UnknownEvent_9`, demonstrar como os valores empilhados antes das chamadas virtuais chegam ao wrapper `__vbaLateIdCallLd`, e correlacionar o DISPID efetivo com os TypeLibs originais.

## Fontes primárias

### Executável e PE map
- `Sorteio/Sorteio.exe`, Git blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`, 909.312 bytes.
- `PE_MAP_A_3.txt`, blob SHA `9ba3bf684baa6ad6703d36af49556887785a3179`.
- IAT `004010FC=__vbaObjSet`, `004011D4=__vbaLateIdCallLd`: AUD-795.

### Runtime
- `MSVBVM60.DLL`, blob SHA `794c35890febf980e4d86402a72bb58d83139110`.
- Runtime disassembly: Actions run `49289183316`, artifact `16752856066`, ZIP SHA-256 `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- Export `__vbaLateIdCallLd` em `66108B65`; helper interno `66107922`; `IDispatch::Invoke` wrapper `660D8DBC`.

### TypeLibs
- Artifact do run verde `52962449876`, artifact ID `18329355965`.
- `typelib-inventory/typelib-members.csv`, SHA-256 `10205b565d61767cb46ec8ab32778104323f924d7affdb0058d12489cb20cbbb`.
- TypeLibs lidos em bytes-only a partir dos quatro OCXs; parser e suite geral validados no mesmo run.

## 1. Argumentos do wrapper LateId

O wrapper runtime `66108B65` lê os argumentos no frame e faz:

```asm
66108B65  push ebp
66108B66  mov ebp, esp
66108B68  push [ebp+08]
66108B6B  lea eax, [ebp+18]
66108B6E  push [ebp+14]
66108B71  push eax
66108B72  push 3
66108B74  push [ebp+10]
66108B77  push [ebp+0c]
66108B7A  call 66107922
66108B7F  mov eax, [ebp+08]
66108B82  pop ebp
66108B83  ret
```

Logo, o terceiro argumento do wrapper, `[ebp+10]`, é encaminhado como segundo argumento de `66107922`. O literal `3` é encaminhado como terceiro argumento e corresponde a `wFlags = DISPATCH_METHOD | DISPATCH_PROPERTYGET` no caminho de Invoke previamente mapeado.

## 2. O DISPID chega diretamente a IDispatch::Invoke

Em `66107922`, a sequência de preparação culmina em:

```asm
66107975  push eax
66107976  push 6601AB38
6610797B  push [ebp+0c]
6610797E  push [ebp+08]
66107981  call 660D8DBC
```

A rotina `660D8DBC` faz a chamada pelo slot `[ecx+0x18]`, isto é, `IDispatch::Invoke`, com o ABI de nove argumentos já descrito na AUD-790. O valor `[ebp+0c]` de `66107922` ocupa o segundo argumento de Invoke: **DISPID**. Portanto:

`LateId wrapper arg3 → 66107922 arg2 → IDispatch::Invoke(DISPID)`.

O quarto argumento do wrapper também é encaminhado ao helper, mas esta auditoria não atribui a ele semântica adicional.

## 3. Reconstrução da pilha do caller

Nos 15 blocos, antes da chamada virtual do controle, o caller prepara dois DWORDs (na maioria dos casos `0, 0`; nos combos `0, 0x2E`) e depois empilha separadamente o ponteiro do controle para a chamada virtual.

Após a chamada virtual:
1. EAX contém o ponteiro retornado pelo método virtual.
2. `__vbaObjSet` recebe o ponteiro e o endereço do local de destino; seu wrapper termina com `ret 8`, removendo seus dois argumentos.
3. O valor retornado por `__vbaObjSet` é empilhado, seguido pelo endereço do local passado como primeiro argumento do LateId.
4. `__vbaLateIdCallLd` termina com `ret` sem cleanup imediato; o caller executa `add esp, 0x10`.

O cleanup de 16 bytes corresponde aos dois DWORDs previamente preparados mais os dois argumentos explícitos do LateId. Os argumentos de `__vbaObjSet` já foram limpos por `ret 8`. Assim, os dois valores preparados antes da chamada virtual permanecem na pilha e ocupam, respectivamente, os argumentos terceiro e quarto do wrapper LateId.

Esta reconciliação do ESP corrige a interpretação anterior que associava automaticamente os imediatos à chamada virtual. O argumento terceiro do LateId é o DISPID encaminhado a Invoke.

## 4. Correlação de DISPID com os TypeLibs

O inventário TypeLib confirma:

| Controle/TypeLib | Interface | Membro | DISPID | Tipo no TypeLib |
|---|---|---|---:|---|
| TDBNumber | ITDBNumber | Value | 0x0000 | FUNCTION / PROPERTYGET |
| TDBDate | ITDBDate | Value | 0x0000 | FUNCTION / PROPERTYGET |
| TDBTime | ITDBTime | Value | 0x0000 | FUNCTION / PROPERTYGET |
| DataWidgets | _DSSDBCombo | Value | 0x002E | VARIABLE / VARKIND 3 / VARIANT |

IIDs:
- ITDBNumber: `49CBFCC1-1337-11D2-9BBF-00A024695830`.
- ITDBDate: `A49CE0E2-C0F9-11D2-B0EA-00A024695830`.
- ITDBTime: `66A5AC42-25A9-11D2-9BBF-00A024695830`.
- _DSSDBCombo: `4A4AA698-3E6F-11D2-822F-00104B9E07A1`.

Para TDBNumber, TDBDate e TDBTime, o CSV TypeLib registra `Value` como FUNCTION com `INVOKEKIND=PROPERTYGET`, DISPID zero. Para _DSSDBCombo, registra `Value` como variável de dispatch, DISPID `0x2E`, VARTYPE VARIANT e VARKIND 3.

## 5. Matriz completa dos 15 callsites

| Controle | Callsite LateId | DISPID entregue a Invoke | Membro TypeLib |
|---|---:|---:|---|
| txtDt_Inicio | 00494E79 | 0x0000 | ITDBDate.Value |
| txtHr_Inicio | 00494EB8 | 0x0000 | ITDBTime.Value |
| txtDt_Fim | 00494F48 | 0x0000 | ITDBDate.Value |
| txtHr_Fim | 00494F87 | 0x0000 | ITDBTime.Value |
| cboTipoRodada | 004950B0 | 0x002E | _DSSDBCombo.Value |
| txtVl_Cartela | 004950EF | 0x0000 | ITDBNumber.Value |
| txtVl_Cartela | 00495852 | 0x0000 | ITDBNumber.Value |
| txtVl_Serie | 00495954 | 0x0000 | ITDBNumber.Value |
| txtVl_Linha | 00495A56 | 0x0000 | ITDBNumber.Value |
| txtVl_Bingo | 00495B58 | 0x0000 | ITDBNumber.Value |
| txtQt_BolaMaxima | 00495C5A | 0x0000 | ITDBNumber.Value |
| cboTipoSerie | 00495D5C | 0x002E | _DSSDBCombo.Value |
| txtQt_CartJogador | 00495E5E | 0x0000 | ITDBNumber.Value |
| cboTipoRodada | 00495F60 | 0x002E | _DSSDBCombo.Value |
| txtIntervalo | 00496304 | 0x0000 | ITDBNumber.Value |

A matriz CSV completa foi registrada em `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_CMDPROCESSAR_LATEID_VALUE_CORRELACAO.csv`.

## 6. Limites sobre invkind e wFlags

- O wrapper envia `wFlags=3`, combinação de `DISPATCH_METHOD | DISPATCH_PROPERTYGET`.
- Para ITDBNumber/ITDBDate/ITDBTime, o TypeLib define diretamente Value como PROPERTYGET.
- Para _DSSDBCombo, o TypeLib registra Value como variável de dispatch (VARKIND 3), não como FUNCDESC com invkind. A combinação de flags é preservada como evidência do runtime.
- O nome do membro e o DISPID estão confirmados para os 15 callsites. Não se deve reduzir o valor literal `3` a PROPERTYGET isolado quando o runtime efetivamente combina dois flags.

## 7. Correções às auditorias anteriores

AUD-788/AUD-792 registraram como hipótese que `0x2E` e os zeros anteriores pertenciam à chamada virtual. A reconciliação de stack desta auditoria mostra que esses valores sobrevivem como argumentos terceiro/quarto de `__vbaLateIdCallLd`; o terceiro é encaminhado diretamente como DISPID a `IDispatch::Invoke`.

A coincidência com `_DSSDBCombo.Value` (DISPID `0x2E`) e com os três TypeLibs TDB (Value DISPID zero) fecha a correlação. As conclusões anteriores ficam supersedidas por esta análise de pilha e TypeLib.

## 8. Próxima etapa — AUD-798

- Recuperar a identidade/IID efetiva do objeto retornado pelos slots virtuais e recebido por `__vbaObjSet`.
- Validar se os objetos dos TDB controls expõem diretamente as interfaces TypeLib listadas ou se a chamada ocorre por IDispatch.
- Reconstruir os parâmetros de DISPPARAMS e o resultado de Invoke, por controle.
- Integrar a semântica Value aos modelos de controles C# e Python sem inventar conversões de tipos que ainda não estejam demonstradas.

## Salvaguardas

- Somente análise estática de bytes, PE map, runtime disassembly e TypeLib extraída em bytes-only.
- Nenhum EXE/DLL/OCX executado ou carregado.
- Nenhuma conexão ou escrita em banco.
- Nenhuma credencial reconstruída.
- Nenhum merge realizado.

## Conclusão

A correlação agora é 15/15: os callsites LateId invocam o membro `Value`; os 12 controles TDB usam DISPID 0 e os três combos usam DISPID 0x2E. O nome Value é corroborado pelos TypeLibs originais e o DISPID é passado diretamente ao segundo argumento de `IDispatch::Invoke`. O runtime usa `wFlags=3`, preservado sem simplificação indevida.


## 9. Integração nos modelos C# e Python

A matriz confirmada foi incorporada aos projetos de reconstrução sem ativar COM:

- C#: `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Interop/Vb6ControlValueContracts.cs`, catálogo imutável dos 15 callsites com slot, TypeLib, IID, DISPID, membro e flags runtime.
- Python: `reconstruction/sorteio_python/src/sorteio_frame_4d0750/control_value_contracts.py`, dataclass imutável, lookup por VA e validação da cardinalidade/distribuição dos DISPIDs.
- Testes Python: `reconstruction/sorteio_python/tests/test_control_value_contracts.py`, cobertura dos 15 VAs, 3 combos com DISPID 0x2E, 12 TDB com DISPID 0 e rejeição de VA desconhecida.
- Workflow passou a compilar/testar os novos contratos Python e a construir o projeto C# em .NET 8. O resultado desse run de integração precisa ser lido antes de declarar build/test verde.


## 10. CI integrada C#/Python e parser — resultado final

Run GitHub Actions `52963329638`, commit `6201f2f157a935259014ba08c53d4e214e90126c`: completed/success, job `parser-tests` success.

- Python control-value contract tests: 4/4 PASS.
- Build C# .NET 8: `Build succeeded.`
- PE import parser tests: 2/2 PASS.
- TypeLib parser focused tests: 10/10 PASS.
- Suite completa `tools/tests`: 27/27 PASS.
- PE `Sorteio.exe`: 237 imports, os três IATs validados.
- OCXs: 4 binários, 223 TypeInfos, 930 funções e 988 variáveis, contagens declaradas/extraídas aprovadas.
- Artifact ID `18328563057`, 82.715 bytes.

Houve um run intermediário `52963269693` que falhou por um erro no construtor das linhas da dataclass Python (o rótulo de tipo TypeLib estava ocupando o campo `member`). O construtor foi corrigido para preservar `member="Value"`; o run `52963329638` validou Python e C# integralmente.


## Aditivo de DISPPARAMS — AUD-798

O quarto argumento do wrapper LateId é cArgs. A rotina interna cria DISPPARAMS com rgvarg nulo quando cArgs=0, rgdispidNamedArgs=0 e cNamedArgs=0. A pilha dos 15 callsites fornece cArgs=0 em todos. Assim, a identificação Value/DISPID agora está acompanhada da confirmação de que nenhuma das 15 chamadas fornece argumentos posicionais ou nomeados. O mapa completo de Invoke consta na AUD-798.
