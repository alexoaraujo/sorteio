# AUD-65 — Validação estrutural FRX e recuperação de metadados de combos/grade
Data: 2026-12-24

## Escopo
Leitura binária dos arquivos FRX correspondentes aos formulários do projeto staging. O parser percorreu blocos `Begin/End` dos FRM, localizou referências `OleObjectBlob`, leu o cabeçalho `LB\x09\x00` ou `LB\x0d\x00`, validou tamanho declarado e limites do arquivo. Nenhum FRX foi alterado.

## Integridade estrutural
| Formulário | Bytes FRX | Blocos OLEObjectBlob | Válidos | Fora dos limites / sobreposição |
|---|---:|---:|---:|---:|
| frmConfigGeralRodada | 8.663 | 18 | 18 | 0 |
| frmDtIniSorteio | 1.578 | 5 | 5 | 0 |
| frmProgramacao | 38.395 | 19 | 19 | 0 |
| frmSelecConfig | 22.216 | 4 | 4 | 0 |
| frmSorteioRandomico | 14.949 | 29 | 29 | 0 |
| frmFundo | 19.426 | 0 | 0 | 0 |
| frmImgBola | 211.078 | 0 | 0 | 0 |
| frmVBGuard | 5.327 | 0 | 0 | 0 |
| **Total** | | **104** | **104** | **0** |

Os blocos reconhecidos estão dentro dos respectivos FRX e não se sobrepõem. Isso valida a estrutura externa dos registros localizados, não a semântica completa de cada propriedade serializada.

## Metadados recuperados — frmProgramacao
### Combos
- `cboTipoRodada`: opções persistidas identificadas: `Teste`, `Especial (Prêmio Fixo)`, `Padrão`, `Prêmio Garantido`. Campos/colunas nomeados `TipoRodada` e `Descricao`.
- `cboTipoSerie`: opções persistidas `12000 cartelas` e `24000 cartelas`. Campos nomeados `Cd_PreVenda` e `Descricao`.

### Grade `grd`
O blob contém definições de colunas e metadados. Foram recuperados os nomes de campo/coluna:
- `Fl_Inconsistente`
- `Teste`
- `TipoRodada`
- `Vl_Linha`
- `Vl_Bingo`
- `Vl_Cartela`
- `Vl_Serie`
- `Qt_BolaMaxima`
- `Fl_HabilitarPreVenda`

O blob inclui propriedades de grade como `AllowAddNew`, `AllowDelete`, `AllowUpdate`, `AllowRowSelect`, `AllowColMove`, `ColumnHeaders`, `ColumnFooters`, `DataMember`, `DataMode`, `DataView`, `MultiSelect`, `RecordSelectors`, `ScrollBars`, `Splits` e `TabAction`. Os valores efetivos de todas essas propriedades ainda precisam de parser de records tipados; não inferir permissões só pelo nome da propriedade.

## Metadados recuperados — frmSorteioRandomico
O blob de `cboProgramacao` preserva campos `ID_Programacao`, `Data`, `Cd_Rodada`, `TipoRodada`, `Vl_Linha`, `Vl_Bingo`, `DescSituacao` e `Situacao`. Isso confirma que o combo não é uma lista simples: ele apresenta dados de programação/rodada e estado associado.

## Consequências para a reconstrução
1. A substituição de `SSOleDBCombo` exige binding tabular e seleção por chave/coluna, não apenas ComboBox preenchido com texto.
2. A grade de programação deve preservar ao menos os campos identificados e a semântica de seleção/edição; ainda não há prova suficiente para decidir se cada coluna é editável.
3. `frmSorteioRandomico.cboProgramacao` precisa manter ID de programação, data, rodada, tipo, valores e situação em cada item selecionado.
4. Próxima etapa: decodificar a serialização de propriedades para os tipos Data/Time/Number e os demais blobs de controle, e correlacionar com os handlers VB6.

## Limitações e estado
- 104 blocos OLEObjectBlob foram validados estruturalmente; não significa que 104 objetos tenham suas propriedades totalmente decodificadas.
- Os metadados textuais extraídos de combos/grade são strings embutidas; a ordem exata e o tipo de cada valor exigem interpretação da estrutura interna do controle.
- Referências `ObjectVerbs` não são tratadas como `OleObjectBlob`; foram excluídas da contagem de integridade.
- Nenhum controle foi substituído, nenhum build integral executado e nenhum original foi modificado.
