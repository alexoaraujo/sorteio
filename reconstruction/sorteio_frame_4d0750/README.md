# Reconstrução parcial de Sorteio.exe — frame 004D0750

Este diretório inicia uma reconstrução de código-fonte baseada em evidência estática do executável original. **Não é o código-fonte original recuperado**, não é ainda uma reimplementação funcional e não deve ser compilado para substituir o aplicativo.

## Estado da reconstrução

A primeira unidade implementa somente a classificação do valor de controle observado no endereço `004D1845`. O valor é carregado de `[EBP-0x19C]` (cópia local em `[EBP-0x19C]) / `[EBP-0x19C]` não recebe aqui um significado de negócio) e comparado com os literais 3, 4 e 5:

| Valor | Destino observado |
|---:|---|
| 3 | `004D1872` |
| 4 | `004D19D6` |
| 5 | `004D19E7` |
| outro | `004D19F6` |

A função C em `src/frame_4d0750_dispatch.c` modela apenas essa decisão. O rótulo `UNKNOWN` não presume o que cada ramo faz.

## Convenções

- `recovered`: comportamento diretamente sustentado por bytes/instruções.
- `inferred`: hipótese ainda não confirmada; deve ser marcada e justificada.
- `unknown`: sem contrato ou semântica comprovada.
- Endereços VA referem-se à imagem com base `0x00400000`.
- Offsets COM/vtable, campos de objetos e chamadas IAT permanecem sem nomes sem contrato independente.

## Próximos passos

1. Completar a decodificação dos destinos `004D192F`, `004D1939`, `004D19D6` e `004D19E7`.
2. Reconstruir o grafo de fluxo e os caminhos de limpeza/erro.
3. Resolver os produtores e consumidores das variáveis locais antes de criar tipos de domínio.
4. Adicionar testes apenas para comportamento já comprovado.
5. Preservar rastreabilidade: cada trecho C deve apontar para endereço e artefato ASM/Ghidra.

A análise permanece estática. Não executar o binário, não acessar banco, não registrar/carregar ActiveX e não promover alterações para `main`.
