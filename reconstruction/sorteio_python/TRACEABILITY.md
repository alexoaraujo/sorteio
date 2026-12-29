# Rastreabilidade — projeto Python

| Implementação | Evidência | Confiança | Limitação |
|---|---|---|---|
| Entrada no domínio uint32 | Operando `CMP dword ptr [EBP-0x19C]` | Alta | Origem/semântica de domínio desconhecida |
| 3 → `TARGET_004D1872` | VA `004D1845–004D184C` | Alta | Efeitos do ramo não implementados |
| 4 → `TARGET_004D19D6` | VA `004D184E–004D1855` | Alta | Efeitos do ramo não implementados |
| 5 → `TARGET_004D19E7` | VA `004D185B–004D1862` | Alta | Efeitos do ramo não implementados |
| padrão → `TARGET_004D19F6` | VA `004D1868` | Alta | Efeitos do destino não implementados |
| rejeição de bool/não inteiro/faixa inválida | Decisão de robustez da API Python | Projeto | Não é comportamento alegado do binário |

A validação de entrada Python é uma proteção da nova API, não uma afirmação sobre a validação feita pelo executável original. Slots COM, HRESULT e limpeza de temporários continuam apenas documentados na AUD-360, sem implementação especulativa.
