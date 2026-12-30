# AUD-669 — Crosswalk do draw_engine histórico com contratos VB6/SQL atuais

**Data:** 30/12/2026  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Referências:** relatório mestre 24/12; `src/draw_engine/round_lifecycle.py`, `phase_transition.py`, `prize_allocation.py`, `ticket_projection.py`; AUD-387, AUD-388, AUD-663, AUD-667.

## 1. Objetivo e método

Comparar os helpers puros presentes somente na branch `docs/relatorio-mestre-reconstrucao-20261224` com as evidências posteriores de SQL estático, binders ADO e callsites VB6 na branch de auditoria. Foram lidos os quatro módulos Python históricos e as auditorias AUD-387, AUD-388 e AUD-663/AUD-667. Nenhum módulo foi copiado ou executado.

## 2. Lifecycle: correspondências e lacunas

O helper histórico `round_lifecycle.py` descreve quatro planos: CANCEL, INTERRUPT, RESTART_SALES e FINALIZE. Os três últimos podem ser confrontados diretamente com os corpos exportados e callsites posteriores:

| Plano histórico | Procedure | Efeito do corpo SQL (AUD-387) | Binder/callsite (AUD-388; AUD-663/667) | Resultado |
|---|---|---|---|---|
| `interrupt_round_plan` | `sp_InterrompeRodada` | Status 255; `Fl_Interrompida=-1`; `Dt_FimRodada=GETDATE()`; pré-venda desabilitada; `Fl_Jogou=-1` exceto código 255 | VA binder `004AA570`; callsite `004B0D93`; parâmetro `ID_Rodada/adInteger/Input/4` | Alinhamento forte dos efeitos descritos |
| `restart_sales_plan` | `sp_RestartaVendaRodada` | Status 1; `Fl_Interrompida=0`; `Fl_Jogou=0` para códigos 10 e 12 | VA binder `004AAF50`; callsite `004BBF34`; chamada condicional por Int16 signed não zero; mesmo contrato ADO | Alinhamento forte; manter guarda e significado externo desconhecido |
| `finalize_round_plan` | `sp_FinalizaRodada` | Data fim; jogadas exceto 255 marcadas; programação associada recebe situação 4; procedure não altera StatusRodada nem Fl_Interrompida | VA binder `004A3EE0`; callsite `004D1F38`; mesmo contrato ADO | Alinhamento forte; não acrescentar transição de status |
| `cancel_round_plan` | `sp_CancelaRodada` | Plano histórico declara Status 254 e insert em `Rodadas_Canceladas` | AUD-388 não identifica esse binder/callsite entre os três fluxos mapeados; cancelamento de UI chama `Proc_15_18_4B0730` e alcança `sp_InterrompeRodada` por helper | Não há correspondência direta demonstrada |

### 2.1 Distinção crítica entre cancelamento e interrupção

O helper antigo trata `CANCEL` como operação própria de `sp_CancelaRodada` (status 254 e auditoria) e `INTERRUPT` como `sp_InterrompeRodada` (status 255 e flag/data de interrupção). A trilha VB6 mais recente do botão `cmdCancelar` está ligada a `Proc_15_18_4B0730`, que alcança o binder de interrupção `004AA570`. Isso não prova que `sp_CancelaRodada` seja chamado nesse fluxo. Não renomear o evento de UI como cancelamento SQL nem substituir um plano pelo outro.

### 2.2 Perda de escopo no plano de interrupção

O corpo SQL exportado em AUD-387 contém:
`UPDATE Rodada_Config SET Fl_HabilitarPreVenda = 0`
sem cláusula `WHERE`. O helper histórico reduz esse efeito a `presale_enabled_value=False`, sem representar o escopo global do UPDATE. Portanto, o plano é uma abstração de efeito e **não preserva integralmente o alcance da instrução SQL**. Não “corrigir” o SQL nem adicionar filtro por rodada; qualquer mudança exigiria decisão de compatibilidade explícita.

### 2.3 Efeitos preservados pelo helper

- Finalização: o helper corretamente mantém `status_value=None` e `interrupted_value=None`, coerente com o corpo de `sp_FinalizaRodada`.
- Interrupção: status 255 não deve ser interpretado sozinho como interrupção; a flag `Fl_Interrompida` diferencia a operação de finalização normal.
- Reinício: códigos 10 e 12 são mantidos como números, sem atribuir nomes de fase não demonstrados.
- Cancelamento: status 254 e auditoria pertencem a outro contrato e não foram correlacionados com o callsite do botão na trilha atual.

## 3. Outros helpers exclusivos do draw_engine

| Módulo histórico | Escopo | Estado da reconciliação |
|---|---|---|
| `phase_transition.py` | Escolha da próxima ação não executada por `Ordem`, ignora código 255, rejeita empate de ordem | Não portado. Precisa confrontar o corpo completo de `sp_SORTEIO_Ganhadores`, callsites, regra de desempate e estados de saída antes de reutilização |
| `prize_allocation.py` | Divisão Decimal em quatro casas, truncamento para zero, residual não redistribuído | Não portado. O histórico relata validação de `money`, mas a auditoria atual de ganhadores ainda não resolveu executor COM/transação/idempotência; manter como hipótese isolada até confirmar a origem e a operação SQL |
| `ticket_projection.py` | Cartela com 15 posições, 3 linhas de 5, bitmap e contadores de linha/bingo | Não portado. A estrutura 15 posições tem evidência histórica e AUD-643 registra a geometria dos dados, mas as regras de elegibilidade/ganhadores e mapeamento de índices precisam de crosswalk com os artefatos atuais |
| `draw_engine.py`, `draw_service.py`, schemas SQL e testes | Engine transacional, API HTTP, idempotência, locking, projeções e ledger | Fora do escopo de portabilidade nesta auditoria; exigem revisão de schema, ambiente descartável, autenticação, concorrência, logs e compatibilidade antes de qualquer uso |

## 4. Decisão de atualização dos projetos

Nenhum código foi copiado para C#, Python/Qt ou VB6 nesta etapa. A decisão evita introduzir um modelo histórico que abstrai escopo SQL, mistura nomes de eventos e procedures ou assume regras de prêmio/cartela ainda não reconciliadas.

Atualizações permitidas quando o crosswalk for concluído:
1. Adicionar testes puros de contrato para os três efeitos lifecycle já comprovados, sem banco e sem execução de procedures.
2. Manter adapters C#/Python como despacho das procedures, separados de modelos puros de efeito.
3. Adicionar explicitamente um campo de escopo/target ao modelo de interrupção se o helper for reutilizado, preservando a evidência de UPDATE global.
4. Manter cancelamento SQL separado de interrupção VB6 até localizar binder/callsite para `sp_CancelaRodada`.
5. Reavaliar os helpers de fase, rateio e cartelas somente após rastrear as fontes SQL/VB6 correspondentes.

## 5. Conclusão

Os três planos lifecycle de interrupção, reinício e finalização são compatíveis, em nível de efeitos documentados, com os corpos SQL posteriores. Isso não os transforma em implementações executáveis nem comprova equivalência integral. O plano CANCEL não tem callsite VB6 equivalente estabelecido; o plano INTERRUPT omite no modelo o escopo global do UPDATE de pré-venda. Os demais helpers permanecem candidatos a reauditoria, não código pronto para integração.

## 6. Segurança e validação

Somente leitura estática de arquivos Git versionados. Nenhum helper foi executado, nenhum SQL/banco/procedure foi acessado, nenhum schema foi aplicado, nenhum executável/DLL/OCX/ActiveX ou Registry foi usado. Nenhum build ou teste foi executado. Nenhum merge/cópia foi feito; `main` e `decompiler` permanecem fora do escopo.
