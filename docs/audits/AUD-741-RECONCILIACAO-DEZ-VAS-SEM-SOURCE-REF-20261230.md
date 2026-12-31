# AUD-741 — Reconciliação dos dez vínculos de fonte pendentes — 2026-12-30

## Escopo e segurança

Auditoria estática, documental e read-only. Não reproduz nem implementa lógica de autorização/senha, não calcula credenciais e não automatiza tentativas. Nenhum binário, typelib, COM ou banco foi executado/carregado/acessado.

## Resultado principal

Os dez endereços listados como `routines_without_source_ref` no readback do VBP consolidado não estão ausentes do material histórico. Eles pertencem a dois componentes que aparecem no VBP de projeto original, mas não foram incluídos no VBP consolidado de equivalência:

- 7 procedimentos do componente `basSenhaMes`;
- 3 procedimentos do formulário `frmSenhaMes`.

A lacuna é, portanto, de **vínculo no projeto de equivalência**, não de ausência absoluta de qualquer artefato de decompilação no repositório.

## Cruzamento VA → componente

| VA | Componente original | Nome no listing | Proveniência do endereço |
|---|---|---|---|
| `00489B40` | `basSenhaMes` | `Proc_8_0_489B40` | `procedure_name` heurístico |
| `0048D1E0` | `basSenhaMes` | `Proc_8_1_48D1E0` | `procedure_name` heurístico |
| `0048D730` | `basSenhaMes` | `Proc_8_2_48D730` | `procedure_name` heurístico |
| `0048DDD0` | `basSenhaMes` | `Proc_8_3_48DDD0` | `procedure_name` heurístico |
| `0048F4B0` | `basSenhaMes` | `Proc_8_4_48F4B0` | `procedure_name` heurístico |
| `0048F850` | `basSenhaMes` | `Proc_8_5_48F850` | `procedure_name` heurístico |
| `0048FEA0` | `basSenhaMes` | `Proc_8_6_48FEA0` | `procedure_name` heurístico |
| `00490700` | `frmSenhaMes` | `Form_Load` | `signature_comment` |
| `004902C0` | `frmSenhaMes` | `cmdOK_Click` | `signature_comment` |
| `00490AB0` | `frmSenhaMes` | `Proc_9_2_490AB0` | `procedure_name` heurístico |

O parser encontrou uma procedure por VA para cada um dos dez endereços. A associação aos componentes foi corroborada pelas fronteiras e nomes de procedimentos dos exports desassemblados recuperados e pelo VBP original.

## Evidência versionada

| Arquivo | Blob SHA |
|---|---|
| `decompiler/02_CODIGO_RECUPERADO/Project.cloud.vbp` | `331f9c62258e8534f3030cf326401ce85841045d` |
| `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas` | `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c` |
| `decompiler/02_CODIGO_RECUPERADO/frmSenhaMes.frm` | `e38dec5408b03b7ed44fd5655a95d02c7be34db7` |
| `decompiler/15_SORTEIO_EXE/06_EQUIVALENCIA/SorteioEquivalencia.consolidado.vbp` | `3550d26edce29cc6dbaede533dd2170e20bca414` |
| `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas` | `9ce69a0ca503c17f12af5dd7d2d695f462d77e68` |

O VBP original declara explicitamente `Module=basSenhaMes; basSenhaMes.bas` e `Form=frmSenhaMes.frm`. O VBP consolidado contém 69 módulos e 8 classes, mas não declara `basSenhaMes` nem `frmSenhaMes`.

O relatório R63 (`RECOVERY_R63_MAPA_ESTRUTURAL_BASSENHAMES.md`) classifica os arquivos `basSenhaMes.bas` e `frmSenhaMes.frm` em `02_CODIGO_RECUPERADO` como exports desassemblados, não como fontes VB6 originais. Portanto, a presença dos arquivos não autoriza tratá-los como fonte canônica compilável.

## Interpretação correta da lacuna

- O readback histórico reporta 132 referências de procedimentos encontradas e dez VAs sem referência de fonte no projeto de equivalência.
- Os dez VAs pertencem a componentes que o VBP original declara, mas que não foram incorporados ao VBP consolidado.
- Os sete endereços de `basSenhaMes` têm endereço extraído do nome gerado da procedure; permanecem com proveniência heurística no parser.
- Os três endereços de `frmSenhaMes` incluem dois endereços de comentário de assinatura e um endereço extraído do nome gerado.
- A correspondência VA/componente é estrutural; não certifica assinaturas de alto nível, tipos, semântica, comportamento ou equivalência.

## Estado e recomendação de auditoria

| Item | Estado |
|---|---|
| Dez VAs presentes no listing | 10/10 |
| Mapeamento aos componentes originais | 10/10, estrutural |
| Componentes declarados no VBP original | 2/2 |
| Componentes incluídos no VBP consolidado | 0/2 |
| Fonte VB6 canônica recuperada para esses componentes | Não demonstrada |
| Compilação/equivalência runtime | Não realizada |

Não inserir os exports desassemblados diretamente no VBP consolidado como se fossem fontes VB6. Manter os dez itens classificados como **sem referência de fonte equivalente no projeto consolidado**, com artefatos de decompilação disponíveis para análise documental. A reconstrução semântica integral permanece incompleta.
