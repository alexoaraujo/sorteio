# AUD-890 - Inspecao interna dos blobs FRX de frmSorteioRandomico

**Data:** 2027-01-01
**Branch:** `reconstruction/vb6-source-parser-20261230`
**Escopo:** inspecao estatica dos 29 registros `OleObjectBlob` referenciados por `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm` e armazenados em `frmSorteioRandomico.frx`.

## 1. Integridade e metodo

- FRX: 14.949 bytes; SHA-256 `5fbe2ea18aff813ec24045970e10d1a621479fcd2ad5fd5ea593e4944226c239`.
- Designer: 29 referencias, 29 offsets distintos.
- Os 29 registros mantem a assinatura de framing `4C 42 09 00`; o DWORD em `+4` informa o tamanho do payload; o payload comeca em `+24`.
- A segmentacao continua contigua e cobre todo o arquivo, conforme AUD-889.
- A inspecao foi somente leitura. Nenhum OCX, IDE VB6 ou executavel foi carregado.

## 2. Classificacao por controle

| Classe declarada no designer | Blobs |
|---|---:|
| `Cartela15.ctrlCartela15` | 1 |
| `Painel.ctrlPainel` | 1 |
| `SSDataWidgets_B_OLEDB.SSOleDBCombo` | 1 |
| `Threed.SSCheck` | 1 |
| `Threed.SSCommand` | 8 |
| `Threed.SSPanel` | 17 |
| **Total** | **29** |

Os blobs nao sao 29 imagens. Sao dados persistidos de controles ActiveX/VB6; alguns contem propriedades e outros incluem recursos DIB embutidos.

## 3. Propriedades recuperadas dos controles customizados

### `Bilhete` - `Cartela15.ctrlCartela15`

O payload de 452 bytes contem dez entradas de propriedade, incluindo `_extentx`, `_extenty` e as oito propriedades de cor expostas pela TypeLib de `ctrlCartela15` (`decompiler/02_CODIGO_RECUPERADO/COM/ctrlCartela15.typelib.md`). Valores decodificados:

| Propriedade | Valor bruto DWORD | Interpretacao OLE_COLOR |
|---|---:|---|
| `_extentx` | `0x00000D8A` | 3466 HIMETRIC |
| `_extenty` | `0x000007F5` | 2037 HIMETRIC |
| `cortitulo` | `0x00000000` | `&H00000000` |
| `cortitulo_fundo` | `0x00C0FFFF` | `&H00C0FFFF` |
| `corpadrao_numero` | `0x00000000` | `&H00000000` |
| `corpadrao_fundo` | `0x00FFFFFF` | `&H00FFFFFF` |
| `corsorteado_numero` | `0x00000080` | `&H00000080` |
| `corsorteado_fundo` | `0x00C0FFFF` | `&H00C0FFFF` |
| `corarmado_numero` | `0x00000000` | `&H00000000` |
| `corarmado_fundo` | `0x0000FFFF` | `&H0000FFFF` |

A dimensao persistida confere com o designer: 1965 x 1155 twips converte para aproximadamente 3466 x 2037 HIMETRIC. Nove entradas usam comprimentos positivos coerentes com o tamanho serializado; a entrada terminal apresenta DWORD `0xFFFFFE74`, tratado como marcador/offset terminal nao interpretado, enquanto o valor de cor final de quatro bytes e legivel. Nao foi inferida a semantica desse DWORD terminal.

### `Painel` - `Painel.ctrlPainel`

O payload de 72 bytes contem `_extentx=0x1B14` (6932 HIMETRIC) e `_extenty=0x10F3` (4339 HIMETRIC). Esses valores correspondem a dimensao do designer de 3930 x 2460 twips, apos conversao HIMETRIC. A TypeLib documentada em `decompiler/02_CODIGO_RECUPERADO/COM/ctrlPainel.typelib.md` confirma que este controle expoe metodos `Bola`/`ZeraPainel` e propriedades de cor; o blob inspecionado contem apenas as duas entradas de extensao, nao os estados de execucao.

## 4. Recursos bitmap embutidos nos `Threed.SSCommand`

Foram identificadas **12 estruturas DIB** em sete controles `Threed.SSCommand`:

- cinco controles tem dois DIBs cada: `cmdPause`, `cmdPlay`, `cmdVerVenda`, `cmdCancelar`, `cmdProgramacao`;
- `cmdConfRodada` tem um DIB;
- `cmdProgramaDia` tem um DIB.

Onze DIBs usam 4 bits por pixel; um (em `cmdProgramaDia`) usa 8 bits por pixel. Todos declaram 32 x 64 pixels no cabecalho DIB, padrao compativel com icone 32 x 32 com mascara XOR/AND empilhada; o `biSizeImage` e compativel com 32 x 32 XOR mais mascara AND. Essa interpretacao estrutural nao atribui significado visual ou estado (normal/desabilitado) aos pares sem validacao da renderizacao.

Os dados foram extraidos em copias de analise fora do repositorio, sem alterar o FRX original. `cmdDt` possui blob de 96 bytes sem DIB identificado.

## 5. Combo de programacao

O payload de 962 bytes de `cboProgramacao` contem strings ASCII que incluem nomes de campo/coluna como `ID_Programacao`, `Data`, `Cd_Rodada`, `TipoRodada`, `Vl_Linha`, `Vl_Bingo`, `DescSituacao` e `Situacao`, alem de rotulos como `Tipo da Rodada`, `Vl. Linha` e `Vl. Bingo`. Isso confirma que o blob guarda metadados de coluna/ligacao de dados, mas nao foi reconstruido integralmente o esquema binario nem a ordem de todas as colunas.

## 6. Limites e conclusoes

**Confirmado:** os 29 blobs estao associados a controles concretos; foram recuperadas propriedades de extensao e cores de `Bilhete`, extensoes de `Painel`, strings de metadados de `cboProgramacao` e 12 DIBs de botoes.

**Ainda nao confirmado:** o formato completo de persistencia `Threed`; os significados dos campos binarios nao mapeados; o papel exato de cada DIB; a decodificacao integral do metadado do combo; e a identidade/versao exata das bibliotecas ActiveX `Threed` e `SSDataWidgets` usadas na compilacao original.

Nao copiar esses blobs para outros formularios nem regenerar `.frx` a partir das extracoes. O inventario por registro, incluindo hashes e posicoes DIB, esta em `AUD-890-FRX-PERSISTED-BLOB-INVENTORY.csv`.

## 7. Proximas acoes

1. Confrontar as propriedades decodificadas com as declaracoes `BeginProperty`/atributos do designer e com TypeLibs disponiveis.
2. Resolver o formato de persistencia de `Threed.SSPanel`, `SSCommand` e `SSCheck` sem carregar OCX.
3. Decodificar a tabela de colunas de `cboProgramacao` e cruza-la com `qryBINGO.bas`, `Project.vbp` e os DSX/DSR.
4. Continuar o diff propriedade a propriedade entre os dois candidatos completos de `frmSorteioRandomico`, mantendo os arquivos de origem intactos.
