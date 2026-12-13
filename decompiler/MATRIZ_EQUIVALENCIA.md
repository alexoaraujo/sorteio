# Matriz de equivalência — recuperação de código

| Componente | Evidência recuperada | Reconstrução | Equivalência |
|---|---|---|---|
| `Sorteio.exe` | Metadados PE, strings, SQL e nomes internos | Inventário de módulos, pseudocódigo de alto nível | Não demonstrada |
| `SortearTodasBolas` | Nome da rotina e identificadores relacionados | Pseudocódigo conservador sem corpo funcional | Não demonstrada |
| `ctrlCartela15.Inicializa` | Assinatura e instruções x86 selecionadas | Loops e índices derivados do fluxo observado | Parcial, não funcionalmente validada |
| `ctrlPainel.Bola` | Assinatura e instruções x86 selecionadas | Ramificação e chamadas COM observadas | Parcial, semântica não validada |
| `AlteraConfig.exe` | Nomes de formulários/eventos e strings de INI | Stubs de documentação | Não demonstrada |
| SQL | Consultas e nomes de procedures embutidos | Catálogo de operações referenciadas | Não demonstrada sem banco/schema |

## Critérios

- Equivalência de código: mesma lógica e estados observáveis.
- Equivalência funcional: mesmas saídas para entradas equivalentes.
- Equivalência de persistência: mesmos registros e efeitos transacionais.
- Equivalência de interface: mesmos eventos e propriedades observáveis.

Nenhum dos critérios foi completamente validado nesta passagem.
