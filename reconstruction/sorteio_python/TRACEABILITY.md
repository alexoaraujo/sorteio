# Rastreabilidade — projeto Python

| Implementação | Evidência | Confiança | Limitação |
|---|---|---|---|
| Entrada no domínio uint32 | Operando `CMP dword ptr [EBP-0x19C]` | Alta | Origem/semântica de domínio desconhecida |
| 3 → `TARGET_004D1872` | VA `004D1845–004D184C` | Alta | Efeitos do ramo não implementados |
| 4 → `TARGET_004D19D6` | VA `004D184E–004D1855` | Alta | Efeitos do ramo não implementados |
| 5 → `TARGET_004D19E7` | VA `004D185B–004D1862` | Alta | Efeitos do ramo não implementados |
| padrão → `TARGET_004D19F6` | VA `004D1868` | Alta | Efeitos do destino não implementados |
| rejeição de bool/não inteiro/faixa inválida | Decisão de robustez da API Python | Projeto | Não é comportamento alegado do binário |

| inicialização textual de 1..90 | AUD-370, VA 004BC88B–004BC93E | Alta | Vetor interno sem tipo VB6 completo |
| trocas descendentes | AUD-370, VA 004BC945–004BCB59 | Alta para o padrão de trocas | Mapeamento de rtcRandomNext pendente |
| incremento e leitura sequencial | AUD-369/AUD-370, VA 004D082D–004D08E5 | Alta | Helpers Variant/COM não simulados |

A validação de entrada Python é uma proteção da nova API, não uma afirmação sobre a validação feita pelo executável original. Slots COM, HRESULT e limpeza de temporários continuam apenas documentados na AUD-360, sem implementação especulativa.


## RNG legado (AUD-376)

| Componente | Evidência | Estado |
|---|---|---|
| LCG 24-bit | MSVBVM60 6.00.9782, rtcRandomNext RVA 0xDC234 | Implementado; teste de transição aprovado |
| Saída Single | estado × 2^-24 | Implementado |
| Randomize sem argumento | mistura dos bits do Timer convertido para Single | Implementado com estado inicial explícito |
| Inicialização do estado por contexto/thread | AUD-378: construtor 0x660EA815, alocador 0x660093AB, membro +0x2C e accessor 0x660DD32D/0x660EA889 | Seed padrão 0x00050000 confirmada no caminho de criação; vetores estáticos aprovados |
