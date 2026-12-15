# Plano de execução paralela — 15/12/2026

## Regra de execução
As 13 frentes são independentes para preparação estática. Compilação e testes reais exigem VB6 licenciado, VBP válido e dependências locais; SQL exige laboratório isolado. Marco 05 continua P0, mas não bloqueia globalmente as outras frentes. Não alterar autorização nem operação de produção. Não certificar pseudocódigo, adaptadores ou testes não executados.

## Lotes por arquivo
| Lote | Arquivos | Rotinas | Critério |
|---|---|---:|---|
| A | frmFundo, frmImgBola | 3 | Primeiro lote: recursos FRX, array, efeitos globais e erro |
| B | frmDtIniSorteio, frmSelecConfig | 9 | Escalares primeiro, depois COM, eventos e SQL |
| C | basCONST, basRotinasBingo, Rotinas, RotinasSQL, basSORTEIO, qryBINGO | 28 | Constantes sem denominador; traduzir por proprietário lógico |
| D | frmConfigGeralRodada, frmProgramacao, frmSorteioRandomico | 80 | Contratos de estado, UI, SQL e COM em laboratório |
| E | envJogoBingo, modVBGuard, frmVBGuard, basSenhaMes, frmSenhaMes | 22 | Dependências externas e autorização original preservada |
| Total | 18 arquivos | 142 | 0 certificados no baseline |

Os 12 procedimentos iniciais possuem recortes parciais. A fonte histórica de frmFundo contém pseudocódigo; o helper FundoRegistroVazio devolve Array("Empty"), mas não reproduz a escrita no global. ImgBolaRegistroVazio possui limite análogo; ImgBolaDespachoErro descreve, mas não executa, o handler. Os helpers DtIni/Selec não executam o fechamento, getters/setters COM nem SQL. Assim, os candidatos não são arquivos prontos para compilação integral.

O inventário distingue arquivo histórico e proprietário lógico: ADO tem 16 rotinas espalhadas por quatro arquivos exportados, mas é contabilizado como qryBINGO; INICIALIZACAO é contabilizado como basSORTEIO. Não mover código automaticamente com base nesse agrupamento.

## Gates G1–G5
1. VA e evidência rastreáveis.
2. Corpo completo, erros, efeitos e dependências comprovados.
3. Build x86 licenciado e eventos/controles ligados.
4. Testes diferenciais reais, com resultados por rotina e casos normal/erro.
5. Revisão de todas as rotinas do arquivo e recursos, quando aplicáveis.

O script gera fila de VAs, donos lógicos, arquivo histórico e referências; valida os totais e separa cinco lotes na CI. PASS_STATIC_PLAN não representa tradução, compilação nem certificação. O baseline é intencionalmente fixo: mudanças de classificação exigem atualização revisada do plano e validador.

## Baseline preservado
142 mapeadas, 132 com fonte de referência, 113 parciais/adaptadores; 0 certificadas; 23/34 DSX pendentes; objetivos 6 e 7 abertos; 0/1470 avaliações executadas. VM/compiler licenciado não verificado. Nenhum banco de produção acessado. Plano e CI estática não provisionam infraestrutura.

Plano: [execution_plan_v1.json](execution_plan_v1.json). Validador: [audit_execution_plan.py](audit_execution_plan.py).
