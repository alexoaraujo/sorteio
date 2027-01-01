# AUD-781 — Extração estática de membros True DBInput e evidência do literal de data — 2026-12-31

## Escopo e método

Foram lidos os quatro blobs PE/OCX diretamente pelo conteúdo Base64 retornado pelo GitHub e analisados em memória como bytes. A extração usou os diretórios de recursos PE e os segmentos MSFT TypeLib, sem carregar DLL/OCX, sem COM, sem registro e sem execução.

O algoritmo de leitura TypeInfo/FUNCDESC foi portado para uma rotina JavaScript transitória nesta sessão, seguindo o layout usado pelo parser histórico `decompiler/14_FERRAMENTAS/analisar_typelib_msft.py`. Não foi executado o novo script Python no Windows; o Desktop Commander continua indisponível por limite mensal. Esta extração independente fornece evidência estática para os resultados abaixo, mas não substitui os testes unitários e a revisão formal do parser Python.

## Identidade dos blobs

| Binário | Blob SHA | Tamanho em bytes | Recurso MSFT | TypeInfos |
|---|---|---:|---:|---:|
| `Sorteio/tinumb6.ocx` | `68a52a7249c5dffa2e6678adf8854aaef338f1ec` | 250.002 | offset 178.368, 35.480 bytes | 40 |
| `Sorteio/tidate6.ocx` | `acf162cf1daa51bd1e88b72743be0de16b5201bc` | 278.633 | offset 193.760, 46.284 bytes | 50 |
| `Sorteio/titime6.ocx` | `b00c834124a6c091d1c12eea22dbe1de1af0c78d` | 248.962 | offset 177.600, 36.412 bytes | 41 |
| `Sorteio/ssdw3bo.ocx` | `bd35688410c699c0b4c45def08c893efc27fcb65` | 913.066 | offset 747.080, 98.176 bytes | 92 |

Um recurso MSFT foi localizado em cada binário. Os totais de funções declaradas e registros de função percorridos coincidiram em todos os TypeInfos com funções nos quatro arquivos: TDBNumber 205; TDBDate 262; TDBTime 197; DataWidgets 266. Esta consistência é uma verificação estrutural, não prova de correção semântica de cada assinatura.

## Interfaces True DBInput identificadas

| Binário | Interface | IID | Funções declaradas | Percorridas |
|---|---|---|---:|---:|
| tinumb6.ocx | `ITDBNumber` | `49CBFCC1-1337-11D2-9BBF-00A024695830` | 101 | 101 |
| tidate6.ocx | `ITDBDate` | `A49CE0E2-C0F9-11D2-B0EA-00A024695830` | 122 | 122 |
| titime6.ocx | `ITDBTime` | `66A5AC42-25A9-11D2-9BBF-00A024695830` | 108 | 108 |

## Membros Value e Text

A leitura das tabelas de membros nas três interfaces produziu:

| Interface | Membro | DISPID | InvKind | Offset vtable |
|---|---|---:|---|---:|
| ITDBNumber | Text | `0x44` | PROPERTYGET | `0x180` |
| ITDBNumber | Text | `0x44` | PROPERTYPUT | `0x184` |
| ITDBNumber | Value | `0x0` | PROPERTYGET | `0x188` |
| ITDBNumber | Value | `0x0` | PROPERTYPUT | `0x18C` |
| ITDBDate | Text | `0x4E` | PROPERTYGET | `0x1C0` |
| ITDBDate | Text | `0x4E` | PROPERTYPUT | `0x1C4` |
| ITDBDate | Value | `0x0` | PROPERTYGET | `0x1D0` |
| ITDBDate | Value | `0x0` | PROPERTYPUT | `0x1D4` |
| ITDBTime | Text | `0x48` | PROPERTYGET | `0x198` |
| ITDBTime | Text | `0x48` | PROPERTYPUT | `0x19C` |
| ITDBTime | Value | `0x0` | PROPERTYGET | `0x1A8` |
| ITDBTime | Value | `0x0` | PROPERTYPUT | `0x1AC` |

Os nomes, DISPIDs e invkind são extraídos das tabelas TypeInfo das interfaces identificadas pelos IIDs acima. Os offsets são offsets de vtable declarados no TypeLib, não offsets de campo de objeto VB6.

## DataWidgets — correção de cVars e propriedades dispatch

O TypeInfo `_DSSDBCombo` foi identificado no blob `ssdw3bo.ocx`, IID `4A4AA698-3E6F-11D2-822F-00104B9E07A1`. A inspeção do cabeçalho revelou `cFuncs=35` e `cVars=85`. O primeiro parser calculava a tabela de offsets de nomes usando somente `cFuncs`, deslocando-a em `85*4=340` bytes. O parser foi corrigido para posicionar os nomes depois de todos os MEMBERIDs de funções e variáveis e agora percorre os registros `MSFT_VarRecord` (base de 0x14 bytes, tamanho declarado no campo Info). O layout dos registros foi cruzado com a documentação pública de `msft-typelib` e a estrutura dos segmentos com seu overview: https://docs.rs/msft-typelib/latest/src/msft_typelib/var.rs.html e https://docs.rs/msft-typelib/latest/msft_typelib/.

A reextração independente por bytes confirmou:
- 35/35 registros de função;
- 85/85 registros de variável;
- `Text`: DISPID `0xFFFFFDFB`, VARKIND 3 (`VAR_DISPATCH`), datatype inline `0x80080008`;
- `Value`: DISPID `0x2E`, VARKIND 3 (`VAR_DISPATCH`), datatype inline `0x800C000C`.

Isso corrobora de forma independente os membros `Value` e `Text` citados em AUD-778. O tipo codificado foi preservado no relatório como VARTYPE bruto; não se infere comportamento de runtime a partir dele.

## Literal em 0041961C — correção de interpretação

O endereço virtual `0041961C`, usado em `frmProgramacao.frm` antes da primeira chamada late-bound de `cmdProcessar`, foi mapeado no PE `Sorteio/Sorteio.exe` (blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, 924.467 bytes). A região contém um BSTR/constante Unicode com o texto `dd/mm/yyyy`, precedido pelo comprimento `0x14` em bytes.

Portanto, `0041961C` NÃO é o nome de uma propriedade COM. A constante é uma máscara de data. A presença dela no bloco, por si só, não identifica se a chamada late-bound consulta `Value`, `Text` ou outro membro. Esta constatação evita atribuir incorretamente a string de formatação ao nome do membro.

## Impacto nos 15 callsites de AUD-777

As interfaces TypeLib demonstram que `Value` e `Text` existem em TDBNumber, TDBDate e TDBTime, com DISPIDs distintos para `Text` e DISPID zero para `Value`. Isso reduz o espaço de candidatos, mas não resolve a chamada feita pelo helper `__vbaLateIdCallLd` em cada um dos 15 endereços de AUD-777. É necessário recuperar os argumentos efetivos do helper (incluindo o BSTR de nome de membro e o receptor IDispatch) e correlacioná-los com a interface de cada controle.

A matriz de controles e classes permanece conforme AUD-777; nenhuma das 15 chamadas foi promovida a propriedade confirmada.

## Estado

- Recursos MSFT PE: **4/4 encontrados**.
- TypeInfo interfaces True DBInput: **3/3 identificadas por IID**.
- Membros Value/Text em TDBNumber/Date/Time: **12 registros extraídos e contagens de função coincidentes**.
- TypeInfo `_DSSDBCombo`: **35/35 funções e 85/85 variáveis percorridas; Value/Text extraídos após correção de cVars**.
- Testes sintéticos adicionados para HELPDLLFLAG, posicionamento de nomes após cFuncs+cVars e VARDESC mínimo/truncado: **criados, ainda não executados**.
- Literal `0041961C`: **identificado como máscara BSTR `dd/mm/yyyy`, não nome de membro**.
- Testes do parser Python e suíte: **pendentes**, não executados.
- Correlação definitiva dos 15 late-bound callsites: **pendente**.

## Próxima etapa

1. Expandir fixtures sintéticas independentes para TypeInfo, FUNCDESC e VARDESC, incluindo interfaces dispatch e dual.
2. Executar os testes Python e a suíte completa quando o ambiente remoto estiver disponível.
3. Extrair argumentos e BSTR de nome de membro nos 15 callsites a partir dos bytes do executável e do listing, sem supor `Value`.
4. Atualizar a matriz AUD-777 somente após correlação explícita de cada receptor e chamada.

Nenhum binário foi executado ou carregado; nenhum controle COM foi instanciado; nenhum banco foi acessado; nenhum merge foi realizado.


### Correction - tracked SSDW3BO artifact size (2027-01-01)

The tracked `Sorteio/ssdw3bo.ocx` file was reverified at 898,096 bytes, SHA-256 `252848027D55415F24BACD84954F920DCFC4423D229824A9777AF460AFB4AADE`, Git blob `bd35688410c699c0b4c45def08c893efc27fcb65`. `git cat-file -s` for that exact blob returns 898,096. The 913,066-byte figure in the historical table above is incorrect for this tracked blob and is superseded by 898,096. See AUD-906.
