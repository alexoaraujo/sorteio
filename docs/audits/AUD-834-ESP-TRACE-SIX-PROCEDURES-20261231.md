# AUD-834 — Rastreamento estático de ESP nos seis procedimentos frmProgramacao

**Data:** 2026-12-31  
**Branch:** \`reconstruction/vb6-source-parser-20261230\`  
**Referências:** AUD-829, AUD-831, AUD-832 e AUD-833.

## 1. Escopo

O rastreador \`tools/vb6_stack_trace_audit.py\` foi ampliado para analisar seis listagens objdump completas, cobrindo todos os 13 callsites vtable identificados em AUD-831/AUD-832. O código-fonte do executável e do runtime é tratado somente como bytes estáticos; nenhum binário foi executado ou carregado.

## 2. Prólogues e volume de evidência

| Procedimento | Início | Probe de prólogo EAX | Registros de pilha/chamada | Stack probes | Chamadas vtable |
|---|---:|---:|---:|---:|---:|
| \`cmdChecaInconsistencia_UnknownEvent_9\` | \`00493D60\` | \`0xFC\` | 419 | 11 | 6 |
| \`cmdProcessar_UnknownEvent_9\` | \`00494DD0\` | \`0x170\` | 717 | 31 | 2 |
| \`cmdVisualizar_UnknownEvent_9\` | \`00496850\` | \`0x1C8\` | 520 | 8 | 1 |
| \`grd_UnknownEvent_14\` | \`0049A3F0\` | \`0xD0\` | 170 | 2 | 1 |
| \`Proc_10_16_49BB10\` | \`0049BB10\` | \`0x2A8\` | 927 | 29 | 1 |
| \`Proc_10_17_49E0A0\` | \`0049E0A0\` | \`0xC8\` | 327 | 23 | 2 |
| **Total** | | | **3.080** | **104** | **13** |

Todos os seis procedimentos começam com o padrão VB6 \`PUSH EBP; MOV EBP,ESP; SUB ESP,0x18\`, instalação de SEH, probe de prólogo e salvamento de registradores. Os probes de prólogo variam de tamanho e não devem ser confundidos com as reservas locais de 16 bytes de chamadas específicas.

## 3. ABI conhecida aplicada

O rastreador aplica somente as limpezas comprovadas por epílogos de exports:

| Helper | Limpeza pelo callee |
|---|---:|
| \`__vbaObjSet\` | 8 bytes |
| \`__vbaCastObjVar\` | 8 bytes |
| \`__vbaLateIdCallLd\` | 0 bytes |
| \`__vbaLateIdStAd\` | 0 bytes |
| \`__vbaLateIdSt\` | 24 bytes |
| \`__vbaFreeObj\` | 0 bytes |
| \`__vbaChkstk\` | reserva EAX bytes |

A auditoria encontrou 4 chamadas \`__vbaLateIdStAd\`, 30 chamadas \`__vbaLateIdSt\` e 61 chamadas \`__vbaFreeObj\` nos seis intervalos. Os efeitos conhecidos foram aplicados a cada callsite. As 13 chamadas vtable foram localizadas; seus efeitos continuam desconhecidos.

## 4. Limitações explícitas

O CSV registra **3.080 eventos** e o JSON contabiliza **567 chamadas sem ABI resolvida**. O acumulado linear por listagem não é o ESP real de uma execução: o rastreador não simula desvios, loops, exceções, caminhos alternativos nem junções de fluxo de controle. Em particular:
- não escolhe um caminho de execução;
- não converte o acumulado linear final em valor de ESP;
- não infere a limpeza do destino vtable \`+0x38C\`;
- não atribui semântica ao bloco de quatro DWORDs nem ao bloco de seis DWORDs consumido por \`__vbaLateIdSt\`.

O artefato detalhado contém \`AUD-829-ESP-STACK-TRACE-20261231.csv\` e \`AUD-829-ESP-STACK-TRACE-20261231.json\`. O resumo versionado está em \`AUD-834-ESP-SIX-PROCEDURE-SUMMARY-20261231.csv\`.

## 5. Validação

A execução [GitHub Actions 53055310853](https://github.com/alexoaraujo/sorteio/actions/runs/53055310853) concluiu com sucesso, validando a análise dos seis procedimentos, os 13 callsites vtable, as oito convenções de helper, os testes Python/.NET, a varredura TypeLib e os hashes dos 31 candidatos. A execução [53055641459](https://github.com/alexoaraujo/sorteio/actions/runs/53055641459) também concluiu com sucesso e validou a igualdade do CSV-resumo versionado com o JSON gerado. O artefato `18367616677` contém os ledgers e disassemblies usados nessa validação.

## 6. Próxima etapa — AUD-835 (CFG e estados de pilha)

1. Construir blocos básicos a partir dos alvos de desvios e fall-throughs.
2. Construir arestas condicionais, incondicionais, retornos e caminhos de exceção identificáveis.
3. Propagar estados de pilha por bloco, separando efeitos constantes, efeitos simbólicos de chamadas desconhecidas e estados incompatíveis em junções.
4. Tratar loops por ponto fixo/widening, sem transformar divergência em um saldo inventado.
5. Reavaliar os três caminhos de 32 bytes e os 13 callsites vtable com os efeitos conhecidos de oito helpers.
6. Manter o ABI do destino \`+0x38C\` como desconhecido até obter contrato ou evidência do callee.

**Status:** seis procedimentos e 13 chamadas vtable mapeados; oito contratos de helper integrados; rastreamento linear concluído. A análise CFG e o saldo de ESP por caminho continuam pendentes. Nenhum merge automático foi realizado.
