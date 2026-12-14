# Marco 05 — revisão focada COM/DSX
Marco 04: run 49337713853, job 151824014096, artifact 16781533201, SHA-256 053ef428680645578aad9b2154fce7fa12b87ffbfaef6e16eef4e7a9ad15f7cb. 124538 CALLs, 19656 slots candidatos, 505 sobreposições históricas, nenhum novo receptor comprovado. PASS de infraestrutura, não de semântica.

## Evidência anterior reconciliada
- MethodLinks 0040F1A8 -> 0040F878 -> 0047ACD0 e 0040F1AC -> 0040F885 -> 0047B890. +6F8/+6FC: três sites históricos em outros ObjectInfo (0040D5F0/0040E73C), não prova de envJogoBingo. Slot de evento 1Ch distinto.
- 6606D4F3 é CALL [EAX+30h], seletor 2Dh; célula 6602AEB8 contém 660851EF (base candidata 6602AE88). Não prova receptor. O produtor IStream do ramo 6606D477 passa por 66054C60 -> 66053E8B; vtable 66028D10 (14 slots), IID em 66030980. Produtor específico de Load/Init do descritor PE ainda não provado.
- 0040D8FC: GUID +04 EE42864D-B17A-4963-A5C4-2B75BD3A2894; +2C=0; CLSID DataEnvironment +30 3D5C6BF2-69A3-11D0-B393-00A0C9055D8E. MSDERUN importa CreateStreamOnHGlobal/GetHGlobalFromStream; atribuição Load/Init e ownership pendentes.

## Automação
Workflow 11 baixa o grafo fixado, verifica identidade/bytes, ponteiros, cadeia rel32 e vtable IStream, gera xrefs de DWORD e operandos decodificados em três PEs, janelas limitadas de desmontagem e candidatos DSX por PUSH literal seguido de CALL no mesmo segmento linear (até 64 bytes e sem transferências intermediárias). Proximidade não comprova argumento, receptor, alcance, nem comando. Preserva os 23 pendentes (11 Recordset/12 command-only), sem promover chamadas; inclui SQLite, relatório e fila por DISPID. CI deve validar o resultado antes de atualizar contagens.

## Próximo ponto P0
Validar execução 11; rastrear stores da vtable candidata e def-use de arg2 de 6606D477; consumidor +14h dos registros 6610DCB8/6610DCF8; ligação entre descritor 0040D8FC e Load/Init; revisar candidatos DSX e designer MethodLinks. 1470 avaliações VB6 previstas/0 executadas. Sem alteração de binários, CSVs históricos ou fonte funcional. Este marcador local evita disparar nova desmontagem por alteração de ULTIMO_PONTO.md.
