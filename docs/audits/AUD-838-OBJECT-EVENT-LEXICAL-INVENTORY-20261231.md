# AUD-838 — Inventário automatizado de objetos e rótulos de eventos VB6

**Data:** 2026-12-31  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Referências:** AUD-643, AUD-644, AUD-645, AUD-737, AUD-742 e AUD-837.

## 1. Objetivo

Transformar a listagem decompilada REV32_AQ em um inventário repetível por objeto e procedimento, preservando os rótulos de evento sem promovê-los a eventos VB6 confirmados. Esta etapa complementa os mapas anteriores de `frmSorteioRandomico`, `frmConfigGeralRodada` e `frmProgramacao`.

## 2. Fonte e escopo

A entrada é `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`. A pipeline usa `tools/vb6_listing_parser.py` para extrair objetos, assinaturas, endereços, origem do endereço e limites em linhas; depois `tools/vb6_object_event_inventory.py` classifica prefixos de objetos e rótulos de procedimentos.

O baseline reproduzido pelo parser é de 18 objetos e 142 procedimentos: 23.906 labels, 59 endereços obtidos de comentários de assinatura e 83 obtidos de nomes gerados pelo decompilador. Os grupos relevantes incluem:
- `frmSorteioRandomico`: 47 procedimentos;
- `frmConfigGeralRodada`: 11 procedimentos;
- `frmProgramacao`: 19 procedimentos.

## 3. Política de classificação

- Prefixos `frm`, `bas` e `mod` geram apenas candidatos lexicais de formulário/módulo.
- Prefixos `env` e `qry` permanecem como classes não resolvidas.
- `UnknownEvent` permanece `unknown_event_placeholder`.
- Sufixos como `Click`, `KeyPress`, `Timer`, `Load` e `Unload` são classificados como rótulos de evento candidatos.
- Todos os registros recebem `NOT_PROVEN_STATIC_LABEL_ONLY`; não há promoção automática para dispatch confirmado.
- Endereços extraídos de nomes gerados pelo decompilador permanecem marcados como heurísticos pela origem `procedure_name`.

A classificação não cria controles, declarações `WithEvents`, connection points, assinaturas de interfaces, propriedades ou designers.

## 4. Reconciliação das contagens históricas

A contagem automatizada sobre REV32_AQ é 49 para frmSorteioRandomico e 12 para frmConfigGeralRodada. Isso inclui procedimentos públicos auxiliares que não são handlers de eventos: AchaJogoRodadaAtual e AtuInfoRodada em frmSorteioRandomico, e Proc_2_10/Proc_2_11 em frmConfigGeralRodada. Os números 47/11 usados em resumos anteriores não devem ser usados como total de procedimentos do parser. AUD-644 tem escopo de eventos/timers e AUD-645 contém 12 linhas na tabela de configuração, embora seu texto introdutório diga 11; o novo inventário preserva a contagem integral reproduzível de REV32_AQ e registra a diferença sem reescrever o histórico.

## 5. Integração com evidências anteriores

AUD-645 já inventariou os 11 procedimentos de `frmConfigGeralRodada` e 19 de `frmProgramacao`; AUD-644 documenta os handlers e timers de `frmSorteioRandomico`. AUD-737 correlacionou lexicalmente 104 alvos MethodLinks e reproduziu o filtro histórico de 50 candidatos. AUD-742 corroborou estaticamente os 13 rótulos `UnknownEvent` em exports FRM específicos, mas manteve dispatch runtime não confirmado.

AUD-837 acrescentou perfis de contrato para seis procedimentos críticos de `frmProgramacao`. AUD-838 conecta esses trabalhos a um inventário automatizado comum, sem misturar nomes lexicais com prova de evento.

## 6. Automação e artefatos

- Parser: `tools/vb6_listing_parser.py`.
- Classificador: `tools/vb6_object_event_inventory.py`.
- Testes: `tools/tests/test_vb6_object_event_inventory.py`.
- Workflow: `VB6 TypeLib parser validation`, etapa `Generate static VB6 object and event-label inventory`.
- Saídas JSON/CSV e listing JSON são anexadas ao artefato CI `vb6-typelib-inventory-<run>-<attempt>`.

A validação confere os 18 objetos, 142 procedimentos e as contagens dos três formulários citados.

## 7. Lacunas remanescentes

1. O repositório não contém o projeto VB6 original com os designers FRM/FRX completos.
2. Os controles e suas propriedades não podem ser recuperados integralmente apenas pelos nomes dos handlers.
3. O dispatch dos eventos exige evidência adicional de connection points, interfaces e sinks.
4. Os slots COM e chamadas indiretas sem identidade conhecida continuam pendentes.
5. Os formulários de reconstrução continuam neutros até que seus contratos sejam independentes e suficientes.

**Status:** inventário lexical automatizado preparado para validação CI; nenhuma assinatura de evento ou designer foi inferida. A próxima etapa é transformar os perfis de procedimento e os mapas de objetos em unidades de código reconstruído com rastreabilidade, começando por rotinas sem dependência COM não resolvida.
