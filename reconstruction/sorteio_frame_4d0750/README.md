# Reconstrução parcial de Sorteio.exe — frame 004D0750

Este diretório documenta a reconstrução incremental baseada em evidência estática do executável original. **Não é o fonte original recuperado** nem uma reimplementação funcional integral.

## Implementação comum confirmada

O despacho em `004D1845–004D1868` compara um DWORD com 3, 4 e 5:

| DWORD | Destino VA observado |
|---:|---:|
| 3 | `004D1872` |
| 4 | `004D19D6` |
| 5 | `004D19E7` |
| outro | `004D19F6` |

O tipo da interface C foi corrigido para `uint32_t`, pois a instrução opera sobre um DWORD. A semântica de negócio do valor não está estabelecida.

## Projetos por linguagem

- `include/` e `src/`: implementação C mínima.
- `../sorteio_csharp/`: projeto .NET 8, classificador `uint` e modo `--self-test`.
- `../sorteio_python/`: pacote Python 3.10+, classificador de DWORD e testes `unittest`.
- `TRACEABILITY.md`: matriz de evidência e limites.

C#, Python e C reproduzem apenas a seleção do destino. Nenhum deles simula os efeitos dos ramos, os slots COM `+0x1C`/`+0x44`, nem os helpers IAT sem contrato confirmado. Os testes foram adicionados, mas não executados nesta etapa.

## Convenções e segurança

- `recovered`: comportamento diretamente sustentado por bytes/instruções.
- `inferred`: hipótese explicitamente identificada.
- `unknown`: contrato ou semântica não comprovada.
- Endereços VA usam image base `0x00400000`.
- Não atribuir nomes de domínio a offsets de vtable, campos ou helpers IAT sem evidência independente.

Análise estática somente: não executar `Sorteio.exe`, acessar banco, executar SQL/DML, registrar/carregar ActiveX, build/deploy ou promover alterações para `main`.
