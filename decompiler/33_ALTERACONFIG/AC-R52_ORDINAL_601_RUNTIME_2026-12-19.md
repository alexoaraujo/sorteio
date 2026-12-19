# AC-R52 — resolução do ordinal 601 do runtime VB6

Data: 2026-12-19  
Branch: `decompiler`  
Runtime: `decompiler/utilitários/MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## Resultado do lookup PE

**Ordinal 601 = rtcArray** foi confirmado diretamente na tabela de exports da cópia exata do runtime, não por lista de imports de outro executável.

- RVA: `0x00103B44`
- VA: `0x66103B44`
- ImageBase: `0x66000000`
- Export table entries: 635
- Workflow run: `50462253039` — success
- Artifact: `msvbvm60-ordinal-lookup-50462253039`, ID `17299531144`
- SHA-256 do artefato: `c897d629d0a0cea3418c79ccabfbb183b4cbd8524541107f486f2b65ae0cf005`

## Corpo de rtcArray observado no disassembly preservado

No endereço `0x66103B44`, o corpo:
1. lê os dois argumentos de pilha em `[EBP+8]` e `[EBP+0x0C]`;
2. usa o primeiro DWORD do segundo argumento em um helper interno (`0x66106597`);
3. prepara um bloco local de 16 bytes cujo WORD inicial é `0x200C`;
4. copia os quatro DWORDs do bloco para o endereço recebido em `[EBP+8]`;
5. retorna com limpeza de 8 bytes de argumentos.

`0x200C` corresponde ao descritor VARIANT `VT_ARRAY | VT_VARIANT`. Portanto, a rotina forma um Variant de array de Variants usando o descritor recebido; a identificação nominal `rtcArray` é compatível com o corpo observado.

## Relação com FUN_0040B130

A chamada em `0040B575` passa:
- `[EBP-0x20]` como primeiro argumento (destino do Variant);
- `[EBP-0x24]` como segundo argumento (origem/descritor do array).

Antes da chamada, `FUN_0040B130` usa `__vbaRedim` para preparar uma estrutura de array e preenche os elementos por operações repetidas de Variant. Depois da chamada, executa `__vbaErase` sobre a estrutura de origem e chama `__vbaVarMove` com origem global `0040E038` e destino `[EBP-0x20]`.

A sequência demonstra a construção de um Variant do tipo array e o posterior movimento de outro Variant global para o destino local. Ainda não se atribui o significado funcional do array, dos seus elementos, nem do global `0040E038`. A sequência final de `__vbaVarMove` deve ser mantida na análise de fluxo de dados e não ser descrita como retorno da função sem prova da convenção/callers.

## Conclusão

**AC-R52: ORDINAL_601_RESOLVED_AS_RTCARRAY; SEMANTIC_DATAFLOW_PARTIAL**

O ordinal está fechado com evidência da export table do runtime exato. O consumidor do Variant global `0040E038` e a finalidade do array construído permanecem pendentes. O PE do AlteraConfig e o runtime não foram executados nem modificados.


## AC-R53 — segunda utilização independente de rtcArray e limite de 0040E038

A revisão do pseudocódigo Ghidra exportado no artefato do run [50463998447](https://github.com/alexoaraujo/sorteio/actions/runs/50463998447) encontrou uma segunda chamada a `Ordinal_601`, dentro de `FUN_0040B5D0`, além da chamada já documentada em `FUN_0040B130`.

Em `FUN_0040B5D0`, o fluxo prepara outro descritor Variant local por `__vbaRedim`, grava vários elementos Variant (incluindo strings vazias e literais visíveis no pseudocódigo, além de referência a dado global), chama `Ordinal_601(&local_a8,&local_cc)`, apaga a estrutura temporária com `__vbaErase` e passa o Variant resultante a um objeto global `DAT_0040E054` por uma chamada indireta no slot de vtable `+0x6F8`. O HRESULT é verificado. Isto demonstra que o helper `rtcArray` é usado em pelo menos dois contextos locais distintos; não prova que ambos os arrays tenham a mesma finalidade ou formato lógico.

A busca de referências do artefato R48/R49 para o global `0040E038` mostra uma referência de dados observada em `0040B589`, dentro de `FUN_0040B130`. Não foi encontrada, nesse conjunto de exports, outra referência direta a `0040E038`. O global continua sendo movido para um Variant local no final de `FUN_0040B130`; não se deve confundir esse global com o array temporário construído em `FUN_0040B5D0`.

### Estado atualizado

| Questão | Estado |
|---|---|
| Ordinal 601 = `rtcArray` no runtime exato | **Confirmado** |
| Uso de rtcArray em `FUN_0040B130` | **Confirmado** |
| Uso independente de rtcArray em `FUN_0040B5D0` | **Confirmado no pseudocódigo exportado** |
| Uso do resultado de `FUN_0040B5D0` em chamada COM indireta slot `+0x6F8` | **Confirmado; nome do método/interface pendente** |
| Referência de dados conhecida a `0040E038` em `0040B589` | **Confirmada no readback R48/R49** |
| Semântica de negócio do array e do global `0040E038` | **Pendente** |

Próximo readback dedicado: xrefs completos e disassembly em torno de `0040B589`, chamadas a `FUN_0040B130` e `FUN_0040B5D0`, além dos metadados do objeto `DAT_0040E054` e do slot `+0x6F8`. Não inferir nome de método COM apenas pelo offset.


## AC-R54 — readback dedicado de xrefs e contexto (run 50465186037)

O script `ACReadback54.java` foi corrigido para propagar a exceção de leitura de bytes das instruções e executado no workflow oficial Ghidra 12.2. Run [50465186037](https://github.com/alexoaraujo/sorteio/actions/runs/50465186037), conclusão success; artefato `rea-alteraconfig-ghidra-50465186037-1` (ID `17299949462`), SHA-256 do ZIP `ca699c7a02426a13801a19caf416cb11f55bc2364a238e70f852007d66cb1f8d`.

### Evidência AC-R54

- `variant-raw-data.tsv` registra `0040E038` e `0040E054` em `.data`, ambos com 16 bytes zero no snapshot estático; isto não prova que seus valores sejam sempre nulos em runtime.
- `004010F0` está em `.text` e os bytes coincidem com a entrada de thunk/import previamente mapeada para ordinal 601. Xrefs de leitura: `0040B575` em `FUN_0040B130` e `0040BE08` em `FUN_0040B5D0`.
- `0040E038`: uma referência de dados direta, `MOV ECX,0x40E038` em `0040B589`, dentro de `FUN_0040B130`; seguida por chamada ao thunk `00401018` (`__vbaVarMove`) em `0040B58E`. Nenhum outro xref direto a esse global foi exportado neste readback.
- `0040B5D0` tem seis callsites diretos observados: `004081CA`, `00408928`, `0040A34A`, `0040A8A4`, `0040ABE1`, `0040AEE1`. Isso amplia o grafo de callers, mas não identifica sozinho a finalidade dos parâmetros.
- Em `FUN_0040B5D0`, o contexto de `0040BE08` mostra chamada ao ordinal 601, seguida por limpeza da estrutura de origem com `__vbaErase`; o Variant local é então passado por chamada indireta `CALL dword ptr [ECX + 0x6F8]` em `0040BE33`. O HRESULT retornado é armazenado e comparado com zero em `0040BE3B–0040BE48`; em caso negativo, o caminho prepara tratamento de erro usando o offset `0x6F8`.
- O global `0040E054` tem referências de leitura/comparação em `0040BC39`, `0040BE8D`, `0040BF40`, além de referências de endereço nas regiões `0040BC42–0040BC6E`, `0040BE96–0040BEC2` e `0040BF49–0040BF75`. O código inclui três sequências de acesso ao objeto e chamadas pelo slot `+0x6F8`; não se atribui nome à interface, coclass ou método.

### Limites do artefato

O arquivo `variant-context-disassembly.tsv` foi gerado por janelas lineares de instruções antes/depois dos xrefs. Para xrefs que apontam a entradas de função/thunks, a janela pode atravessar limites de bloco e até dados; portanto, linhas fora do bloco de código confirmado não são prova de instruções executáveis. A análise semântica acima usa apenas os contextos alinhados às funções identificadas e os xrefs, não a decodificação linear de dados.

O hash de origem registrado em `source-sha256.txt` continua `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`, idêntico ao SHA-256 de referência. O workflow terminou com sucesso e não reportou modificação do PE.

### Estado após AC-R54

| Questão | Estado |
|---|---|
| Compilação e execução do readback AC-R54 | **Concluído** |
| Xrefs de ordinal 601 em `FUN_0040B130` e `FUN_0040B5D0` | **Confirmados** |
| Callers diretos de `FUN_0040B5D0` | **6 endereços confirmados** |
| Referência direta conhecida a `0040E038` | **Uma, em 0040B589** |
| Objeto global `0040E054` e uso do slot `+0x6F8` | **Xrefs/contexto confirmados; identidade/método pendentes** |
| Semântica de negócio dos arrays e dos globais | **Pendente** |

Próximo passo: comparar os seis callsites de `FUN_0040B5D0` com os seus contextos de chamador e identificar a origem dos argumentos; em paralelo, mapear os três blocos de acesso a `0040E054` e seus testes de estado. Não inferir nomes COM pelo offset de vtable.
