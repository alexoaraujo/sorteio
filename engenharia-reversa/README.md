# SORTEIO — automação de engenharia reversa

Base preservada: `167abba4c0fbed69460d857f6fea4c555a10261f` (decompiler).
Branch independente, sem merge. Nenhum DLL/OCX foi executado, modificado ou republicado.

## Entregas desta etapa
- `docs/components/github-baseline.json`: leitura dos oito objetos Git, SHA-256 reconciliado e PE32/x86; MSADO15.DLL não localizado no caminho consultado.
- `scripts/git_inventory.py`: inventário read-only com SHA-256, SHA-512, SHA-1, MD5, verificação do blob Git e cabeçalho PE.

Em um clone completo e autorizado, Python 3.10+:

```bash
python engenharia-reversa/scripts/git_inventory.py --repo . --output ../sorteio-inventario.json
python engenharia-reversa/scripts/git_inventory.py --repo . --output ../sorteio-historico.json --history
```

`--dry-run` não grava arquivo. O histórico examina ancestrais do ref, não todos os refs ou pacotes compactados. Não confundir SHA-1 do arquivo com identificador de blob Git. Nenhum comportamento funcional é certificado.

O kit modular mais amplo foi criado e testado separadamente no ambiente local; não está integralmente publicado nesta branch. Não publicar binários, dumps proprietários, dados sensíveis, credenciais ou artefatos sem revisão. Não alterar main, reconstruir ou decompiler. Estado: PARTIAL.
