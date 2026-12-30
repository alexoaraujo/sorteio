# AUD-635 — Checkpoint de conclusão do ciclo de reconstrução auditável
Data: 2026-12-30

## Identidade
Repositório: `alexoaraujo/sorteio`
Branch autorizada: `docs/aud-242-form-descriptor-20261228`
HEAD de referência: `c6be7dd967740f22c052ad6b77e0578f4ea553fa`
`main`: `3486c9400db51205f512681472efee71cd3ae342` (preservada)

## 1. Projetos reconstruídos e validação
### Python headless
- Camada de domínio para sequência de 90 bolas, compatibilidade RNG VB6, conversões e contrato IniciaRodada.
- Guardas CLI para impedir construção do repository sem confirmação explícita e connection string.
- Invariantes da sequência e limites signed Int32 cobertos por testes.
- AUD-633: Python 3.14.7; compileall concluído; **63/63 testes aprovados**.

### C#
- Projeto .NET 8 com domínio de sequência/RNG, contratos e adapters SQL isolados.
- Self-test cobre conversões VB6, limites WORD/Int32, RNG, LCG e sequência.
- AUD-633: SDK 8.0.428; build Release **0 warnings/0 errors**; self-test exit 0.

### Python Qt
- Aplicação separada, sem chamada direta aos repositories no shell da interface.
- Abas Visão geral, Evidências e Validação; diagnóstico local das versões Python/PySide6/Qt.
- AUD-633: PySide6 6.12.1, modo offscreen; compileall concluído; **11/11 testes aprovados**.

### VB6
- Projeto versionado é Standard EXE mínimo: VBP, formulário neutro e DTO parcial.
- DTO contém somente membros cuja evidência está correlacionada: `ID_Rodada`, `QtBolaSorteada`, `NBolaAtual`.
- AUD-634 confirmou que a pasta de distribuição contém o executável, DLLs, OCXs, uma TLB genérica e saídas de decompilação, mas não contém o VBP, FRM/FRX, CLS e BAS originais canônicos.
- Compilação/IDE VB6 não foi validada; não há restauração integral do designer.

## 2. Auditorias que encerram este ciclo
- AUD-630: diagnóstico dinâmico do runtime Qt.
- AUD-631: paridade dos limites WORD Python/C#.
- AUD-632: diferenças e limites dos adapters de ciclo de vida.
- AUD-633: regressão integrada Python, Qt e C#.
- AUD-634: inventário de fontes e artefatos VB6.
- Este AUD-635 consolida o estado e as condições de encerramento.

## 3. Diferenças e lacunas conhecidas
1. Retorno de lifecycle: `cursor.rowcount` versus `ExecuteNonQueryAsync`; depende do provider e de `SET NOCOUNT`.
2. Python síncrono e C# assíncrono/cancelável; não foi artificialmente nivelado.
3. Correlacionar todos os controles/eventos COM, GUIDs/IIDs, slots desconhecidos e materialização da instância de `frmSorteioRandomico` ainda exige metadata diferencial/typelibraries confiáveis.
4. Designer, FRX e referências originais VB6 ausentes; não há base para gerar uma cópia fiel.
5. O corpo das procedures e os contratos de banco não foram testados em runtime; a suíte usa mocks/self-tests sem SQL.

## 4. Segurança
- Nenhuma conexão SQL Server/Neon, procedure, transação ou DML foi executado nesta fase de fechamento.
- Nenhuma connection string foi fornecida aos testes.
- Nenhum executável legado, runtime VB6, DLL, OCX, ActiveX ou TLB foi carregado/registrado.
- Nenhuma alteração de Registry, workflow, `main` ou `decompiler`.
- Alterações versionadas ficaram na branch autorizada; relatórios foram relidos após criação.

## 5. Critério de conclusão
O ciclo de reconstrução auditável Python/C#/Qt e de documentação estática está concluído para o conjunto de evidências atualmente versionado. Não é correto declarar o sistema legado integralmente restaurado: a conclusão funcional/compilável do VB6 depende da entrega do projeto original ou da recuperação independente de designer/FRX e contratos COM. A validação SQL real depende de ambiente de teste isolado e autorização específica para conexão/execução. Esses itens são bloqueios de evidência e ambiente, não tarefas que possam ser resolvidas com segurança inventando código.

## Conclusão final
Os projetos Python headless, C# e Python Qt têm estado reproduzível documentado e regressão aprovada no commit de AUD-633. O projeto VB6 está preservado como shell/DTO parcial e seu inventário de artefatos foi fechado em AUD-634. O repositório está pronto para a próxima fase quando os artefatos e ambientes bloqueadores forem disponibilizados; a restauração integral do VB6 e a equivalência real de banco permanecem explicitamente não concluídas.
