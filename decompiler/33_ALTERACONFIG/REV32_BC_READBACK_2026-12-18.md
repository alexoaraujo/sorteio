# REV32-BC — connection point Advise/Unadvise e cookies do runtime

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50227024733](https://github.com/alexoaraujo/sorteio/actions/runs/50227024733)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17195712068`
- SHA-256 do ZIP: `d1ac81fd22bbeb8b70742f736502b1020e2e7b8a16386f84a0eddcc3351a9533`
- Cobertura dirigida: **81/81 pseudocódigos exportados**, 560 referências cruzadas.
- Dump de GUID e xrefs de dados incluídos no artefato.

## 2. IID do connection point

O IID usado pelo caminho de setup/cleanup está em `0x66029180`:

- Bytes: `B0 00 00 00 00 00 10 00 80 00 00 AA 00 6D 2E A4`
- GUID canônico: `000000B0-0000-0010-8000-00AA006D2EA4`
- Referências de código: exatamente duas referências observadas no projeto: `0x660C410F` (setup) e `0x660C4494` (cleanup).

O IID não é o `IID_IPropertyNotifySink` usado no caminho `0x6605373D`, e também não é o IID privado EVENT_SINK `DF0B3D60-548F-101B-8E65-082B2BD11904` de `EVENT_SINK_QueryInterface`. A atribuição nominal do GUID não foi presumida.

## 3. Setup — `0x660C410F`

A função recebe contexto, dois parâmetros WORD de seleção e um seletor de origem. Ela cria um objeto sink e estabelece um connection point:

1. Aloca um pequeno bloco temporário e chama `0x660C4AE1` para construir o objeto sink.
2. Faz QueryInterface do objeto criado com o IID em `0x6601A0F0`; o ponteiro obtido é o sink passado a `Advise`. O IID em `0x6601A0F0` ainda precisa de dump/identificação.
3. Seleciona a origem em `context+0x50` ou `context+0x54`, conforme o seletor.
4. Para um ramo, chama métodos da origem nos slots `+0x84` e `+0x78`, usando BSTRs `Data1WS`, `Admin` e outro literal; no outro, obtém uma interface pelo slot `+0x3C` e chama o slot `+0x30`.
5. Faz QueryInterface da origem para `IID_IConnectionPointContainer` (`0x66030780`).
6. Chama `IConnectionPointContainer::FindConnectionPoint` (slot `+0x10`) com IID `0x66029180`.
7. Chama `IConnectionPoint::Advise` (slot `+0x14`) com o sink e endereço de saída do cookie.
8. Em sucesso, guarda o ponteiro do connection point e o cookie em campos pareados do contexto.

### Mapeamento de cookies e connection points

| Seletor de origem | WORD de seleção | Cookie | Ponteiro IConnectionPoint |
|---|---:|---:|---:|
| `param_4=0` | `param_2=2` | `context+0x80` | `context+0x88` |
| `param_4=0` | `param_2!=2` | `context+0x98` | `context+0x90` |
| `param_4!=0` | `param_2=2` | `context+0x84` | `context+0x8C` |
| `param_4!=0` | `param_2!=2` | `context+0x9C` | `context+0x94` |

Os cookies são retornos reais de `Advise` armazenados por endereço de saída; não são sequências inferidas.

## 4. Cleanup — `0x660C4494`

A rotina percorre os quatro ponteiros de origem guardados em `context+0x88`, `+0x8C`, `+0x90` e `+0x94`. Para cada entrada não nula:

1. recupera o cookie pareado em `+0x80`, `+0x84`, `+0x98` ou `+0x9C`;
2. faz QueryInterface para `IID_IConnectionPointContainer`;
3. chama `FindConnectionPoint(IID 0x66029180)`;
4. chama `IConnectionPoint::Unadvise` (slot `+0x18`) com o cookie guardado;
5. libera IConnectionPoint e IConnectionPointContainer e zera o ponteiro de origem.

A chamada de `0x660C4494` é observada em `0x6600AE08`, o caminho de cleanup de serviços/interfaces do contexto. O mesmo IID em setup e cleanup, junto aos quatro pares cookie/connection-point, fecha o contrato Advise/Unadvise deste subsistema.

## 5. Limites de correlação com EVENT_SINK

O runtime contém pelo menos três caminhos distintos:
- `IID_IPropertyNotifySink` em `0x6605373D`/ `0x66053B59`, com cookie próprio em `[esi+0x7C]`;
- connection point `IID 000000B0-0000-0010-8000-00AA006D2EA4` em `0x660C410F`/ `0x660C4494`, com quatro cookies no contexto;
- wrapper exportado `EVENT_SINK_QueryInterface`, IID privado `DF0B3D60-548F-101B-8E65-082B2BD11904`, cujo adaptador de 24 bytes foi reconstruído em REV32-AC.

A função `0x660C410F` cria um sink via `0x660C4AE1` e faz QI com `0x6601A0F0`, mas ainda não foi provado que esse objeto implementa o IID de evento `0x66029180` ou que seja o wrapper EVENT_SINK exportado. Também não foi provado que esse setup seja o binder dos seis callbacks Click de AlteraConfig.

## 6. Testes e limitações

**PASS**
- 81/81 alvos dirigidos descompilados;
- 560 referências cruzadas exportadas;
- IID `0x66029180` extraído e referências limitadas a setup/cleanup;
- `FindConnectionPoint`, `Advise` e `Unadvise` confirmados por slots COM;
- quatro cookies identificados por endereço de saída e recuperados no cleanup.

**PENDENTE**
- corpo de `0x660C4AE1` (construtor do sink);
- bytes de `0x6601A0F0` e vtable do objeto sink;
- callers `0x660C3C49` e `0x660C3E03` de `0x660C410F`;
- identificar se o IID `0x66029180` é o IID de eventos dos controles ou outro evento do subsistema de dados;
- ligar cookies/objetos a cada um dos 35 controles e aos seis callbacks estáticos.

**NÃO EXECUTADO:** ativação COM, execução do runtime, conexão SQL ou execução de Sorteio.exe.

**Estado REV32-BC: PARCIAL; ciclo de Advise/Unadvise com cookies comprovado para o IID 0x66029180, vínculo com EVENT_SINK dos controles ainda pendente.**

## 7. Próximo marco — REV32-BD

1. analisar `0x660C4AE1` e vtable do sink criado;
2. analisar callers `0x660C3C49` e `0x660C3E03`;
3. extrair bytes de `0x6601A0F0` e correlacionar com IUnknown/IDs privados;
4. localizar se o objeto sink criado por `0x660C4AE1` implementa o IID `0x66029180`;
5. comparar os callers e parâmetros com o binder dos seis callbacks Click e com o descritor EVENT_SINK do AlteraConfig.
