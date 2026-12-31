# AUD-798 — Reconstrução de DISPPARAMS e IDispatch::Invoke nos 15 acessos Value — 2026-12-31

## Objetivo

Fechar a reconstrução do ABI do wrapper `__vbaLateIdCallLd` até `IDispatch::Invoke`, incluindo `DISPPARAMS`, `pVarResult`, `EXCEPINFO`, `puArgErr`, LCID e contagem de argumentos.

## Fontes

- Runtime `MSVBVM60.DLL`, Git blob SHA `794c35890febf980e4d86402a72bb58d83139110`.
- Disassembly estático `capstone.asm`, artifact `16752856066`, ZIP SHA-256 `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- Funções: `66108B65` (__vbaLateIdCallLd), `66107922` (preparação/dispatch), `660E42A2` (LCID), `660D8DBC` (IDispatch::Invoke).
- Caller: `PE_MAP_A_3.txt`, blob SHA `9ba3bf684baa6ad6703d36af49556887785a3179`.
- Matriz de 15 DISPIDs e TypeLibs: AUD-797.

## 1. Frame e locais de 66107922

Prólogo e inicialização:

```asm
66107922  push ebp
66107923  mov ebp, esp
66107925  sub esp, 34h
66107928  cmp dword ptr [ebp+08], 0
66107936  push 8
66107938  xor eax, eax
6610793A  pop ecx
6610793B  lea edi, [ebp-34]
6610793E  rep stosd
```

A rotina zera oito DWORDs em `[ebp-34..ebp-15]`, uma região de 32 bytes compatível com a estrutura EXCEPINFO. O frame reserva ainda:
- `[ebp-14..ebp-05]`: 16 bytes de DISPPARAMS.
- `[ebp-04]`: DWORD usado como armazenamento de `puArgErr`.

## 2. Construção dos campos DISPPARAMS

Trecho:

```asm
66107940  mov ax, [ebp+18]
66107944  neg ax
66107947  sbb eax, eax
66107949  and dword ptr [ebp-10], 0
6610794D  and eax, [ebp+14]
66107950  and dword ptr [ebp-08], 0
66107954  mov [ebp-14], eax
66107957  movsx eax, word ptr [ebp+18]
6610795B  mov [ebp-0c], eax
```

Layout de DISPPARAMS (16 bytes):

| Offset | Campo | Construção |
|---:|---|---|
| +0x00 | rgvarg | ponteiro de argumentos quando cArgs não é zero; caso contrário nulo |
| +0x04 | rgdispidNamedArgs | explicitamente zero |
| +0x08 | cArgs | valor sign-extended de `[ebp+18]` |
| +0x0C | cNamedArgs | explicitamente zero |

O argumento `[ebp+18]` de `66107922` vem do quarto argumento do wrapper `__vbaLateIdCallLd`. A pilha caller reconstruída em AUD-797 mostra esse valor como zero em todos os 15 callsites. Portanto, em todos os casos:
- `cArgs = 0`;
- `rgvarg = NULL`;
- `cNamedArgs = 0`;
- `rgdispidNamedArgs = NULL`.

Não existem argumentos posicionais nem nomeados na chamada de Invoke destes 15 acessos Value.

## 3. LCID

A rotina `660E42A2` foi isolada:

```asm
660E42A2  push dword ptr [6610EE7C]
660E42A8  call dword ptr [660010B8]
660E42AE  push eax
660E42AF  call 6600A11F
660E42B4  test eax, eax
660E42B6  je 660E42BC
660E42B8  mov eax, [eax+44]
660E42BB  ret
660E42BC  mov eax, 409h
660E42C1  ret
```

O LCID é lido de um objeto global `[0x6610EE7C]`, através do helper de acesso ao objeto, usando o campo `+0x44`; se a consulta não retorna objeto, usa `0x409`. A auditoria não atribui o valor efetivo do LCID em runtime porque o executável não foi executado.

## 4. Montagem da chamada IDispatch::Invoke

A sequência em `66107922` prepara os ponteiros locais e obtém LCID:

```asm
6610795E  lea eax, [ebp-04]
66107961  push eax
66107962  lea eax, [ebp-34]
66107965  push eax
66107966  lea eax, [ebp-14]
66107969  push [ebp+1c]
6610796C  push eax
6610796D  push [ebp+10]
66107970  call 660E42A2
66107975  push eax
66107976  push 6601AB38
6610797B  push [ebp+0c]
6610797E  push [ebp+08]
66107981  call 660D8DBC
```

Como `660E42A2` retorna sem cleanup dos cinco argumentos preparados antes dele, estes permanecem na pilha e completam os nove parâmetros de Invoke quando os quatro últimos são empilhados.

Mapeamento:

| IDispatch::Invoke parâmetro | Origem |
|---|---|
| this | `[ebp+08]` de 66107922 — objeto recebido do ObjSet |
| dispidMember | `[ebp+0c]` — terceiro argumento do wrapper LateId |
| riid | `6601AB38` — 16 bytes zero, IID_NULL |
| lcid | retorno de `660E42A2` |
| wFlags | `[ebp+10]` — literal 3 |
| pDispParams | `&[ebp-14]` |
| pVarResult | `[ebp+1c]` — primeiro argumento do wrapper LateId |
| pExcepInfo | `&[ebp-34]` |
| puArgErr | `&[ebp-04]` |

A chamada `660D8DBC` faz o indirect call `[ecx+0x18]`, o slot IDispatch::Invoke. A ordem e os nove argumentos correspondem ao ABI confirmado em AUD-790.

## 5. Resultado para os 15 callsites

Combinando AUD-797 e esta análise:

- Objeto `this`: ponteiro retornado pela chamada virtual do controle, atribuído ao local temporário por `__vbaObjSet`.
- DISPID: 0 para os 12 TDBNumber/TDBDate/TDBTime; 0x2E para os 3 _DSSDBCombo.
- Membro: Value nos 15 casos, confirmado pelos TypeLibs.
- wFlags: 3 (DISPATCH_METHOD | DISPATCH_PROPERTYGET).
- cArgs: 0 nos 15 casos.
- rgvarg: NULL nos 15 casos.
- cNamedArgs: 0 e rgdispidNamedArgs NULL.
- pVarResult: primeiro argumento LateId, local no frame caller ([ebp-58] ou [ebp-78], conforme o bloco).
- pExcepInfo: estrutura local zero-inicializada.
- puArgErr: DWORD local.
- LCID: campo global +0x44 ou fallback 0x409.

## 6. O que está confirmado e o que permanece pendente

**Confirmado estaticamente:** estrutura DISPPARAMS, cArgs=0, ponteiros nulos para vetores de argumentos, flags, LCID source/fallback, IID_NULL, pVarResult, EXCEPINFO e puArgErr.

**Pendente:** valor efetivo do LCID em execução; HRESULT real de cada Invoke; conteúdo final de cada VARIANT resultante; identidade de objeto runtime e eventuais conversões aplicadas pelo wrapper de saída. Não executar o programa para preencher essas lacunas.

## 7. Próxima etapa — AUD-799

- Recuperar o pós-processamento de retorno em `66107853`.
- Determinar como HRESULT, VARIANT e EXCEPINFO são tratados e transferidos ao local `pVarResult`.
- Correlacionar o tipo de VARIANT de retorno com as assinaturas TypeLib de Value (TDBNumber/TDBDate/TDBTime e _DSSDBCombo).
- Atualizar os adaptadores C# e Python somente com conversões comprovadas.

## Salvaguardas

- Análise estática; nenhum binário executado ou carregado.
- Nenhuma ativação COM, banco ou escrita.
- Nenhuma credencial reconstruída.
- Nenhum merge realizado.

## Conclusão

AUD-798 fecha a estrutura da invocação: os 15 acessos são IDispatch::Invoke para Value, sem argumentos, com DISPPARAMS vazio, wFlags 3, LCID obtido do estado global/fallback, IID_NULL e buffers locais para resultado/EXCEPINFO/puArgErr. O valor retornado e o pós-processamento ainda exigem AUD-799.


## 8. Integração dos contratos e CI final

Os modelos C# e Python agora registram explicitamente a estrutura de chamada vazia:

- C#: `Vb6ControlValueContract` inclui `ArgumentCount=0`, `ArgumentVectorPresent=false`, `NamedArgumentCount=0`, `NamedArgumentVectorPresent=false` e a origem do LCID.
- Python: `ControlValueContract` registra os mesmos campos e `validate_control_value_contracts()` rejeita qualquer divergência.
- Testes Python incluem a verificação de DISPPARAMS vazio nos 15 contratos.

Run GitHub Actions `52963580046`, commit `2685a3f1efac81856d74c3ff1d4174f6a11ad737`: completed/success, job `parser-tests` success.

- Testes focados PE: 2/2 PASS.
- Testes Python control-value: 4/4 PASS.
- Build C# .NET 8: Build succeeded.
- Testes TypeLib focados: 10/10 PASS.
- Suite completa `tools/tests`: 27/27 PASS.
- IAT PE: 237 imports, 3 endereços exigidos resolvidos.
- TypeLib: 4 OCXs, 223 TypeInfos, 930 funções, 988 variáveis.
- Artifact ID `18329341297`, 82.715 bytes.
