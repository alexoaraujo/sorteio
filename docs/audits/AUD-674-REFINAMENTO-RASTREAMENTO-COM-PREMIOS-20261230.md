# AUD-674 — Refinamento do rastreamento COM em Proc_15_40_4D1D50

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
HEAD-base: `85532065ce8b9f89ef37a90d8415ba4d29ee5e2b`

## Evidência examinada

Foram relidas as linhas 22559–22790 de `Sorteio/decompile/Sorteio.bas` e o inventário `Sorteio/decompile/Sorteio.txt`. O inventário identifica `RotinasSQL` como objeto 3, com três procedures: `Proc_3_0_481A90`, `Proc_3_1_4833F0` e `Proc_3_2_483880`.

O corpo de `Proc_3_0_481A90` percorre `Me.Controls` e trata tags de controles como `ISGDATA`, `TRUEDBGRID` e `TDBGRID`, atualizando propriedades de apresentação. `Proc_3_1_4833F0` formata datas. `Proc_3_2_483880` consulta uma configuração de versão (`Versao`) e contém lógica de validação/licenciamento. Nenhum desses três corpos, no trecho examinado, demonstra ser executor da consulta de ganhadores ou do UPDATE de prêmios.

A referência textual a `RotinasSQL` ocorre nos contextos de logging de `FormataData` e em uma chamada de validação/configuração; não há chamada nominal de `RotinasSQL` dentro de `Proc_15_40_4D1D50`.

## Fluxo de prêmios confirmado no procedimento

- Desabilita `tmrSorteio`.
- Chama `Proc_004A3EE0` (correlacionada anteriormente com `sp_FinalizaRodada`).
- Instancia um objeto via `__vbaNew(0041A6ECh)`; a identidade da classe não é fornecida pelo dump.
- Monta SQL de seleção sobre `GanhadoresRodada`, com LEFT JOIN em `Jogador` e `CadFranquia`, filtrado por `ID_Rodada`.
- Lê `Vl_Premio` e `Cd_Jogador`, monta SQL aditivo em `Jogador.Premios` e o encaminha por chamadas de vtable não tipadas.
- O dump não permite atribuir com segurança os objetos que executam a consulta e a atualização. Os offsets vtable não são convertidos em nomes de métodos.

## Conclusão

A presença de um objeto chamado `RotinasSQL` no projeto não prova que ele seja o executor deste fluxo; as procedures recuperadas têm finalidades aparentes distintas e nenhuma chamada nominal liga esse objeto ao procedimento de prêmios. O candidato `Proc_00487650` também não foi promovido a executor. A identidade da classe criada em `004D1F50`, os objetos COM usados na consulta/atualização e os métodos correspondentes permanecem não resolvidos.

Não há evidência suficiente para atualizar código funcional VB6, C# ou Python. Nenhuma regra de rateio, atomicidade, transação ou idempotência foi inferida. Nenhum build, teste, binário, COM, SQL ou banco foi executado/acessado.

## Próximas ações

1. Obter os fontes de projeto e metadados de classes/typelibs originais para resolver o objeto instanciado em `0041A6EC`.
2. Correlacionar os objetos e variáveis de `Proc_15_40_4D1D50` com outros callsites de criação/uso, sem assumir que offsets vtable sejam estáveis entre interfaces.
3. Recuperar o export SQL primário e confrontar schema e procedure `sp_SORTEIO_Ganhadores` com a transcrição documental.
4. Manter a portabilidade de premiação bloqueada até identificar executor, contrato e efeitos server-side.

## Integridade

Leitura estática de texto decompilado versionado. Nenhuma alteração funcional. Sem execução de Sorteio.exe, DLL, OCX, ActiveX ou COM; sem Registry; sem acesso ao banco; sem alteração de `main` ou `decompiler`.
