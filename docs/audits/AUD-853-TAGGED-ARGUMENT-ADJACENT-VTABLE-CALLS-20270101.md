# AUD-853 — Normalização do argumento e chamadas vtable adjacentes

## Objetivo
Ampliar AUD-852 examinando o prólogo, a chamada indireta 0x2B8, o caminho de erro e o epílogo de `cmdImprimir_Click`.

## Sequência observada
- O argumento em `[EBP+0x8]` é carregado em ESI.
- O bit menos significativo é copiado para EAX e salvo em `[EBP-0x4]`.
- ESI é normalizado por `and esi,0xfffffffe`; o valor normalizado é empilhado e gravado de volta em `[EBP+0x8]`.
- Antes do callsite 0x2B8, ocorre uma chamada indireta por `[ECX+0x4]`, com ECX carregado de `[ESI]`.
- O callsite-alvo usa `[EDX+0x2B8]`, com EDX também carregado de `[ESI]`.
- No caminho de erro, o código empilha `0x2B8`, `0x422B7C`, ESI e EAX, e chama o endereço indireto `ds:0x4010a8`.
- No caminho comum, EAX é recarregado de `[EBP+0x8]`; ocorre uma chamada indireta por `[ECX+0x8]`, com ECX carregado de `[EAX]`.

## Interpretação conservadora
O primeiro argumento contém um bit baixo separado e limpo antes de ser usado como endereço-base; o significado desse bit permanece desconhecido. O mesmo valor normalizado alimenta três chamadas indiretas, nos deslocamentos 0x4, 0x2B8 e 0x8. Os deslocamentos 0x4 e 0x8 são registrados apenas como chamadas estruturais adjacentes; nenhum nome de membro é atribuído.

## Limitações
Não inferir que o bit seja um sinalizador específico, nem nomear os slots 0x4/0x8 como AddRef/Release/QueryInterface. A identidade COM, membro 0x2B8, assinatura e ABI continuam sem resolução. Os argumentos do caminho de erro são observações, não documentação semântica do helper.

## Artefato
- `AUD-853-TAGGED-ARGUMENT-AND-ADJACENT-VTABLE-CALLS.json`

## Resultado
A validação de CI será registrada após a execução integral.
