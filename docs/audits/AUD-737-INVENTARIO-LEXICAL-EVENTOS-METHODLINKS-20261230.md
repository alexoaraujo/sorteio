# AUD-737 — Inventário lexical de candidatos de evento MethodLinks

**Data:** 2026-12-30  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Status:** PASS — auditoria lexical estática; despacho de eventos não confirmado.

## Objetivo

Classificar os nomes associados aos registros `native_jmp` em `FORM_METHODLINKS_V4.csv`, preservando separadamente placeholders `UnknownEvent`, nomes com sufixo semelhante a evento e nomes de procedimento. A classificação não converte um nome em prova de evento VB6.

## Fonte e integridade

- Arquivo: `FORM_METHODLINKS_V4.csv`
- SHA-256 lido no computador remoto: `8aab8044e7470c97028de2e210e80d0db7733cc90ff12faf4f26bb02af9d38f2`
- Registros totais: 122
- Registros `native_jmp`: 104
- VAs de destino distintas: 104

## Resultado

| Classe lexical | Registros |
|---|---:|
| `unknown_event_placeholder` | 13 |
| `event_like_name` | 43 |
| `non_event_or_procedure_name` | 48 |
| **Total** | **104** |

Os 13 placeholders `UnknownEvent` estão distribuídos em três forms:
- `frmConfigGeralRodada`: 9
- `frmDtIniSorteio`: 2
- `frmSelecConfig`: 2

O inventário de 104 destinos é consistente com o conjunto de 104 destinos MethodLinks correlacionados à listagem e não deve ser confundido com os 122 registros totais (que também incluem acessos GetMem/PutMem).

## Reconciliação pendente

O roadmap histórico registra **50 candidatos de evento baseados em nomes**. A classificação lexical executada aqui produziu 13 placeholders `UnknownEvent`, 43 nomes com sufixos reconhecidos e 48 outros nomes. Não há evidência suficiente para declarar que os 50 históricos equivalem a qualquer subconjunto simples dessas classes. A reconciliação exige a fonte/manifesto exato que gerou o número 50, além do vínculo control-evento para cada alvo.

## Validação

- Testes unitários: 2/2 aprovados em Python 3.14.7.
- `py_compile`: aprovado para ferramenta e testes.
- Entrada real: 122 registros, 104 `native_jmp`, 104 VAs distintas.
- Binários, DLLs, OCXs, typelibs, COM e aplicativo original: não carregados nem executados.

## Limitações e próximos passos

1. Confirmar a origem e a fórmula do total histórico de 50 candidatos.
2. Cruzar cada destino com a evidência de controle/descriptor e a assinatura do procedimento, sem inferir despacho apenas pelo nome.
3. Exigir evidência de receiver e binding antes de promover qualquer linha a evento confirmado.
4. Manter os 13 `UnknownEvent` sem renomeação especulativa.

O resultado é um inventário lexical reproduzível, não uma reconstrução de dispatch VB6.
