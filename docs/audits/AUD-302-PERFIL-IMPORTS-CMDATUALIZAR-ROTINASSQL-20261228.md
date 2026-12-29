# AUD-302 — Perfil de imports VB6 em cmdAtualizar e RotinasSQL

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**IAT/INT:** AUD-300

## 1. Escopo

Foram cruzadas as ocorrências `FF 15 imm32` com a IAT/INT de `MSVBVM60.DLL` para quatro janelas:
- `frmConfigGeralRodada.cmdAtualizar`: `0047BCB0–0047D3E0`;
- `RotinasSQL.Proc_3_0`: `00481A90–004833F0`;
- `RotinasSQL.Proc_3_1`: `004833F0–00483880`;
- `RotinasSQL.Proc_3_2`: `00483880–00485D00`.

As contagens abaixo são ocorrências do padrão de chamada indireta IAT dentro de cada janela, classificadas pelo nome importado ou ordinal.

## 2. cmdAtualizar — 233 ocorrências

| Import | Contagem |
|---|---:|
| `__vbaStrMove` | 37 |
| `__vbaStrCat` | 29 |
| `__vbaObjSet` | 24 |
| `__vbaFreeObj` | 18 |
| `__vbaLateIdCallLd` | 17 |
| `__vbaVarCat` | 12 |
| `__vbaFreeStrList` | 10 |
| `__vbaFreeVar` | 10 |
| `__vbaFreeVarList` | 9 |
| `__vbaStrVarMove` | 6 |
| `__vbaStrVarVal` | 6 |
| `__vbaVarDup` | 6 |
| `__vbaHresultCheckObj` | 6 |
| ordinal `#712` | 6 |
| `__vbaLateIdSt` | 4 |
| `__vbaNew2` | 4 |
| `__vbaFreeObjList` | 4 |
| `__vbaCastObjVar` | 2 |
| `__vbaStrCopy` | 2 |
| ordinal `#660` | 2 |
| ordinal `#534` | 2 |
| ordinal `#595` | 2 |
| ordinal `#685` | 2 |
| `__vbaOnError` | 1 |
| `__vbaVarCmpEq` | 1 |
| `__vbaVarMove` | 1 |
| ordinal `#681` | 1 |
| `__vbaI4Var` | 1 |
| `__vbaStrI4` | 1 |
| ordinal `#560` | 1 |
| `__vbaDateVar` | 1 |
| `__vbaFreeVarg` | 1 |
| `__vbaLateIdCall` | 1 |
| `__vbaResume` | 2 |
| `__vbaExitProc` | 1 |

O conjunto confirma construção/manipulação intensa de strings e Variants, operações de objeto e chamadas late-bound. As 29 ocorrências de `__vbaStrCat` e 37 de `__vbaStrMove` são coerentes com a montagem dos fragmentos SQL-like descritos na AUD-299. As 17 chamadas `__vbaLateIdCallLd`, quatro `__vbaLateIdSt` e uma `__vbaLateIdCall` mostram acesso late-bound a membros de objetos; os nomes dos membros e o tipo concreto do objeto não são recuperados apenas pela IAT.

## 3. RotinasSQL.Proc_3_0 — 150 ocorrências

| Import | Contagem |
|---|---:|
| `__vbaLateMemSt` | 16 |
| `__vbaLateMemCallLd` | 15 |
| `__vbaFreeVarList` | 11 |
| `__vbaFreeVar` | 11 |
| `__vbaHresultCheckObj` | 10 |
| `__vbaObjSet` | 10 |
| `__vbaInStrVar` | 9 |
| `__vbaFreeObj` | 9 |
| `__vbaVarTextTstGt` | 7 |
| `__vbaCheckType` | 7 |
| `__vbaNew2` | 7 |
| `__vbaLateMemCall` | 2 |
| `__vbaVarTextCmpGt` | 2 |
| `__vbaForEachCollObj` | 2 |
| `__vbaNextEachCollObj` | 2 |
| `__vbaObjSetAddref` | 3 |
| `__vbaVarLateMemSt` | 3 |
| `__vbaObjVar` | 2 |
| `__vbaStrCopy` | 2 |
| `__vbaFreeStrList` | 2 |
| `__vbaFreeObjList` | 3 |
| `__vbaOnError` | 3 |
| `__vbaVarOr` | 1 |
| `__vbaBoolVarNull` | 1 |
| `__vbaVarTextTstEq` | 1 |
| `__vbaLateIdSt` | 1 |
| ordinal `#528` | 3 |
| ordinal `#685` | 2 |
| `__vbaResume` | 2 |
| `__vbaExitProc` | 1 |

O perfil mostra iteração de coleção, leitura/escrita late-bound de membros, comparação textual de Variants, busca em strings e verificação de HRESULT. Isso é compatível com processamento de objetos/coleções, mas não identifica o objeto concreto como Recordset ou outra classe.

## 4. RotinasSQL.Proc_3_1 — 34 ocorrências

| Import | Contagem |
|---|---:|
| `__vbaVarDup` | 3 |
| `__vbaFreeVarList` | 3 |
| `__vbaFreeVar` | 3 |
| `__vbaVarMove` | 2 |
| `__vbaStrCopy` | 2 |
| `__vbaFreeStrList` | 2 |
| `__vbaObjSet` | 2 |
| `__vbaHresultCheckObj` | 2 |
| `__vbaFreeObjList` | 2 |
| ordinal `#660` | 3 |
| ordinal `#685` | 2 |
| `__vbaOnError` | 1 |
| `__vbaStrVarVal` | 1 |
| ordinal `#581` | 1 |
| `__vbaFpR8` | 1 |
| `__vbaFreeStr` | 1 |
| `__vbaResume` | 2 |
| `__vbaExitProc` | 1 |

Esse perfil complementa a AUD-297/AUD-298: a rotina recebe um ponteiro para estrutura de saída de 16 bytes, usa helpers Variant/objeto e chama `__vbaHresultCheckObj` em dois pontos. Os ordinais ainda não foram simbolizados.

## 5. RotinasSQL.Proc_3_2 — 204 ocorrências

| Import | Contagem |
|---|---:|
| `__vbaHresultCheckObj` | 37 |
| `__vbaVarCat` | 27 |
| `__vbaStrMove` | 24 |
| `__vbaStrCat` | 15 |
| `__vbaFreeVarList` | 10 |
| `__vbaFreeVar` | 1 |
| `__vbaNew2` | 8 |
| `__vbaInStr` | 8 |
| `__vbaStrI2` | 6 |
| `__vbaFreeStr` | 6 |
| `__vbaStrVarMove` | 5 |
| `__vbaFreeObjList` | 5 |
| `__vbaFreeStrList` | 4 |
| `__vbaStrTextCmp` | 3 |
| `__vbaVarDup` | 2 |
| `__vbaEnd` | 2 |
| `__vbaStrCopy` | 2 |
| `__vbaObjSet` | 2 |
| `__vbaObjSetAddref` | 2 |
| `__vbaFreeObj` | 2 |
| `__vbaLenBstr` | 2 |
| `__vbaOnError` | 3 |
| ordinal `#689` | 1 |
| ordinal `#534` | 2 |
| ordinal `#608` | 6 |
| ordinal `#595` | 3 |
| ordinal `#619` | 2 |
| ordinal `#617` | 2 |
| ordinal `#632` | 6 |
| ordinal `#685` | 2 |
| `__vbaResume` | 2 |
| `__vbaExitProc` | 1 |
| `__vbaErrorOverflow` | 1 |

O grande número de `__vbaHresultCheckObj`, concatenação de strings/Variants, conversão numérica e operações de objeto indica uma rotina de interação intensa com objetos e construção de valores textuais. Não identifica, por si só, um método SQL específico.

## 6. Conclusões limitadas

1. `cmdAtualizar` monta valores textuais por helpers VB6 e usa operações late-bound sobre objetos.
2. `RotinasSQL.Proc_3_0` manipula coleções e membros late-bound, com comparações e buscas de texto.
3. `RotinasSQL.Proc_3_1` produz a estrutura de saída de 16 bytes documentada nas AUD-297/AUD-298.
4. `RotinasSQL.Proc_3_2` concentra verificações de HRESULT, concatenação de Variant/string e chamadas de objeto.
5. Os perfis são compatíveis com uma camada de acesso a objetos/automação, mas não bastam para nomear a tecnologia concreta (ADO/DAO/ODBC), identificar o tipo dos objetos ou afirmar execução de SQL.
6. Os imports por ordinal permanecem numericamente identificados e não foram renomeados por suposição.

## 7. Próxima sequência prioritária

- Recuperar os nomes de membros late-bound usados por `cmdAtualizar` e `RotinasSQL.Proc_3_0/3_2`, correlacionando os DISPID/strings de nomes com as chamadas.
- Rastrear os quatro campos produzidos por `Proc_3_1` até os consumidores no chamador.
- Resolver os ordinais usando a tabela de exports da versão exata de `MSVBVM60.DLL`, se identificável.

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata de identificação funcional — 2026-12-28

A análise dos nomes UTF-16LE e de suas referências (AUD-303/AUD-304) refinou a interpretação das janelas:

- `RotinasSQL.Proc_3_0` referencia `TRUEDBGRID`, `TDBGRID`, `AlternatingRowStyle`, `EvenRowStyle`, `BackColor`, `SelectTypeRow`, `StyleSets`, `Picture`, `AlignmentPicture`, `Columns`, `PictureBackground` e `PictureDisabled`. A evidência direta aponta para configuração/manipulação de uma grade visual via chamadas late-bound; não se deve caracterizá-la como executor SQL.
- `RotinasSQL.Proc_3_1` referencia `FormataData` e `hhmmss`, compatível com manipulação de data/hora, sem recuperar a semântica exata dos quatro campos de saída.
- O inventário SQL da AUD-304 mostra comandos SELECT/INSERT/DELETE/UPDATE em vários formulários e módulos. A presença de SQL estático no executável não significa que todas as rotinas do objeto `RotinasSQL` sejam executores de SQL.

A tabela de contagens de imports permanece válida; esta errata refina a interpretação funcional por referências de strings.


## Errata funcional — Proc_3_1 (AUD-306)

A identificação do GUID `004188D4` como `_ErrObject` e dos offsets `0x1C`/`0x44` como `Number`/`Raise` refina a leitura de `RotinasSQL.Proc_3_1`: além das referências a `FormataData` e `hhmmss`, a rotina contém um caminho de tratamento/propagação de erro VB6. O seu propósito completo e os quatro campos de saída continuam sem definição.


## Errata — Proc_3_2 identificado como validação de versão (AUD-308)

A rotina `RotinasSQL.Proc_3_2` consulta `Versao` com `Modulo = 'SORTEIO'`, lê `VersaoMaior`, `VersaoMenor`, `Revisao` por ADO Recordset e usa metadados `META.INI`/`Cliente`/`META_SISTEMAS` com argumento `BINGO`. A mensagem `Informe o administrador de Sistemas.` integra um caminho de validação. A caracterização anterior como wrapper genérico de leitura fica refinada para rotina de validação de versão/metadados.
