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
- Identidade exata da interface `0104BAD2...` e contrato dos slots. A classe do objeto global foi correlacionada com `Cartela15.ctrlCartela15` (AUD-243).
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

Portanto, o terceiro receiver nao e simplesmente o parametro `this`: e um objeto global VB6 em `0x004DC0FC`, inicializado condicionalmente por `__vbaNew2` com descritor em `0x004151B0`. A classe do objeto global foi identificada independentemente como `Cartela15.ctrlCartela15` em AUD-243 (mesmo global `0x004DC0FC` e descritor `0x004151B0`). A identidade da interface usada na chamada continua sem resolucao; nao inferir que o IID `0104BAD2...` seja o IID publico do controle.

A verificacao foi feita por leitura estatica dos bytes do PE e da tabela de imports. O runtime VB6 nao foi carregado nem executado.


## 4.2. Correlacao do objeto Cartela15 com sua TypeLib

AUD-243 ja identifica o par global/descriptor `0x004DC0FC` / `0x004151B0` como instancia `Cartela15.ctrlCartela15`. A identidade do binario foi revalidada: `Sorteio/ctrlCartela15.ocx`, 77.824 bytes, SHA-256 `f6e8dc45b880101344aa4453bf03a7c8373ca3d73eafd17914efc7f730ff1fdd`.

O parser MSFT existente `tools/vb6_typelib_inventory.py` foi executado estaticamente sobre esse OCX. Resultado: 1 recurso MSFT, 3 TypeInfos, 20 funcoes declaradas/parseadas, zero variaveis. Identidades extraidas:

| Papel | Nome TypeInfo | GUID |
|---|---|---|
| LIBID | biblioteca Cartela15 | `50867B00-BB69-11D0-A8FF-00A0C9110059` |
| IID de interface | `_ctrlCartela15` | `0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E` |
| CLSID de coclass | `ctrlCartela15` | `A727D19C-D32F-49BD-B7AB-F66430D7DAFA` |
| IID de eventos | `__ctrlCartela15` | `E4049465-83C2-45B3-B5D5-6C440FDBBD6A` |

Nenhuma dessas quatro identidades coincide com o IID `0104BAD2-9AB4-4207-9093-899F473E8B02` usado nos tres `__vbaHresultCheckObj`. A busca pelos 16 bytes do IID encontrou duas ocorrencias no `Sorteio.exe` e nenhuma no binario `ctrlCartela15.ocx`; nas pastas de binarios examinadas, nao houve ocorrencia adicional em OCX/DLL/TLB.

A TypeLib de `_ctrlCartela15` declara 20 membros, com offsets publicos de `0x07A4` a `0x07F0`. Nenhum dos offsets `0x50`, `0x54` ou `0x2B0` aparece como membro declarado nessa lista. Isso nao exclui slots herdados, interfaces privadas ou contratos internos do runtime, mas impede atribuir esses tres calls a um dos 20 membros publicos sem evidencias adicionais.

**Conclusao controlada:** o receiver do terceiro callsite e a instancia global `Cartela15.ctrlCartela15`, mas o IID usado para o HRESULT-check nao e a LIBID, o IID publico, o CLSID nem o IID de eventos expostos pela TypeLib extraida. O padrao compartilhado com `Form_Load` sugere uma interface interna/auxiliar comum a objetos VB6/ActiveX, mas essa classificacao permanece hipotese, nao nome de interface confirmado.

## 5. Proxima etapa

Com a classe `Cartela15.ctrlCartela15` identificada, rastrear a origem do IID `0104BAD2...` e determinar se e interface privada do controle, interface auxiliar do runtime VB6 ou interface de agregacao/host. Comparar os slots com o binario OCX e com os metadados do runtime VB6. Manter a semantica como `UNRESOLVED` ate obter uma correspondencia independente de IID/TypeInfo/ABI.

## Errata de identidade do receiver global (AUD-999, 2027-01-02)

As secoes 4.1/4.2 identificaram incorretamente o objeto global `004DC0FC` como `Cartela15.ctrlCartela15`. O mesmo receiver global e usado no callsite `0047CF81` do handler `frmConfigGeralRodada` no slot `+0x714`; esse slot e identificado como `AtuInfoRodada` (004D4E40) no formulario `frmSorteioRandomico` (AUD-921/AUD-922). O callsite `004ADA39` no slot `+0x2B0` e representado no pseudocodigo como `frmSorteioRandomico.Show`. A identificacao funcional corrigida para `004DC0FC` e, portanto, a instancia global de `frmSorteioRandomico`, nao o controle Cartela15. O IID customizado `0104BAD2...` continua sem identidade TypeLib confirmada e nao deve ser equiparado ao IID publico `_ctrlCartela15`. Ver AUD-999.
