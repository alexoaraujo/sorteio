# AUD-832 — Quadros de argumentos dos slots vtable +0x37C/+0x38C

**Data:** 2026-12-31  
**Branch:** \`reconstruction/vb6-source-parser-20261230\`  
**Referências:** AUD-827, AUD-828, AUD-829, AUD-830 e AUD-831.

## 1. Escopo e método

A região completa \`.text\` de \`Sorteio.exe\` entre \`0x00493D60\` e \`0x0049EC60\` foi desmontada com \`objdump -D -Mintel\`. O script \`tools/vb6_internal_vtable_call_audit.py\` leu somente o disassembly e o mapa de procedimentos; não executa o binário nem carrega DLLs/OCXs.

O ledger versionado \`AUD-832-VTABLE-38C-ARGUMENT-FRAMES-20261231.csv\` contém 13 chamadas: 12 pelo slot \`+0x38C\` e uma chamada adjacente \`+0x37C\`.

## 2. Classificação das chamadas +0x38C

Todas as 12 chamadas têm o receptor carregado de \`[EBP+0x8]\`.

| Callsite | Procedimento | Probe EAX=16 | Bloco 4 DWORDs | Pushes antes do probe | Pushes explícitos depois do probe |
|---|---|---:|---:|---:|---:|
| \`00493E1A\` | \`cmdChecaInconsistencia_UnknownEvent_9\` | não | não | 0 | 2: \`0;0x6B\` |
| \`00493E50\` | \`cmdChecaInconsistencia_UnknownEvent_9\` | não | não | 0 | 2: \`0;0x6C\` |
| \`00493EC8\` | \`cmdChecaInconsistencia_UnknownEvent_9\` | não | não | 0 | 2: \`0;0x67\` |
| \`00493EFC\` | \`cmdChecaInconsistencia_UnknownEvent_9\` | não | não | 0 | 0 |
| \`00493FE1\` | \`cmdChecaInconsistencia_UnknownEvent_9\` | sim | sim | 3 | 5 |
| \`0049440A\` | \`cmdChecaInconsistencia_UnknownEvent_9\` | sim | sim | 3 | 5 |
| \`0049501E\` | \`cmdProcessar_UnknownEvent_9\` | sim | sim | 0 | 2: \`0;0x9\` |
| \`004964CF\` | \`cmdProcessar_UnknownEvent_9\` | sim | sim | 0 | 2: \`0;0x9\` |
| \`0049714A\` | \`cmdVisualizar_UnknownEvent_9\` | sim | sim | 0 | 2: \`0;0x9\` |
| \`0049A4B9\` | \`grd_UnknownEvent_14\` | sim | sim | 3 | 5 |
| \`0049DD40\` | \`Proc_10_16_49BB10\` | sim | sim | 0 | 2: \`0;0x9\` |
| \`0049E90B\` | \`Proc_10_17_49E0A0\` | sim | sim | 0 | 1: \`0x8001000D\` |

Resumo validado pela CI:
- 12 chamadas \`+0x38C\`; todas com receptor \`[EBP+0x8]\`.
- 8 chamadas com \`__vbaChkstk(EAX=0x10)\` e quatro DWORDs gravados na área reservada.
- 4 chamadas sem stack probe nesse quadro.
- Distribuição de pushes explícitos: 0 (1 chamada), 1 (1), 2 (7), 5 (3).
- Distribuição de pushes pré-probe: 0 (9 chamadas), 3 (3 chamadas).

O bloco de quatro DWORDs é descrito estruturalmente; não é rotulado como \`DISPPARAMS\` ou qualquer outra estrutura sem prova independente.

## 3. Os três caminhos de limpeza de 32 bytes

Os três callsites com cinco pushes explícitos após o probe são:
- \`00493FE1\`: três pushes pré-probe \`0;0x15;0x41C588\`, depois cinco pushes \`1;0;0x41C6D8;0;8\`;
- \`0049440A\`: mesma sequência;
- \`0049A4B9\`: três pushes pré-probe \`0;8;0x41C588\`, depois os mesmos cinco pushes.

Eles se relacionam, respectivamente, aos LateId finais \`00494017\`, \`00494440\` e \`0049A4EF\`, seguidos por \`ADD ESP,0x20\`. Os probes são \`00493FA1\`, \`004943CA\` e \`0049A482\`.

### 3.1. Contabilidade de pilha conhecida

Em cada um dos três caminhos:
- três pushes pré-probe: 12 bytes;
- reserva \`__vbaChkstk(EAX=0x10)\`: 16 bytes;
- cinco pushes explícitos pós-probe: 20 bytes;
- push do receptor: 4 bytes.

Após a chamada vtable, antes do segundo \`ADD ESP,0x20\`, a sequência auditada inclui dois \`__vbaObjSet\` (\`RET 8\` cada), um \`__vbaCastObjVar\` (\`RET 8\`), dois \`__vbaLateIdCallLd\` (\`RET\` simples), e \`ADD ESP,0x10\` mais \`ADD ESP,0x20\`.

Os pushes dos cinco helpers somam 36 bytes. Os três helpers com limpeza pelo callee removem 24 bytes; os dois ajustes do caller removem 48 bytes. Os 72 bytes de pushes fora da reserva local são, portanto, cobertos por 24+48 bytes de limpeza conhecida.

O saldo algébrico remanescente é **16 bytes de reserva local menos a limpeza que o destino vtable \`+0x38C\` possa efetuar**. A desmontagem do caller não revela o epílogo do destino indireto. Se ele não limpar argumentos, os 16 bytes podem permanecer como área temporária até o epílogo do procedimento; se limpar 16 bytes, a pilha fica balanceada antes do epílogo. Não se atribui \`RET n\` ao destino sem evidência do callee.

Essa contabilidade substitui a hipótese anterior e incompleta \`28 + 4 = 32\` da AUD-828. O \`ADD ESP,0x20\` não demonstra que \`__vbaLateIdCallLd\` recebeu oito argumentos.

## 4. Comparação com o slot +0x37C

A chamada \`0049E8A5\` pelo slot \`+0x37C\` está em \`Proc_10_17_49E0A0\`, no mesmo receptor \`[EBP+0x8]\`. Ela usa:
- \`__vbaChkstk(EAX=0x10)\`;
- o mesmo bloco de quatro DWORDs;
- um push explícito \`0x8001000D\`;
- o mesmo padrão de receptor usado pela chamada \`+0x38C\` em \`0049E90B\).

O imediato \`0x8001000D\` aparece uma vez em cada slot. Não é usado pelas outras onze chamadas \`+0x38C\`; portanto, não pode ser generalizado como identificador comum de todos os callsites.

A semelhança estrutural dos dois slots no mesmo objeto não prova assinatura idêntica nem convenção de limpeza idêntica.

## 5. Artefatos e testes

- CSV versionado: \`decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-832-VTABLE-38C-ARGUMENT-FRAMES-20261231.csv\`.
- Script: \`tools/vb6_internal_vtable_call_audit.py\`.
- Teste unitário: \`tools/tests/test_vb6_internal_vtable_call_audit.py\`.
- Disassembly integral e JSON/CSV gerados: artefato \`AUD832-call-frames\` do GitHub Actions.
- A validação automatizada exige 12 chamadas \`+0x38C\`, uma \`+0x37C\`, todos os receptores \`[EBP+0x8]\`, os padrões de pushes e a igualdade do CSV gerado com o versionado. [A execução 53053644595](https://github.com/alexoaraujo/sorteio/actions/runs/53053644595) terminou com sucesso: compilação .NET, testes focados e suíte completa de ferramentas, análise estática do disassembly, auditorias TypeLib, comparação dos CSVs AUD-830 e AUD-832 e manifesto SHA-256 dos 31 candidatos.

## 6. Próxima etapa — AUD-833

1. Expandir a auditoria ABI aos helpers adjacentes usados nos seis procedimentos, incluindo \`__vbaLateIdStAd\` e outros destinos chamados após os slots.
2. Determinar, por análise estática do runtime, se o destino vtable \`+0x38C\` remove a reserva de 16 bytes, nenhum byte ou outro valor.
3. Rastrear ESP desde um ponto conhecido de equilíbrio até o epílogo dos procedimentos, incluindo chamadas indiretas e todos os helpers.
4. Comparar os quadros simples (0–2 pushes) com os quadros de cinco pushes para identificar se o contrato do slot é variável ou se há métodos auxiliares com assinaturas distintas.
5. Manter separadas as hipóteses de assinatura, limpeza do callee e liberação da área temporária.

**Status:** quadros de caller e pushes pré/pós-probe classificados; associação com os três ajustes de 32 bytes estabelecida; limpeza do destino vtable e semântica do bloco de quatro DWORDs permanecem pendentes. Sem merge automático.
