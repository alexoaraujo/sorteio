# REV32-AY — contexto TLS/SEH e trilha separada de interfaces COM

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50225529011](https://github.com/alexoaraujo/sorteio/actions/runs/50225529011)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17194429327`
- SHA-256 do ZIP: `566c2c3d1bbbf5150af70a3a46bcedc718a83b7b0afe8be70a35a4e70aaadd04`
- Cobertura dirigida: **44/44 pseudocódigos exportados**, 348 referências cruzadas.

## 2. Lookup do contexto TLS — `0x6600B17C`

A função recebe um objeto/contexto e uma chave. Se o contexto é nulo, retorna nulo. Caso contrário, sob a critical section global `DAT_6610ED10` (quando `DAT_6610ED28 == 1`), percorre a lista ligada em `context+0x10`. Para cada nó, compara a chave com o DWORD em `node[3]+8`; retorna o nó correspondente ou nulo.

`0x6600B161` obtém `TlsGetValue(DAT_6610EE7C)` e encaminha `TLS+0x18` para esse lookup. Isso confirma que a chave usada pelo runtime de arquivos está inserida num contexto TLS compartilhado, mas não transforma o array de arquivos em uma estrutura COM.

## 3. Cadeia SEH e contexto — `0x6600A962`, `0x6600A156`, `0x660E3B6B`

- `0x6600A156` percorre a cadeia `ExceptionList` e procura frames compatíveis.
- Para frames com handler `FUN_660E3B6B`, chama `FUN_660CE6D1` para obter o contexto associado.
- Para os demais, chama `0x6600A962`, que percorre a lista global `DAT_6610F15C` sob a mesma critical section e compara uma identidade armazenada em `node+4 → object+0x24C → +0x1C`.
- Quando encontra, `0x6600A962` retorna o campo `object+0x0C`.
- `0x660E3B6B` atualiza TLS: em um ramo guarda o frame em `TLS+0x44`; no outro grava em `TLS+0x14` um valor vindo de `param_2+0x20`.

A rotina `0x660D6433` usa esse caminho alternativo e lê o campo `+0x0C` do contexto resolvido. Os acessores `0x660D6415`, `0x660D6442` e `0x660D645B` consultam campos de uma tabela de stride `0x14` associada ao contexto encontrado.

## 4. Trilha COM separada — evidência nova

O mesmo runtime também contém um caminho de registro e liberação de interfaces COM, distinto dos wrappers de arquivo identificados em REV32-AU.

### 4.1 Registro por IID — `0x660097DB`

O procedimento:
1. adquire o estado/contexto por `0x6600986F(param_1)`;
2. chama `0x660098B8(context, param_3, param_4)`;
3. percorre o vetor de registros em `context+0x234`, com quantidade em `context+0x238`;
4. seleciona registros cujo tipo é 6;
5. compara 16 bytes do identificador armazenado com `param_3` (comparação de IID);
6. quando encontra a interface, grava o ponteiro `param_4` no slot de destino e chama o método de vtable `+4` (AddRef).

A chamada explícita de AddRef e a comparação de 16 bytes são evidências fortes de registro de interface COM por IID.

### 4.2 Liberação — `0x6600B0FC`

O cleanup trata tipos de registro distintos. Para tipo 6, libera a interface armazenada via método de vtable `+8` (Release) e zera o ponteiro. Tipos 9 e 10 também liberam interfaces em campos próprios. Tipo 7 realiza limpeza condicionada ao contexto TLS e libera uma referência auxiliar. Tipo `0x15` libera outro ponteiro apenas quando o contexto atual coincide com o contexto de origem.

Isso estabelece a existência de gestão de referências COM nesse runtime, mas **não prova ainda que o registro tipo 6 seja o EVENT_SINK já mapeado**. A identidade exata do IID e a ligação entre a tabela `context+0x234` e os descritores EVENT_SINK precisam ser correlacionadas por caller e bytes do IID.

## 5. Helper de modo de arquivo — `0x660F3CF2`

A função altera o bit `0x80` no byte de flags do slot global:
- argumento `0x8000`: limpa o bit;
- argumento `0x4000`: define o bit;
- qualquer outro valor gera erro `0x16`.

Retorna o estado anterior (0x8000 ou 0x4000). É um helper de modo temporário do handle usado pelo fluxo de extensão/truncamento, não uma interface COM.

## 6. Separação das duas famílias

| Família | Evidência | Interpretação |
|---|---|---|
| File handle | `CreateFileA`, `WriteFile`, `SetFilePointer`, `CloseHandle`, tabela stride 0x24 | I/O de arquivos Win32 |
| TLS/SEH | `TlsGetValue`, `ExceptionList`, listas sob critical section | contexto e estado por thread |
| COM | comparação de 16 bytes/IID, armazenamento de interface, AddRef/Release | registro e cleanup de interfaces |

Os três wrappers de REV32-AU continuam comprovadamente wrappers de arquivo. A presença de uma trilha COM real em outro trecho do runtime não autoriza reclassificá-los como EVENT_SINK.

## 7. Testes, limites e estado

**PASS**
- 44/44 alvos dirigidos descompilados;
- 348 referências cruzadas exportadas;
- lookup de contexto TLS e cadeia SEH recuperados;
- AddRef/Release e comparação de IID confirmados em `0x660097DB`/`0x6600B0FC`;
- caminho de arquivos continua separado do registro COM.

**PENDENTE**
- contratos completos de `0x6600986F`, `0x660098B8`, `0x6600904F`, `0x660090C5`, `0x66009581`, `0x660053EC` e `0x6600B1CD`;
- extrair o IID de 16 bytes em callers reais e comparar com os descritores EVENT_SINK já inventariados;
- provar a origem e o destino de `param_4` no caminho de registro;
- confirmar se os tipos 9/10/0x15 pertencem ao mesmo objeto ou a famílias distintas.

**NÃO EXECUTADO:** ativação COM, registro no Windows, execução da DLL, SQL Server ou compilação VB6.

**Estado REV32-AY: PARCIAL; trilha COM genérica identificada, vínculo com EVENT_SINK ainda não provado.**

## 8. Próximo marco — REV32-AZ

1. analisar `0x6600986F` e `0x660098B8` (obtenção e registro de contexto);
2. analisar `0x6600904F`, `0x660090C5`, `0x66009581` e `0x660053EC` (lock, unlock e saída do registro);
3. analisar `0x6600B1CD` (cleanup de referência/contexto);
4. localizar callers de `0x660097DB` e recuperar os 16 bytes do IID;
5. comparar IID/callbacks com a tabela de descritores EVENT_SINK já documentada, sem inferência por nome/offset isolado.
