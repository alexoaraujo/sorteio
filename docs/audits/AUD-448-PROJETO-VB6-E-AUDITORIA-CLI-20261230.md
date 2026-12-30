# AUD-448 — Projeto VB6-base e auditoria de CLI

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Projeto VB6 criado

Foi criado `reconstruction/sorteio_vb6/` com:
- `SorteioReconstrucao.vbp`: projeto Standard EXE mínimo;
- `frmMain.frm`: formulário inicial neutro;
- `README.md`: escopo, limitações e critérios de segurança.

O inventário recursivo do HEAD anterior não encontrou nenhum `.vbp`, `.frm`, `.cls` ou `.ctl` canônico. Encontrou apenas módulos `.bas` em `Sorteio/decompile`, binários e artefatos de decompilação. Portanto, o novo projeto é um esqueleto isolado, não uma restauração do aplicativo legado. Nenhum módulo decompilado foi importado como fonte confiável.

## Auditoria dos adaptadores CLI

### Correção aplicada

- Python `__main__.py` imprimia o campo de saída `Cartela`, embora o CLI C# já tivesse deixado de exibi-lo.
- Removida a impressão de `Cartela` no CLI Python.
- Adicionado `tests/test_cli.py`, que injeta repositório falso e verifica que o valor sentinela de Cartela e o rótulo Cartela não aparecem na saída.
- A alteração não remove o campo do contrato interno do adaptador: ele continua disponível ao chamador do repositório. Apenas evita sua exposição no stdout do CLI.

### Diferença de contrato ainda pendente

- O texto de uso C# descreve `cancelar` como 0 ou 1, mas o parser C# aceita qualquer `Int32`.
- O CLI e o repositório Python também aceitam qualquer inteiro para `cancelar`; não existe validação 0/1 no adaptador.
- A assinatura SQL observada é `@Cancelar int`. A evidência disponível não prova que apenas 0 e 1 sejam valores válidos. A documentação do CLI, isoladamente, não basta para restringir o domínio; nenhuma alteração foi feita nessa regra.
- `bola` é limitada a 0..255 em ambos os adaptadores (Python valida explicitamente; C# usa `byte`). `id_rodada` é Int32 em ambos e Python valida o intervalo SQL INT.

## Readback GitHub

- `SorteioReconstrucao.vbp`: blob `1692cb0ca909961d2b5466e6a8ad4d5bf8be3439`, 18 linhas.
- `frmMain.frm`: blob `7855ada17ebea70c2d98336af0543a89db4bf958`, 21 linhas.
- `README.md` VB6: blob `4670bf8db8e4a6e5719c559d5a55ded6c2a37c2b`, 28 linhas.
- Python `__main__.py`: blob `93becbe179a9ece55dd97842c0a229e0e6ceb320`, 27 linhas.
- Python `tests/test_cli.py`: blob `e1b2bc4998231c3fdd158545c5fb2a714fd9f505`, 39 linhas.

## Validação e limites

Todos os arquivos criados/alterados foram relidos pela API GitHub. Não houve build, compilação VB6, execução de testes, execução do EXE legado, carregamento de runtime/OCX, nem conexão SQL. A gravação no banco não foi exercida. `main` não foi alterada; nenhuma promoção/merge foi realizada.
