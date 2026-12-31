# AUD-831 — Receptor frmProgramacao e correlação dos slots vtable +0x37C/+0x38C

**Data:** 2026-12-31  
**Branch:** \`reconstruction/vb6-source-parser-20261230\`  
**Referências:** AUD-242, AUD-485, AUD-829 e AUD-830.

## 1. Associação dos 12 callsites +0x38C

A associação com \`Sorteio/decompile/Sorteio.txt\` foi validada automaticamente por intervalo de endereços de procedimentos. Os 12 callsites encontrados na seção \`.text\` pertencem a \`frmProgramacao\` e todos usam \`[EBP+0x8]\` como receptor.

| Procedimento | Início | Próximo início | Call sites |
|---|---:|---:|---:|
| \`cmdChecaInconsistencia_UnknownEvent_9\` | \`00493D60\` | \`00494A40\` | 6 |
| \`cmdProcessar_UnknownEvent_9\` | \`00494DD0\` | \`00496850\` | 2 |
| \`cmdVisualizar_UnknownEvent_9\` | \`00496850\` | \`004975C0\` | 1 |
| \`grd_UnknownEvent_14\` | \`0049A3F0\` | \`0049A830\` | 1 |
| \`Proc_10_16_49BB10\` | \`0049BB10\` | \`0049E0A0\` | 1 |
| \`Proc_10_17_49E0A0\` | \`0049E0A0\` | \`0049EC60\` | 1 |

O CSV \`AUD-829-VTABLE-38C-CALLSITES-20261231.csv\` guarda os 12 endereços, procedimento, limites e parâmetro receptor. A CI confere cada linha com o inventário nominal e exige que todos os callsites pertençam a \`frmProgramacao\`.

## 2. Correlação de slots no mesmo receptor

Dentro de \`Proc_10_17_49E0A0\` foram confirmadas duas chamadas indiretas:

| Endereço | Slot | Receptor |
|---|---:|---|
| \`0049E8A5\` | \`+0x37C\` | \`[EBP+0x8]\` |
| \`0049E90B\` | \`+0x38C\` | \`[EBP+0x8]\` |

As chamadas estão separadas por \`0x66\` bytes e apresentam a mesma forma estrutural:

1. \`MOV EAX, 0x10\` e chamada a \`__vbaChkstk\`.
2. Preenchimento de quatro DWORDs na área de 16 bytes recém-reservada.
3. \`PUSH 0x8001000D\`.
4. Carregamento do vtable pointer a partir de \`[EBP+0x8]\`.
5. \`PUSH [EBP+0x8]\` como receptor.
6. Chamada indireta por \`[vtable+0x37C]\` ou \`[vtable+0x38C]\`.

A igualdade do receptor, do imediato \`0x8001000D\` e da forma do bloco de quatro DWORDs é evidência de que os slots pertencem ao mesmo objeto receptor e participam de contratos de chamada relacionados.

**Limites da conclusão:**
- O significado de \`0x8001000D\` ainda não foi identificado; não é rotulado como DISPID sem evidência.
- O bloco de quatro DWORDs não é rotulado como \`DISPPARAMS\`; seus campos ainda não têm semântica comprovada.
- A semelhança de forma não prova que os dois slots tenham a mesma assinatura.
- A limpeza de pilha feita pelo destino dos slots permanece desconhecida.

A disassembly integral do procedimento foi preservada no artefato Actions \`18366340483\`, workflow \`53051901712\`.

## 3. Relação com AUD-830

A busca ampliada examinou 275 campos de offsets de vtable decodificados: 37 SLTG \`vtblpos\` e 238 MSFT \`VtableOffset\`. Nenhum é \`0x38C\`. O segundo recurso MSFT de \`MSVBVM60.DLL\` contém 29 TypeInfos, 238 offsets e máximo \`0x68\`, também sem correspondência.

Isso torna menos provável que \`+0x38C\` seja um método publicado nas TypeLibs encontradas. A hipótese de interface interna/dinâmica do objeto VB6 \`frmProgramacao\` é consistente com os callsites, mas ainda não identifica a interface ou seu contrato binário.

## 4. Verificação automatizada

[GitHub Actions — run 53051901712](https://github.com/alexoaraujo/sorteio/actions/runs/53051901712) concluiu com sucesso, incluindo:
- mapeamento dos 12 callsites para procedimentos;
- disassembly de \`Proc_10_17_49E0A0\`;
- validação dos slots \`+0x37C\` e \`+0x38C\`;
- auditoria de ABI dos helpers VB6;
- varredura TypeLib MSFT/SLTG e comparação dos offsets;
- manifesto SHA-256 dos 31 candidatos.

## 5. AUD-832 e AUD-833 concluídas; próxima etapa AUD-834

A AUD-832 classificou os 12 quadros \`+0x38C\` e a chamada adjacente \`+0x37C\`: oito quadros com stack probe e bloco de quatro DWORDs, quatro sem probe, e três caminhos com pushes pré-probe ligados aos ajustes finais de 32 bytes. Consulte \`docs/audits/AUD-832-VTABLE-CALLER-FRAMES-20261231.md\`.

A AUD-833 verificou os epílogos de \`__vbaLateIdStAd\` (\`RET\`, 0 bytes), \`__vbaLateIdSt\` (\`RET 0x18\`, 24 bytes) e \`__vbaFreeObj\` (\`RET\`, 0 bytes), além de validar suas frequências nos seis procedimentos. Consulte \`docs/audits/AUD-833-ADJACENT-HELPER-ABI-20261231.md\`.

A AUD-834 deverá integrar os oito contratos de helper no rastreador ESP, resolver a reserva local de 16 bytes e identificar o contrato/limpeza do destino vtable \`+0x38C\`.

**Status:** receptor e quadros de caller comprovados; assinatura, semântica do bloco e limpeza do destino vtable permanecem pendentes. AUD-829 continua aberto. Nenhum merge foi realizado.
