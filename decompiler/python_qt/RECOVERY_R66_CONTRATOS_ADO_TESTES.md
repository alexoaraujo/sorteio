# R66 — contratos ADO tipados e testes de regressão estáticos

Data: 2026-12-21  
Branch: `decompiler`

## Artefatos adicionados

- `ado_contracts.py`: representação imutável dos sete parâmetros ADO documentados para `sp_SORTEIO`.
- `tests/test_ado_contracts.py`: verificações de quantidade de parâmetros Input/Output, tamanho da saída textual e detecção de alteração de tipo/ordem.

## Contrato codificado

A especificação contém três parâmetros Input e quatro Output, incluindo a particularidade de `Fl_Cancelar`: o binder usa `adInteger`, enquanto a origem VB6 é um Variant Boolean. Essa divergência foi preservada como nota e não normalizada por suposição.

A validação compara a assinatura recebida com o inventário estático. Não valida o corpo SQL, conversões do provider, resultados, transação ou comportamento de runtime.

## Testes

Os testes foram adicionados ao repositório. Não foram executados neste ambiente e não há resultado de CI apresentado. Para executar localmente, a partir de `decompiler/python_qt`:

```bash
python -m unittest discover -s tests -v
```

## Estado do adaptador SQL

Nenhum adaptador SQL concreto foi criado. Sem o corpo T-SQL e sem um banco restaurado da versão correspondente, escrever uma implementação de `sp_SORTEIO` seria inventar comportamento de persistência. O protocolo `RoundRepository` permanece a fronteira correta.

## Próxima etapa

R67: consolidar o estado dos artefatos, validar a estrutura dos imports/testes no ambiente do projeto e registrar o pacote como protótipo estático, com lista explícita de bloqueios para homologação.
