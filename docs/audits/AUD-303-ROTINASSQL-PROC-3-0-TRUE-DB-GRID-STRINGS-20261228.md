# AUD-303 — Strings de controle TrueDBGrid em RotinasSQL.Proc_3_0

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-302. Foi examinada a região UTF-16LE `0041A200–0041A5EC` e as referências DWORD absolutas a seus inícios de string, com atribuição dos sites ao inventário de procedimentos.

## 2. Strings e referências em Proc_3_0

| VA da string | Texto UTF-16LE | Sites de referência |
|---|---|---|
| 0041A21C | `Tag` | 00481BAF, 00481D28, 00481D73, 00481FBC, 00482154, 00482586, 004827FF, 004829B0, 00482B82, 00482E4B |
| 0041A228 | `ISGDATA` | 00481BD5 |
| 0041A238 | `ConnectionOptions` | 00481C97 |
| 0041A25C | `DataSpecificationChanged` | 00481CF0 |
| 0041A290 | `Refresh` | 00481D08 |
| 0041A2A4 | `TRUEDBGRID` | 00481D4E |
| 0041A2C0 | `TDBGRID` | 00481D9F |
| 0041A2D0 | `AlternatingRowStyle` | 00481EDB |
| 0041A2F8 | `EvenRowStyle` | 00481F3E |
| 0041A314 | `BackColor` | 00481F37 |
| 0041A328 | `SelectTypeRow` | 00482112 |
| 0041A348 | `F=0` | 0048212D, 004827D8, 00482B5B |
| 0041A354 | `Fundo0` | 004821C1, 00482311, 004823D2, 004824D4 |
| 0041A364 | `StyleSets` | 00482208, 00482379, 00482446 |
| 0041A378 | `Add` | 00482201 |
| 0041A3E4 | `Picture` | 00482343, 00482CDA, 00482FA3 |
| 0041A3F4 | `AlignmentPicture` | 00482410 |
| 0041A418 | `Columns` | 00482475 |
| 0041A42C | `F=1` | 0048255F, 00482989, 00482E24 |
| 0041A474 | `PictureBackground` | 00482957, 00482B08 |
| 0041A4A8 | `PictureDisabled` | 00482DF2, 004830BB |

Todos os sites listados pertencem à janela `RotinasSQL.Proc_3_0_481A90` (`00481A90–004833F0`).

## 3. Interpretação sustentada

A combinação de identificadores `TRUEDBGRID`/`TDBGRID` com propriedades `AlternatingRowStyle`, `EvenRowStyle`, `BackColor`, `SelectTypeRow`, `StyleSets`, `Picture`, `AlignmentPicture`, `Columns`, `PictureBackground` e `PictureDisabled` demonstra que `Proc_3_0` manipula/configura um objeto de grade com propriedades típicas de controle visual.

Os imports mapeados na AUD-302 — especialmente `__vbaLateMemCallLd`, `__vbaLateMemSt`, `__vbaLateMemCall`, `__vbaForEachCollObj` e `__vbaNextEachCollObj` — são coerentes com acesso late-bound a propriedades, métodos e coleções desse objeto.

A propriedade `ConnectionOptions`, o nome `ISGDATA` e a string `DataSpecificationChanged` também são referenciados no mesmo procedimento. A classe COM concreta e a origem do objeto não foram recuperadas; os nomes `TDBGRID`/`TRUEDBGRID` são evidência nominal, não identificação binária do CLSID.

## 4. Strings associadas a Proc_3_1

Na mesma região:
- `0041A5D0` = `FormataData`, referenciada em `004835F3`;
- `0041A5EC` = `hhmmss`, referenciada em `00483451`.

Ambas as referências pertencem a `RotinasSQL.Proc_3_1_4833F0`, e não a `Proc_3_0`. Isso é consistente com uma rotina que manipula nomes/formatos de data e hora, mas não determina a finalidade de seus quatro campos de saída.

## 5. Strings próximas sem referência DWORD direta

Na mesma área aparecem `mSQL`, `Fundo0`, `StyleSets`, `Add`, `Picture`, `Columns` e outros nomes de estilo. As strings `mSQL`, `Fundo0`, `StyleSets`, `Add`, `Picture` e `Columns` têm as referências indicadas na tabela; `mSQL` não apresentou referência DWORD direta no scan usado nesta auditoria.

## 6. Correção de escopo

O nome do objeto decompilado `RotinasSQL` não implica que `Proc_3_0` execute SQL. A evidência direta desta rotina é de manipulação de grade/estilos e acesso late-bound a propriedades. A rotina pode ter outras responsabilidades, mas não foram inferidas.

## 7. Próxima sequência prioritária

- Inspecionar os argumentos e objetos usados nos acessos late-bound de `Proc_3_0` para identificar a origem da grade.
- Acompanhar os valores de `ConnectionOptions` e `DataSpecificationChanged` sem assumir classe COM.
- Analisar separadamente `Proc_3_1` (FormataData/hhmmss) e `Proc_3_2` (interações de objeto e construção de strings).

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
