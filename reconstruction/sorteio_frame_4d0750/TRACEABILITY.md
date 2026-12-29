# Matriz de rastreabilidade — frame 004D0750

| Código reconstruído | Evidência binária | Confiança | Limite |
|---|---|---|---|
| DWORD / `uint32_t` / C# `uint` | Operando `CMP dword ptr [EBP-0x19C]` | Alta | Origem/semântica de negócio desconhecida |
| Comparação com 3 | VA 004D1845–004D184C | Alta | Só comprova destino 004D1872 |
| Comparação com 4 | VA 004D184E–004D1855 | Alta | Só comprova destino 004D19D6 |
| Comparação com 5 | VA 004D185B–004D1862 | Alta | Só comprova destino 004D19E7 |
| Caso padrão | VA 004D1868–004D186C | Alta | Só comprova salto 004D19F6 |
| Chamada slot +0x1C | VA 004D18F8 | Alta | Identidade/contrato desconhecidos |
| Chamada slot +0x44 | VA 004D1962 | Alta | Identidade/contrato desconhecidos |
| Tratamento de HRESULT/retorno | VA 004D1903–004D1927 e 004D196D–004D1991 | Alta | Helper IAT 004010A8 não nomeado |
| Liberação de 2 temporários | VA 004D19A3–004D19B3, IAT 00401058 | Alta | Tipos dos objetos não inferidos |
| Liberação de 4 estruturas | VA 004D19B6–004D19D1, IAT 0040104C | Alta | Tipos/semântica desconhecidos |
| Significado de negócio do DWORD | Não estabelecido | Desconhecido | Não nomear enum de domínio |
| Efeitos de cada ramo | Decodificação parcial | Desconhecido | Não simular em C/C#/Python |

## Projeções entre linguagens

- C: `uint32_t`; igualdade com constantes `UINT32_C`.
- C#: `uint`; switch expression sobre `3u`, `4u`, `5u`.
- Python: `int` validado no intervalo `0..0xFFFFFFFF`. A rejeição de `bool`, tipos não inteiros e valores fora da faixa é proteção da nova API Python, não comportamento atribuído ao executável.

Fonte primária: AUD-359 e AUD-360 em `docs/audits/`; disassembly e xrefs em `decompiler/00_SORTEIO_FRAME_4D0750/output/`.
