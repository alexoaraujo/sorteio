# REV32-BB — ciclo de vida de interfaces, coleção de objetos e recursos

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50226388549](https://github.com/alexoaraujo/sorteio/actions/runs/50226388549)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17195940767`
- SHA-256 do ZIP: `a32068c9d76efd0cc68122fd68e8a6df1f79a1ef4cb4e0c28b6ab927e67ea6b3`
- Cobertura dirigida: **68/68 pseudocódigos exportados**, 523 referências cruzadas.

## 2. Registro de objeto e lista de ownership — `0x6600993D`

A função aceita descriptor/contexto, estado, ponteiro de saída e flags. Se o ponteiro de entrada está ausente, delega a criação/obtenção a `0x660099B4`; caso contrário usa a instância fornecida. Em seguida:
- chama AddRef no objeto quando o estado/flags não indicam que a referência já está apropriada;
- marca campos de estado em `object+0x2A` e byte `object+0x22`;
- quando o argumento de registro é diferente de zero, insere o objeto na lista duplamente ligada do owner em `owner+0x3B4` (head) e `owner+0x3B8` (tail), usando `object+0x38` como elo;
- atualiza contadores auxiliares quando o bit 2 do campo de flags do objeto está ativo.

Esse é um mecanismo de ownership/registro de objeto com AddRef e lista de instâncias. Ainda não há evidência de que a lista seja o connection point dos controles.

## 3. Limpeza de entradas — `0x6600948B`

A rotina seleciona uma entrada de coleção em `object+0x30 + index*0x30`. Consulta os campos de recurso nos offsets `+0x08`, `+0x0C`, `+0x10` e `+0x14`, usando os accessors TLS `0x660D6442` e `0x660D645B` no modo alternativo.

No caminho de limpeza, zera os buffers apontados, chama `0x6600950D` para processar/limpar cada recurso e propaga falha via `0x660D87EC`. A segunda referência de recurso é removida da entrada quando o cleanup termina. O helper `0x6600950D` ainda precisa ser analisado para distinguir VariantClear, liberação de string, stream ou outra classe de recurso.

## 4. Serviços e interfaces auxiliares — `0x6600AE08`

O procedimento executa limpeza condicionada ao estado do contexto:
- para estado 0, consulta o contexto e, quando válidas, libera interfaces em `context+0x50` e `context+0x54` via Release (vtable `+0x08`), zerando os campos;
- chama `0x66007907` e delega a `0x6600AEA7`;
- para estado 1, limpa `context+0xE40` e chama `0x6600AEC6` conforme flags do objeto;
- para estados 0x0D e 0x14, usa QueryInterface (slot `+0x00`) com GUIDs em `0x66028E20` e `0x660290F0`; o segundo caminho chama um método adicional no slot `+0x0C` e depois Release;
- para estado 0x13, delega a `0x6600A900`.

Há COM explícito nestes caminhos (QueryInterface, Release), mas os IIDs e a função de cada serviço precisam ser nomeados por bytes e callers.

## 5. Estado de escopo e cleanup registrado

- `0x6600B27F` alterna o bit 0 de um WORD em `object+4`.
- `0x6600AC19` percorre a cadeia SEH e compara o contexto resolvido com o contexto procurado.
- `0x6600ACE9` registra `0x6600B0FC` como rotina de cleanup via `0x6600953E`, ajusta estado de contexto e chama `0x6600AE08` no caminho de saída.
- `0x6600AB41` usa os estados 1/0 de `0x6600AC67` dentro de um escopo e restaura flags.
- `0x6600B156` e `0x660D62E5` tratam recursos distintos: FreeLibrary/handles de módulo e Release de interface em registros tipados.

Isso confirma que o runtime mantém uma coleção tipada de recursos com caminhos separados para interfaces, módulos e outros objetos. O callback de cleanup `0x6600B0FC` não deve ser confundido com `EVENT_SINK_Release`; o primeiro é um dispatcher por tipo de recurso.

## 6. Comparação com o EVENT_SINK

O IID estático usado por `0x66009777` (`FCFB3D23-A0FA-1068-A738-08002B3371B5`) não coincide com o IID privado EVENT_SINK recuperado em REV32-AC (`DF0B3D60-548F-101B-8E65-082B2BD11904`). Portanto, o caminho estático de `0x66009777` é uma família COM distinta.

O caminho dinâmico de `0x660097B2` ainda pode transportar outros IIDs, mas é necessário recuperar os bytes do IID efetivo no caller e compará-los com os descritores. Não atribuir o registro tipo 6 ao EVENT_SINK por semelhança de estrutura ou por AddRef/Release.

## 7. Testes, limites e estado

**PASS**
- 68/68 alvos dirigidos descompilados;
- 523 referências cruzadas exportadas;
- lista de ownership e AddRef em `0x6600993D`;
- cleanup de coleção stride `0x30`;
- QueryInterface/Release de interfaces auxiliares;
- dispatcher de cleanup tipado e liberação de módulos identificados.

**PENDENTE**
- corpos completos de `0x660099B4`, `0x6600950D`, `0x6600953E`, `0x6600AF13`, `0x6600AD61`, `0x660093AB`, `0x6600AEA7`, `0x6600AEC6`, `0x6600A900`, `0x660C9B4` e `0x660C4494`;
- IIDs dos serviços em `0x66028E20` e `0x660290F0`;
- origem do IID dinâmico em `object+0x68`;
- ligação ou exclusão definitiva entre registro tipo 6 e descritores EVENT_SINK.

**NÃO EXECUTADO:** ativação COM, Registro Windows, runtime DLL original, SQL Server ou compilação VB6.

**Estado REV32-BB: PARCIAL; ownership de objeto e cleanup tipado recuperados, vínculo com EVENT_SINK ainda não comprovado.**

## 8. Próximo marco — REV32-BC

1. analisar `0x660099B4`, `0x6600950D`, `0x6600953E`;
2. analisar `0x6600AF13`, `0x6600AD61`, `0x660093AB`;
3. analisar `0x6600AEA7`, `0x6600AEC6`, `0x6600A900`;
4. analisar `0x660C9B4` e `0x660C4494`;
5. recuperar bytes dos IIDs em `0x66028E20` e `0x660290F0` e rastrear callers dos registros tipo 6.
