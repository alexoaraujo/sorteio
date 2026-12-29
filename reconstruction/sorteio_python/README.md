# Sorteio em Python — reconstrução parcial

Pacote Python independente que reproduz apenas o despacho DWORD comprovado no frame VA `0x004D0750`.

## Testar

Em um ambiente Python 3.10+:

```sh
python -m pip install -e .
python -m unittest discover -s tests -v
```

Os testes cobrem os valores 3, 4 e 5, o destino padrão, os limites de DWORD e tipos inválidos. Os testes foram escritos, mas ainda não executados nesta etapa.

## Mapeamento confirmado

| DWORD | Destino VA |
|---:|---:|
| 3 | `0x004D1872` |
| 4 | `0x004D19D6` |
| 5 | `0x004D19E7` |
| demais | `0x004D19F6` |

## Limites

Não é o código-fonte original nem uma reimplementação funcional integral. O significado de negócio do DWORD, os efeitos dos ramos, os contratos COM dos slots `+0x1C` e `+0x44`, e a semântica dos helpers IAT ainda não foram comprovados. O projeto deliberadamente não inventa esses contratos.

Evidência primária: AUD-360 e os artefatos de disassembly/xrefs em `decompiler/00_SORTEIO_FRAME_4D0750/output/`.
