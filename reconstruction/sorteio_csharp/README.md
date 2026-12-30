# Sorteio em C# — reconstrução incremental

Projeto .NET 8 com:
- classificador parcial do despacho DWORD do frame VA 0x004D0750;
- adaptador tipado Microsoft.Data.SqlClient para a procedure real dbo.sp_SORTEIO;
- modelo `LegacyBallSequence` para vetor textual 1..90 e trocas descendentes;
- `LegacyVb6Random`, com recorrência LCG de 24 bits, mistura de Timer e seed padrão 0x00050000 reconstruídas de MSVBVM60 6.00.9782 (AUD-376/AUD-378/AUD-379).
- CLI que exige confirmação explícita para a operação de escrita.

## Classificador

    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --self-test

O modo --self-test cobre o classificador DWORD, conversões VB6, mapeamento `Fix(i*r)+1`, recorrência LCG, vetor-base e vetor após Randomize/Timer controlado, além da permutação de 90 bolas. AUD-616 registra build Release e self-test aprovados com SDK 8.0.428 e runtime .NET 8.0.34 nativos, 0 avisos/erros e sem `DOTNET_ROLL_FORWARD`. AUD-613 documenta uma validação anterior com .NET 10 e roll-forward; essa ressalva histórica foi superada pela validação nativa.

## Validação isolada sem banco

No diretório reconstruction/sorteio_csharp:

    dotnet build Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj --configuration Release
    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj --configuration Release --no-build -- --self-test

Mantenha SORTEIO_SQLSERVER_CONNECTION_STRING ausente e não forneça --sorteio nem --confirm-write. O ramo --self-test é executado antes do ramo SQL e não instancia os repositórios. O restore/build pode acessar feeds NuGet, mas não deve conectar ao SQL Server. Registre a versão real do runtime. AUD-628 repetiu build Release e self-test após AUD-627. AUD-631 repetiu build Release e self-test após acrescentar o caso WORD positivo short.MaxValue: build com 0 avisos/0 erros e self-test exit 0, usando SDK 8.0.428.

## Integração SQL protegida

Configure SORTEIO_SQLSERVER_CONNECTION_STRING com uma connection string ADO.NET válida.

    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --sorteio 123 45 0 --confirm-write

A operação chama dbo.sp_SORTEIO, que executa dbo.sp_SORTEIO_Ganhadores internamente. Ela pode atualizar cartelas, bolas, ganhadores e estado da rodada. --confirm-write é obrigatório.

O adaptador preserva as regras no SQL Server, usa parâmetros tipados conforme a assinatura observada e não executa DML direto. Consulte README-DB.md para detalhes.

## Limites

Nenhuma conexão nem execução SQL foi realizada. O adaptador é uma primeira fatia operacional, não equivalência integral ao VB6. A recorrência, a mistura do Timer e a seed padrão do contexto (0x00050000) foram reconstruídas por análise estática em AUD-376/AUD-378/AUD-380. AUD-379 valida vetores de estado e sequência com Timer controlado. A equivalência não foi comparada dinamicamente com o runtime legado. Os slots COM do frame 004D0750 continuam sem contrato independente. A seed padrão e os vetores RNG foram confirmados por análise estática e testes de autorreferência, não por execução dinâmica do runtime legado. AUD-381 documenta a proveniência do argumento enviado ao slot COM +0x7B4; sua semântica permanece desconhecida. AUD-382 registra as guardas temporais dos timers sem atribuir nomes não comprovados aos offsets. AUD-383 reconcilia a chamada ADO `sp_AtuTempoRodada` com CommandType=4 e parâmetro `ID_Rodada` adInteger/Input/size=4; o corpo SQL permanece pendente. Validar integração SQL apenas em clone isolado com dados sintéticos.
## Paridade de controles de interface — evidência AUD-458

O código C# atual implementa o classificador de frame e adaptadores de persistência observados; não implementa os comandos de interface `cmdPause`, `cmdPlay`, `cmdCancelar` ou `cmdConfRodada` do formulário legado. A análise estática identificou a cadeia `cmdCancelar` → `Proc_15_18_4B0730` e desativação de `tmrSorteio` no caminho de interrupção confirmado. Os handlers Pause/Play dependem de campos do objeto e chamadas COM não identificados (incluindo offsets `+0x54` e `+0x1C8`); não há base para criar uma máquina de estados equivalente.

Não adicionar enum/flag de pausa, retomada, cancelamento ou persistência de programação ao adaptador SQL com base apenas nesses nomes. A paridade de UI requer designer original, contrato de eventos e interfaces/typelib. A CLI de registro de bola continua separada desse fluxo de interface.
## Administração de configuração legada — AUD-459

A decompilação de `frmConfigGeralRodada` mostra handlers e montagem de instruções `UPDATE Rodada_Config` para campos de configuração de valores e quantidades. Essa é evidência do pseudocódigo legado, não uma especificação suficiente de schema, validação, autorização ou transação. O adaptador C# permanece restrito aos contratos de procedure já observados; não adicionar SQL textual, CRUD direto nem uma tela administrativa a partir dessa listagem. A reconstrução dessa capacidade depende de fonte/designer original e contrato de banco validado em ambiente isolado.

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

O self-test inclui agora casos de fronteira para os identificadores de rodada signed Int32 (int.MinValue, int.MaxValue e comparação cruzada), além dos casos de contrato WORD já existentes. A alteração amplia somente a cobertura de teste; não muda a lógica do adapter SQL. AUD-628 executou o self-test após esta alteração com SDK 8.0.428; os casos de fronteira Int32 foram incluídos e a execução terminou com exit 0.

## Testes offline dos adapters — AUD-639/AUD-640

O harness sem dependências externas exercita o despacho das três procedures de ciclo de vida e inspeciona o comando desconectado de `dbo.sp_SORTEIO`, incluindo nomes, tipos, direções, tamanho e conversão dos parâmetros de saída. Não abre conexão nem executa SQL.

A partir da raiz do repositório:

    dotnet run --project reconstruction/sorteio_csharp/Sorteio.Frame4D0750.Tests/Sorteio.Frame4D0750.Tests.csproj --configuration Release

Esses testes verificam o contrato do código cliente, não a existência/assinatura real das procedures, nem substituem integração em clone SQL sintético. Não use connection string no harness de testes.
