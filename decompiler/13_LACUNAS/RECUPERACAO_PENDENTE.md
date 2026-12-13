# Recuperação pendente — resposta aos oito itens

## 1. Corpo original completo de `SortearTodasBolas`

**Status: lógica principal recuperada; fonte original não. Helper funcional de referência adicionado, sem alegação de fonte original.**

- Corpo nativo associado a `Proc_15_20_4BC830` em `Sorteio.bas`/desmontagem.
- String de contexto `SortearTodasBolas` preservada no VDD em `0x00420FEC`.
- Algoritmo recuperado: inicialização 1..90 e Fisher–Yates descendente.
- `basSORTEIO.reconstrucao.bas` contém um helper VB6 de referência com a lógica observada; não é fonte original, não foi incluído no `Project.vbp` e não foi compilado/testado em runtime.
- O export VB6 usa nomes `Proc_15_20` e variáveis `var_*`; não recupera o nome de origem de todas as variáveis nem o arquivo `.bas` original.
- Não há prova de que o rótulo de erro seja o símbolo nativo original da procedure.

## 2. Descompilação integral do `Sorteio.exe` em Ghidra

**Status: export VB6 existente; Ghidra ainda não executado.**

- Já existem `Sorteio/decompile/Sorteio.bas`, `Sorteio.txt` e `Sorteio.vdd`.
- A análise x86 desta etapa usa GNU `objdump` e referências cruzadas manuais.
- Ghidra/AnalyzeHeadless não está instalado/disponível no ambiente desta execução.
- O export VB6 e o output do Ghidra são produtos diferentes; o segundo deve ser gerado para ampliar a análise de registradores, CFG e xrefs.
- Mesmo com Ghidra, o resultado será pseudocódigo C-like; não restaura automaticamente projeto VB6 original.

## 3. Nomes originais de variáveis locais

**Status: não recuperáveis com as evidências atuais.**

O binário nativo preserva endereços, tipos de operações e estruturas de dados, mas não os nomes locais originais. O export usa nomes sintéticos como `var_2C`. Nomes de campos/controles e globais preservados em strings podem ser mapeados separadamente. Para nomes locais originais, procurar PDB/símbolos, projeto VB6, backups ou documentação do autor.

## 4. Comentários originais do programador

**Status: não recuperados.**

Não há comentários de código-fonte nos binários PE analisados nem no export decompilado consultado. Comentários nos stubs e relatórios deste repositório são notas de auditoria, não comentários do autor. Recuperação exige fonte, backups, documentação ou repositório histórico.

## 5. Corpos completos dos métodos ActiveX

**Status: contratos recuperados; 25 corpos nativos públicos/acessores desmontados integralmente em x86; pseudocódigo de alto nível ainda parcial.**

- `ctrlCartela15.ocx`: assinaturas de `Inicializa`, `TrocaCores`, `NumerosCartela`, `Sorteado` e propriedades públicas.
- `ctrlPainel.ocx`: assinaturas de `Bola`, `ZeraPainel` e propriedades públicas.
- Há excertos x86 para `ctrlCartela15.Inicializa` e `ctrlPainel.Bola`.
- TypeLibs embutidas recuperam contratos COM de todos os 10 OCXs.
- Os corpos VB6 de alto nível ainda precisam de análise de CFG, correlação COM/vtable e reconstrução de tipos Variant/SAFEARRAY com Ghidra/IDA.
- Eventos privados `UserControl_UnknownEvent_*` ainda não foram incluídos.
- Os controles de terceiros não devem ser tratados como código-fonte recuperado; análise limitada a compatibilidade/contrato e dependências.

## 6. Stored procedures e schema SQL

**Status: schema parcial; corpos de procedures ausentes.**

- O DDL auditado descreve `BolasRodada` com `Chave int`, `ID_Rodada int`, `BolaNum tinyint`, `BolaSorteada tinyint`, `Fl_Cancelada int`, todos NOT NULL.
- O binder de `sp_SORTEIO` está recuperado, com 3 Input e 4 Output.
- A leitura dos quatro Outputs e o copyback estático para os argumentos ByRef estão confirmados na listagem `qryBINGO.bas`: `Cd_Jogada` (`__vbaI2Var` → `arg_14`), `Qt_JogadoresParaBater` (`__vbaI2Var` → `arg_18`), `Cartela` (`__vbaStrVarMove`/`__vbaStrMove` → `arg_1C`) e `FimRodada` (`__vbaBoolVar` → `arg_20`).
- O corpo T-SQL de `sp_SORTEIO` não foi encontrado nos exports SQL.
- `sp_BolaSorteada` é referência binária sem binder identificado no VB6; não é a procedure do caminho x86 confirmado.
- Faltam backup SQL Server, scripts de procedures, triggers, índices e constraints completos da mesma versão.

## 7. Testes de equivalência funcional

**Status: não executados.**

Há um plano em `12_TESTES/STATUS_EQUIVALENCIA.md`. Execução exige VM Windows isolada, runtime e ActiveX compatíveis, banco descartável e comparação do comportamento original/reconstruído. Nenhum teste em produção foi realizado.

## 8. `*.dll`, `*.ocx`, `*.tlb`

**Status: inventário e metadados recuperados; código-fonte não.**

- 20 DLLs, 10 OCXs e 1 TLB separado inventariados.
- Os 10 OCXs têm TypeLib embutida (nove MSFT, um SLTG).
- TypeLibs também foram localizadas em várias DLLs de runtime/terceiros.
- Imports, exports, arquitetura PE, ImageBase, EntryPoint, hashes e nomes de interfaces/métodos foram documentados.
- Os dois OCXs próprios têm assinaturas públicas e endereços recuperados; 25 métodos/acessores públicos têm desmontagem x86 por faixa completa.
- Implementações completas dos binários, nomes locais e comentários continuam pendentes.
- Redistribuição de DLL/OCX de terceiros depende de licença; esta branch publica apenas documentação textual.

## Prioridade técnica sugerida

1. **P0 imediato:** obter o corpo T-SQL real de `sp_SORTEIO` em backup histórico `.BAK`, script de implantação ou fonte SQL da mesma versão; o export `dbBingo.sql` disponível não contém o corpo.
2. Demonstrar DML em `BolasRodada`, origem de `Chave`, derivação de `BolaNum`, conversão `Fl_Cancelar`/`Fl_Cancelada`, transação, rollback e idempotência.
3. Correlacionar `FimRodada` com a finalização `Proc_15_40_4D1D50` e os efeitos em `GanhadoresRodada`/`Jogador.Premios`.
4. Rodar Ghidra headless em ambiente apropriado para `Sorteio.exe` e os dois OCXs próprios, ampliando CFG/xrefs e reconstrução de tipos.
5. Executar testes de equivalência em VM Windows e SQL Server descartáveis, com dados sintéticos.
6. Tratar nomes locais e comentários originais como não recuperáveis sem símbolos ou fontes originais; reconstruir apenas papéis semânticos com evidência.


## Revisão complementar de evidências — 2026-12-13

- Busca expandida em todas as branches de alexoaraujo/sorteio e alexoaraujo/loto, no instalador Loto.7z e no histórico Git por dbBingo.sql/sp_SORTEIO.sql: nenhum backup .BAK ou script com corpo de sp_SORTEIO foi encontrado.
- O anexo dbBingo.sql cria Projeto_Auditoria, não dbBingo; contém 177 tabelas e não contém stored procedures, triggers, views ou funções. Não é backup lógico completo.
- O anexo dbBingo.mdf referencia SQL Server 2016 e dbBingo_log.ldf, que não foi fornecido. Sem SQL Server no ambiente, o MDF não foi anexado/consultado; a varredura de strings é apenas triagem.
- Persistência: continuam sem prova o writer de BolasRodada, a geração de Chave, a derivação de BolaNum e o mapeamento Fl_Cancelar → Fl_Cancelada.
- Cancelamento/transação: não há chamadas explícitas BeginTrans/CommitTrans/RollbackTrans nos exports VB6 examinados; transação dentro de procedures SQL continua desconhecida.
- Finalização: novo encadeamento estático identificado: FimRodada → dispatch do formulário → Proc_15_40_4D1D50 → binder 0x004A3EE0/sp_FinalizaRodada(ID_Rodada) → SELECT de GanhadoresRodada → UPDATE Jogador.Premios. Corpo SQL e atomicidade ainda ausentes.
- Foi adicionado 11_SQL/INSPECIONAR_DB_BINGO_READONLY.sql, um script somente SELECT para consultar procedures, parâmetros, dependências, triggers, índices, constraints e marcadores de transação após attach/restore de uma cópia.
- Ghidra e SQL Server não estão instalados/disponíveis nesta execução. A análise x86 foi complementada com objdump; nenhum binário foi executado. Equivalência real permanece HOLD.


## Revisao do executavel — o que foi e o que nao foi recuperado

A listagem VB Decompiler existente para `Sorteio/Sorteio.exe` permite
fechar a analise do lado cliente:
- call site por bola para `sp_SORTEIO` em `0x004D13CF`;
- contrato ADO de sete parâmetros (3 Input, 4 Output) e copyback;
- uso de `FimRodada` para dispatch a `Proc_15_40_4D1D50`;
- chamada a `sp_FinalizaRodada(ID_Rodada)` em `0x004D1F3F`;
- consulta de `GanhadoresRodada` e UPDATE por ganhador em
  `Jogador.Premios`;
- contratos/call sites de procedures auxiliares de rodada.

A mesma listagem nao contem `CREATE/ALTER PROCEDURE`, corpo T-SQL de
`sp_SORTEIO`/`sp_FinalizaRodada`, nem os literais
`BolasRodada`, `BolaNum`, `Fl_Cancelada`. Portanto, essas pendencias
nao podem ser resolvidas a partir do executavel cliente isoladamente.

### Pendencias server-side que permanecem P0

1. Obter backup SQL Server `.BAK`, scripts de implantacao/upgrade ou
   catalogo extraido de restauracao isolada da mesma versao.
2. Recuperar os corpos de `sp_SORTEIO`, `sp_FinalizaRodada` e as
   procedures auxiliares confirmadas.
3. Demonstrar INSERT/UPDATE em `BolasRodada`, geracao de `Chave`,
   derivacao de `BolaNum` e mapeamento de `Fl_Cancelar` para
   `Fl_Cancelada`.
4. Recuperar triggers, constraints, indices e dependencias do banco
   original; o snapshot metadata-only nao fornece corpos de modulos.
5. Testar rollback, atomicidade, concorrencia e idempotencia em copia
   descartavel; equivalencia funcional continua HOLD.
