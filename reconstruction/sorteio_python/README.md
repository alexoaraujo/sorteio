# Sorteio em Python — reconstrução incremental

O pacote contém o classificador parcial do frame 0x004D0750, `LegacyBallSequence` (90 strings, trocas descendentes e contador separado), `LegacyVb6Random` (LCG 24-bit e mistura de Timer reconstruídos em MSVBVM60 6.00.9782) e um adaptador SQL Server para dbo.sp_SORTEIO.

## Instalação e testes

Python 3.10+ e ODBC Driver para SQL Server:

    python -m pip install -e .
    python -m unittest discover -s tests -v

Os testes de contrato, sequência e RNG não conectam ao banco. A recorrência, a mistura do Timer e a seed padrão 0x00050000 estão implementadas. A cadeia construtor → membro +0x2C → accessor TLS foi correlacionada em AUD-378. AUD-379 documenta dois vetores distintos: seed padrão sem Randomize (vetor-base do estado) e seed padrão seguida de Randomize com Timer fixo 12:00:00.125 (vetor controlado do fluxo de embaralhamento). A rotina legada SortearTodasBolas chama Randomize antes de embaralhar; o vetor sem Randomize não representa essa execução completa. AUD-380 identifica GetLocalTime e TlsGetValue na DLL. AUD-591 registrou 51 métodos `test_*` no snapshot daquela auditoria. A suíte evoluiu posteriormente: AUD-619 executou a árvore Python então atual com 61 testes aprovados. AUD-628 executou a suíte após AUD-624 com 63 testes aprovados (Python 3.14.7). AUD-631 repetiu os mesmos 63 testes após acrescentar a fronteira WORD positiva 32767; todos passaram.

## Validação isolada sem banco

No diretório deste projeto, para executar somente compilação de bytecode e testes unitários sem instalar o adaptador ODBC:

    PYTHONPATH=src python -m compileall -q src tests
    PYTHONPATH=src python -m unittest discover -s tests -v

Mantenha SORTEIO_SQLSERVER_CONNECTION_STRING ausente. Os testes de repositório usam mocks; não execute o subcomando register-ball nesta validação. Última execução integral registrada: AUD-628, 63 testes aprovados em Python 3.14.7 no commit aa5e18096004b35b2f59c668125861a0a7199bd9. Essa evidência corresponde ao commit indicado no relatório, não é uma promessa de resultado em qualquer ambiente.

## Operação SQL protegida

Configure SORTEIO_SQLSERVER_CONNECTION_STRING com uma connection string ODBC válida. Não grave credenciais no repositório.

    python -m sorteio_frame_4d0750 register-ball --round 123 --ball 45 --cancel 0 --confirm-write

A operação chama dbo.sp_SORTEIO, que internamente chama dbo.sp_SORTEIO_Ganhadores. A procedure altera dados de rodada/cartelas e pode registrar ganhadores e prêmios. A confirmação --confirm-write é obrigatória. Não executar contra produção durante a auditoria.

## Contrato observado

Entradas: @Id_Rodada int, @BolaSorteada tinyint, @Cancelar int.

Saídas: @Cd_Jogada int OUTPUT, @Qt_JogadoresParaBater int OUTPUT, @Cartela varchar(255) OUTPUT, @FimRodada smallint OUTPUT.

O adaptador não inventa tabelas, não faz DML direto e não reimplementa regras SQL recuperadas. Usa ODBC/pyodbc; driver e configuração de servidor devem ser fornecidos pelo operador.

## Limites

A conexão, a procedure e qualquer gravação não foram executadas nesta auditoria. AUD-379 registra 26 testes aprovados em um snapshot anterior; AUD-391 registra posteriormente 38/38 testes aprovados no staging. AUD-575 e AUD-591 preservam contagens históricas de snapshots anteriores (50 e 51 métodos `test_*`, respectivamente). AUD-619 registra um snapshot anterior com 61 testes; AUD-628 registra a suíte posterior com 63 testes aprovados, sem falhas ou erros. A validação de integração SQL continua pendente e não é coberta pelos testes mockados. Validar integração em clone isolado com dados sintéticos. O contrato histórico do VB6 usa driver={SQL SERVER} e configurações lidas por GetSetting/SaveSetting; não foram recuperados host/login/senha nem provada a configuração efetiva em produção. AUD-381 documenta a proveniência do argumento enviado ao slot COM +0x7B4, cuja semântica permanece desconhecida. AUD-382 registra as guardas temporais dos timers sem atribuir nomes não comprovados aos offsets. AUD-383 reconcilia a chamada ADO `sp_AtuTempoRodada` com CommandType=4 e parâmetro `ID_Rodada` adInteger/Input/size=4; o corpo SQL permanece pendente.

O classificador e o modelo estrutural da sequência são independentes do adaptador de banco. A estrutura do embaralhamento está documentada na AUD-370; a recorrência do RNG e a mistura de Timer estão em AUD-376. A sequência determinística reproduzida usa a seed padrão confirmada; a equivalência foi validada por análise estática e vetores internos, não por execução dinâmica do runtime/EXE original.
## Paridade de controles de interface — evidência AUD-458

O pacote Python atual contém o classificador, sequência/RNG e adaptadores de persistência; não implementa os comandos de interface `cmdPause`, `cmdPlay`, `cmdCancelar` ou `cmdConfRodada`. A análise estática identificou `cmdCancelar` chamando `Proc_15_18_4B0730`, com desativação de `tmrSorteio` no caminho confirmado de interrupção. Pause/Play dependem de campos do objeto e chamadas COM ainda sem IID/typelib/contrato independente (incluindo offsets `+0x54` e `+0x1C8`).

Não acrescentar flags ou métodos de pausa/retomada/cancelamento aos repositórios SQL nem inferir o valor funcional do parâmetro `@Cancelar` a partir do nome do botão. O parâmetro SQL observado continua sendo `int`; sua semântica de negócio não foi reduzida a 0/1. A paridade de UI permanece pendente do designer e dos contratos COM originais.
## Administração de configuração legada — AUD-459

A decompilação de `frmConfigGeralRodada` mostra handlers e montagem de instruções `UPDATE Rodada_Config` para campos de configuração de valores e quantidades. Essa evidência não basta para estabelecer schema, validação, autorização, transação ou regras atuais. Os adaptadores Python continuam limitados às procedures já observadas; não adicionar SQL textual nem CRUD direto com base no pseudocódigo. A capacidade administrativa depende de fonte/designer original e contrato de banco validado em ambiente isolado.

## Contrato DDL parcial de Rodada_Config — AUD-460

Foi feita leitura offline do snapshot de esquema dbBingo em `D:\\PROJETO-AUDITORIA\\AUDITORIA\\data\\schema_Tables_dbBingo.sql` (3.638 linhas; SHA-256 `f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50`). O DDL define `dbo.Rodada_Config` com os campos de configuração observados em `cmdAtualizar`: seis valores `money NULL`; `Qt_BolaMaxima smallint NULL`; `TipoSerie tinyint NULL`; `Qt_CartJogador int NULL`; `Fl_ValorPremioFixo dbo.TP_FLAG NOT NULL`; `TipoRodada tinyint NOT NULL`; `Fl_HabilitarPreVenda dbo.TP_FLAG NOT NULL`; e `Dt_ProxTurno datetime NULL`. O tipo `dbo.TP_FLAG` está definido no snapshot como alias de `smallint NOT NULL`. O DDL também inclui `Dt_IniProxSorteio datetime NULL`, campo não incluído no UPDATE recuperado em AUD-313.

Defaults documentados no mesmo DDL: `Fl_ValorPremioFixo=0`, `TipoRodada=0` e `Fl_HabilitarPreVenda=0`. Esta correlação confirma tipos/nulabilidade no snapshot, mas não estabelece limites funcionais, validações, permissões, chave da linha ou identidade com o banco efetivamente usado pelo executável. Não implementar CRUD/SQL administrativo com base apenas nesses metadados; manter o adaptador atual sem mudanças funcionais até resolver o escopo do UPDATE e os contratos de validação/autorização.

## Procedures de configuração relacionadas — AUD-461

O snapshot SQL contém duas rotinas distintas que referenciam `dbo.Rodada_Config`; elas não foram confundidas com o handler `frmConfigGeralRodada.cmdAtualizar`:

- `sp_AtuInfoRodada_Config`: o corpo exportado recebe `@Dt`, `@ID_Programacao` e `@Cd_RodadaProgramacao` como OUTPUT, seleciona a próxima linha de `Programacao` com `Data >= @Dt` ordenada por `Data` e, se encontrar linha, atualiza `Rodada_Config` com valores da programação. O inventário ADO registra a chamada no entrypoint `Rotinas.Proc_14_3_4A4860`, `CommandType=4`, com os três parâmetros `adParamInputOutput`; a listagem decompilada mostra chamadas a essa rotina a partir de `frmSorteioRandomico.Proc_15_44_4D5EC0` e `Proc_15_46_4D6DA0`.
- `sp_AtuConfigRodadaEmVenda`: o corpo exportado lê valores de `Rodada_Config`, aplica ramos quando `TipoRodada=0` e `TipoRodada=1`, e atualiza `Rodadas` na linha com o maior `ID_Rodada`. A variável local `@Qt_BolaMaxima` é declarada como `tinyint`, enquanto a coluna da tabela é `smallint`; manter essa diferença documentada, sem inferir limite funcional. O catálogo/dependências lista a rotina em `dbBingo` e `dbBingo_Origem_2004`, mas não foi estabelecido callsite VB6 para ela nesta auditoria.

Esses fluxos de procedure não demonstram que `cmdAtualizar` os invoque. AUD-313/AUD-299 documentam que o handler monta seu próprio texto UPDATE e a cadeia de concatenação; a chamada direta `RotinasSQL.Proc_3_1` recebe uma estrutura de saída, não o texto SQL. Não criar novos adapters, CRUD, regras de UI ou chamadas a essas procedures até correlacionar um callsite e validar o schema-alvo.

### Divergência do binder ADO de sp_AtuInfoRodada_Config — AUD-461

O corpo SQL exportado declara `@Dt smalldatetime OUTPUT`, `@ID_Programacao int OUTPUT` e `@Cd_RodadaProgramacao int OUTPUT`. Já `python_qt/ado_inventory.py` (linha 45; blob `2d6e887ada10675d5bb65942d238bdec4358df31`) registra `Data adDate`, `Id_Programacao adInteger` e `Cd_Rodada adInteger`, todos `adParamInputOutput`. A quantidade e a direção coincidem, mas o primeiro tipo ADO e os três nomes não coincidem literalmente com a assinatura SQL exportada. Não presumir correspondência por nome/ordem nem corrigir o binder sem readback do callsite e da coleção ADO completa. A rotina pertence ao fluxo `Rotinas.Proc_14_3` chamado por duas procedures de `frmSorteioRandomico`; não há evidência de que seja chamada por `frmConfigGeralRodada.cmdAtualizar`.

## Evidência estática do formulário frmConfigGeralRodada — AUD-462

Na listagem `Sorteio/decompile/Sorteio.bas` (blob `633dd994a7db6d281533b3d517be53262a5ba8e3`), `Form_Activate` contém literais para os campos `Vl_Cartela`, `Vl_Serie`, `TipoRodada`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `Qt_CartJogador`, `TipoSerie`, `Fl_HabilitarPreVenda` e `Dt_ProxTurno`. Os valores monetários usam o formato literal `#0.00`; também aparecem os rótulos `12000 cartelas` e `24000 cartelas`, sem mapeamento independente dos valores da enumeração. O handler `cmdAtualizar` contém os formatos `dd/mm/yyyy` e `hh:mm:ss`, o literal `Dt_ProxTurno = Null`, uma mensagem de sucesso e o prompt `Alterar Configuração para a Rodada que está em Venda`.

Os wrappers `txtVl_*` e `cboTipoRodada_*` incluem nomes de contexto terminados em `_KeyPress`, mas a listagem examinada não recupera comparação explícita de `KeyAscii`, whitelist de caracteres ou validação numérica independente. Não inferir validação nem valores de enumeração a partir desses rótulos. O handler de atualização não contém literal explícito `sp_AtuConfigRodadaEmVenda`; o prompt não prova chamada dessa procedure. O designer original permanece ausente, portanto não criar controles/eventos/timers presumidos.

## Lacuna de origem do campo Fl_ValorPremioFixo — AUD-463

O fragmento SQL `Fl_ValorPremioFixo =` foi localizado no binário em `004194E8`, com consumidor associado em `0047C64D` no inventário AUD-299/AUD-313. Entretanto, a listagem `Sorteio/decompile/Sorteio.bas` (24.574 linhas; blob `633dd994a7db6d281533b3d517be53262a5ba8e3`) não contém o literal `Fl_ValorPremioFixo`, inclusive no bloco `Form_Activate`. O valor/control que alimenta essa atribuição permanece sem mapeamento. A árvore GitHub da branch não contém o designer original `frmConfigGeralRodada.frm` nem arquivo `.frx`; o único `.frm` versionado é o `reconstruction/sorteio_vb6/frmMain.frm`. Não criar checkbox, propriedade, valor default ou validação para preencher essa lacuna.

## Correção de endereços dos literais SQL de cmdAtualizar — AUD-464

A leitura direta do PE32 e das referências UTF-16LE corrige o endereço do literal `Fl_ValorPremioFixo =`: início `00419524`, referência no handler `0047C64D`, CALL `0047C651` (`__vbaStrCat`). O endereço `004194E8` citado em AUD-313/AUD-463 não é o início desse texto. O mapa de strings completo e a errata estão em AUD-464 e no suplemento de AUD-313. A correção identifica o literal e sua referência, mas não identifica a origem do valor dinâmico nem o controle da tela; não adicionar propriedade/campo de domínio com base apenas nessa evidência.

A estrutura associada a `frmConfigGeralRodada` também aponta para o bloco de metadata `0041891C`, compartilhado por pelo menos três registros. Ele contém a string UTF-16LE `Fl_Cancelar` e `VBA6.DLL`, mas não é exclusivo do formulário. A ocorrência de `Fl_Cancelar` no decompilado pertence a outros contextos (`frmDtIniSorteio` e `qryBINGO`); não a atribuir a um controle de `frmConfigGeralRodada`.


## Atualização integrada — AUD-627

AUD-624 acrescentou dois testes da CLI: ausência de --confirm-write e ausência de SORTEIO_SQLSERVER_CONNECTION_STRING devem impedir a instanciação de SorteioRepository. Esses testes foram adicionados depois da última execução integral registrada em AUD-619 e ainda precisam ser executados. A suíte anterior de 61 testes aprovados não inclui automaticamente os dois novos casos. O pacote headless continua independente da dependência opcional PySide6.
