# Reconstrução parcial de Sorteio.exe — frame 004D0750

Este diretório contém uma reconstrução incremental de código-fonte baseada em evidência estática do executável original. **Não é o código-fonte original recuperado**, não é ainda uma reimplementação funcional e não deve substituir o aplicativo.

## Estado atual

A unidade C implementa somente a classificação do valor de controle observado em `004D1845–004D1868`. O valor DWORD é comparado com 3, 4 e 5:

| Valor | Destino observado |
|---:|---|
| 3 | `004D1872` |
| 4 | `004D19D6` |
| 5 | `004D19E7` |
| outro | `004D19F6` |

O valor vem de uma variável local associada ao frame, mas sua semântica de negócio não está estabelecida. A função C não modela os efeitos dos blocos de destino.

A AUD-360 avançou a decodificação do ramo 3: são observadas chamadas por slots `+0x1C` e `+0x44`, tratamento de retorno, limpeza de dois temporários de objeto e liberação de quatro estruturas de argumento. Os contratos e tipos permanecem desconhecidos. Por isso, esses efeitos ainda não foram convertidos em chamadas C especulativas.

## Estrutura

- `include/frame_4d0750_dispatch.h`: enumeração neutra e protótipo.
- `src/frame_4d0750_dispatch.c`: classificação do DWORD, diretamente reproduzida das comparações.
- `TRACEABILITY.md`: ligação entre código, endereços e limites de evidência.

## Convenções

- `recovered`: comportamento diretamente sustentado por bytes/instruções.
- `inferred`: hipótese ainda não confirmada, sempre identificada como tal.
- `unknown`: sem contrato ou semântica comprovada.
- Endereços VA usam image base `0x00400000`.
- Offsets COM/vtable, campos de objetos e chamadas IAT não recebem nomes sem contrato independente.

## Próximas etapas

1. Identificar os contratos dos slots `+0x1C` e `+0x44` e dos helpers IAT ainda desconhecidos.
2. Resolver os tipos das quatro estruturas preparadas em `004D1890–004D18C4`.
3. Decodificar os blocos de saída/erro próximos de `004D1A68`.
4. Ampliar o código C apenas quando a semântica estiver comprovada.
5. Adicionar testes apenas para comportamento reconstruído com evidência suficiente.

Análise estática somente: não executar o binário, acessar banco, registrar/carregar ActiveX, ou promover alterações para `main`.
