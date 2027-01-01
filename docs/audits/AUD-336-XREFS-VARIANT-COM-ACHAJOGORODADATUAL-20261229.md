# AUD-336 — Xrefs adicionais do Variant em AchaJogoRodadaAtual

**Data:** 2026-12-29
**Repositório:** `alexoaraujo/sorteio`
**Branch:** `docs/aud-242-form-descriptor-20261228`
**Binário:** `Sorteio/Sorteio.exe`, ref `main`, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`
**Rotina:** `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, VA `004CE2B0` até a próxima entrada do mapa, `AtuInfoRodada` em `004D4E40`.

## 1. Parsing PE validado

A releitura do arquivo Base64 removeu as quebras de linha antes da decodificação. O executável resultou em 909.312 bytes e apresentou:

- assinatura PE `50 45 00 00` em `0xB8`;
- ImageBase `0x00400000`;
- seção `.text`: RVA `0x1000`, VirtualSize `895816`, RawSize `897024`, RawPointer `0x1000`;
- seção `.data`: RVA `0xDC000`, VirtualSize `19812`, RawSize `4096`, RawPointer `0xDC000`;
- seção `.rsrc`: RVA `0x168000`, VirtualSize `2244`, RawSize `4096`, RawPointer `0xDD000`.

As conversões VA/RVA/offset usadas para a rotina passaram a ser consistentes com esses cabeçalhos e seções.

## 2. Imports identificados nos xrefs do Variant

O diretório de imports confirma:

| IAT | DLL | Símbolo |
|---|---|---|
| `004011D4` | `MSVBVM60.DLL` | `__vbaLateIdCallLd` |
| `0040127C` | `MSVBVM60.DLL` | `__vbaI2Var` |
| `004012E8` | `MSVBVM60.DLL` | `__vbaI4Var` |

Isso confirma que a rotina usa dois helpers distintos de conversão do mesmo local Variant, além de uma chamada tardia do runtime.

## 3. Referências diretas a [EBP-0x68]

A busca no intervalo da rotina encontrou, entre outras, estas referências:

| VA | Bytes/operação relevante | Leitura estrita |
|---|---|---|
| `004CE5E9` | `LEA EDX,[EBP-0x68]; PUSH EDX; CALL [004011D4]` | Endereço do Variant passado a `__vbaLateIdCallLd`. |
| `004CE8AF` | `LEA EDX,[EBP-0x68]; PUSH EDX; ... CALL [ECX+0x34]` | Endereço do Variant incluído nos argumentos de uma chamada por vtable. |
| `004CE90C` | `LEA EDX,[EBP-0x68]; PUSH EDX; CALL [0040127C]` | Endereço passado a `__vbaI2Var`; retorno em AX gravado em `[EBP-0xCC]`. |
| `004CEAAD` | `LEA EDX,[EBP-0x68]; PUSH EDX; ... CALL [ECX+0x34]` | Segunda chamada por vtable que recebe o endereço do Variant. |
| `004CEB01` | `LEA EDX,[EBP-0x68]; PUSH EDX; CALL [004012E8]` | Endereço passado a `__vbaI4Var`; retorno gravado em `[EBP-0xB0]`. |
| `004CEBD8`, `004CEDBE` | Endereço do Variant empilhado junto a outro Variant e contagem antes de chamada ao helper | Contexto de gerenciamento/limpeza de temporários; não é evidência autônoma da origem do valor. |

As chamadas por vtable observadas em `004CE8AF` e `004CEAAD` usam `CALL [ECX+0x34]`. O método concreto não foi identificado nesta etapa; não se atribui a ele semântica ADO específica.

## 4. Interpretação limitada

Há evidência nova de que o Variant local participa de uma sequência mais ampla de chamadas de runtime/COM antes ou ao redor das conversões. Em particular:

1. O endereço do Variant é passado ao helper `__vbaLateIdCallLd` em `004CE5E9`.
2. O mesmo endereço é usado como argumento em duas chamadas indiretas por vtable.
3. O Variant é convertido em inteiro de 16 bits por `__vbaI2Var` em `004CE90C`.
4. O mesmo Variant também é convertido em inteiro de 32 bits por `__vbaI4Var` em `004CEB01`.

Isso é compatível com um fluxo VB6 que envolve chamadas late-bound/COM e conversões de Variant. Contudo, não identifica por si só o membro COM chamado, o objeto receptor, o campo de Recordset/Fields, nem se o Variant contém o resultado do texto SQL `Select StatusRodada From Rodadas Where ID_Rodada = `.

## 5. Próxima etapa prioritária

Desmontar e identificar os objetos/receptores usados nos blocos de `004CE5E0`, `004CE8A0` e `004CEAA0`; mapear o método de vtable `+0x34` pelo tipo/interface do objeto e acompanhar a origem do objeto em `[EBP-0xBC]` e `[EBP-0xE8]`. Em seguida, correlacionar os argumentos da chamada `__vbaLateIdCallLd` com os nomes de membros/strings e com a sequência de construção do comando/Recordset.

## 6. Não inferências e segurança

- Não se afirma que `__vbaLateIdCallLd` represente especificamente a leitura de `StatusRodada`.
- Não se identifica ainda o método COM em `vtable+0x34`.
- Não se declara que o SELECT seja executado ou alimente o Variant.
- Não se declara valor numérico, UPDATE executado, sucesso no servidor ou commit.
- Inspeção estática somente leitura: o executável não foi iniciado; nenhum banco foi conectado; nenhum SQL/DML foi executado; não houve alteração de Registro, registro de OCX/ActiveX, build, deployment, merge ou promoção para `main`.


### Resolution addendum ? one vtable +0x34 call identified (AUD-924)

The call instruction at `004CE8C0` (following setup beginning at `004CE8A4`) is `Field20.get_Value`, because its receiver is the Field object returned by `Fields15.get_Item("Cd_Jogada")`. Its output is Variant `[EBP-0x68]`. Other `+0x34` sites, including the earlier call at `004CE593`, retain separate unresolved receiver/member analysis. See AUD-924.
