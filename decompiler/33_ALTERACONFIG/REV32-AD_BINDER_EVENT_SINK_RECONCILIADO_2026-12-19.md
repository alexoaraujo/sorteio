# REV32-AD — reconciliação dos slots EVENT_SINK com AC-R49/AC-R50

Data: 2026-12-19  
Branch: `decompiler`  
Binário: `decompiler/utilitários/AlteraConfig.exe`  
SHA-256: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`

## Objetivo

Reconciliar a documentação REV32-AB (35 estruturas auxiliares, seis callbacks não nulos) com os readbacks Ghidra AC-R49/AC-R50, sem confundir o campo `aux+0x18`, os três slots IUnknown e os destinos dos callbacks.

## Evidência de contagem

No artefato Ghidra AC-R49 (run `50461314221`), `pointer-hits.tsv` e `target-references.tsv` registram:
- 35 células apontando para `00401D50`;
- 35 células apontando para `00401D56`;
- 35 células apontando para `00401D5C`.

As células aparecem em trios contíguos nos offsets `aux+0x0C`, `aux+0x10` e `aux+0x14`. Isso é compatível com os três métodos IUnknown já identificados como EVENT_SINK_QueryInterface, EVENT_SINK_AddRef e EVENT_SINK_Release.

## Seis slots callback reconciliados

Os seis ponteiros não nulos documentados em REV32-AB aparecem como células `aux+0x18` no readback AC-R49. A base auxiliar abaixo é calculada por `pointer_cell - 0x18`; os endereços dos três slots IUnknown são calculados por `base + 0x0C/+0x10/+0x14`.

| Formulário/controle | Base auxiliar | QI slot | AddRef slot | Release slot | aux+0x18 (thunk) | Destino |
|---|---:|---:|---:|---:|---:|---:|
| frmConfigura / cmdOk | `00403864` | `00403870` | `00403874` | `00403878` | `0040387C → 00403C38` | `004071F0` |
| frmConfigura / optLoto | `004035A0` | `004035AC` | `004035B0` | `004035B4` | `004035B8 → 00403C6C` | `0040AB30` |
| frmConfigura / optLotoMania | `00403788` | `00403794` | `00403798` | `0040379C` | `004037A0 → 00403C79` | `0040AE30` |
| frmVBGuard / cmdAcao | `00402948` | `00402954` | `00402958` | `0040295C` | `00402960 → 00402D3E` | `0040D200` |
| frmVBGuard / cmdEmail | `00402B14` | `00402B20` | `00402B24` | `00402B28` | `00402B2C → 00402D24` | `0040C730` |
| frmVBGuard / cmdImprimir | `00402CC8` | `00402CD4` | `00402CD8` | `00402CDC` | `00402CE0 → 00402D65` | `0040D530` |

Os destinos dos thunks são confirmados por referências de salto incondicional no artefato:
- `00403C38 → 004071F0`
- `00403C6C → 0040AB30`
- `00403C79 → 0040AE30`
- `00402D3E → 0040D200`
- `00402D24 → 0040C730`
- `00402D65 → 0040D530`

A localização de `optLotoMania` merece uma distinção documental: o readback mostra a célula `aux+0x18` em `004037A0`. O endereço `004037A8` que aparece como `table_entry` em uma versão anterior do checkpoint AC-R49 não deve ser tratado como sinônimo dessa célula sem rastrear a estrutura externa que o contém.

## O que foi e não foi fechado

**Fechado no nível estático do PE:**
- 35 trios de slots IUnknown referenciando os três thunks comuns;
- seis células `aux+0x18` não nulas, com seis destinos distintos;
- associação dos seis destinos aos procedimentos dos dois formulários;
- correspondência das seis células com os endereços auxiliares e seus slots IUnknown adjacentes.

**Ainda pendente:**
- demonstrar qual rotina do runtime cria/inicializa cada EVENT_SINK;
- provar chamada a FindConnectionPoint/Advise ou mecanismo interno equivalente;
- localizar cookies por controle e provar Unadvise;
- estabelecer ordem e contagem de AddRef/Release no unload;
- obter o corpo/versão compatível de MSVBVM60.DLL ou captura dinâmica controlada para fechar o ciclo runtime.

Os 29 campos nulos permanecem confirmados pela análise documental anterior REV32-AB; o scanner AC-R49 procura valores-alvo não nulos e, por si só, não contabiliza células zero.

## Limites de segurança e proveniência

A análise foi estática no Ghidra 12.2. O executável não foi executado, alterado, registrado ou conectado a controles/serviços. Os artefatos AC-R49/AC-R50 foram produzidos a partir do PE identificado pelo SHA-256 acima. A inferência de base auxiliar usa a posição dos slots já documentados; não atribui semântica a campos adjacentes não analisados.

**Conclusão:** o binder estático entre as 35 estruturas auxiliares, os seis callbacks e os respectivos destinos de aplicação está reconciliado. A instanciação e o ciclo de vida runtime dos sinks continuam parcialmente rastreados, não concluídos.
