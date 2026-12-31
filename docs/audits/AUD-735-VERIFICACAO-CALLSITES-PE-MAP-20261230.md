# AUD-735 — Verificação integral dos callsites contra PE_MAP

**Data:** 2026-12-30  
**Branch de implementação:** `reconstruction/vb6-source-parser-20261230`  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**Call graph:** `DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`

## 1. Fontes PE_MAP verificadas

O campo `map` do call graph referencia nove arquivos estáticos:
- `PE_MAP_A_1.txt` — blob `663f2b98fdd484877a9d7ca879ceb5c57a917616`
- `PE_MAP_A_2.txt` — blob `374ed9022861c494c4655333bf127899ec3ea34a`
- `PE_MAP_A_3.txt` — blob `9ba3bf684baa6ad6703d36af49556887785a3179`
- `PE_MAP_A_4.txt` — blob `92ff3404ef28e7f55b61e9ac1e370f90ddce33ef`
- `PE_MAP_B_1.txt` — blob `773e7283b098be2a0ad42ab623cd81af5a54106f`
- `PE_MAP_B_2.txt` — blob `9e2c49d69c4e3cfd4d577515b14b56fe16739a29`
- `PE_MAP_B_3.txt` — blob `ec905886b8b8951aca4445e024cb22a4c7c2519c`
- `PE_MAP_B_4.txt` — blob `13f6d878be67988331901e42bfc96e3c885ef54e`
- `PE_MAP_B_5.txt` — blob `6d7b4564bf2d0ff002317b9df77df5282c92d33d`

## 2. Verificação reproduzida

Foi criado `tools/vb6_pe_map_verifier.py`. Para cada linha do grafo, o verificador localiza o `call_va` no conjunto de mapas e exige igualdade integral de `instruction_hex`.

Para arestas `rel32`, recalcula o destino usando o displacement little-endian assinado de instruções E8/E9. Para `me_slot`, verifica opcode FF /2 (CALL indireto) e o displacement de slot codificado.

| Tipo | Registros | Bytes iguais | Destino/slot codificado correto | Status |
|---|---:|---:|---:|---|
| `rel32` | 241 | 241 | 241 destinos | 241 PASS |
| `me_slot` | 61 | 61 | 61 grupos CALL e slots | 61 PASS |
| **Total** | **302** | **302** | **302** | **302 PASS** |

Não houve callsite sem entrada de mapa, divergência de bytes, divergência de destino REL32 ou divergência de slot.

## 3. Testes e ambiente

No dispositivo Windows autorizado, Python 3.14.7:
- 2 testes unitários do verificador aprovados.
- `py_compile` concluído sem erro.
- execução integral dos 302 registros concluída.
- saída: `pe-map-verification/verification.json`.

## 4. Escopo probatório

O resultado confirma consistência entre o CSV do grafo e os textos PE_MAP fornecidos. Os mapas são evidência de desmontagem estática, e esta rotina não re-desmonta o binário original de forma independente. O sucesso não prova que a aresta executa em runtime.

Em particular, para `me_slot`, FF /2 e slot confirmam o formato da chamada indireta, mas não identificam por si só o receiver efetivo, IID, ABI, interface ou semântica do método. As pendências do AUD-729 continuam válidas.

Nenhum EXE, DLL, OCX, typelib ou objeto COM foi carregado ou executado. Nenhum banco foi acessado. Arquivos originais não foram modificados.

## 5. Conclusão

**302/302 callsites passaram** na verificação cruzada de bytes PE_MAP. Os 241 destinos REL32 foram recalculados corretamente; as 61 chamadas ME/slot foram confirmadas como FF /2 com slot codificado correspondente. Este resultado fortalece a base estática do grafo e deve ser combinado com a análise de identidade de receiver e semântica, ainda pendentes.
