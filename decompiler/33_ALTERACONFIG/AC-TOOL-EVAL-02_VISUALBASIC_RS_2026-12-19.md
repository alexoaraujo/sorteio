# AC-TOOL-EVAL-02 — Resultado inicial do parser VB6

Data: 2026-12-19  
Workflow: [visualbasic-rs evaluation #1](https://github.com/alexoaraujo/sorteio/actions/runs/50463162223)  
Artefato: `ac-visualbasic-rs-evaluation` (ID `17299454052`)  
Commit upstream do parser: `638ab384fa2ed395b2eb827ae89adfd9b30c11da`  
Alvo SHA-256: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1` — igual antes/depois.

## Resultado de compatibilidade

- Build Rust: sucesso.
- Leitura do PE/VB6: sucesso.
- Parser classifica o executável como VB6 nativo, runtime `9782.10`, LCID `0x0409`.
- Projeto reportado: `AlteraConfig`, UUID `2E37E642-40D0-45DB-88FE-63BFB9672229`.
- Estrutura principal: 3 objetos (duas Forms e um Module), 233 thunks, 2 recursos de formulário e 16 entradas externas.
- Cabeçalho reporta `VBHeader VA=0x00402404`, `ProjectData VA=0x004024A4`, `ObjectTable VA=0x00403C94`, `ObjectArray VA=0x00403CE8`, código nativo em `0x004071E0–0x0040D7A0`.

## Inventário extraído

| Objeto | Endereço ObjectInfo | Controles | Métodos reportados |
|---|---:|---:|---:|
| `frmConfigura` | `0x00402D80` | 25 | 7 links; Methods VA none (o parser também expõe CRIPTO) |
| `modVBGuard` | `0x004022A8` | — | 5 |
| `frmVBGuard` | `0x004026E0` | 10 | 21 |

O parser descreve campos Variant em `modVBGuard` nos offsets `+0x04` e `+0x14`. Isso é pista de layout a validar, não atribuição de finalidade.

## Reconciliação preliminar dos sinks

O dump expõe os seis callbacks Click já mapeados na revisão REV32-AD, com os mesmos destinos nativos:

| Controle | Célula de evento | Destino Click extraído |
|---|---:|---:|
| `frmConfigura.optLoto` | `00403C6C` | `0040AB30` |
| `frmConfigura.optLotoMania` | `00403C79` | `0040AE30` |
| `frmConfigura.cmdOk` | `00403C38` | `004071F0` |
| `frmVBGuard.cmdAcao` | `00402D3E` | `0040D200` |
| `frmVBGuard.cmdEmail` | `00402D24` | `0040C730` |
| `frmVBGuard.cmdImprimir` | `00402D65` | `0040D530` |

Também aparecem dois sinks Load adicionais:
- `frmConfigura.Form`: célula `00403C45`, destino `00408430`.
- `frmVBGuard.Form`: célula `00402D72`, destino `0040D5C0`.

Os dois destinos Load são achados novos do parser; precisam de confirmação por xrefs/thunks no Ghidra antes de entrarem como conclusões consolidadas. A saída mostra `Events: 0` no descritor de objetos, mas lista eventos de controle separadamente; não interpretar esse zero como ausência de handlers.

## Limites e próxima etapa

- A saída é um dump de parser experimental, não decompilação semântica completa.
- Alguns métodos aparecem apenas com assinatura/VA e corpo vazio; não inferir lógica ausente.
- CLSID/IID e GUIDs são reportados pelo parser, mas a identidade semântica e a correção de cada campo ainda precisam de typelib/consumidor independente.
- Próximo: cruzar as duas células Load com AC-R49/AC-R50 e Ghidra; gerar diff automatizado de controle/callback; testar recuperação de propriedades/formdata e recursos binários.
- Nenhum arquivo fonte reconstruído foi gerado a partir do parser; nenhum binário foi alterado ou executado.
