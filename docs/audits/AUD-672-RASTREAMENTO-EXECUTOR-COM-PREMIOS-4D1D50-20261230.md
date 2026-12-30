# AUD-672 — Rastreamento do executor COM no fluxo de prêmios

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
Base verificada: `8e91a944b9c2a43ade9ff89c42ba0b6e24d7c236`

## Escopo

Leitura estática do procedimento `frmSorteioRandomico.Proc_15_40_4D1D50` em `Sorteio/decompile/Sorteio.bas`, linhas 22559–22950, para aprofundar a investigação de `GanhadoresRodada`, `Jogador.Premios` e dos objetos COM que executam operações de banco. Nenhum binário legado foi executado ou carregado.

## Evidências diretas

1. O procedimento desabilita `tmrSorteio` e chama `Proc_004A3EE0` (VA `004A3EE0`), já correlacionada em auditorias anteriores a `Proc_14_2_4A3EE0` / `sp_FinalizaRodada`.
2. O texto SQL é montado em runtime como consulta de `Cd_Jogador`, `Apelido`, `EMail`, `FormatoEMail`, `Cd_Jogada`, `Vl_Premio` e dados de email, partindo de `GanhadoresRodada Gan`, com LEFT JOIN em `Jogador Jog` e `CadFranquia`, filtrando por `ID_Rodada`.
3. O fluxo percorre registros e obtém os campos `Vl_Premio` e `Cd_Jogador`. Em seguida monta a instrução `UPDATE Jogador SET Premios = Premios + ... WHERE Cd_Jogador = ...`.
4. A instrução de atualização é encaminhada por uma sequência de chamadas `Unknown_VTable_Call` (incluindo offsets `+54h`, `+28h`, `+34h`, `+40h` no trecho). O dump não fornece a identidade da interface, o nome do método, a classe concreta ou o contrato de parâmetros desse executor.
5. `Proc_00487650` aparece em outro ponto do fluxo como chamada de validação/retorno condicional, mas a presença nessa rotina não demonstra que seja executor SQL. A atribuição anterior a `basRotinasBingo.Proc_5_3_487650` permanece válida; não há evidência para reclassificá-la como executor.
6. O procedimento também faz chamadas COM não resolvidas antes/depois da consulta, inclusive para abrir/percorrer registros e tratar o estado de retorno. Os slots não podem ser nomeados com segurança a partir deste texto decompilado.

## Conclusões e limites

- Há evidência estática de que este procedimento constrói uma consulta sobre `GanhadoresRodada` e `Jogador`, e constrói um `UPDATE` aditivo de `Jogador.Premios` por `Cd_Jogador`.
- Não está provado qual objeto COM executa a consulta nem qual objeto executa o `UPDATE`; não se atribui o trabalho a `qryBINGO`, `RotinasSQL`, ADO ou a qualquer classe concreta sem rastreamento independente.
- Não se infere transação, atomicidade, isolamento, idempotência, tratamento de duplicidade, arredondamento ou semântica de rateio a partir desse trecho.
- O export SQL primário continua ausente desta branch conforme AUD-670. As transcrições de procedimentos armazenados em auditorias anteriores não substituem a fonte primária para validação independente.
- O código não foi portado para C# ou Python. Não foram alterados contratos funcionais nem executados testes ou consultas SQL.

## Próximas verificações seguras

1. Obter o projeto original completo e as bibliotecas/type libraries que definem os objetos COM, sem carregá-los ou ativá-los.
2. Correlacionar estaticamente as chamadas e os objetos em torno dos offsets COM com outros procedimentos que usem o mesmo objeto, buscando evidência convergente de interface e método.
3. Recuperar o export SQL original, com origem, data e hash, para verificar schema e procedures contra a transcrição.
4. Só então especificar testes offline de composição do comando, mapeamento de registros e política de prêmio, mantendo execução de banco fora dos testes.

## Integridade

Somente leitura estática do texto decompilado versionado. Nenhuma alteração em `main` ou `decompiler`; nenhum merge/cherry-pick; nenhum acesso a banco; nenhum executável, DLL, OCX, ActiveX ou Registry utilizado.
