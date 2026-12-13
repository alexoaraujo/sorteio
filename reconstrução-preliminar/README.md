# Reconstrução preliminar SORTEIO

Base: 8848da208a9a37a4577ed7ad5a0e4a157c6e2fc0. Não altera originais. Nenhum binário, SQL, COM ou VB6 é executado.

## Uso

Clone completo autenticado (sem --depth), faça git fetch origin --tags e execute:

```sh
python reconstrução-preliminar/scripts/reconstruir.py --repo . --out ../sorteio-recuperado
```

A saída externa deve inexistir. snapshot preserva bytes e caminhos, history guarda variantes históricas por blob/modo, projeto/vb6 contém Project.vbp e seus arquivos existentes, projeto/laboratorio contém a árvore de equivalência e evidências, manifestos registram SHA256, blobs, refs, versões, lacunas e ponteiros LFS. Não há recuperação de objetos inalcançáveis, LFS externo, submódulos ou symlinks. Não executar ou publicar os arquivos recuperados sem revisão de credenciais, licenças e segurança. Não confundir código decompilado com fonte original.

## Auditoria preliminar

467 blobs na base, 39 em main, 64 na branch audit. 90 BAS, 9 FRM, 8 FRX, 10 CLS, 2 CTL, 3 VBP. Rotinas.bas e basCONST.bas vazios. Project.vbp referencia componentes COM e caminhos absolutos antigos; não é build certificado. ULTIMO_PONTO.md declara 142 VAs, zero certificadas, 1346 avaliações previstas, zero executadas em VB6. Não há conexão a banco nem prova de equivalência. A recuperação histórica integral será medida ao executar o script em clone completo. Nenhum preenchimento fictício.
