# Lote C3 — inventário e revisão de contratos

Este lote fecha o inventário dos 28 endereços lógicos do Lote C, sem presumir que existência de um adaptador equivale a recuperação completa.

- C1: 8 rotinas representadas, 24 verificações planejadas.
- C2: 7 rotinas representadas, 56 verificações planejadas.
- C3: 13 rotinas restantes identificadas, **zero verificações planejadas até revisão dos contratos**.
- Total C: 28/28 endereços inventariados; 15/28 representados nos projetos experimentais.
- Compilação VB6 e execução funcional: não comprovadas.
- Arquivos certificados: 0.

## Ordem de revisão

1. Consultas ADO (recordsets e escalares): verificar parâmetros, forma de retorno, EOF/BOF, Null, ownership e erros antes de escrever testes.
2. Copybacks ADO: estabelecer direção, tipos ByRef, valores de saída e comportamento em falha.
3. Inicialização Main: mapear sequência, dependências e estado global sem executar o aplicativo original.
4. CRIPTO: recuperar somente a transformação documentada; não adivinhar chaves nem reutilizar credenciais.

## Limites

Inventário não é implementação nem evidência de equivalência. Não executar SQL de produção, não ativar COM externo, não iniciar o aplicativo original, não alterar autorização e não inferir semântica a partir do nome de função. Os casos e estados estão em `manifest.json`.
