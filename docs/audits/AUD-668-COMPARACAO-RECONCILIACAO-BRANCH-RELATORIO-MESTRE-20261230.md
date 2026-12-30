# AUD-668 — Comparação e reconciliação entre relatório mestre (24/12) e auditoria (28–30/12)

**Data:** 30/12/2026  
**Branch de destino autorizada:** `docs/aud-242-form-descriptor-20261228`  
**Branch comparada (baseline):** `docs/relatorio-mestre-reconstrucao-20261224`  
**Método:** comparação Git de refs + inventário recursivo das árvores nos dois HEADs + leitura estática seletiva dos documentos e fontes.

## 1. Identidade dos snapshots

| Item | Relatório mestre | Auditoria atual |
|---|---|---|
| Branch | `docs/relatorio-mestre-reconstrucao-20261224` | `docs/aud-242-form-descriptor-20261228` |
| HEAD | `b40745b49b5207338c17dcd53537e101963c31da` | `5b73ee313d3abcf9e3ebeda444828869788bf83f` |
| Arquivos na árvore | 154 | 556 |
| Arquivos exclusivos | 96 | 498 |
| Arquivos comuns | 58 | 58 |

Base comum: `da1a82736cd1b1a81e65693f03c0a767b848a64c`.

A comparação de commits reportou divergência: a branch de auditoria tem 853 commits que não estão na branch mestre; a branch mestre tem 193 commits que não estão na branch de auditoria. O endpoint de comparação apresentou no máximo 300 entradas de arquivo para o lado maior; por isso, os totais de conteúdo foram conferidos separadamente pelas árvores recursivas (154, 556, 58 comuns, 96 exclusivos do mestre e 498 exclusivos da auditoria). Não interpretar o limite de 300 como total real.

## 2. Conteúdo exclusivo do relatório mestre

Os 96 arquivos exclusivos da branch mestre distribuem-se assim:

| Grupo | Quantidade | Conteúdo |
|---|---:|---|
| Documentos de topo em `docs/` | 10 | análises de CD_Jogada/status, contrato transacional, execução do draw engine, cartelas, projeção, rateio e Top-Bola |
| `docs/audit/` | 33 | auditorias AUD-48 a AUD-80 sobre triggers, pagamento/VideoBingo, COM/ActiveX, formulários e programação |
| `docs/auditoria/` | 25 | relatório mestre, reconciliações, inventários, resultados JSON/MD e diagnósticos de 24/12 |
| `src/draw_engine/` | 28 | três scripts SQL de schema, engine/serviço Python, helpers, testes e logs de execução |

Arquivos de referência centrais lidos:
- `docs/auditoria/RELATORIO_MESTRE_RECONSTRUCAO_100_SORTEIO.md` (321 linhas; blob `9eb6af215e299b69b61fe4b752cc56a76a0aa896`);
- `src/draw_engine/README.md` (158 linhas; blob `bb877b5cf2695133652dd86241b0db0664030868`);
- `src/draw_engine/round_lifecycle.py` (110 linhas; blob `b30dc9f96eb8faf5d38cd6122df8b34d25d0ee55`);
- `src/draw_engine/draw_engine.py` e `src/draw_engine/award_ledger.py` foram consultados parcialmente para identificar o escopo de implementação, sem portabilidade presumida.

### 2.1 Evidência histórica útil a preservar

O relatório mestre de 24/12 documenta um baseline anterior com inventário de `C:\\loto` e `D:\\Ghidra_Loto`, hashes de artefatos, exportações VB6 em baixo nível, diagnóstico de DataEnvironment/ActiveX, análise de triggers e uma matriz de release. A conclusão explícita era **BLOCKED / NÃO LIBERAR**, progresso global não calculável, nenhuma equivalência funcional aprovada.

O relatório também registra correções internas de inventário ao longo do próprio documento: contagem de módulos variou conforme o VBP/snapshot examinado; uma seção posterior corrigiu a contagem para oito módulos. Esses números devem sempre permanecer ligados ao caminho e hash do VBP correspondente, nunca ser generalizados para outro snapshot.

O README do draw engine descreve um protótipo isolado com SQL Server, schema próprio `RebuildDraw*`, Fisher–Yates criptográfico, idempotência UUID, bloqueios transacionais, serviço HTTP loopback, projeção de cartelas, transição de fase e helpers de lifecycle/prêmios. O próprio README declara que não está ligado à UI VB6 nem aos fluxos de produção, e lista limitações de segurança/produção.

## 3. Conteúdo exclusivo da branch de auditoria

A árvore atual contém 498 arquivos não presentes no snapshot mestre, incluindo:
- cadeia de auditorias `docs/audits/AUD-242...` em diante, com foco em descriptors, registros, metadados VB6, ADO, COM/vtables, dispatch, SQL estático, RNG, lifecycle e correlação de adapters;
- artefatos estáticos do frame `004D0750` em `decompiler/00_SORTEIO_FRAME_4D0750/`;
- reconstruções separadas em VB6, C# .NET 8 e Python/Qt;
- matrizes `TRACEABILITY.md` e relatórios de validação headless/Qt/C#.

A auditoria atual refinou ou substituiu diversas hipóteses antigas com evidência posterior: artefatos VB6 versionados foram identificados (AUD-643); rotinas lifecycle foram correlacionadas por VA (AUD-663 a AUD-667); a rotina de restart sale foi localizada em `004AAF50`; e o contrato ADO de `ID_Rodada` foi inventariado. Os adapters atuais mantêm os limites de slots COM não resolvidos e não afirmam equivalência completa.

## 4. Arquivos comuns

Há 58 caminhos idênticos em ambas as árvores. A interseção confirma que determinados arquivos-base sobreviveram aos dois históricos, mas identidade de caminho não garante identidade de conteúdo em todos os snapshots. Para qualquer atualização futura desses caminhos, comparar blob SHA e conteúdo no HEAD de destino antes de escrever.

## 5. Reconciliação semântica: diferenças relevantes

| Tema | Baseline 24/12 | Evidência mais recente na branch de auditoria | Tratamento |
|---|---|---|---|
| Fonte VB6 | relatório dizia que nenhum fonte nativo estava comprovado no conjunto físico então examinado; exports eram baixo nível | AUD-643 catalogou artefatos versionados `Sorteio.bas/.vdd/.txt` e revisões reconstruídas | Não é contradição automática: escopo e snapshot diferem. Preservar o baseline histórico e usar hashes/paths atuais como referência |
| Build VB6 | tentativa isolada bloqueada por DERuntime/DataEnvironment | shell VB6 mínimo permanece sem compilação comprovada na revisão recente | Manter gate BLOCKED; não inferir que o protótipo antigo resolveu dependências |
| Draw engine | protótipo Python/SQL isolado e testado em banco descartável conforme logs de 25/12 | arquitetura atual tem adapters C#/Python distintos e reconstrução incremental | Não copiar SQL, schemas, serviço HTTP ou logs de execução sem reauditar isolamento, credenciais, contratos e compatibilidade |
| Lifecycle | helper puro descreve status 254/255, flag de interrupção, pré-venda, ações 10/12 e situação final | AUD-663–667 liga três binders VB6 às procedures e prova parâmetro ADO `ID_Rodada/adInteger/Input/4` | Usar as correlações novas; preservar a distinção entre efeito SQL histórico e guarda COM desconhecida |
| Cartelas/prêmios | protótipos de projeção e rateio Decimal, sem ledger completo declarado | investigação atual ainda não resolveu executor COM/SQL de `Jogador.Premios` | Reaproveitamento só após mapear schema/semântica com evidência; não portar persistência especulativa |
| Triggers/financeiro/VideoBingo | 31 triggers no bundle e auditorias financeiras/COM do escopo anterior | não constitui o foco principal da sequência AUD-242+ | Manter como linha de auditoria separada; não misturar com o ciclo de vida do sorteio sem dependência demonstrada |

## 6. Decisão de integração

**Nenhum merge, cherry-pick ou cópia em massa foi executado.** A divergência de 193/853 commits e os conteúdos SQL/financeiros/COM tornam a integração automática insegura.

A reconciliação recomendada é seletiva:
1. **Arquivar como baseline histórico** o relatório mestre de 24/12 e as auditorias antigas, sem sobrescrever as auditorias AUD-242+ nem alterar suas conclusões retroativamente.
2. **Reauditar antes de portar** os 28 arquivos `src/draw_engine/`: primeiro os helpers puros e seus testes; depois contratos de cartelas/prêmios; por último schema SQL, serviço HTTP e logs, somente em ambiente descartável devidamente comprovado.
3. **Fazer crosswalk de regras** entre `round_lifecycle.py` histórico e `RoundLifecycleRepository.cs` / `lifecycle_repository.py` atuais. O helper antigo descreve efeitos observados; os adapters atuais despacham procedures. Não substituir um pelo outro.
4. **Revisar os 33 AUD-48..80** e os 25 documentos `docs/auditoria/` por dependência efetiva para a auditoria atual (COM, DataEnvironment, formulários, programação, SQL e controles), selecionando evidência útil sem importar resultados financeiros ou credenciais.
5. **Recalcular qualquer status de progresso** a partir de denominador/escopo fechado. Não usar “100%” do nome do relatório como percentual de conclusão; o próprio conteúdo nega que haja equivalência integral.
6. **Atualizar as três matrizes TRACEABILITY** com referências cruzadas apenas quando a semântica estiver confirmada, mantendo explícitos os limites de COM/ADO e de testes.

## 7. Próxima sequência de trabalho

- Inspecionar individualmente `src/draw_engine/round_lifecycle.py`, `phase_transition.py`, `prize_allocation.py`, `ticket_projection.py` e testes associados.
- Confrontar cada regra com os dumps VB6, corpos SQL já versionados e auditorias posteriores; classificar como confirmada, divergente ou não demonstrada.
- Identificar código puro reutilizável sem transportar dependência SQL antiga.
- Só então propor alterações concretas nos fontes C#/Python/Qt/VB6 e atualizar rastreabilidade.
- Reavaliar os arquivos financeiros/trigger separadamente, sem executar procedures ou acessar banco de produção.

## 8. Segurança e validação

Esta comparação foi somente leitura estática de branches, árvores Git e arquivos textuais. A escrita deste relatório ocorre exclusivamente na branch autorizada `docs/aud-242-form-descriptor-20261228`, após validação do HEAD esperado. Nenhum merge, alteração em `main`/`decompiler`, SQL, banco, executável legado, DLL/OCX/ActiveX, Registry ou workflow foi utilizado. Nenhum build ou teste foi executado nesta etapa. Os logs históricos do draw engine são evidência registrada no snapshot mestre, não validação repetida nesta comparação.
