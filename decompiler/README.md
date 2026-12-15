# SORTEIO — engenharia reversa e reconstrução

## Estado atual — 15/12/2026

A documentação abaixo preserva as duas primeiras passagens como registro histórico; suas afirmações sobre ausência de binários publicados e cobertura de diretórios não descrevem a árvore atual. A branch passou a conter `sorteio_original/`, `MDAC_TYP_extraido/`, `utilitários/` e `vb decompiler/`, além das etapas incrementais 15–46. Não publicar novos binários ou dados privados.

- [Inventário integral e revisão](47_INTEGRAL_AUDIT/README.md) — 2.041 arquivos no commit-base, 1.279 blobs distintos.
- [Inventário por caminho](47_INTEGRAL_AUDIT/baseline_git_inventory.csv).
- [Roadmap de recuperação](21_RECOVERY_CONTROL/roadmap.json) e [checkpoint Marco 05](21_RECOVERY_CONTROL/marco05_checkpoint.json).
- [Último ponto semântico](15_SORTEIO_EXE/ULTIMO_PONTO.md), [dashboard](42_PARALLEL_MILESTONES/DASHBOARD.md) e [workflow 49 readback](46_P0_TLS_CONTEXT_WRITER/readback.json).
- [Política Codex Cloud](CODEX_CLOUD/README.md): AWS_ONLY / CLOUD_ONLY / FREE_ONLY / PLAN_ONLY.
- Estados do roadmap: 01–04 PASS; 05, 07–09, 11–12 PARTIAL; 06 e 10 BLOCKED. O inventário não certifica recuperação semântica ou equivalência.

## Registro histórico — duas passagens estáticas

Esta pasta consolida duas passagens de análise estática do `Loto.7z` e evidências adicionais da branch `audit/sorteio-readonly-20261212` do repositório `alexoaraujo/sorteio`.

## Estado da auditoria

- Extração do arquivo: concluída (40 arquivos; 18.528.284 bytes).
- Hashes SHA-256: gerados para os arquivos extraídos.
- Identificação PE32/VB6: realizada nos principais binários.
- Strings, módulos, formulários, nomes de procedimentos, SQL e variáveis embutidas: extraídos e documentados.
- Assinaturas de dois controles ActiveX: recuperadas a partir dos dumps textuais incluídos no pacote; stubs de eventos do `AlteraConfig.exe` também foram registrados.
- Sorteio: inicialização 1..90 e algoritmo Fisher–Yates descendente reconstruídos para `Proc_15_20_4BC830`, associado ao contexto `SortearTodasBolas`.
- ADO: caminho de `Proc_15_38` até `sp_SORTEIO`, sete parâmetros (3 Input/4 Output) e copyback dos quatro Outputs confirmados em x86.
- Componentes: 20 DLLs, 10 OCXs e 1 TLB separado inventariados; TypeLibs embutidas e contratos COM documentados.
- Publicação: documentação técnica e evidências textuais publicadas nesta branch. Binários originais de terceiros não foram incluídos.

## Importante — grau de recuperação

Os arquivos `.cls` e `.bas` são stubs documentais, não código-fonte original nem implementação funcional compilável. Tipos `Variant` e assinaturas incompletas são placeholders. Nomes de variáveis e métodos só são tratados como recuperados quando aparecem em evidências extraídas; nomes locais, comentários originais e corpos de funções não são inventados. Todas as inferências estão identificadas.

## Conteúdo

- `00_INVENTARIO/`: inventário, CSV e hashes.
- `01_EVIDENCIAS/`: metadados PE e strings relevantes redigidas.
- `02_CODIGO_RECUPERADO/`: assinaturas e stubs comentados.
- `03_PSEUDOCODIGO/`: fluxo de rodada, pseudocódigo conservador e reconstrução parcial dos controles ActiveX (`CONTROLES_ACTIVEX.md`).
- `04_SQL/`: consultas e procedures referenciadas.
- `05_ESTRUTURA/`: estrutura provável e variáveis recuperadas.
- `06_TESTES/`: matriz PEOS de evidências e estado de validação.
- `07_LACUNAS/`: bloqueios e pendências.
- `08_DESASSEMBLY/`: trechos x86 dos dois OCXs com metadados de método.
- `09_SORTEIO/`: fluxo x86, registradores, ADO binder e parâmetros.
- `10_COMPONENTES/`: inventário DLL/OCX/TLB e TypeLibs.
- `11_SQL/`: schema parcial e procedures pendentes.
- `12_TESTES/`: estado e plano de equivalência.
- `13_LACUNAS/`: status dos oito itens de recuperação.

## Preservação e segurança

- Nenhum binário foi executado.
- Os arquivos originais foram mantidos sem modificação.
- Valores de conexão/credenciais e strings potencialmente sensíveis foram redigidos dos documentos.
- DLLs, OCXs e instaladores de terceiros não foram publicados.
- A análise é estática e preliminar; não certifica equivalência funcional nem comportamento operacional.

Os arquivos de desmontagem publicados em `08_DESASSEMBLY/` são excertos identificados como tal; os dumps integrais gerados localmente não foram publicados nesta branch.

## Evidência de auditoria consultada

- [Documentação de auditoria (branch somente leitura)](https://github.com/alexoaraujo/sorteio/tree/audit/sorteio-readonly-20261212/docs/audit)
- [Export VB6 existente](https://github.com/alexoaraujo/sorteio/tree/main/Sorteio/decompile)

## Relatórios consolidados

- `RELATORIO_DESCOMPILACAO.md`
- `ENGENHARIA_REVERSA_EXE.md`
- `ENGENHARIA_REVERSA_DLL_COM_ACTIVEX.md`
- `RECONSTRUCAO_SORTEIO.md`
- `ALGORITMO_SORTEAR_TODAS_BOLAS.md`
- `PERSISTENCIA_BOLAS_RODADA.md`
- `ENGENHARIA_REVERSA_SQL.md`
- `REGRAS_NEGOCIO.md`
- `MAPA_DEPENDENCIAS.md`
- `MATRIZ_RISCOS.md`
- `TESTES_REGRESSAO.md`
- `MATRIZ_EQUIVALENCIA.md`
- `RELATORIO_FINAL_AUDITORIA.md`

## Segunda passagem — novas evidências

- `09_SORTEIO/FLUXO_X86_SORTearTodasBolas_SP_SORTEIO.md`: registradores, Fisher–Yates, consumidor, binder ADO e copyback.
- `09_SORTEIO/SP_SORTEIO_ADO_PARAMETERS.csv`: parâmetros, tipos, direções, tamanhos e VAs de criação/copyback.
- `10_COMPONENTES/INVENTARIO_DLL_OCX_TLB.md`: inventário aprofundado de 20 DLLs, 10 OCXs e TLB.
- `10_COMPONENTES/TYPELIBS_E_CONTRATOS_COM.md`: recursos TypeLib e contratos COM.
- `10_COMPONENTES/INDICE_DISASSEMBLY_CONTROLES_PROPRIOS.md`: faixas x86 de 25 métodos/acessores dos dois OCXs próprios.
- `03_PSEUDOCODIGO/CONTROLES_ACTIVEX.md`: designer 90/15 posições, estados visuais, máscara de 15 bits, limiar `CorArmado`, offsets internos e pendências COM; stubs de assinatura corrigidos.
- `11_SQL/BOLASRODADA_E_PROCEDURES.md`: schema parcial, chamada efetiva a `sp_SORTEIO` e lacunas SQL.
- `11_SQL/RECUPERACAO_SP_SORTEIO_STATUS.md`: busca expandida em anexos, instalador, branches/histórico Git, análise do MDF e encadeamento de finalização.
- `11_SQL/ETAPA_01_SP_INTERROMPERODADA.md`: evidências do binder ADO de `sp_InterrompeRodada`, resultado da busca pelo corpo T-SQL e lacunas ainda bloqueadas.
- `11_SQL/ETAPA_02_SP_RESTARTAVENDARODADA.md`: contrato ADO de `sp_RestartaVendaRodada` e análise dos limites para determinar se a retomada afeta somente vendas.
- `11_SQL/ETAPA_03_SP_ATUSTATUSRODADA.md`: parâmetros, tipos e valores enviados a `sp_AtuStatusRodada`; semântica de estado ainda pendente.
- `11_SQL/ETAPA_04_RODADAS_PAUSADAS.md`: SELECT histórico em `Rodadas_Pausadas`, vínculo com `Usuarios` e busca sem localizar escritores nos clientes examinados.
- `11_SQL/ETAPA_05_CORRELACAO_BOLASRODADA_INTERRUPCAO.md`: correlação do comando por bola com os fluxos de interrupção/retomada e limites para provar preservação/anti-duplicidade.
- `11_SQL/ETAPA_06_ATOMICIDADE_CONCORRENCIA.md`: busca de marcadores transacionais no cliente e limites para provar rollback, concorrência e idempotência.
- `11_SQL/ETAPA_07_SP_SORTEIO_PERSISTENCIA.md`: resultado final da recuperação do contrato ADO de `sp_SORTEIO` e bloqueios para demonstrar a persistência em `BolasRodada`.
- `11_SQL/INSPECIONAR_DB_BINGO_READONLY.sql`: consultas somente leitura para extrair procedures, parâmetros, dependências, triggers, índices, constraints e marcadores de transação.
- `12_TESTES/STATUS_EQUIVALENCIA.md`: plano e estado de equivalência.
- `13_LACUNAS/RECUPERACAO_PENDENTE.md`: resposta atualizada aos oito itens pendentes.

**Correção importante:** o fluxo x86 confirmado executa `sp_SORTEIO`; `sp_BolaSorteada` permanece como referência binária sem binder-fonte identificado.

## Próximas etapas técnicas

1. **Prioridade imediata:** obter `dbBingo_log.ldf` ou backup `.BAK` correspondente ao `dbBingo.mdf`; anexar/restaurar uma cópia em SQL Server 2016+ isolado e executar `11_SQL/INSPECIONAR_DB_BINGO_READONLY.sql`. O `dbBingo.sql` anexado cria `Projeto_Auditoria` e não contém procedures.
2. Recuperar `sp_SORTEIO` e `sp_FinalizaRodada`; demonstrar DML em `BolasRodada`, geração de `Chave`, derivação de `BolaNum`, conversão `Fl_Cancelar`/`Fl_Cancelada` e transação.
3. Verificar se `sp_FinalizaRodada` cria/atualiza `GanhadoresRodada`, status de `Rodadas` e se há efeitos financeiros além do `UPDATE Jogador.Premios` observado no cliente.
4. Rodar Ghidra headless quando houver ambiente instalado; a análise `objdump` já identificou o dispatch de `FimRodada`, a chamada a `sp_FinalizaRodada` e o copyback estático.
5. Executar testes de equivalência em VM Windows/SQL Server descartáveis com dados sintéticos; manter HOLD até aprovação reproduzível.

A pasta `02_CODIGO_RECUPERADO/README_RECONSTRUCAO.md` documenta os artefatos revisados e o helper VB6 de referência que não foi integrado ao `Project.vbp`.

## Consolidação das branches — 13/12/2026

[Relatório comparativo e correções ADO](11_SQL/CONSOLIDACAO_BRANCHES_20261213.md): inventário das três branches, strings confirmadas no PE original, cinco binders revistos e 14 parâmetros. Dois comandos antes rotulados como procedures são UPDATEs parametrizados do cliente. Consulte [módulo VB6 offline](02_CODIGO_RECUPERADO/basContratosADO.reconstrucao.bas) e [CSV](11_SQL/ADO_AUXILIARES_PARAMETROS.csv). A main e a auditoria histórica foram preservadas; as lacunas T-SQL e runtime continuam abertas.

## Desmontagem organizada do Sorteio.exe — 13/12/2026

[15_SORTEIO_EXE](15_SORTEIO_EXE/README.md) centraliza os 18 módulos declarados, 142 entradas de procedimento, 98.933 endereços únicos com bytes verificados, 1.543 referências rel32 e 16 contratos de acesso a dados (27 parâmetros). Inclui três módulos VB6 de referência, mapas, testes estáticos e ferramenta objdump. Não representa decodificação independente integral nem recuperação completa dos corpos. Os binários originais e Project.vbp permanecem intactos.


## Reconstrução paralela — programação e DataEnvironment (13/12/2026)

Foram recuperadas duas frentes adicionais em paralelo:
- [Reconstrução dos 19 procedimentos de frmProgramacao](02_CODIGO_RECUPERADO/frmProgramacao.reconstrucao.md), com VAs, eventos, regras de programação, atualização/exclusão, inconsistências e lacunas COM.
- [Reconstrução de envJogoBingo](02_CODIGO_RECUPERADO/envJogoBingo.reconstrucao.md), incluindo inicialização da conexão, contrato COM e 34 comandos recuperados do DSX.
- [Inventário CSV dos 34 comandos do DataEnvironment](02_CODIGO_RECUPERADO/envJogoBingo.comandos.csv).

Os valores de conexão foram redigidos. Os artefatos originais foram preservados; pseudocódigo e documentação não são apresentados como fonte VB6 original. A tradução integral dos laços de data/hora, os tipos/direções de parâmetros DSX, DISPIDs de objetos da grade e validação em VM Windows continuam pendentes.
