# REV27 — desmontagem do caminho IClassFactory2 e argumentos de CreateInstanceLic

Data: 2026-12-17  
Escopo: leitura estática do PE original `decompiler/sorteio_original/MSVBVM60.DLL`; nenhum binário foi executado, nenhum COM foi ativado e nenhuma conexão SQL foi tentada.

## Proveniência e método

- Arquivo: `decompiler/sorteio_original/MSVBVM60.DLL`
- Git blob: `794c35890febf980e4d86402a72bb58d83139110`
- Tamanho decodificado: 1.386.496 bytes.
- ImageBase: `0x66000000`.
- Seções PE mapeadas pelo cabeçalho; conversão RVA/raw conferida antes de ler os bytes.
- As instruções abaixo foram extraídas dos bytes do próprio blob, não de uma execução.

## 1. Ramo de ativação e QueryInterface

No dispatcher `0x660E3763`, o caminho do descriptor ADO `0x00419654` alcança o ramo em `0x660E3A5F`.

A sequência observada é:

1. `CoGetClassObject` em IAT `0x6600195C`, com CLSID pointer em `[EBX+4]`, `dwClsContext=5`, `pServerInfo=NULL`, IID `IID_IClassFactory` (`00000001-0000-0000-C000-000000000046`) e endereço local de saída.
2. O HRESULT retornado é salvo em `[EBP-4]` e comparado com zero; o ramo de erro retorna ao caminho de falha.
3. O ponteiro da factory é usado para `QueryInterface`, com IID em `0x660307C0`, resolvido como `IID_IClassFactory2` (`B196B28F-BAB4-101A-B69C-00AA00341D07`).
4. O HRESULT de QI também é guardado e verificado.
5. O ponteiro da factory original recebe chamada no slot `+8` (IUnknown::Release) após o QI.

Isso confirma o Release da referência original da factory nesse caminho linear após QI. Os ramos de falha e o balanceamento de referências da interface IClassFactory2 ainda exigem rastreamento integral.

## 2. Chamada CreateInstanceLic e estado dos argumentos

Depois de obter a interface IClassFactory2, o código chama o slot `+0x1C`, compatível com `IClassFactory2::CreateInstanceLic`.

Trecho de bytes em torno da chamada, VA aproximada `0x660E3AB0`:

```asm
push esi
push [ebp-0Ch]
push [ebx+08h]
push edi
push edi
push eax
call [ecx+1Ch]
```

Fatos diretos:

- `EDI` é zerado no prólogo do dispatcher (`xor edi,edi`), portanto os dois argumentos alimentados por `EDI` são NULL.
- `EBX` é usado no mesmo ramo para obter o CLSID por `[EBX+4]`; a estrutura é coerente com o descriptor passado ao dispatcher.
- O campo `[EBX+8]` corresponde, no descriptor conhecido `0x00419654`, ao ponteiro para o IID `_Connection` em `0x00418EB4`.
- O campo `[EBX+0C]` aponta para o bloco de metadados `0x00418E94`. O código lê o primeiro DWORD desse bloco, soma quatro ao ponteiro, desloca o comprimento à direita uma posição, chama OLEAUT32 IAT `0x66001A08` (ordinal 4) e grava o resultado em `[EBP-0Ch]`.
- No bloco conhecido em `0x00418E94`, o primeiro DWORD é zero e o DWORD seguinte é `0x16`; a sequência, portanto, não deve ser descrita simplificadamente como uma extração comprovada da chave de licença.

### Anomalia que permanece aberta

A sequência de pushes, interpretada pela assinatura documentada de `CreateInstanceLic(pUnkOuter,pUnkReserved,bstrKey,riid,ppvObj)`, aparenta colocar:

- `pUnkOuter = NULL`
- `pUnkReserved = NULL`
- `bstrKey = [EBX+8]`
- `riid = [EBP-0Ch]`
- `ppvObj = ESI`

Mas o descriptor conhecido coloca em `[EBX+8]` um ponteiro para IID `_Connection`, enquanto `[EBP-0Ch]` recebe o retorno de uma chamada OLEAUT32 ordinal 4 baseada no bloco de metadados. Essa correspondência não permite, por si só, afirmar que o argumento BSTR seja uma chave de licença válida nem que o IID final esteja corretamente formado. É necessário confirmar a convenção efetiva do stub VB6, a identidade exata do alvo IAT ordinal 4 e os valores dos registradores/estrutura no início do dispatcher antes de rotular semanticamente os cinco argumentos.

**Não foi extraída nem publicada nenhuma chave de licença.** Não há conclusão de que a ativação licenciada tenha sucesso.

## 3. HRESULT e Release

- O HRESULT de `CoGetClassObject` é testado.
- O HRESULT de `QueryInterface(IClassFactory2)` é testado.
- Após QI, a factory original é liberada pelo slot `+8`.
- O HRESULT de `CreateInstanceLic` é armazenado em `[EBP-4]` e testado antes do caminho subsequente.
- A interface IClassFactory2 é liberada em uma chamada posterior ao slot `+8` no caminho linear examinado.
- Ainda não estão fechados todos os ramos de falha, nem o destino/ownership do objeto retornado por `ESI`.

## 4. Helper `0x660D8F9A)

A leitura do início de `0x660D8F9A` mostra manipulação de estruturas locais, validações de campos, chamadas auxiliares e limpeza de temporários. Não é seguro classificá-lo como o destrutor do objeto global ADO. O helper recebe parâmetros de `__vbaNew2` e participa do retorno do dispatcher; a propriedade do objeto final e o cleanup global `0x004DC0A8` continuam separados e não demonstrados.

## 5. Estado atualizado

| Questão | Estado |
|---|---|
| CLSID ADO Connection no descriptor | Confirmado em REV23/REV25 |
| CoGetClassObject com IID_IClassFactory | Confirmado |
| QI para IID_IClassFactory2 | Confirmado |
| Chamada ao slot CreateInstanceLic | Confirmado |
| EDI = NULL nos dois argumentos correspondentes | Confirmado pelo prólogo |
| Factory original Release após QI | Confirmado no caminho linear |
| HRESULTs CoGetClassObject/QI/CreateInstanceLic | Testes observados |
| Semântica de bstrKey e riid final | **Pendente — anomalia de ordem/campos** |
| Release em todos os caminhos de erro | Pendente |
| Ownership do objeto retornado / global 0x004DC0A8 | Pendente |
| Equivalência com DataEnvironment conBingo | Pendente |

## Próximas ações P0

1. Decodificar integralmente a tabela de imports OLEAUT32 e confirmar o nome do ordinal 4 para esta versão exata da DLL.
2. Reconstruir o prólogo completo do dispatcher e provar a origem de EBX, ESI e dos locais antes da chamada licenciada.
3. Mapear todos os destinos dos branches de HRESULT e os Releases em cada saída.
4. Seguir o objeto escrito no endereço apontado por ESI até o chamador `__vbaNew2` e o global `0x004DC0A8`.
5. Só então comparar a instância do Main com `envJogoBingo.Connections(0)`.

Nenhum valor de credencial ou chave foi recuperado. Nenhuma execução de produção, ativação COM, alteração de Registro ou operação SQL foi realizada.


## Aditivo REV27.1 — ordinal OLEAUT32 resolvido por export table

A dependência foi confirmada contra o próprio binário versionado:

- `decompiler/sorteio_original/OLEAUT32.DLL`
- blob `32fea239ac0fdd4cad7d8b8f344da42b77fecfad`
- PE ImageBase `0x65340000`
- tabela de exports: ordinal base 1; nome associado ao ordinal 4 = `SysAllocStringLen`.

Consequência para a sequência em `0x660E3A9A–0x660E3AB5`:

- O código chama efetivamente `SysAllocStringLen`, passando como origem o endereço `[EBX+0C]+4` e comprimento calculado como `DWORD([EBX+0C]) / 2`.
- No bloco estático `0x00418E94`, o DWORD inicial é zero; portanto, para esse descriptor, o comprimento fornecido é zero e a rotina produz um BSTR vazio (assumindo o comportamento documentado da API).
- O resultado é armazenado em `[EBP-0Ch]` e depois participa da chamada `CreateInstanceLic`.
- A anomalia fica mais precisa: no layout e nos valores estáticos conhecidos, `[EBX+8]` aponta ao IID `_Connection`, enquanto o outro argumento é um BSTR vazio. Pela ordem de parâmetros da assinatura padrão de `CreateInstanceLic`, isso não fornece uma identificação plausível de chave BSTR e IID de saída. Não corrigir a interpretação por suposição: a origem real de EBX/estrutura em runtime e a convenção do stub precisam ser reconstruídas integralmente.

O resultado reforça que não se pode afirmar que a chave de licença foi recuperada nem que o objeto ADO foi criado com sucesso. Nenhum segredo foi extraído.


## Correção REV28 — condição do ramo e receptor da chamada indireta

A leitura byte a byte do trecho `0x660E3AA0–0x660E3AD3` exige qualificar a conclusão anterior sobre a execução de `CreateInstanceLic`.

### 1. O JZ testa o retorno da alocação BSTR

Sequência efetiva:

```asm
mov eax, [ebx+0Ch]
mov ecx, [eax]
add eax, 4
shr ecx, 1
push ecx
push eax
call [SysAllocStringLen]
mov [ebp-0Ch], eax
cmp eax, edi
mov eax, [ebx+0Ch]
mov ecx, [eax]
jz  <ramo de saída>
```

O `JZ` usa as flags do `CMP EAX, EDI`, com `EDI=0` no prólogo. Portanto, ele desvia quando o retorno de `SysAllocStringLen` é NULL. Não testa diretamente o primeiro DWORD do bloco de metadados.

### 2. Implementação de SysAllocStringLen examinada

A export table da OLEAUT32 do repositório identifica ordinal 4 como `SysAllocStringLen`. A entrada estática em `0x65341449` calcula o tamanho de alocação a partir de `2*cch + 0x15`, alinha o tamanho e tenta alocar memória. Para `cch=0`, o caminho ainda calcula um tamanho mínimo e tenta alocação; não há teste inicial que retorne NULL simplesmente porque o comprimento é zero. O resultado depende da alocação e do helper interno subsequente.

Assim, o DWORD zero do bloco produz comprimento solicitado zero, mas não autoriza concluir que o retorno BSTR seja necessariamente NULL.

### 3. Contradição no receptor da chamada seguinte

Se a alocação BSTR retornar não NULL, o fluxo prossegue e executa:

```asm
mov eax, [ebx+0Ch]
mov ecx, [eax]
...
push esi
push [ebp-0Ch]
push [ebx+08h]
push edi
push edi
push eax
call [ecx+1Ch]
```

A instrução de chamada indireta começa em `0x660E3AD1`. O slot `+0x1C` é compatível com `IClassFactory2::CreateInstanceLic` **somente se ECX contiver o ponteiro de vtable esperado**. Porém, no conteúdo estático conhecido, `[EBX+0Ch]` aponta para `0x00418E94`, cujo primeiro DWORD é zero. Se EBX continuar apontando ao descriptor original e esse bloco não for alterado, ECX seria zero e a chamada não seria uma chamada COM válida.

A seção PE que contém `0x00418E94` é `.text`, com características `0x60000020` (código, leitura e execução; sem bit de escrita). Isso torna ainda menos aceitável presumir uma atualização in-place do primeiro DWORD. Ainda assim, não se conclui que a instrução seja executada: é necessário provar a identidade de EBX no ponto, a origem efetiva do receptor e os estados dos caminhos anteriores.

### 4. Revisão do nível de certeza

- Confirmado: `CoGetClassObject` solicita `IID_IClassFactory`.
- Confirmado: o código consulta `IID_IClassFactory2` por QueryInterface.
- Confirmado: há uma instrução `call [ecx+1Ch]` após a preparação dos argumentos.
- Compatível, mas não comprovado como chamada COM efetiva: interpretar esse slot como `IClassFactory2::CreateInstanceLic`.
- Não comprovado: que a chamada indireta seja alcançada com ECX válido, que a ativação licenciada ocorra, ou que o objeto final seja produzido.
- O `JZ` anterior testa falha de alocação BSTR, não o DWORD de metadados.
- Não se afirma que BSTR vazio seja uma chave de licença válida.

### 5. Próxima investigação obrigatória

1. Reconstruir a cadeia de valores de EBX/ECX/EAX desde o prólogo de `0x660E3763`, incluindo todas as instruções que possam alterar EBX e os efeitos dos stubs chamados.
2. Identificar por que o bloco de metadados em `0x00418E94` é usado como base do receptor indireto e se há outra interpretação do descriptor.
3. Desmontar os destinos exatos dos branches de HRESULT e do ramo de BSTR NULL, respeitando boundaries de instrução e eventuais blocos sobrepostos.
4. Só então afirmar se o slot +0x1C corresponde a uma chamada real a `CreateInstanceLic` neste caso concreto.


### REV28.1 — varredura de referências estáticas no PE do Sorteio.exe

Foi feita varredura byte a byte no blob original `Sorteio.exe` (`5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, 909.312 bytes), procurando os DWORDs em little-endian:

- `0x00418E94`: uma única ocorrência, em `0x00419660`, exatamente no campo descriptor `0x00419654 + 0x0C`.
- `0x00419654`: 60 ocorrências no PE, consistentes com os 60 call-sites lazy observados nos mapas REV24.

A varredura confirma que o ponteiro literal para o bloco de metadados não aparece como referência absoluta adicional no executável. Isso não exclui referências calculadas, cópias em runtime ou escritas indiretas, mas não há evidência estática de outro site que inicialize diretamente o DWORD inicial de `0x00418E94`. A contradição do receptor em ECX permanece aberta.
