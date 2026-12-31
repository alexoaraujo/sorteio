# AUD-799 — Tratamento de HRESULT/EXCEPINFO e retorno do wrapper LateId — 2026-12-31

## Objetivo

Investigar a rotina de pós-processamento chamada por `66107922` após `IDispatch::Invoke`, distinguir o caminho de sucesso do caminho de erro e determinar como o resultado é entregue ao caller.

## Fontes

- `MSVBVM60.DLL`, Git blob SHA `794c35890febf980e4d86402a72bb58d83139110`.
- Disassembly estático `capstone.asm`, artifact `16752856066`, ZIP SHA-256 `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- `66107922` chama `66107853` após `660D8DBC / IDispatch::Invoke`.
- ABI completo de Invoke: AUD-798.

## 1. Argumentos de 66107853

Caller em `66107922`:

```asm
66107986  push [ebp+0c]       ; DISPID
66107989  lea ecx, [ebp-34]  ; EXCEPINFO local
6610798C  push [ebp+08]       ; objeto IDispatch
6610798F  push ecx
66107990  push eax            ; HRESULT retornado por Invoke
66107991  call 66107853
```

Assim, `66107853` recebe:
- `[ebp+08]`: HRESULT de Invoke;
- `[ebp+0c]`: ponteiro EXCEPINFO;
- `[ebp+10]`: objeto IDispatch;
- `[ebp+14]`: DISPID.

A rotina não recebe pVarResult. O resultado VARIANT é escrito diretamente pelo próprio IDispatch::Invoke no ponteiro pVarResult descrito na AUD-798.

## 2. Inicialização/limpeza do estado de erro VB

Trecho:

```asm
66107853  push ebp
66107854  mov ebp, esp
66107856  push ebx
66107857  push esi
66107858  push edi
66107859  push [6610EE7C]
6610785F  call [660010B8]
66107865  mov ebx, eax
66107867  mov eax, [ebx]
66107869  test eax, eax
6610786B  je 66107876
6610786D  mov ecx, [eax]
6610786F  push eax
66107870  call [ecx+8]
66107873  and dword ptr [ebx], 0
```

A rotina obtém o objeto global de estado de erro por `[6610EE7C]`. Se já houver objeto de erro armazenado em `[ebx]`, chama o slot vtable `+8` (Release) e limpa o campo. Isso é limpeza do estado anterior, não manipulação do VARIANT de resultado.

## 3. Caminho DISP_E_EXCEPTION

```asm
66107876  mov esi, [ebp+08]
66107879  mov edi, 80020009h
6610787E  cmp esi, edi
66107880  jne 6610789C
66107882  mov eax, [ebp+0c]
66107885  cmp dword ptr [eax+8], 0
66107889  je 66107899
6610788B  push eax
6610788C  push edi
6610788D  call 660D8F49
...
66107899  mov esi, [eax+1c]
```

- `0x80020009` é o HRESULT `DISP_E_EXCEPTION`.
- Quando EXCEPINFO contém `bstrDescription` em offset +8, o par HRESULT/EXCEPINFO é encaminhado ao helper de tratamento `660D8F49`.
- Se a descrição estiver vazia, a rotina usa `EXCEPINFO.scode` em offset +0x1C como código de erro subsequente.

## 4. Conversão e registro de HRESULT negativo

```asm
6610789C  test esi, esi
6610789E  jge 661078C1
661078A0  push esi
661078A1  call 660CBDB9
661078A6  cmp eax, 1B8h
661078AB  jne 661078D4
661078AD  push [ebp+10]
661078B0  call 660D8D0B
661078B5  and dword ptr [ebx+4], 0
661078B9  mov [ebx], eax
661078BB  mov eax, [ebp+14]
661078BE  mov [ebx+8], eax
```

- HRESULT negativo é convertido/classificado por `660CBDB9`.
- Um caso especial com código convertido `0x1B8` obtém informação adicional a partir do objeto IDispatch por `660D8D0B`, limpa um campo do estado global, armazena o objeto/descrição obtida e registra o DISPID em `[ebx+8]`.
- Outros erros são convertidos para o espaço de HRESULT VB em `661078D4..661078DF`, e encaminhados ao helper `660D8F49`.
- Para `DISP_E_EXCEPTION`, o scode e a EXCEPINFO também são propagados ao caminho de erro.

Não se atribui nome de API ou texto de mensagem ao retorno de `660D8D0B` sem sua própria análise.

## 5. Caminho de sucesso e entrega do VARIANT

Se o HRESULT não for negativo, a rotina salta para o epílogo sem acionar o processamento de erro. O caminho de sucesso não copia nem converte pVarResult em `66107853`.

O retorno é observado em dois níveis:

1. `IDispatch::Invoke` recebe pVarResult e escreve nele o VARIANT resultante.
2. `66107922` retorna ao wrapper `66108B65`; o wrapper executa `mov eax, [ebp+08]` e retorna esse ponteiro ao caller.

Logo, `__vbaLateIdCallLd` devolve o endereço do local de resultado fornecido pelo caller, não o conteúdo escalar do VARIANT em EAX. A leitura/conversão do VARIANT ocorre em operações subsequentes do código caller.

## 6. Consequência para os 15 Value

Para os 15 callsites:
- pVarResult aponta para o local de frame informado em AUD-797/AUD-798.
- O VARIANT é escrito diretamente pelo IDispatch::Invoke.
- `66107853` trata HRESULT/EXCEPINFO e o estado de erro VB, não converte o valor retornado.
- O helper LateId devolve o próprio ponteiro pVarResult.
- Conversões de valor devem ser procuradas após cada callsite, e não presumidas nesta rotina.

## 7. Próxima etapa — AUD-800

- Seguir, por callsite, o primeiro consumidor do ponteiro pVarResult retornado por `__vbaLateIdCallLd`.
- Identificar o helper que lê/copia o VARIANT e a conversão para o tipo usado no código VB6.
- Correlacionar as conversões com assinaturas de Value nos TypeLibs (TDBNumber/TDBDate/TDBTime/_DSSDBCombo).
- Preservar tratamento de erro e ownership dos VARIANTs sem implementar coerções não comprovadas.

## Salvaguardas

- Somente desmontagem estática e leitura de bytes.
- Nenhum binário executado ou carregado.
- Nenhuma ativação COM ou conexão a banco.
- Nenhuma credencial reconstruída.
- Nenhum merge realizado.

## Conclusão

AUD-799 confirma que `66107853` é o pós-processamento de HRESULT/EXCEPINFO e estado de erro do runtime VB. O VARIANT de resultado é escrito diretamente por Invoke em pVarResult; o wrapper LateId retorna o endereço desse local. A conversão do VARIANT ocorre posteriormente no caller e será investigada em AUD-800.
