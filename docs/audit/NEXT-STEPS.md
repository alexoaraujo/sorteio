# Próximos gates de execução

## P0 — Engenharia reversa integral

### P0.1 — Fechar o mapa de binários e COM/ActiveX

**Parcialmente concluído:** inventário estático PE de 10 OCX, 20 DLL, Sorteio.exe e STDOLE2.TLB.

Pendências:
- Extrair CLSID, ProgID, TypeLib ID, interfaces, métodos, eventos e versões.
- Correlacionar controles próprios aos pontos de chamada no código.
- Determinar quais controles de terceiros são realmente usados pelo executável.
- Mapear ADO/OLE DB, consultas rsqry e dependência rssp_ProvaveisCartelas_OLD.

### P0.2 — Reconstruir SortearTodasBolas, sorteio.exe e persistência em BolasRodada

**Estado atualizado — Evidência T:** envJogoBingo e qryBINGO foram localizados; os nomes das propriedades de conexão e o binder parcial de sp_SORTEIO estão documentados. Isso não comprova execução de sp_BolaSorteada nem gravação em BolasRodada.

**Próximo gate P0.2.1 — assinatura e memória de Proc_15_20_4BC830:**
- Resolver os argumentos aparentes do call site da linha 17.433 sem assumir que os valores impressos pelo descompilador sejam argumentos VB6 literais.
- Reconstituir assinatura real, tipos, SAFEARRAY, limites, índice e relação entre matBolasSorteadas, QtBolaSorteada e NBolaAtual.
- Fazer desmontagem estática do endereço 0x004BC830 e call site 0x004BC23A em ferramenta offline apropriada, preservando bytes originais.

**Próximo gate P0.2.2 — comandos DataEnvironment/ADO:**
- Recuperar o designer/projeto original do DataEnvironment (.vbp/.dsr/.frm/.frx, caso exista em backup) ou metadados equivalentes no executável.
- Mapear rsqryVerBolaSorteada, sp_BolaSorteada e rsAcompanhaRodada a comandos, parâmetros e métodos COM reais.
- Resolver Unknown_VTable_Call sem presumir Execute; localizar call site e assinatura do writer.
- Obter o corpo T-SQL de sp_BolaSorteada de fonte de banco/backup correspondente; os DDLs fornecidos não o contêm.


- Reconstruir Proc_15_20_4BC830 e seus parâmetros reais, partindo da ordem de chamadas em Proc_15_19: Proc_15_21 (linha 17.077), Proc_15_20 (17.433), Proc_15_23 (17.460).
- Separar Proc_15_23 (refresh de valores/labels) do gerador; seguir Proc_15_24 e VerValoresVenda apenas para localizar a origem dos valores.
- Mapear matBolasSorteadas, QtBolaSorteada, NBolaAtual e NBolaSorteada contra o array escrito por Proc_15_20.
- Identificar o mecanismo externo/evento que consome a sequência e persiste cada bola; os timers recuperados agendam rodadas, não bolas individuais.
- Mapear o array, inicialização, limite, índice e escrita.
- Reconstruir a relação com SortearBolaOLD e ProxSorteio.
- Correlacionar o SELECT rsAcompanhaRodada (BolaNum > ? / ORDER BY BolaNum DESC) com os parâmetros e o writer sp_BolaSorteada.
- Determinar intervalo, exclusões, unicidade, repetição, ordem e cancelamento.
- A leitura de BolasRodada por rsAcompanhaRodada está comprovada; Gerencial.bas contém duas leituras adicionais ordenadas por BolaNum.
- Localizar a chamada e o corpo de sp_BolaSorteada e rastrear a gravação por ADO, DataEnvironment, COM, DLL ou procedure externa.
- Correlacionar BolaNum, BolaSorteada, Fl_Cancelada, ID_Rodada e Rodadas.
- Provar recuperação e comportamento após interrupção.

### P0.3 — Reconstruir cálculos financeiros

- Analisar individualmente Proc_15_27 a Proc_15_34.
- Usar Gerencial/Gerencial.bas (disponível em loto@loto) como fonte complementar para reconstruir cálculos e operações financeiras.
- Reconciliar quais seis cálculos financeiros foram referenciados no plano anterior; não presumir que oito nomes de procedimento correspondam a oito fórmulas.
- Extrair expressões de IR, prêmio garantido, acumulado, SuperBingo e receita bruta.
- Mapear arredondamento, escala money, ordem de cálculo e casos de estorno.
- Cruzar Rodadas, PremiosGanhos, JOGADOR e estruturas de conta.

### P0.4 — Crédito e saque

- Cruzar TransFinan, JOGADOR, Saldo, SaldoLiquido e PremiosGanhos.
- Mapear ContaPremiacao, ContaPremiacaoSaldo, ContaPremiacaoSaque, ContaCorrente e ContaCorrenteSaldo.
- Reconstruir estados, confirmações, estornos, retorno bancário e idempotência.
- Identificar transações, locks e casos concorrentes.

### P0.5 — Mapear integralmente SQL

- Extrair corpos de consultas rsqry/rssp, qryAtu_DtHrSorteio, qryRodada_EmailGanhador e comandos sp_* do inventário SQL-OBJECTS.csv.
- Localizar as definições ausentes de procedures e contratos SQL.
- Mapear parâmetros, joins, filtros, writes e transações.
- Comparar as consultas com os campos e tipos dos dois DDLs.
- Reconstituir os fragmentos concatenados de SQL-STATEMENTS.csv, separando instruções completas de trechos e valores em runtime.
- Revisar os probes read-only de metadados em loto@loto/tests/legacy-equivalence; não executá-los até confirmar uma cópia isolada e a autorização operacional.
- Documentar divergências entre dbBingo e dvVideoBingo sem misturar seus domínios.

## P1 — Integrações e certificação

1. Completar a matriz COM/ActiveX.
2. Mapear interfaces SOAP/ASP somente quando os arquivos originais forem fornecidos e vinculados a este repositório.
3. Produzir matriz PEOS por regra de negócio, dependência, risco e teste.
4. Preparar testes de equivalência, negativos e concorrência em ambiente descartável.
5. Submeter os resultados a revisão independente.
6. Somente depois elaborar arquitetura moderna e plano de migração.

## Condições de preservação

- Nenhuma alteração em main.
- Nenhuma alteração nos binários, fontes descompilados ou SQL original.
- Nenhuma execução de sorteio real.
- Nenhum write no banco histórico.
- Nenhuma migração.
- Nenhuma integração de PR sem autorização específica.
