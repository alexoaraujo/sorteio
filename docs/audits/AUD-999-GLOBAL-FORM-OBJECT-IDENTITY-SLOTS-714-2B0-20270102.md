# AUD-999 - Identidade do objeto global 004DC0FC e resolucao dos slots 0x714/0x2B0

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binario: Sorteio/Sorteio.exe (PE32 x86; SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3)
Escopo: reconciliacao estatica de descriptor, global VB6, callsites e MethodLinks.

## 1. Resultado principal

O objeto global em `004DC0FC`, criado condicionalmente por `__vbaNew2` usando o descriptor `004151B0`, e identificado com alta confianca como a instancia global de `frmSorteioRandomico` (form VB6), e nao como uma instancia `Cartela15.ctrlCartela15`.

A evidencia discriminante e a convergencia de dois slots no mesmo receptor global:

- `+0x2B0`, no callsite `004ADA39` de `Rotinas.Proc_14_13_4ACC40`, cujo pseudocodigo decompilado identifica a operacao como `frmSorteioRandomico.Show`.
- `+0x714`, no callsite `0047CF81` de `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`, usando o mesmo global `004DC0FC`. O slot `+0x714` e independentemente associado ao metodo `AtuInfoRodada`, entrypoint `004D4E40`, no MethodLinks/form inventory de `frmSorteioRandomico` e no callsite de timer `004B9212` (AUD-921/AUD-922).

A associacao nominal do descriptor `004151B0` com strings/pool que incluem `frmSorteioRandomico` e corroborativa, mas nao usada isoladamente: AUD-258/AUD-259 ja advertiram que o pool nao prova identidade nominal exclusiva. A resolucao aqui vem principalmente do comportamento coerente do receptor nos dois metodos.

## 2. Criacao e proveniencia do receiver

Callsites de `__vbaNew2` registrados em AUD-243:

| Call VA | Destino global | Descriptor |
|---|---|---|
| `0047CD2B` | `004DC0FC` | `004151B0` |
| `0047CDC5` | `004DC0FC` | `004151B0` |
| `0047CF48` | `004DC0FC` | `004151B0` |
| `004AD986` | `004DC0FC` | `004151B0` |

Nos callsites do handler `cmdAtualizar`, o fluxo testa `[004DC0FC]` contra zero, chama `__vbaNew2` apenas quando nulo, e em seguida carrega o ponteiro do objeto de `[004DC0FC]`. O callsite `0047CF81` usa esse ponteiro como receiver para `call [vtable+0x714]`.

Em `Rotinas.Proc_14_13_4ACC40`, AUD-894 registra a mesma inicializacao lazy em `004AD973`-`004AD986`, a carga do objeto global em `004AD9A2`-`004AD9AA` e a chamada em `004ADA39` no slot `+0x2B0`.

## 3. Slot +0x714: AtuInfoRodada

No handler `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`:

- `0047CF35`: verifica se `[004DC0FC]` e nulo.
- `0047CF3E`: empilha `004DC0FC` como destino global de instancia.
- `0047CF43`: empilha descriptor `004151B0`.
- `0047CF48`: chama `MSVBVM60.__vbaNew2`.
- `0047CF6A`-`0047CF78`: carrega o ponteiro de objeto armazenado em `[004DC0FC]` e seu primeiro DWORD (vtable).
- `0047CF80`: empilha o proprio receiver.
- `0047CF81`: `call [ecx+0x714]`.
- `0047CF89`-`0047CFB0`: trata HRESULT; `__vbaHresultCheckObj` recebe slot `0x714`.

A mesma classe/form receiver usa slot `+0x714` em `frmSorteioRandomico.tmrIniSorteio_Timer` no callsite `004B9212`. AUD-921 identifica o alvo `004D4E40`; AUD-922 confirma o corpo como `AtuInfoRodada`, que atualiza `Me+0x70` (`ID_Rodada`), `Me+0x74` (`Cd_Rodada`), `Me+0x78` (`TipoRodada`), labels e renderer de valores.

Assim, a identidade semantica de `+0x714` como `AtuInfoRodada` e forte para o receiver `frmSorteioRandomico`. No handler de configuracao, o callsite atualiza/refresca a instancia global apos o fluxo de atualizacao da configuracao. O call nao possui argumentos explicitos alem do receiver.

## 4. Slot +0x2B0: Show

Em `Rotinas.Proc_14_13_4ACC40`, a chamada `004ADA39` usa o mesmo receiver derivado de `[004DC0FC]`, apos dois VARIANTs preparados como `VT_ERROR / DISP_E_PARAMNOTFOUND` (quatro DWORDs no total, dois descritores VARIANT) nos locais dos dois argumentos opcionais. O pseudocodigo decompilado em `Sorteio/decompile/Sorteio.bas` representa a chamada como:

`frmSorteioRandomico.Show 4299900, 12`

A traducao de argumentos do pseudocodigo e inconsistente com os VARIANTs opcionais visiveis no listing nativo; portanto, somente o nome/acao `Show` e adotado como identificacao semantica de alta confianca. O numero, tipo e ordem dos argumentos opcionais, bem como o contrato exato de ABI do slot, permanecem sem reconstrucao integral.

A chamada `Show` no mesmo objeto que implementa `AtuInfoRodada` e coerente com uma instancia de formulario `frmSorteioRandomico`, e nao com um controle `Cartela15.ctrlCartela15`.

## 5. Correcao de atribuicao anterior: Cartela15.ctrlCartela15

AUD-243 e a secao 4.2 de AUD-894 atribuiram o par `004DC0FC` / `004151B0` a `Cartela15.ctrlCartela15`. Essa atribuicao nao resiste ao cruzamento de comportamento:

1. `Show` e o nome da operacao recuperado para o callsite `004ADA39` no receiver global.
2. `AtuInfoRodada` e o nome exato do metodo do formulario associado ao slot `+0x714`, usado pelo mesmo receiver em `0047CF81` e por `Me` no formulario em `004B9212`.
3. O pool em `0041837C` comeca com `frmSorteioRandomico`, embora sua semantica/limite nao seja exclusiva por si so.
4. A TypeLib publica `_ctrlCartela15` tem IID `0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E` e membros publicos em offsets `0x7A4`-`0x7F0`; o IID customizado `0104BAD2-9AB4-4207-9093-899F473E8B02` e distinto. A simples presenca da string `Cartela15.ctrlCartela15` no pool nao identifica o global como instancia dessa coclass.

Portanto, a associacao global `004DC0FC` -> `Cartela15.ctrlCartela15` e rebaixada para **atribuicao anterior incorreta / nao sustentada**. A TypeLib `ctrlCartela15.ocx` e a correlacao do controle Bilhete (AUD-896/AUD-898) continuam validas para o controle filho, mas nao identificam este global.

Ressalva: o descriptor `004151B0` continua sendo uma estrutura compartilhada/ambigua em metadados antigos. A identidade funcional do objeto criado em `004DC0FC` como formulario e muito mais forte que uma atribuicao nominal obtida pelo pool; a semantica interna de todos os campos do descriptor nao e reaberta nesta auditoria.

## 6. Consequencias para Rodada_Config

O fluxo de `cmdAtualizar` monta o UPDATE SQL-like de `Rodada_Config` e, no caminho em que `[004DC0FC]` e obtido/criado, chama `AtuInfoRodada` no formulario global. Isso explica a atualizacao visual dos dados/labels da instancia de sorteio apos a alteracao de configuracao.

O callsite `0047CF81` nao e `Connection.Execute`, nao recebe o BSTR SQL como argumento explicito e nao demonstra que o proprio `AtuInfoRodada` execute o UPDATE. O comando SQL-like e montado em BSTRs e o fluxo de persistencia deve continuar sendo analisado separadamente. A chamada a `AtuInfoRodada` e efeito posterior/de interface, nao prova do commit SQL.

## 7. Seis builders e limites de busca

Esta auditoria nao altera as conclusoes AUD-990/AUD-992 sobre os seis builders sem chamadas diretas/indiretas estaticas comprovadas. O objeto global aqui identificado e um formulario; seus metodos/slots nao fornecem automaticamente um caminho de despacho para os builders. A busca de dispatch deve exigir receiver e descriptor/MethodLinks compativeis, nao apenas coincidencia de offset.

## 8. Evidencia, inferencia e pendencias

| Classificacao | Conclusao |
|---|---|
| Comprovado | `004DC0FC` e inicializado lazy por `__vbaNew2` com descriptor `004151B0` nos callsites documentados. |
| Comprovado | `0047CF81` chama o slot `+0x714` no objeto global carregado de `004DC0FC`. |
| Comprovado | `004B9212` chama slot `+0x714` no receiver `Me` do formulario; alvo MethodLinks `004D4E40`, `AtuInfoRodada` (AUD-921/AUD-922). |
| Alta confianca | O slot `+0x714` no global e `AtuInfoRodada`, pois receiver e descriptor/global coincidem com o formulario e o metodo esta no mesmo layout. |
| Alta confianca | O slot `+0x2B0` em `004ADA39` e `Show`, conforme pseudocodigo alinhado ao mesmo receiver global. |
| Alta confianca | O objeto global `004DC0FC` e a instancia de `frmSorteioRandomico`. |
| Rebaixado | A antiga atribuicao de `004DC0FC` a `Cartela15.ctrlCartela15` nao e sustentada pelo comportamento dos metodos. |
| Em aberto | ABI exata e argumentos do `Show`; significado dos VARIANTs opcionais. |
| Em aberto | Identidade privada do IID `0104BAD2...` usado pelo callsite `+0x2B0`; nao o equiparar ao IID publico `_ctrlCartela15`. |
| Em aberto | Semantica completa dos campos internos do descriptor `004151B0`. |

## 9. Reprodutibilidade e seguranca

Evidencia obtida por leitura estatica do PE e dos listings decompilados versionados. Nenhum executavel, OCX, DLL ou objeto COM foi carregado ou executado. Nenhum banco foi conectado e nenhum SQL foi executado. Nenhum arquivo original de fonte VB6, binario ou artefato nao rastreado foi alterado.

Fontes primarias: `reconstruction/sorteio_vb6/frmConfigGeralRodada.frm` (0047CF35-0047CFB0), `Sorteio/decompile/Sorteio.bas` (004AD973-004ADA39), `reconstruction/sorteio_vb6/frmSorteioRandomico.frm` (004B9212), AUD-243, AUD-257/AUD-258/AUD-259, AUD-894/AUD-895, AUD-921 e AUD-922.

## Errata: execucao SQL ocorre antes do refresh (AUD-1000)

A separacao estabelecida na secao 6 fica agora fechada por AUD-955/AUD-956: o SQL de `Rodada_Config` e executado em `0047CC08` por `ADODB.Connection.Execute` no receiver `004DC0A8`, slot `+0x40`, usando o BSTR final em `004DC094`. O slot `+0x714` em `0047CF81` e somente `AtuInfoRodada`, chamado depois para atualizar a instancia global do formulario. Ver AUD-1000 para os argumentos e a ordem nativa.
