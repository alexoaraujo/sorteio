# AUD-945 — Cruzamento ADO Command/Parameters com vtables do DataEnvironment

Data: 2027-01-01
Repositório: `alexoaraujo/sorteio`
Branch: `reconstruction/vb6-source-parser-20261230`
Escopo: análise estática de listings e TypeLibs; nenhuma instanciação COM, execução de binários ou acesso a banco.

## 1. Resultado principal

O cruzamento de `D:\\Ghidra_Loto\\Nova pasta\\qryBINGO.bas` com as TypeLibs MSADO20/MSADO21 do conjunto MDAC local fornece uma correspondência estrutural forte para a sequência de montagem de parâmetros de comandos ADO:

| Offset vtable | Interface / membro | Evidência de assinatura |
|---|---|---|
| `+0x30` | `Command15.CommandText` — PROPERTYPUT | recebe BSTR |
| `+0x4C` | `Command15.Parameters` — PROPERTYGET | retorna objeto coleção |
| `+0x48` | `Command15.CreateParameter` — FUNC | Name, Type, Direction, Size, Value; retorna objeto parâmetro |
| `+0x28` | `_DynaCollection.Append` — FUNC | recebe argumento Object/DISPATCH |

A correspondência de `+0x28` é contextual: no objeto `Parameters` retornado por `Command15.Parameters`, o slot coincide com `_DynaCollection.Append`. O mesmo offset também é `Command15.ActiveConnection PROPERTYPUT` em um objeto Command. Portanto, não se deve rotular todas as ocorrências de `+0x28` como Append sem identificar o objeto receptor.

Da mesma forma, `+0x30` é `CommandText PROPERTYPUT` no Command, mas `Parameters.Item PROPERTYGET` na coleção Parameters. O significado depende do tipo do objeto receptor e do fluxo de objetos.

## 2. TypeLibs examinadas

As entradas `MSADO20.TLB` e `MSADO21.TLB` são contêineres PE (cabeçalho MZ) que incluem recursos TypeLib MSFT; foram analisadas por bytes com `tools/vb6_typelib_inventory.py`, sem carregar DLLs, registrar componentes ou instanciar COM.

| Artefato | TypeLib GUID | TypeInfos | SHA-256 |
|---|---|---:|---|
| MDAC_TYP/mdactwo/MSADO20.TLB | `00000200-0000-0010-8000-00aa006d2ea4` | 68 | `7772b459278b819447f41d44c96fa02150232d08be1c23f805bb38017b6fd98a` |
| MDAC_TYP/mdactwo/MSADO21.TLB | `00000201-0000-0010-8000-00aa006d2ea4` | 72 | `b70c265f2b5797bb5177faca432500969c7b710dc58f064daa00e911355dead3` |

Interfaces e IIDs relevantes, iguais nas duas versões para os contratos usados neste cruzamento:

- Command15 / _Command15: `00000508-0000-0010-8000-00aa006d2ea4`.
- _DynaCollection: `00000513-0000-0010-8000-00aa006d2ea4`.
- Parameters: `0000050d-0000-0010-8000-00aa006d2ea4`.
- Properties: `00000504-0000-0010-8000-00aa006d2ea4`.
- Property: `00000503-0000-0010-8000-00aa006d2ea4`.

O nome do TypeInfo do comando aparece como `_Command15` em MSADO20 e `Command15` em MSADO21, mas o IID e os offsets dos membros relevantes coincidem. A interface `_DynaCollection` declara Append em `+0x28`; `Parameters` herda esse contrato e declara Item em `+0x30`.

## 3. Crosswalk de callsites nativos

Fonte: `D:\\Ghidra_Loto\\Nova pasta\\qryBINGO.bas`
SHA-256: `ba73a5dfda2a6f65e49582a13ebafc753557aa086754116e4f383645ddc4557a`
Tamanho: 1.211.715 bytes; 21.513 linhas.

### 3.1 sp_NovaRodada — Proc_11_1_4A11E0

- Linha 2359 / VA `004A13E1`: o código empilha a string literal `sp_NovaRodada` imediatamente antes de chamar `[eax+0x30]` no objeto `var_D0`. A assinatura BSTR de `CommandText PROPERTYPUT` corresponde ao argumento.
- Linha 2381 / VA `004A143C`: `[eax+0x4C]` no mesmo `var_D0` retorna um objeto armazenado em `var_30`, depois retido em `var_C4`. Isso coincide com `Command15.Parameters PROPERTYGET`.
- Linha 2421 / VA `004A14DB`: `[ecx+0x48]` no `var_D0`, precedido pela string `Cd_Rodada` e argumentos escalares, coincide com `Command15.CreateParameter`.
- Linha 2449 / VA `004A154D`: o objeto recém-criado é passado ao receptor `var_C4`, obtido do getter Parameters, em `[eax+0x28]`. O encadeamento corresponde a `_DynaCollection.Append(Object)`.
- Linha 2518 / VA `004A165D`: repetição de `CreateParameter` para `Dt_IniSorteio`; a rotina obtém novamente a coleção Parameters antes da criação do segundo parâmetro e adiciona o objeto ao receptor de coleção em `004A16CF` (+0x28).

### 3.2 sp_AtuInfoRodada_Config — Proc_11_6_4A4860

- Linha 6641 / VA `004A4A6D`: string `sp_AtuInfoRodada_Config` precede `[eax+0x30]` no objeto `var_E0`, consistente com `CommandText PROPERTYPUT`.
- Linha 6663 / VA `004A4AC8`: `[eax+0x4C]` no mesmo objeto obtém a coleção de parâmetros.
- Linha 6707 / VA `004A4B7D`: a string `Data` e argumentos escalares precedem `[ecx+0x48]`, consistente com `CreateParameter`.
- Linha 6735 / VA `004A4BEF`: o objeto parâmetro retornado é passado ao receptor `var_D4`, derivado da coleção Parameters, em `[eax+0x28]`, consistente com `_DynaCollection.Append`.

## 4. Census e limites

O recálculo no listing de 1.211.715 bytes reproduziu o census AUD-944 após deduplicação por VA:

| Offset | Endereços distintos | Procedures |
|---|---:|---:|
| `+0x28` | 54 | 17 |
| `+0x30` | 49 | 16 |
| `+0x48` | 27 | 15 |
| `+0x4C` | 68 | 17 |

Foram observadas 236 linhas de callsite antes da deduplicação; o listing contém 38 repetições de endereços entre trechos sobrepostos. Os totais acima são endereços únicos por offset, não uma contagem de invocações em runtime.

O encadeamento em dois procedimentos permite identificar os contratos ADO acima com forte confiança estrutural para os objetos cujo fluxo foi rastreado. Não certifica que toda ocorrência dos mesmos offsets em todos os 17 procedimentos tenha o mesmo tipo de receptor. Também não identifica a chamada final de execução do comando, não prova execução SQL e não valida o comportamento do provider ou do banco.

As TypeLibs foram encontradas no conjunto MDAC externo, não como referência explícita de versão no Project.vbp. O cruzamento é corroborado pelas assinaturas e pelo fluxo de objetos, mas não é uma captura de identidade IID em runtime.

## 5. Efeito sobre pendências

AUD-945 resolve a ambiguidade principal dos slots usados na montagem de comandos e parâmetros ADO nos dois exemplos analisados. Não fecha os 23 comandos DSX pendentes de AUD-941/AUD-942; não transforma SQL candidato em SQL original certificado; não altera o status de execução/runtime.

Nenhum arquivo fonte externo, binário, formulário, FRX, banco de dados ou componente COM foi alterado. Os artefatos originais permanecem somente como evidência de leitura.

## 6. Artefatos

- Este relatório: `docs/audits/AUD-945-ADO-COMMAND-PARAMETERS-VTABLE-CROSSWALK-20270101.md`.
- Matriz de membros e callsites: `docs/audits/AUD-945-ADO-COMMAND-PARAMETERS-VTABLE-CROSSWALK-20270101.csv`.
- Ferramenta de extração: `tools/vb6_typelib_inventory.py`.
- Auditorias de contexto: AUD-941, AUD-942, AUD-943 e AUD-944.


## 7. Complemento de ciclos de parâmetros (verificação de endereços)

A revisão das sequências completas confirma que os exemplos não se limitam ao primeiro parâmetro de cada comando:

- Em `Proc_11_1_4A11E0`, a segunda obtenção da coleção ocorre em `004A15BB` (linha 2478), o segundo `CreateParameter` em `004A165D` (linha 2518, nome `Dt_IniSorteio`) e o segundo `Append` em `004A16CF` (linha 2546).
- Em `Proc_11_6_4A4860`, após o primeiro parâmetro `Data`, há um segundo ciclo: `Parameters` em `004A4C5D` (linha 6764), `CreateParameter` em `004A4D09` (linha 6806, nome `Id_Programacao`) e `Append` em `004A4D7B` (linha 6834). Um terceiro ciclo aparece em `004A4DE9` (linha 6863, getter Parameters), `004A4E97` (linha 6905, `CreateParameter`, nome `Cd_Rodada`) e `004A4F09` (linha 6933, Append).

Os argumentos imediatos de `CreateParameter` também variam entre os ciclos; esta auditoria não converte os valores numéricos em enums ADO sem registrar separadamente a ordem de argumentos e o vínculo completo com os TypeInfo enum correspondentes.

## 7. Addendum — IID direto e execução ADO (AUD-948)

A AUD-948 recuperou os IIDs diretamente do executável e dos argumentos de __vbaHresultCheckObj. O CLSID 00000507 em VA 0041C3C0 identifica a coclass ADODB.Command; o IID 00000508 em 0041C3F0 identifica _Command15. O descritor passado a __vbaNew em 0041C3E0 é usado em 15 VAs distintas. O slot +0x44 em _Command15 é Execute e há 19 VAs distintas de execução. Portanto, a limitação anterior sobre não identificar a chamada final foi superada por evidência IID direta. Ver AUD-948.
