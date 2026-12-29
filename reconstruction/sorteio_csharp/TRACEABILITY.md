# Rastreabilidade — projeto C#

| Implementação | Evidência | Confiança | Limitação |
|---|---|---|---|
| `uint` como DWORD | Operando `CMP dword ptr [EBP-0x19C]` | Alta | Origem/semântica de domínio desconhecida |
| valor 3 → `Target004D1872` | VA `004D1845–004D184C` | Alta | Efeitos do ramo não implementados |
| valor 4 → `Target004D19D6` | VA `004D184E–004D1855` | Alta | Efeitos do ramo não implementados |
| valor 5 → `Target004D19E7` | VA `004D185B–004D1862` | Alta | Efeitos do ramo não implementados |
| padrão → `Target004D19F6` | VA `004D1868` | Alta | Efeitos do destino não implementados |

Slots COM, HRESULT e limpeza de temporários são documentados na AUD-360, mas não convertidos em métodos C# por ausência dos contratos e tipos. Este projeto não acessa banco de dados nem carrega ActiveX.
