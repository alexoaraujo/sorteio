# REV20 — Identificação formal dos slots ADO de Main pela TypeLib 2.5

Data: 2026-12-17  
Branch: decompiler  
Escopo: correlação estática do PE recuperado com a TypeLib ADO 2.5 presente no repositório. Sem execução do executável, COM ou SQL.

## 1. Resultado

Os quatro slots usados pela rotina `Proc_11_16_4ACC40` em `qryBINGO.bas` coincidem exatamente com os offsets da interface `Connection15` na TypeLib ADO 2.5:

| Slot | VA do call | Membro | Invkind | IID da interface |
|---|---:|---|---|---|
| `+0x84` | `0x004ACD17` | `Provider` (put) | 4 | `00000515-0000-0010-8000-00AA006D2EA4` |
| `+0x24` | `0x004ACD7B` | `ConnectionString` (put) | 4 | mesmo |
| `+0x50` | `0x004ACDE3` | `Open` | 1 | mesmo |
| `+0x88` | `0x004ACE41` | `State` (get) | 2 | mesmo |

A concordância é exata entre os offsets do PE e os registros de `ADO_25_VTABLE_INTEGRAL.csv` / `ADO_25_METODOS_EXPANDIDOS.csv`. Portanto, os nomes formais desses quatro membros deixam de ser apenas hipóteses baseadas na ordem dos argumentos: estão confirmados pela metadata ADO 2.5 que acompanha o projeto.

## 2. Evidência primária no Main

Arquivo: `decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas`  
Procedimento: `Proc_11_16_4ACC40`  
Intervalo: `0x004ACC40–0x004ACE88`

- `0x004ACCB4–0x004ACCC4`: se o global `0x004DC0A8` estiver nulo, `__vbaNew2` inicializa a referência usando o descritor `0x00419654`.
- `0x004ACCE0–0x004ACCEA`: copia a referência global para `var_D4`.
- `0x004ACCF7`: chama `IniVarConexao`.
- `0x004ACD03–0x004ACD17`: passa o literal `SQLOLEDB` ao setter no slot `+0x84`.
- `0x004ACD65–0x004ACD7B`: passa o global `0x004DC0AC` ao setter no slot `+0x24`.
- `0x004ACDC3–0x004ACDE3`: empilha três Variants `VT_ERROR / DISP_E_PARAMNOTFOUND` e o valor `-1`, e chama o slot `+0x50`. A assinatura ADO identifica esse slot como `Open`; o padrão de argumentos é compatível com a chamada usando parâmetros opcionais ausentes e opção `-1`.
- `0x004ACE24–0x004ACE41`: chama o getter no slot `+0x88`, armazenando o resultado em `var_BC`.
- `0x004ACE88–0x004ACF42`: se `var_BC = 0`, emite beep, apresenta “Falha ao tentar acesso aos dados.” e encerra via `__vbaEnd`.

## 3. Metadata ADO usada

Arquivos do projeto:

- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/ADO_25_VTABLE_INTEGRAL.csv`
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/ADO_25_METODOS_EXPANDIDOS.csv`
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/ADO_25_PROPERTY_CONTRATOS.json`
- `decompiler/MDAC_TYP_extraido/typelib/VALIDACAO.md`
- `decompiler/MDAC_TYP_extraido/typelib/MSADO15_2_5.tlb`

A validação existente registra MSADO15 versão 2.5, 95 TypeInfos e hash SHA-256 da TypeLib. A extração foi estática, sem registrar ou executar a DLL.

## 4. Precisão sobre a identidade do objeto

A metadata confirma que os slots observados têm o contrato da interface ADO `Connection15`. O IID catalogado para essa interface é `{00000515-0000-0010-8000-00AA006D2EA4}`.

Entretanto, a referência `0x00419654` usada por `__vbaNew2` ainda não foi decodificada neste documento até o GUID/CLSID da coclasse e sua associação explícita ao IID. Não confundir o IID da interface descrita pela TypeLib com o descritor interno de classe do projeto em `0x00419654`. O contrato dos slots está resolvido; a cadeia de instanciação/identidade COM completa continua pendente.

## 5. Questão ODBC/OLE DB continua aberta

O código de `IniVarConexao` monta, no caminho de valor vazio, uma string iniciada pelo formato ODBC `driver={SQL SERVER};server=...`. Main, por outro lado, define o provider `SQLOLEDB` e passa o global `0x004DC0AC` como `ConnectionString` ao mesmo receptor.

A TypeLib identifica os setters, mas não demonstra se essa combinação concreta é aceita pelo provider, normalizada pelo ADO ou rejeitada. Para fechar isso, é necessário analisar as regras documentadas/implementadas do provider e recuperar todos os caminhos de construção e normalização do global. Não executar a conexão de produção nem presumir sucesso.

## 6. Estado revisado

| Questão | Estado |
|---|---|
| Main chama `IniVarConexao` antes da configuração ADO | Confirmado estaticamente |
| Slot `+0x84` = Provider put | Confirmado pela TypeLib ADO 2.5 |
| Slot `+0x24` = ConnectionString put | Confirmado pela TypeLib ADO 2.5 |
| Slot `+0x50` = Open | Confirmado pela TypeLib ADO 2.5 |
| Slot `+0x88` = State get | Confirmado pela TypeLib ADO 2.5 |
| IID da interface Connection15 | Identificado pela TypeLib |
| GUID/CLSID correspondente ao descritor `0x00419654` | Pendente |
| Origem do ConnectionString em `0x004DC0AC` | Confirmada na REV19 |
| Compatibilidade da string ODBC com SQLOLEDB | Pendente |
| Conexão real ao banco | Não testada |

## 7. Próximas tarefas

1. Resolver `0x00419654` por tabela de GUIDs/CLSID e metadados VB6 do PE.
2. Correlacionar a classe instanciada com a coclasse ADO Connection e a interface Connection15, sem inferir apenas pelo nome.
3. Completar a análise dos argumentos físicos de `Open` e do significado do teste de `State`.
4. Revisar todos os caminhos de construção de `0x004DC0AC`, especialmente strings preexistentes com UID/PWD.
5. Atualizar a reconstrução executável em VB6/Python apenas após formalizar o contrato de entrada, sem incluir credenciais reais.

## 8. Limites

Nenhum binário de produção foi executado. Nenhum COM foi ativado, nenhum registro foi alterado e nenhuma conexão SQL foi tentada. O `meta.ini` físico artificial permanece excluído como evidência.
