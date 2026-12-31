# AUD-745 — Níveis de evidência VA, comentário e corpo adaptador — 2026-12-30

## Objetivo

Refinar a interpretação dos 132 vínculos VA→fonte do mapa `MAPA_VB_DECOMPILER_142.csv`, evitando que uma ocorrência textual de VA seja interpretada automaticamente como início/limite de procedimento ou equivalência semântica.

## Evidência-base

Mapa no branch `decompiler`:
- Caminho: `decompiler/15_SORTEIO_EXE/00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv`
- Blob: `64d4d76e05fbfed6f324f563c53f04af966ed131`
- Registros com fonte: 132
- Arquivos BAS consultados: 33
- Menção literal do VA no arquivo indicado: 121
- Sem menção literal: 11

Os arquivos foram inspecionados estaticamente no branch `decompiler`; SHAs por arquivo foram recuperados na leitura GitHub. Nenhum original foi alterado.

## Taxonomia recomendada

| Nível | Critério | O que permite afirmar | O que não permite afirmar |
|---|---|---|---|
| L0 — caminho | O mapa aponta um arquivo existente | Há associação documental de caminho | Que o arquivo contém a rotina |
| L1 — menção | VA aparece em qualquer lugar do arquivo | O endereço está citado no arquivo | Que a citação é da rotina certa |
| L2 — comentário local | VA aparece em comentário imediatamente associado à declaração/adaptador | Há associação textual local VA↔bloco | Que o corpo é equivalente ao nativo |
| L3 — intervalo | Evidência nativa delimita início/fim e o corpo do arquivo corresponde ao intervalo | Corpo reconstruído pode ser comparado ao intervalo | Equivalência dinâmica/COM completa |
| L4 — semântica estática | Operações, tipos, ordem e fluxos do corpo foram comparados à evidência nativa | Reconstrução estática sustentada no escopo comparado | Runtime/visual/DB equivalence |
| L5 — dinâmica | Teste autorizado e isolado confirma comportamento | Comportamento observado no cenário testado | Equivalência universal |

AUD-744 mediu L1. Este documento não converte os 121 casos para L2/L3 automaticamente. Para isso é necessário validar a posição do comentário, a declaração que ele documenta e a correspondência com intervalo de procedimento na listagem/disassembly de origem.

## Casos representativos inspecionados

### Associação local plausível — data inicial

Arquivo `basDtIniRecuperado.bas`:
- VA `0047A0D0` é citado no comentário imediatamente antes de `DtIniCancelar`.
- VA `0047A420` é citado antes de `DtIniConfirmar`.
- VA `0047A770` é citado antes de `DtIniEstadoLoad`.
- VA `0047ABD0` é citado antes de `DtIniCampoNativo`.

Os comentários descrevem recortes escalares/contratos, não reprodução do formulário real. A associação local é útil, mas não atesta equivalência de evento/UI.

### Adaptadores ADO

Arquivos `basBindersComandoRecuperados.bas`, `basBindersConsultaRecuperados.bas` e `basBindersAuxiliaresRecuperados.bas` contêm VAs de criação de Command/Parameter, atualização de cache e Execute. Os comentários indicam mocks injetados e proíbem conexão real. A ocorrência do VA pode referir-se a uma instrução interna (por exemplo, criação/Append/Execute) dentro de uma função adaptadora, não necessariamente à assinatura de entrada da rotina.

### Programação

`basProgramacaoEstadoRecuperado.bas` contém comentários de VA para predicados, contratos de slots, estado e projeções. O arquivo declara explicitamente que não altera banco/registro/controles reais. `basFluxoProgramacaoRecuperado.bas` contém apenas comentários genéricos como `Form_Load 00497xxx` e VAs internos de Filter/AddNew/Update/Clone/Execute/Sort; não contém os quatro VAs de entrada do mapa:
- `00494DD0`
- `004975C0`
- `0049A3F0`
- `004913F0`

Esses quatro vínculos permanecem L0, sem L1 no arquivo indicado.

### Rotinas antigas de sorteio

`basEventosSorteioRecuperados.bas` tem cinco stubs vazios:
- `CalcValoresTeste`
- `CalcValoresEspecial`
- `SortearBolaOLD`
- `MostraCartelaMaisAvancadaOLD`
- `CodigoAntigo`

Os comentários mostram pares de endereços internos de salto para epílogo. O arquivo declara que o código histórico não foi recuperado. Isso não constitui corpo de rotina reconstruído. O sexto caso ausente é `004B8C80` (`tmrIniSorteio_Timer`), também sem menção literal no arquivo indicado.

### VBGuard

`basVBGuardRecuperado.bas` documenta o decisor e o despacho em endereços diferentes, mas não cita `004D89D0`, mapeado como `Proc_16_0_4D89D0`. O vínculo permanece sem corroboração textual. A trilha estrutural de VBGuard não deve ser usada para inferir ou reconstruir credenciais.

## Pendências sem menção literal (11)

| VA | Nome lógico | Grupo |
|---|---|---|
| `00494DD0` | `cmdProcessar_Click` | Programação |
| `004975C0` | `Form_Load` | Programação |
| `0049A3F0` | `grd_HeadClick` | Programação |
| `004913F0` | `cmdAtualizar_Click` | Programação |
| `004B8C80` | `tmrIniSorteio_Timer` | Sorteio |
| `004C1600` | `CalcValoresTeste` | Stub sem corpo |
| `004C18C0` | `CalcValoresEspecial` | Stub sem corpo |
| `004D1A90` | `SortearBolaOLD` | Stub sem corpo |
| `004D3F70` | `MostraCartelaMaisAvancadaOLD` | Stub sem corpo |
| `004D7AB0` | `CodigoAntigo` | Stub sem corpo |
| `004D89D0` | `Proc_16_0_4D89D0` | VBGuard |

Os cinco stubs aparecem como declarações de Sub sem corpo útil; os comentários contêm apenas endereços internos e saltos. Não criar implementação fictícia nem promovê-los a reconstruídos.

## Próxima etapa executável

1. Produzir tabela linha a linha para os 121 casos L1, registrando número da linha, comentário mais próximo, assinatura anterior/próxima e se o VA está em comentário de cabeçalho ou comentário de instrução.
2. Correlacionar os VAs com intervalos de procedimento nativos, mantendo separado o endereço de entrada do endereço de instrução/callsite.
3. Classificar L2/L3 apenas após inspeção de cada caso; não inferir pelo nome da função adaptadora.
4. Nos 11 casos sem menção, rastrear o VA nas fontes estáticas primárias (listagem, mapas PE textuais e exports FRM); não copiar código de outro procedimento por semelhança nominal.
5. Continuar preservando os originais e sem executar binários, bibliotecas, COM, SQL ou aplicações de produção.

## Conclusão

A contagem 121/132 é de menções textuais no arquivo indicado, não de procedimentos comprovadamente reconstruídos. A inspeção confirma que os arquivos recuperados misturam recortes escalares, contratos, adaptadores de mocks, comentários de instruções internas e stubs sem corpo. A classificação L0–L5 torna explícito o nível de evidência e impede que a rastreabilidade documental seja confundida com equivalência funcional.
