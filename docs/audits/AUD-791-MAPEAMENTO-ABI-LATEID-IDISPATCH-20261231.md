# AUD-791 — Mapeamento dos parâmetros LateId para IDispatch::Invoke — 2026-12-31

## Objetivo

Prosseguir AUD-790 e reconstruir a passagem de parâmetros de `66108B65` (`__vbaLateIdCallLd`) por `66107922` até `660D8DBC` (`IDispatch::Invoke`), separando campos comprovados de semântica ainda pendente.

## Fontes

- Artifact histórico `recovery-MSVBVM60-DLL-disassembly`, ID `16752856066`, run `49289183316`.
- SHA-256 do ZIP: `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- Arquivo interno `capstone.asm`.
- Trechos em `66108B65`, `66107922`, `660D8DBC` e `6601AB38`.

## 1. Encadeamento de parâmetros

O wrapper `66108B65` empilha, para `66107922`, os seguintes valores em ordem inversa de chamada:
- `[ebp+08]` do wrapper;
- `[ebp+14]` do wrapper;
- endereço `[ebp+18]` do wrapper;
- literal `3`;
- `[ebp+10]` do wrapper;
- `[ebp+0c]` do wrapper.

Consequentemente, no frame de `66107922`:
- `[ebp+08]` = parâmetro `[ebp+0c]` do wrapper;
- `[ebp+0c]` = parâmetro `[ebp+10]` do wrapper;
- `[ebp+10]` = literal `3`;
- `[ebp+14]` = endereço da área variável iniciada em `[ebp+18]` do wrapper;
- `[ebp+18]` = parâmetro `[ebp+14]` do wrapper;
- `[ebp+1c]` = parâmetro `[ebp+08]` do wrapper.

Essa correspondência é puramente posicional e deriva dos pushes e do prólogo; não atribui ainda nomes semânticos aos parâmetros originais.

## 2. Argumentos montados para 660D8DBC

A sequência em `66107922` prepara cinco valores antes da chamada a `660E42A2`, que não limpa a pilha no retorno, e depois empilha mais quatro valores antes de chamar `660D8DBC`. A pilha resultante contém os nove parâmetros esperados pela rotina de dispatch.

Na chamada a `660D8DBC`, a correspondência posicional observada é:

| Parâmetro de 660D8DBC | Origem em 66107922 | ABI IDispatch::Invoke |
|---|---|---|
| `[ebp+08]` | `[ebp+08]` | `this` |
| `[ebp+0c]` | `[ebp+0c]` | `DISPID` |
| `[ebp+10]` | constante `6601AB38` | `REFIID` |
| `[ebp+14]` | retorno de `660E42A2` | `LCID` |
| `[ebp+18]` | `[ebp+10]` | `wFlags` |
| `[ebp+1c]` | local de 16 bytes iniciado em `[ebp-14]` | `DISPPARAMS*` |
| `[ebp+20]` | `[ebp+1c]` | `pVarResult` |
| `[ebp+24]` | local de 16 bytes iniciado em `[ebp-34]` | `pExcepInfo` |
| `[ebp+28]` | local em `[ebp-04]` | `puArgErr` |

A chamada auxiliar `660E42A2` consulta o objeto global apontado por `[0x6610EE7C]` e, se disponível, retorna o DWORD em `[objeto+0x44]`; caso contrário retorna `0x409`. Na posição ABI identificada, esse retorno é o LCID entregue ao Invoke. A identidade funcional do objeto global não foi inferida.

## 3. RIID constante

O endereço `6601AB38` aponta para 16 bytes zerados no disassembly:
- `6601AB38` a `6601AB47`: oito words consecutivos `0000`.

Isso é consistente com o GUID nulo (`IID_NULL`) usado como REFIID em chamadas `IDispatch::Invoke`. A identificação decorre do conteúdo de 16 bytes e da posição do argumento no contrato Invoke; não é uma associação baseada apenas no nome da constante.

## 4. wFlags

O valor passado pelo wrapper a `66107922` é o literal `3`, e `66107922` o encaminha na posição `[ebp+18]) de `660D8DBC`, correspondente a `wFlags`.

Pelos valores padrão da interface Automation:
- `DISPATCH_METHOD = 0x1`;
- `DISPATCH_PROPERTYGET = 0x2`;
- `3 = DISPATCH_METHOD | DISPATCH_PROPERTYGET`.

**Consequência:** a flag não distingue sozinha chamada de método de leitura de propriedade. Não é correto classificar automaticamente os 15 callsites como `PROPERTYGET`; a combinação aceita os dois modos.

## 5. Estrutura DISPPARAMS

A rotina `66107922` zera 0x34 bytes de locais e prepara uma estrutura de 16 bytes iniciada em `[ebp-14]`, passada como `DISPPARAMS*`. O layout ABI de `DISPPARAMS` é:

1. `rgvarg`;
2. `rgdispidNamedArgs`;
3. `cArgs`;
4. `cNamedArgs`.

A rotina inicializa os quatro DWORDs e deriva o primeiro e o terceiro de seus parâmetros de entrada; os campos segundo e quarto permanecem zerados no caminho inspecionado. A lógica condicional do ponteiro e o significado completo do parâmetro de contagem devem ser acompanhados por callsite antes de classificar a quantidade/ordem dos argumentos variáveis.

## 6. Conclusões atualizadas

**Confirmado:**
- A cadeia `__vbaLateIdCallLd` → `66107922` → `660D8DBC` chega a `IDispatch::Invoke`.
- O objeto IDispatch é o primeiro parâmetro de `660D8DBC`.
- O DISPID é o segundo parâmetro de `660D8DBC), originado do segundo argumento de `66107922` e do parâmetro `[ebp+10]` do wrapper.
- O RIID é o GUID nulo apontado por `6601AB38).
- O LCID é o retorno de `660E42A2`, com fallback `0x409`.
- `wFlags=3), isto é, METHOD | PROPERTYGET.
- O resultado, EXCEPINFO, puArgErr e DISPPARAMS são passados por endereços distintos, conforme a tabela.

**Ainda pendente:**
- Resolver o valor efetivo do DISPID em cada um dos 15 callsites.
- Resolver o objeto IDispatch concreto de cada chamada, sem inferir só pelo slot de controle.
- Determinar `cArgs` e o conteúdo/ordem de `rgvarg` em cada chamada.
- Distinguir METHOD de PROPERTYGET quando o helper usa `wFlags=3).
- Correlacionar os parâmetros dos callsites nativos de `cmdProcessar` com os argumentos do wrapper.

## 7. Próxima etapa — AUD-792

1. Aplicar a correspondência posicional ao PE Map em cada um dos 15 callsites de `cmdProcessar`.
2. Rastrear o segundo argumento efetivo do wrapper até o DISPID e o primeiro até o objeto IDispatch.
3. Decodificar o parâmetro de contagem e o vetor `rgvarg`, preservando a ordem COM reversa.
4. Investigar se existem outros wrappers que usem `wFlags=2` ou `wFlags=1`, para comparar os contratos sem generalizar indevidamente.
5. Atualizar a matriz de getters somente com os callsites cuja cadeia completa esteja demonstrada.

## Salvaguardas

- Análise somente de desmontagem estática.
- Nenhum EXE/DLL/OCX/TypeLib foi carregado ou executado.
- Nenhuma ativação COM ou conexão de banco foi realizada.
- Nenhuma credencial foi consultada ou exposta.
- Nenhum merge foi realizado.
- Nenhum membro de controle foi inventado.

## Conclusão

A cadeia LateId agora tem uma correspondência ABI explícita até os parâmetros de `IDispatch::Invoke`. O helper usa `IID_NULL`, obtém o LCID de uma rotina auxiliar e passa `wFlags=3`, combinação METHOD | PROPERTYGET. Isso explica por que o helper, isoladamente, não comprova um getter puro. O DISPID e os argumentos reais ainda precisam ser extraídos de cada callsite de `cmdProcessar`.


## Aditivo de confirmação parcial — AUD-797

A reconstrução da pilha dos 15 callsites confirmou que o terceiro argumento do wrapper `__vbaLateIdCallLd` é o DISPID: o wrapper o encaminha como segundo argumento de `66107922`, e esta rotina empilha `[ebp+0c]` como segundo argumento de `660D8DBC / IDispatch::Invoke`. O literal `3` permanece `wFlags = DISPATCH_METHOD | DISPATCH_PROPERTYGET`. Os DISPIDs dos 15 callsites foram correlacionados com os TypeLibs em AUD-797. A montagem completa de todos os campos de DISPPARAMS e a identidade exata do objeto receptor continuam a ser investigadas; não promover os campos locais a semântica sem rastrear o helper `660E42A2`.


## Aditivo de ABI completo — AUD-798

A leitura de `66107922` fechou o mapeamento dos nove argumentos de IDispatch::Invoke:

- this = objeto recebido em `[ebp+08]`;
- DISPID = `[ebp+0c]`, proveniente do terceiro argumento do wrapper LateId;
- riid = IID_NULL (`6601AB38`);
- LCID = retorno de `660E42A2` (campo global `+0x44` ou fallback `0x409`);
- wFlags = 3;
- pDispParams = `&[ebp-14]`;
- pVarResult = `[ebp+1c]`;
- pExcepInfo = `&[ebp-34]`;
- puArgErr = `&[ebp-04]`.

DISPPARAMS ocupa 16 bytes. O quarto argumento do wrapper LateId é copiado para cArgs e, se não zero, habilita rgvarg. Nos 15 callsites é zero; portanto cArgs=0, rgvarg=NULL, cNamedArgs=0 e rgdispidNamedArgs=NULL. EXCEPINFO é zero-inicializada em 32 bytes. Ver AUD-798 para a prova por instruções.
