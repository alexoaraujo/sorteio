# REV22 — IID ADO Connection e hipótese de coclasse

Data: 2026-12-17  
Branch: `decompiler`  
Escopo: Sorteio.exe, AlteraConfig.exe e artefatos recuperados do próprio repositório.  
Método: leitura estática de PE maps, TypeLib ADO 2.5, VBP, DSR/DSX e tabelas de receptores. Nenhuma execução, ativação COM ou conexão SQL.

## 1. Resultado novo: IID 0x00418F44 decodificado por catálogo PE

O artefato `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_INIT_IIDS.csv` registra:

| VA | IID | Interface | TypeInfo |
|---|---|---|---:|
| `0x00418F44` | `00000515-0000-0010-8000-00AA006D2EA4` | `Connection15` | 62 |

O endereço `0x00418F44` é, portanto, a referência IID de `Connection15`, usada nos checks HRESULT do Main. A conclusão é corroborada pelos quatro callsites do Main em `ADO_25_RECEPTORES_V2.csv`:
- `0x004ACD17`: Connection15.Provider, slot +0x84;
- `0x004ACD7B`: Connection15.ConnectionString, slot +0x24;
- `0x004ACDE3`: Connection15.Open, slot +0x50;
- `0x004ACE41`: Connection15.State, slot +0x88.

A tabela `DE_INIT_IIDS.csv` também registra os IIDs usados no DataEnvironment:
- `0x00418EB4`: `_Connection`, IID `00000550-0000-0010-8000-00AA006D2EA4`;
- `0x00418EC4`: `_ADO`, IID `00000534-0000-0010-8000-00AA006D2EA4`;
- `0x00418ED4`: `Properties`, IID `00000504-0000-0010-8000-00AA006D2EA4`;
- `0x00418EE4`: `Property`, IID `00000503-0000-0010-8000-00AA006D2EA4`;
- `0x00418F44`: `Connection15`, IID acima.

## 2. Evidência TypeLib da coclasse ADO Connection

`ADO_25_ORIGINAL.json`, derivado da TypeLib MSADO15 2.5.4403.9, contém o registro:
- nome: `Connection`;
- GUID: `00000514-0000-0010-8000-00AA006D2EA4`;
- kind: 5 (TKIND_COCLASS).

A interface `Connection15` tem IID `00000515-0000-0010-8000-00AA006D2EA4`. A proximidade numérica dos GUIDs e a metadata da TypeLib estabelecem a coclasse ADO Connection como implementação declarada pela TypeLib para as interfaces de conexão, mas não bastam, isoladamente, para provar que o descritor interno `0x00419654` seleciona essa coclasse.

**Identidade candidata de classe:** `ADODB.Connection`, CLSID `00000514-0000-0010-8000-00AA006D2EA4`.  
**Status:** candidato fortemente compatível com o receptor; ainda não ligado estruturalmente ao descritor `0x00419654`.

## 3. Distinção entre Main e DataEnvironment

O projeto VBP recuperado declara referência explícita a OLE Automation e DERuntime/MSDERUN.DLL, mas não lista referência ADO explícita. Isso não invalida o uso ADO: o DataEnvironment do projeto usa interfaces ADO em runtime e o executável contém TypeLib/contratos ADO recuperados.

O arquivo `envJogoBingo.dsr` mostra que `envJogoBingo.Proc_1_0_47ACD0`:
1. obtém `DataEnvironment.Connections(0)` por DISPID 0x3E9;
2. consulta `Properties`;
3. atribui `Data Source`, `Initial Catalog`, `User ID` e `Password`;
4. chama `Open` na conexão.

O DataEnvironment usa IID `_Connection` em seu getter/contrato, enquanto o Main usa `Connection15` nos callsites identificados. Não presumir que o objeto `conBingo` do designer seja a mesma instância global `0x004DC0A8`; a identidade e a relação de ownership entre ambos não foram demonstradas.

## 4. Estado do descritor 0x00419654

O Main em `0x004ACC40` contém:
- teste do global `0x004DC0A8`;
- se nulo, push do global e push de `0x00419654`;
- chamada indireta da IAT identificada como `__vbaNew2`;
- referência resultante usada como receptor local para os quatro membros Connection15.

Isso é consistente com criação/inicialização de um objeto ADO Connection pelo runtime VB6. Mas a estrutura em `0x00419654` ainda não foi decodificada byte a byte e o catálogo atual não estabelece uma relação direta entre esse endereço e o registro coclass `00000514-...`.

As análises existentes de `DE_NEW2_INTERFACE_METADATA.json` e `VALIDACAO_DE_NEW2_FACTORY.json` referem-se a outro ObjectInfo (`0x0040EDDC`) e outro global (`0x004DC064`), associado ao DataEnvironment. Elas não podem ser reaproveitadas como identificação do descritor de Main. Essa separação é obrigatória.

## 5. Conclusões por nível de certeza

| Afirmação | Estado | Base |
|---|---|---|
| `0x00418F44` representa IID de Connection15 | Confirmado | DE_INIT_IIDS.csv + checks HRESULT |
| Main usa Connection15 | Confirmado | TypeLib + quatro callsites V2 |
| A TypeLib declara coclasse Connection CLSID `00000514-...` | Confirmado | ADO_25_ORIGINAL.json |
| O objeto do Main é compatível com ADO Connection | Fortemente sustentado | vtable/callsites Connection15 + classe Connection da TypeLib |
| `0x00419654` contém/representa exatamente esse CLSID | Não demonstrado | bytes/estrutura ainda não decodificados |
| Main e DataEnvironment compartilham a mesma instância | Não demonstrado | globals/receptores distintos; sem def-use de alias |
| Provider e ConnectionString são aceitos em runtime | Não testado | nenhuma ativação COM/conexão |

## 6. Próxima investigação P0

1. Decodificar a região PE de `0x00419654` usando a imagem PE original (RVA, seção e offset físico) e identificar os campos do descritor.
2. Localizar referências ao mesmo endereço em tabelas de import/class/typeinfo e compará-las com o registro coclass Connection da TypeLib.
3. Verificar se o helper `__vbaNew2` para esse descritor cria uma classe COM por CLSID, um wrapper VB6 ou uma referência de objeto já registrada.
4. Rastrear stores e aliases de `0x004DC0A8` e comparar com a conexão `conBingo` obtida de `DataEnvironment.Connections(0)`.
5. Só depois promover o CLSID candidato a identificação conclusiva.

## 7. Limites

Nenhum binário foi executado, nenhum COM foi ativado, nenhum Registro foi alterado e nenhuma conexão SQL foi tentada. A identificação do IID é conclusiva; a identificação da coclasse específica instanciada pelo descritor `0x00419654` permanece pendente. Não publicar valores de credenciais nem tratar o arquivo físico `meta.ini` artificial como evidência.
