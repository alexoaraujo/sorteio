# AUD-764 — Integração dos contratos COM/ADO em Python e C# — 2026-12-30

## Objetivo

Publicar no código auxiliar Python e C# o catálogo estático de membros ADO já correlacionados por receptor, IID, slot de vtable e typelib. O catálogo é documental e não executa COM, SQL ou acesso a banco.

## Contratos integrados

| Interface | IID | Membro | Slot | DISPID | Invocação | Parâmetros |
|---|---|---|---:|---:|---|---:|
| Connection15 | `00000515-0000-0010-8000-00AA006D2EA4` | Execute | `+40h` | 6 | method | 4 |
| Recordset15 | `0000050E-0000-0010-8000-00AA006D2EA4` | Source | `+70h` | `03F3h` | property_put | 1 |
| Recordset15 | mesmo | Open | `+A0h` | `03FEh` | method | 5 |
| Recordset15 | mesmo | Filter | `+C0h` | `0406h` | property_put | 1 |
| Recordset15 | mesmo | EOF | `+50h` | `03EEh` | property_get | 0 |

Os DISPIDs de Filter e EOF foram conferidos diretamente em `ADO_25_VTABLE_INTEGRAL.csv` e `ADO_25_CALLS_PE_V2.csv`; a versão inicial do catálogo foi corrigida antes da conclusão desta auditoria.

## Arquivos atualizados

### Python Qt / inventário ADO
- `python_qt/ado_contracts.py`: adiciona `AdoMemberContract`, `ADO_MEMBER_CONTRACTS`, `get_ado_member` e validação de duplicidade/valores.
- `python_qt/tests/test_ado_inventory.py`: adiciona testes para os cinco membros e DISPIDs corrigidos.

### Python reconstrução
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/ado_com_contracts.py`: novo catálogo puro, sem conexão COM/ADO.
- `reconstruction/sorteio_python/tests/test_ado_com_contracts.py`: testes de IID, slot, DISPID, invocação e rejeição de membro desconhecido.

### C# .NET 8
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/AdoComContracts.cs`: novo catálogo estático com validação de unicidade e integridade.
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs`: `--self-test` valida os cinco contratos e seus slots/DISPIDs.

## Limites e segurança

- O catálogo não instancia objetos ADO, não chama Connection.Execute, Recordset.Open, Source, Filter ou EOF.
- Não foi criado um executor SQL adicional.
- Os projetos modernos continuam usando seus adaptadores parametrizados já existentes; o catálogo é apenas evidência estática para auditoria e documentação.
- A assinatura da typelib não prova, isoladamente, todos os argumentos físicos de cada callsite. As exceções e defaults são tratados nos relatórios AUD-759 a AUD-763.
- Não foi feita equivalência dinâmica VB6/ADO.

## Validação

- A estrutura de dados do catálogo foi conferida por inspeção estática e um teste isolado do modelo de metadados (5/5 entradas).
- Os testes de projeto Python e o build/self-test C# foram adicionados, mas **não foram executados nesta etapa**: o agente de execução remota informou limite mensal de uso e bloqueou novas chamadas. Nenhum resultado de build/teste é declarado.
- A validação integral deve ser executada quando o ambiente local voltar a permitir execução, sem carregar o VB6 original nem acessar banco de produção.

## Branch

`reconstruction/vb6-source-parser-20261230` permanece 95 commits à frente e zero atrás de `docs/aud-242-form-descriptor-20261228`. Nenhum merge foi realizado.

## Salvaguardas

Somente metadados e código-fonte auxiliar foram alterados. Nenhum EXE, DLL, OCX, typelib ou componente COM foi carregado/executado; nenhum SQL foi executado e nenhum banco foi acessado.
