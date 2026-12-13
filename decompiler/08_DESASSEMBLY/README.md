# Desmontagem x86 — evidências parciais

Os arquivos `.asm.excerpt.txt` abaixo são excertos do `objdump -d -Mintel` executado sobre os OCXs extraídos. Eles preservam endereços e instruções relevantes para as interpretações descritas em `03_PSEUDOCODIGO/CONTROLES_ACTIVEX.md`.

**Importante:** são excertos, não desmontagens integrais nem decompilação VB6. Os endereços são VAs da imagem PE32. Chamadas por vtable/COM não foram resolvidas em nomes de métodos.

- `ctrlCartela15.Inicializa.asm.excerpt.txt`: prólogo e região dos loops aninhados observados no método em `0x1100BB40`.
- `ctrlPainel.Bola.asm.excerpt.txt`: comparação do segundo argumento, ramificação e trecho final do método em `0x1100B230`.

Os dumps completos foram gerados na análise local, mas não são incluídos nesta publicação resumida. Nenhum binário foi executado.
