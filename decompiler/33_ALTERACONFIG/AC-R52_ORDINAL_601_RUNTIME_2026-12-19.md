# AC-R52 — resolução do ordinal 601 do runtime VB6

Data: 2026-12-19  
Branch: `decompiler`  
Runtime: `decompiler/utilitários/MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## Resultado do lookup PE

<escape>Ordinal 601 = rtcArray</escape> foi confirmado diretamente na tabela de exports da cópia exata do runtime, não por lista de imports de outro executável.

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

<escape>AC-R52: ORDINAL_601_RESOLVED_AS_RTCARRAY; SEMANTIC_DATAFLOW_PARTIAL</escape>

O ordinal está fechado com evidência da export table do runtime exato. O consumidor do Variant global `0040E038` e a finalidade do array construído permanecem pendentes. O PE do AlteraConfig e o runtime não foram executados nem modificados.
