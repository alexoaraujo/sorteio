# AUD-670 — Lacuna de proveniência: export SQL citado não está versionado na árvore auditada

**Data:** 30/12/2026  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Alvo:** confirmar disponibilidade reprodutível das definições SQL usadas pelo crosswalk AUD-387/AUD-669.

## 1. Verificação realizada

Foi consultada a árvore Git recursiva da branch `docs/aud-242-form-descriptor-20261228` no HEAD `aa4936e26f30c08ba6a7c2a326b518e1a561038f` (556 arquivos). A busca por extensões `.sql`/ `.SQL` retornou **zero arquivos**. A busca por nome/caminho `schema_Procedures_dbBingo` ou variantes de procedure não encontrou o arquivo de origem. O caminho citado em AUD-387 — `original/SQL/schema/schema_Procedures_dbBingo.sql` — retornou 404 ao tentar leitura direta.

## 2. Consequência para as conclusões anteriores

AUD-387 transcreve os corpos de `sp_FinalizaRodada`, `sp_RestartaVendaRodada` e `sp_InterrompeRodada`; AUD-388 associa os binders e callsites VB6; AUD-667 registra o contrato ADO. Os documentos estão versionados e constituem evidência documental rastreável, mas, nesta branch, **o arquivo SQL primário citado não está presente para readback independente**.

Portanto:
- As conclusões de efeitos SQL em AUD-387 permanecem conclusões documentadas por aquela auditoria, não foram revalidadas diretamente contra o arquivo primário neste turno.
- As correlações VB6 por VA e os parâmetros ADO continuam sustentadas pelos artefatos decompilados/inventário referidos nas auditorias correspondentes.
- Não é possível verificar nesta árvore se o export SQL usado em AUD-387 era snapshot completo, se havia outros arquivos relacionados ou se o conteúdo mudou entre snapshots.
- Nenhum corpo SQL foi executado nem validado contra servidor.

## 3. Ação necessária antes de promover regras puras

1. Localizar o export SQL original em um artefato versionado ou pacote de evidência com hash, origem e data.
2. Verificar se o arquivo pertence ao mesmo snapshot de banco referido nas auditorias, sem acessar banco de produção.
3. Recalcular hashes e comparar os corpos das quatro procedures (incluindo `sp_CancelaRodada`) com as transcrições em AUD-387 e com o helper histórico `round_lifecycle.py`.
4. Para `phase_transition.py`, localizar a definição primária de `sp_SORTEIO_Ganhadores` e confirmar ordem, desempate, códigos e efeitos antes de portá-la.
5. Manter os helpers históricos como evidência/hipóteses documentadas até a revalidação primária; não copiar seus efeitos para código executável com base apenas em transcrição.

## 4. Segurança e validação

Somente leitura da árvore Git e tentativa de leitura do caminho citado. Nenhum banco foi acessado, nenhum SQL executado, nenhum arquivo criado fora da branch autorizada, nenhum executável ou componente legado carregado. Nenhum build/teste executado.
