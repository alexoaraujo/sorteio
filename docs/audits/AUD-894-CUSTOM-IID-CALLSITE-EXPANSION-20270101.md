# AUD-894 - Expansao cross-scope do IID 0104BAD2-9AB4-4207-9093-899F473E8B02

**Data:** 2027-01-01
**Branch:** `reconstruction/vb6-source-parser-20261230`
**Binario:** `Sorteio/Sorteio.exe` (PE32/i386, ImageBase `0x00400000`)
**Fontes:** AUD-727, AUD-309 e bytes do executavel versionado.

## 1. Achado

O IID `0104BAD2-9AB4-4207-9093-899F473E8B02`, referenciado pelo ponteiro VA `0x004196DC`, nao aparece apenas nos dois callsites `Form_Load` registrados em AUD-727. A busca binaria confirmou **tres referencias** ao ponteiro `0x004196DC` no executavel. A terceira referencia e um callsite COM estatico em `Rotinas.Proc_14_13_4ACC40`, fora dos grupos de escopo `FORM_FLOW` e `TIMERS_ADO` do inventario AUD-727.

| Procedimento | Call VA | Receptor | Slot | Inicio do caminho HRESULT |
|---|---:|---|---:|---:|
| `frmSorteioRandomico.Form_Load` | `004B5002` | `[EBP+08]` (`this`) | `0x50` | `004B5016` |
| `frmSorteioRandomico.Form_Load` | `004B5412` | `[EBP+08]` (`this`) | `0x54` | `004B5426` |
| `Rotinas.Proc_14_13_4ACC40` | `004ADA39` | `[EBP-0xC0]` (objeto COM local) | `0x2B0` | `004ADA50` |

Os tres opcodes de chamada e as sequencias de verificacao HRESULT foram confirmados diretamente nos bytes do PE. O ponteiro `0x004196DC` aponta para os 16 bytes do IID esperado; o mesmo GUID tambem aparece em uma segunda localizacao de dados no executavel.

## 2. Interpretacao do escopo

AUD-727 contem 502 linhas e seus grupos sao `FORM_FLOW` (129) e `TIMERS_ADO` (373), cobrindo `frmSorteioRandomico.frm`, `frmSorteioRandomico` e `qryBINGO`. A terceira chamada pertence a `Rotinas` e, portanto, nao deve ser somada ao conjunto AUD-727 como se fosse uma falha de contagem dentro do escopo declarado. AUD-894 amplia a investigacao para fora daquele recorte.

A associacao do terceiro callsite a `Rotinas.Proc_14_13_4ACC40` e consistente com o endereco de entrada documentado em AUD-309. O objeto receptor esta guardado em `[EBP-0xC0]`; ele nao e o parametro `this` diretamente. O historico de atribuicoes dessa variavel mostra que o local recebe resultados de chamadas COM anteriores. Nao foi provado que esse objeto seja a mesma instancia de formulario do `Form_Load`.

## 3. O que permanece desconhecido

- Nome da interface e semantica dos slots `0x50`, `0x54` e `0x2B0`.
- Identidade concreta e origem do objeto local `[EBP-0xC0]` no terceiro callsite.
- ABI, contrato de limpeza de pilha e significado dos retornos.
- Relacao do IID customizado com a interface VB6 `_Form` cujo GUID separado aparece adjacente na tabela de GUIDs. Proximidade fisica de GUIDs nao prova heranca, agregacao ou identidade.

Nao promover o nome `VB6._Form` nem qualquer outro nome de interface para o IID `0104BAD2...` com base apenas na vizinhanca dos registros.

## 4. Validacoes reproduziveis

- PE32/i386, ImageBase `0x00400000`.
- Os bytes nos tres enderecos `call_va` correspondem aos opcodes registrados no CSV.
- Os tres caminhos de erro empilham o slot e o ponteiro `0x004196DC` antes de chamar `__vbaHresultCheckObj` em IAT VA `0x004010A8`.
- O ponteiro `0x004196DC` e encontrado tres vezes no codigo/dados; o IID de 16 bytes e armazenado em duas localizacoes.
- Nenhum binario foi executado e nenhum OCX foi carregado.

O CSV anexo fornece o crosswalk por callsite e os marcadores de validacao. AUD-727 permanece inalterado porque sua selecao de grupos continua correta; AUD-894 documenta a extensao cross-scope.


## 4.1. Proveniencia do receiver do terceiro callsite

A analise do fluxo local em `Rotinas.Proc_14_13_4ACC40` refinou a origem de `[EBP-0xC0]`:

- `004AD973`: testa se o global `[0x004DC0FC]` esta nulo.
- `004AD97C`/`004AD981`: em caso nulo, empilha o endereco global `0x004DC0FC` e o descritor `0x004151B0`.
- `004AD986`: chama a IAT `0x0040129C`, identificada pelo import table como `MSVBVM60.__vbaNew2`.
- `004AD9A2`/`004AD9A8`/`004AD9AA`: carrega o ponteiro do objeto armazenado em `[0x004DC0FC]` para `[EBP-0xC0]`.
- `004ADA39`: usa esse receiver global/local para a chamada indireta no slot `+0x2B0`.

Portanto, o terceiro receiver nao e simplesmente o parametro `this`: e um objeto global VB6 em `0x004DC0FC`, inicializado condicionalmente por `__vbaNew2` com descritor em `0x004151B0`. O nome/classe representado pelo descritor e a identidade COM exata continuam sem resolucao; nao inferir que seja `frmSorteioRandomico` ou qualquer controle especifico.

A verificacao foi feita por leitura estatica dos bytes do PE e da tabela de imports. O runtime VB6 nao foi carregado nem executado.

## 5. Proxima etapa

Rastrear a origem de `[EBP-0xC0]` em `Rotinas.Proc_14_13`, identificar o objeto e a interface efetiva, e comparar a estrutura de vtable dos tres slots com os metadados do runtime VB6. Manter a semantica como `UNRESOLVED` ate obter uma correspondencia independente de IID/TypeInfo/ABI.
