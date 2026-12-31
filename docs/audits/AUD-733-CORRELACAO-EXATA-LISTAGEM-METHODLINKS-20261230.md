# AUD-733 — Correlação exata entre listagem VB6 e FORM_METHODLINKS_V4

**Data:** 2026-12-30  
**Branch de implementação:** `reconstruction/vb6-source-parser-20261230`  
**Listagem de entrada:** `Sorteio_reconstruido_REV32_AQ.bas`  
**Blob da listagem:** `9ce69a0ca503c17f12af5dd7d2d695f462d77e68`  
**Parser:** `tools/vb6_listing_parser.py`  
**Correlator:** `tools/vb6_methodlinks_correlator.py`  
**MethodLinks de referência:** branch `audit/dbbingo-origem-2004-20261215`, `decompiler/15_SORTEIO_EXE/03_CONTRATOS/FORM_METHODLINKS_V4.csv`, blob `2bf9a7b909127c2ccb49187c8d11c6b5c10b9ab4`

## 1. Resultado reproduzível

O correlator compara somente endereços normalizados para oito dígitos hexadecimais. Não utiliza nome de procedimento, formulário ou slot para fabricar correspondências.

| Medida | Resultado |
|---|---:|
| Endereços únicos na listagem | 142 |
| Linhas MethodLinks `native_jmp` com destino | 104 |
| Correspondências por endereço exato | 104/104 |
| Destinos MethodLinks sem correspondência | 0 |
| Endereços da listagem sem MethodLink | 38 |
| Testes unitários do correlator | 2/2 aprovados |

Distribuição das 104 correspondências por origem do endereço na listagem:

| Origem | Correspondências |
|---|---:|
| Comentário de assinatura (`signature_comment`) | 59 |
| Nome gerado pelo decompilador (`procedure_name`) | 45 |

Distribuição de `basis` preservada do MethodLinks:

| Basis | Correspondências |
|---|---:|
| `anchored_base` | 56 |
| `callsite_signature_correlated_base` | 31 |
| `pubvardesc_anchored_base` | 12 |
| `candidate_base` | 5 |

## 2. Validação executada

Execução no dispositivo autorizado Windows, Python 3.14.7, usando a listagem integral já analisada e o CSV MethodLinks original recuperado da branch de evidência:

- 104 destinos `native_jmp` encontraram endereço igual após normalização.
- 0 destinos MethodLinks ficaram sem correspondência.
- 38 endereços distintos da listagem não aparecem como destino `native_jmp` no arquivo MethodLinks fornecido.
- `python -m unittest tools.tests.test_vb6_methodlinks_correlator -v`: 2 testes aprovados.
- `python -m py_compile tools/vb6_methodlinks_correlator.py`: concluído sem erro.
- Arquivos gerados no diretório temporário `C:\\Temp\\vb6-listing-parser-test\\methodlinks-correlation`: `correlation.json` e `correlation.csv`.

## 3. Interpretação e limites

A igualdade exata de VA é uma correlação estática entre a listagem e os destinos do MethodLinks. Ela **não** prova que o método foi invocado em runtime, que o receiver efetivo foi identificado, nem que a semântica VB6 foi recuperada.

As 45 correspondências cujo endereço veio do nome gerado pelo decompilador continuam marcadas como heurísticas. A correlação não eleva automaticamente esses rótulos a entradas nativas comprovadas. Os 5 registros com `candidate_base` também conservam explicitamente essa base de evidência.

Os 38 endereços sem MethodLink não são classificados como erros: o CSV MethodLinks cobre alvos de seus próprios formulários/slots e não é inventário exaustivo de todas as funções da listagem.

Nenhum EXE, DLL, OCX, typelib ou objeto COM foi carregado ou executado. Nenhum banco de dados foi acessado. Nenhum artefato original foi alterado.

## 4. Próxima etapa

Cruzar as 45 entradas heurísticas com os mapas PE e intervalos de procedimentos, preservando os 59 endereços obtidos em comentários como categoria separada. Em seguida, cruzar os 38 endereços sem MethodLink com os inventários de chamadas diretas, eventos e demais tabelas de VA, sem inferir equivalência por nome.

**Conclusão:** 104/104 destinos MethodLinks `native_jmp` têm correspondência exata de endereço na listagem VB6 analisada. A correspondência é estática; receiver, dispatch runtime e semântica de código permanecem fora do escopo desta validação.
