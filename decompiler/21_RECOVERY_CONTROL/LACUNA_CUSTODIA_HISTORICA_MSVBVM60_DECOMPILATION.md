# Lacuna de custódia histórica — MSVBVM60.DLL / decompilation

Data da confirmação: 2026-12-23  
Repositório: `alexoaraujo/sorteio`  
Run histórico: [49289183316](https://github.com/alexoaraujo/sorteio/actions/runs/49289183316)  
Commit histórico: `557c9aba00052bf332f10e4eacdc6183f14859e1`  
Job afetado: `151651998222` — component (Sorteio/MSVBVM60.DLL, MSVBVM60.DLL)

## Evidência do run

O job histórico publicou os checkpoints de contracts e disassembly:
- `recovery-MSVBVM60.DLL-contracts`, artifact `16753225635`;
- `recovery-MSVBVM60.DLL-disassembly`, artifact `16752856066`, 12.130.230 bytes.

O log do job confirma que a etapa `batch_disassembly.py --phase decompilation` foi iniciada em `2026-12-14T12:46:54Z`. Ela não publicou um ZIP de decompilation. Em `2026-12-14T12:51:14Z`, o runner registrou:
- exit code `143`;
- mensagem explícita de que o runner recebeu um shutdown signal;
- encerramento dos processos órfãos `java` e `decompile`.

A conclusão registrada para o job foi `cancelled`. O log não estabelece a causa raiz do shutdown nem permite afirmar que houve cancelamento manual. O artefato de decompilation não aparece na lista de artefatos daquele run.

## Estado de custódia

A matriz histórica possui 42 combinações alvo/fase. Foram preservados e verificados 41 artefatos. O item ausente é exatamente `recovery-MSVBVM60.DLL-decompilation`.

Não há base para:
- fabricar SHA-256 ou tamanho de um ZIP que nunca foi finalizado;
- inserir o artefato de disassembly no slot de decompilation;
- declarar 42/42 histórico;
- renomear uma reconstrução posterior como se fosse o artefato histórico de 2026-12-14.

## Recuperação permitida

O binário original permanece preservado no repositório e é identificado por SHA-256:
`3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.

A workflow `Sorteio MSVBVM60 targeted recovery` pode produzir um **checkpoint suplementar novo**, ligado ao hash exato do binário, com projeto Ghidra, índice de funções, pseudocódigo candidato e inventário de fluxos. Esse checkpoint terá run/commit próprios e não substituirá retroativamente o ZIP histórico ausente.

## Critério de encerramento

- **Lacuna histórica:** só pode ser encerrada como recuperada se o ZIP original for localizado em uma fonte independente, com identidade verificável. Caso contrário, permanece `MISSING_HISTORICAL_ARTIFACT`.
- **Recuperação técnica atual:** pode ser encerrada separadamente quando a nova execução Ghidra concluir, todos os shards forem verificados e o manifesto/relatório forem lidos de volta.
- **Equivalência:** permanece `false`; pseudocódigo Ghidra não é fonte VB6 original nem certificação funcional.
