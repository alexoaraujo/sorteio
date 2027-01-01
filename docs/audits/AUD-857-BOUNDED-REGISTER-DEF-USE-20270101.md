# AUD-857 — Validação local de definição/uso do bit marcado

## Objetivo
Endurecer a correlação AUD-856, rejeitando cópias diretas quando o registrador de origem ou o registrador de captura sofre escrita incompatível antes das operações relevantes.

## Regra
Rastreia em ordem linear e dentro de janelas limitadas: `MOV capture,source`, `AND capture,1`, `AND source,0xFFFFFFFE`. Rejeita escrita no registrador-fonte entre cópia/captura e entre captura/normalização. Leituras do registrador não invalidam a proveniência.

## Escopo e limites
Não implementa CFG, análise de caminhos, alias de memória/stack, SSA ou semântica completa de instruções x86. Escritas implícitas e registradores parciais não são modelados de forma completa. Chamada próxima não prova consumo do valor nem identidade/significado COM.

## Validação
Cinco testes sintéticos cobrem cópia válida, sobrescrita da origem antes da captura, leitura não destrutiva do registrador capturado, sobrescrita da origem antes da normalização e registrador de normalização não relacionado. O inventário real não impõe mínimo de candidatos.
