# Auditoria dos consumidores e semântica dos Recordsets ADO

**Escopo:** rastreamento estático do retorno dos seis binders de consulta, com foco em NULL, ausência de linhas, cache e clonagem.
**Fontes:** decompiler/15_SORTEIO_EXE/02_CODIGO/ADO/basBindersConsultaRecuperados.bas, decompiler/15_SORTEIO_EXE/03_CONTRATOS/COMANDOS_ADO.csv e python_qt/ADO_READ_QUERY_AUDIT.md.
**Método:** inspeção de código recuperado e contratos; nenhuma conexão ou consulta SQL foi executada.

## 1. Comportamento efetivamente recuperado

| Binder | Retorno no código VB6 recuperado | Tratamento explícito |
|---|---|---|
| Dt_Servidor (004A1DE0) | Date obtido de Fields(Dt_Atual).Value | CDate direto; não há teste de EOF/NULL nessa função |
| rsPausa (004A25E0) | Recordset clonado com Clone(-1) | devolve clone, não a referência do cache |
| VerStatusRodada (004A7BA0) | Long, com data escrita em argumento ByRef | lê Dt com CDate; se StatusRodada for NULL, retorna -1; caso contrário CLng |
| rsAcompProgramacao (004A7190) | referência do Recordset em cache | devolve a própria referência; nenhum tratamento de campo projetado nesta função |
| rsQtJogadorRodada (004A8C20) | referência do Recordset em cache | devolve a própria referência; agregação SQL produz uma linha |
| rsInfoRodadaAtual (004AC310) | referência do Recordset em cache | devolve a própria referência; SQL TOP 1 pode produzir zero linhas |

## 2. NULL e ausência de linhas

### 2.1 VerStatusRodada

O consumidor imediato do binder não propaga NULL como valor numérico: converte StatusRodada IS NULL em -1. Essa é uma semântica observada do wrapper VB6, não um status de negócio confirmado. O port deve preservar a distinção entre o valor SQL NULL e o sentinela -1 até que os consumidores posteriores sejam rastreados; não tratar -1 como enum de status sem evidência.

A data é convertida por CDate antes da leitura do status. A função não verifica EOF nem Dt IS NULL; uma resposta sem linha ou com data nula pode gerar erro de conversão/ADO, sujeito ao provider.

### 2.2 Dt_Servidor

O binder converte Fields(Dt_Atual).Value diretamente para Date, sem teste de EOF/NULL. A consulta SELECT GETDATE() normalmente retorna uma linha, mas essa expectativa não deve ser confundida com uma validação defensiva no código.

### 2.3 rsPausa

O wrapper devolve RS.Clone(-1). A consulta pode retornar zero ou várias linhas; o wrapper não impõe ordenação e não normaliza UsuPausa nulo. O chamador recebe o clone e deve ser auditado separadamente para saber se testa EOF e como apresenta apelidos ausentes.

### 2.4 rsAcompProgramacao e rsInfoRodadaAtual

O wrapper retorna a referência cacheada sem verificar EOF. rsInfoRodadaAtual usa TOP 1, portanto o SQL permite Recordset vazio. O código de consumo posterior precisa ser rastreado antes de definir defaults ou exceções no adaptador Python.

### 2.5 rsQtJogadorRodada

O SQL agrega com COUNT(DISTINCT ...), sem GROUP BY, produzindo uma linha mesmo quando não há jogadores (valor zero). Isso é consequência do SQL; o wrapper ainda assim apenas retorna a referência do Recordset.

## 3. Cache, reconsulta e parâmetros

- Na primeira chamada, o binder cria Command/Recordset e abre a consulta.
- Em chamadas subsequentes, atualiza o parâmetro ID_Rodada somente para rsPausa e VerStatusRodada, e executa RS.Requery -1.
- Os três binders sem parâmetro (rsAcompProgramacao, rsQtJogadorRodada, rsInfoRodadaAtual) retornam a referência do cache.
- rsPausa clona o Recordset com Clone(-1) tanto após a abertura quanto após requery.
- A consulta Dt_Servidor usa Recordset.Open diretamente com o texto SQL, sem criar Command; não deve ser modelada como Connection.Execute.
- Os caches Command e Recordset são distintos por VA, conforme comentário e layout recuperados.

## 4. Limites da auditoria dos consumidores

A fonte recuperada documenta os wrappers, mas não contém o corpo completo de todos os chamadores que percorrem os Recordsets. O inventário de consultas não prova que todos os consumidores tratem EOF, NULL, concorrência de cache ou erros de conversão.

Em particular, ainda não foi comprovado:
- como a tela de acompanhamento percorre rsAcompProgramacao e se lê Fl_HabilitarVendaAntecipada;
- se o campo é testado com IsNull, CInt, CBool ou outra coerção;
- como o consumidor de rsPausa lida com zero linhas e UsuPausa NULL;
- como rsInfoRodadaAtual é usado quando não há rodadas;
- se -1 retornado por VerStatusRodada é apenas sentinela ou também é comparado a estados legítimos.

A busca de código do GitHub não retornou correspondências. A inspeção local de ACCESSORS_CALLS_COMPLETO.csv (308 linhas) também não encontrou acessos com os nomes rsAcompProgramacao, Fl_HabilitarVendaAntecipada, UsuPausa, StatusRodada, Dt_Atual ou Dt_IniRodada; esse CSV registra accessors de propriedades COM, portanto a ausência não exclui leituras ADO dinâmicas via Fields(...). O material disponível nesta etapa não inclui o corpo integral dos chamadores. Isso é uma lacuna de evidência, não prova de inexistência de consumidores.

## 5. Consequências para o port Python

1. Manter o valor SQL opcional de StatusRodada separado do sentinela legado -1; criar conversão explícita apenas na fronteira de compatibilidade VB6.
2. Não converter Fl_HabilitarVendaAntecipada para False quando vier NULL. O modelo nullable atual evita inventar um default.
3. Representar Recordsets como sequência possivelmente vazia, exceto quando o contrato SQL agrega uma linha; mesmo nesse caso, validar o shape do provider.
4. Preservar o clone de rsPausa como comportamento de isolamento do cursor, se o adaptador reproduzir a semântica ADO.
5. Não substituir os erros de conversão observados por defaults silenciosos.
6. Adicionar testes sintéticos para EOF, NULL em StatusRodada, NULL em UsuPausa, descrições ausentes e Recordset vazio de rodada atual.

**Conclusão:** os wrappers recuperados comprovam o mapeamento NULL → -1 de VerStatusRodada, o clone de rsPausa, os retornos cacheados e a ausência de verificações EOF nos wrappers de data/status. O tratamento pelos chamadores finais permanece parcialmente desconhecido; integração SQL continua não validada.

## 6. Chamadores localizados na revisão dos formulários

A revisão estática complementar de `decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/REVISAO_AGENDA_CONSULTAS.md` acrescenta dois consumidores concretos de `rsAcompProgramacao`:

### 6.1 `ProxSorteio` — VA 004D5EC0

- Chama `sp_AtuInfoRodada_Config` e depois `rsAcompProgramacao`.
- Guarda a referência do Recordset em +68 e atribui o objeto ao controle tardio +3A0 (DISPID 0x3F1).
- Lê Bookmark e `ID_Programacao` (DISPID 0x2E).
- O teste de seleção usa `Trim(texto)` comparado a BSTR vazio. O retorno Boolean representa texto não vazio no caminho normal, não um teste numérico de Date diferente de zero.
- A revisão não demonstra leitura de `Fl_HabilitarVendaAntecipada`; portanto, o novo campo nullable continua sendo projeção disponível, sem consumidor confirmado.

### 6.2 `ProximaProgramacao` — VA 004D6DA0

- Usa `rsAcompProgramacao` e testa explicitamente EOF (004D6F18).
- Sem EOF: atribui Bookmark, lê `ID_Programacao` e `Cd_Rodada`, obtém texto do controle, converte a data e monta a legenda com data e hora.
- Com EOF: zera o DISPID 0x2E, `Cd_Rodada`, `ID_Programacao` e data local; a legenda fica apenas `Próx `.
- O recorte não comprova que o campo `Fl_HabilitarVendaAntecipada` seja lido.

Esses dois callsites mostram que o consumidor da agenda trata EOF em pelo menos um caminho, mas não permitem generalizar esse tratamento para os demais chamadores.

## 7. Validação de rodada antes do uso

A revisão de agenda também documenta `VerRodadaJogoValido` (VA 004CFD50): consulta `StatusRodada` pelo ID, desconecta o Recordset, converte o status para Long e aceita somente 10 ou 11. Fora desses estados exibe aviso e retorna Boolean False. A atribuição do status ocorre antes do teste de validade. Esse é um consumidor concreto do resultado de status, distinto do wrapper `VerStatusRodada`; não se deve assumir que ele recebe o sentinela -1 do wrapper sem confirmar o call graph.

## 8. Pendências de consumidores

Ainda sem evidência de chamador completo nesta revisão:
- percurso e tratamento de EOF/NULL no consumidor de `rsPausa`;
- tratamento de EOF em `rsInfoRodadaAtual`;
- consumidores de `rsQtJogadorRodada` além da agregação SQL;
- leitura de `Fl_HabilitarVendaAntecipada` por qualquer chamador de agenda.

A ausência de evidência não autoriza defaults. O próximo passo é recuperar os blocos completos dos chamadores e mapear cada leitura de `Fields(...)` / DISPID para o schema de origem.


## 9. Chamadores adicionais localizados no listing integral do formulário

A inspeção do listing integral `decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm` (blob SHA `325dc3fa76db877deacc3b7f3f4dc51d362e2840`) permitiu localizar dois callsites que não estavam no recorte anterior. A busca foi por endereços dos binders, pois os nomes dos wrappers não aparecem como símbolos no assembly recuperado.

### 9.1 `rsQtJogadorRodada` — `tmrIniSorteio_Timer` (VA 004B8C80)

- O timer chama o binder `004A8C20` em `004B9040` e armazena o objeto Recordset.
- Em seguida, consulta o campo nomeado `Qt` por dispatch tardio e compara o Variant obtido com o literal numérico 2 usando o predicado menor que.
- O resultado desse teste controla o caminho que apresenta a mensagem de sorteio previsto não realizado.
- O trecho inspecionado não mostra teste explícito de EOF entre o retorno do binder e a leitura de `Qt`. Isso é uma observação deste caminho, não prova de que todos os chamadores ignorem EOF.
- A origem SQL de `Qt` permanece a agregação `COUNT(DISTINCT ...)` sem `GROUP BY`; o consumidor confirma que a coluna é usada no timer, mas não altera o contrato SQL.

### 9.2 `rsInfoRodadaAtual` — `Proc_15_19_4BA3C0` (VA 004BA3C0)

- A rotina chama `004AC310` em `004BAC0E` e guarda a referência retornada.
- O trecho seguinte acessa o campo `ID_Rodada` via coleção `Fields` e obtém seu valor.
- No bloco imediatamente posterior ao retorno do binder não foi localizado teste explícito de EOF antes desse acesso ao campo. Como a consulta é `TOP 1`, o caso sem rodadas continua sendo um risco real de Recordset vazio que precisa ser reconciliado com o restante do fluxo de erro.
- Não se deve introduzir ID padrão, nem transformar Recordset vazio em rodada zero sem evidência adicional.

### 9.3 `rsPausa`: busca ainda inconclusiva

O listing `frmSorteioRandomico.frm` não contém chamada direta ao VA `004A25E0`. Isso não exclui consumidores em outros formulários ou rotinas. A busca precisa continuar nos demais listings recuperados, incluindo o formulário que contém a ação de pausa e seus chamadores. Até lá, EOF e `UsuPausa` NULL permanecem sem política de consumo comprovada.

**Limite:** os achados acima são rastreamento estático do caminho normal no listing recuperado. Não executam COM/ADO, não validam o provider e não provam comportamento dos handlers em runtime.


## 10. Refinamento do consumidor de `rsInfoRodadaAtual`

A leitura integral do trecho `004BA3C0` em `frmSorteioRandomico.frm` permite detalhar o consumidor `Proc_15_19_4BA3C0`:

- Chama `rsInfoRodadaAtual` em `004BAC0E`.
- Acessa `Fields("ID_Rodada").Value`.
- O trecho seguinte compara Variants e aplica `__vbaVarAnd` / `__vbaBoolVarNull`. Essa condição não é uma chamada à propriedade `EOF`; sem reconstruir os Variants de entrada, não é seguro interpretar a expressão como uma guarda de Recordset vazio.
- No ramo que prossegue, lê os campos `Dt_IniRodada`, `Cd_Rodada` e `TipoRodada`, além de `Vl_Linha` e `Vl_Bingo` em etapas posteriores do mesmo bloco.
- Os quatro primeiros campos alimentam o estado de rodada: ID, data de início, código e tipo. Os dois valores monetários são consumidos pelo restante da inicialização/visualização.
- O bloco possui caminho de falha com mensagem `Falha na inicialização da rodada.`; isso não demonstra que toda exceção ADO ou Recordset vazio seja tratado com um default específico.

**Conclusão de compatibilidade:** o adaptador Python deve preservar o resultado vazio e os valores NULL sem convertê-los automaticamente em zero, data mínima ou tipo padrão. A regra de abortar/continuar precisa ser implementada somente depois de recuperar a expressão completa de condição e a semântica de erro do provider.

## 11. Consolidação de EOF/NULL por consulta e consumidor

| Consulta | Forma do resultado | Consumidor confirmado | Evidência de EOF/NULL |
|---|---|---|---|
| `rsAcompProgramacao` | TOP 8; pode estar vazia | `ProxSorteio`, `ProximaProgramacao` | EOF explícito em `ProximaProgramacao`; não confirmado no consumidor `ProxSorteio` |
| `rsQtJogadorRodada` | Agregação COUNT sem GROUP BY | `tmrIniSorteio_Timer` | Lê `Qt`; a forma SQL produz uma linha agregada, inclusive zero, quando a consulta executa normalmente |
| `rsInfoRodadaAtual` | TOP 1; pode estar vazia | `Proc_15_19_4BA3C0` | Lê `ID_Rodada` e outros campos; não há teste direto de propriedade EOF no trecho analisado |
| `rsPausa` | Consulta parametrizada, clone `Clone(-1)` | `tmrHora_Timer` e `Proc_15_40_4D1D50`, via `RodadaEmPausa` | EOF explícito; EOF retorna False e mantém saídas; com linha lê `UsuPausa` e `Dt_Pausa`; NULL/conversões pendentes |
| `VerStatusRodada` | SELECT escalar com data | `VerRodadaJogoValido` e wrapper | Wrapper mapeia NULL para -1; consumidor independente converte status e aceita somente 10/11 |
| `Dt_Servidor` | Consulta escalar `GETDATE()` | Callers não detalhados nesta matriz | Wrapper converte campo para Date sem guarda EOF/NULL explícita |

A matriz registra apenas evidência positiva localizada. “Não localizado” não significa “não existe”. Os comportamentos de erro do ADO/provider e as nulabilidades físicas permanecem dependentes de confirmação no banco compatível com o build.


## 12. Modelo de resultado no port Python

`python_qt/ado_results.py` agora distingue explicitamente:

- `EmptyRecordset`: não há linha corrente/resultante.
- `RecordsetRow`: existe linha; cada campo pode conter `None` (SQL NULL).
- `RecordsetRow.field(nome)`: campo inexistente levanta `KeyError`, sem converter ausência de projeção em SQL NULL.
- `status_rodada_to_legacy_long`: mantém a conversão específica já observada no wrapper `VerStatusRodada` (NULL para -1).

Testes sintéticos verificam que Recordset vazio, campo NULL e campo ausente são três condições diferentes. O modelo não escolhe política de fallback nem presume que todos os consumidores validem EOF; cada consumidor deve implementar a decisão comprovada no fluxo VB6 correspondente.


## 13. Caminho visual de pausa — histórico, refinado pela seção 14

A seção foi inicialmente escrita antes da reconciliação do grafo de chamadas. **Não usar a conclusão provisória abaixo como estado atual.** A seção 14, adicionada posteriormente e baseada no cruzamento de `DE_CALL_GRAPH.csv`, `PE_MAP_A_2.txt`, `basRotinasBingoRecuperado.bas` e `sorteio/frmSorteioRandomico.frm`, confirma que `00487650` chama `rsPausa` (`004A25E0`) e é consumida por `tmrHora_Timer` e `Proc_15_40_4D1D50`.

O caminho visual está confirmado; o que permanece pendente é a reconciliação do fluxo completo de erro/VBGuard, conversão de `UsuPausa` e `Dt_Pausa` quando NULL, ordem e persistência das saídas em falha, e a assinatura/destino exatos da saída de data. Não atribuir defaults a valores desconhecidos.


## 14. Fechamento do vínculo `rsPausa` com o timer e o encerramento

A revisão cruzada de `DE_CALL_GRAPH.csv`, `PE_MAP_A_2.txt`, `basRotinasBingoRecuperado.bas` e `sorteio/frmSorteioRandomico.frm` fecha a ligação que permanecia pendente:

- `00487650` é `RodadaEmPausa`; em `004876C2` chama diretamente `rsPausa` (`004A25E0`).
- `tmrHora_Timer` (`004B7C50`) chama `00487650` em `004B7EF1`, com `ID_Rodada` e saída para a identificação do usuário. Se verdadeiro, exibe `Rodada Nº ... - PAUSADA por ...`.
- `Proc_15_40_4D1D50` também chama `00487650` em `004D2CA4`; no caminho verdadeiro, compõe a mensagem `Pausa das Rodadas efetuada por: ... às ... de ...`.
- O recorte normal recuperado em `basRotinasBingoRecuperado.bas` verifica `RS.EOF` antes de ler; EOF resulta em False e não modifica as saídas.
- Com linha, o recorte retorna True, lê `UsuPausa` e `Dt_Pausa`; a atribuição de usuário precede a conversão da data.
- Não há guarda `IsNull` explícita antes de `CStr(UsuPausa)` e `CDate(Dt_Pausa)` no recorte. NULL pode provocar erro de conversão VB6; o destino exato das saídas parciais e a resposta do handler/VBGuard ainda precisam ser reconciliados com o fluxo integral. Não substituir NULL por string/data padrão.
- O recorte Python/VB auxiliar é uma reconstrução injetável de caminho normal, não a rotina COM/ADO original. A assinatura exata e o destino da data precisam ser comparados com os callsites, pois os callsites visíveis passam ID e uma saída explícita.

A seção 13 fica refinada: o vínculo de chamada a `rsPausa` está confirmado; o que permanece aberto é a conversão de NULL/erro e a reconciliação completa das saídas.

## 15. Leitura adicional do corpo nativo de RodadaEmPausa (PE_MAP_A_2)

A inspeção direta do intervalo completo da procedure 00487650 no listing decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_2.txt (linhas 1512–1933; VA 00487650–00487CA9) acrescenta observações de baixo nível:

- O corpo nativo está presente no PE map; a formulação anterior de que o corpo não constava do listing do formulário deve ser entendida como ausência no formulário, não ausência no conjunto de desmontagem.
- A procedure monta um frame VB6 com estado de erro local, registra o handler via sequência de prólogo VB6 e possui epílogo que restaura FS:[0], registradores preservados e retorna um Boolean armazenado em variável local (00487C95–00487CA9).
- Após chamar rsPausa em 004876C2, há operações COM/ADO tardias. Os getters/setters são seguidos por FNCLEX, armazenamento do HRESULT e ramificações de sucesso/erro. Isso confirma caminhos de falha COM distintos do ramo de EOF.
- Há uma chamada ao helper comum 004D89D0 em 00487A69, mas o significado completo desse helper e o mapeamento de cada estado local ainda não foram reconstruídos. Não classificar automaticamente esse endereço como handler que absorve todos os erros.
- O retorno Boolean final é lido da variável local em [EBP-28]; não inferir o valor em todos os caminhos sem seguir cada bloco de controle até o epílogo.
- A leitura nativa não basta para fechar a ordem de escrita de UsuPausa e Dt_Pausa, nem a persistência de uma saída ByRef quando uma conversão falha. A evidência auxiliar de caminho normal continua sendo: EOF retorna False sem alterar as saídas; com linha, lê usuário antes de converter a data.

**Próxima reconciliação:** identificar o helper 004D89D0, mapear os ramos de erro que chegam a 00487C49/00487C8B, e alinhar os temporários Variant/Date/String às saídas efetivamente passadas pelos dois callsites. Até lá, manter os erros de conversão como falhas, sem substituição silenciosa por defaults.

## 16. Identificação do helper 004D89D0

A leitura do PE_MAP_B_5 identifica o destino chamado por RodadaEmPausa em 00487A69 como `modVBGuard.bas Proc_16_0_4D89D0`, não como uma função anônima do runtime. O corpo começa em 004D89D0 e segue no listing a partir da linha 42122.

O helper possui seu próprio frame VB6/handler de erro e uma sequência extensa de chamadas COM tardias, verificações de HRESULT, construção de dados/strings e chamadas a rotinas auxiliares. Isso sustenta a classificação como infraestrutura de guarda/diagnóstico de erro do projeto. Ainda não demonstra que ele capture, transforme ou silencie toda exceção levantada antes da chamada; é necessário reconstruir a condição de entrada, os argumentos e o ramo de retorno.

O fluxo de controle em `00487A39` salta sobre o bloco que começa em `00487A3E`; esse bloco prepara dois temporários locais, chama `004D89D0` em `00487A69` e usa o retorno em `[EBP-28]` para despachar comparações com 3, 4 e 5 (`00487A87–00487AB0`). Isso posiciona a chamada ao VBGuard no caminho de tratamento de erro, e não no caminho normal. O que os códigos 3/4/5 significam e se cada ramo absorve, propaga ou reformata a falha ainda não foi estabelecido. Não chamar isso de supressão global de exceções. A nova evidência reduz a pendência de identificação nominal do helper, mas não resolve o efeito de NULL em `CStr(UsuPausa)` / `CDate(Dt_Pausa)`, nem a mutação das saídas ByRef. A implementação Python deve continuar sem simular um tratamento não comprovado.

## 17. Projeção Python segura para o resultado de rsPausa

O módulo `python_qt/ado_results.py` acrescenta `PauseRowValues` e `pause_row_values`:

- `EmptyRecordset` resulta em `None`, mantendo distinto o caso sem linha.
- `RecordsetRow` projeta exatamente `UsuPausa` e `Dt_Pausa` para campos brutos `user` e `paused_at`.
- Valores `None` são preservados; campo ausente continua levantando `KeyError`.
- Não são executados `CStr` ou `CDate`, e não se simula a semântica de parâmetros ByRef quando uma conversão falha.

A escolha é deliberadamente limitada: representa a observação de EOF e a ordem/campos da leitura normal sem antecipar a política ainda não demonstrada para NULL e erros VB6. Testes sintéticos cobrem EOF, os dois campos NULL, valores brutos e campo ausente. Isso não é um adaptador ADO/SQL Server nem prova equivalência de runtime.


## 18. Projeção Python bruta de rsInfoRodadaAtual

O módulo `python_qt/ado_results.py` agora inclui `CurrentRoundRowValues` e `current_round_row_values`, cobrindo exatamente as nove colunas do SELECT TOP 1 documentado em `ADO_READ_QUERY_AUDIT.md`:

- `ID_Rodada`, `Cd_Rodada`, `Dt_IniRodada`, `TipoRodada`, `StatusRodada`;
- `Vl_Linha`, `Vl_Bingo`, `Tempo_Ini_Rodada`, `Tempo_Fim_Venda`.

A função retorna `None` para `EmptyRecordset`; para uma linha, preserva valores brutos e `None` por campo. Campo projetado ausente continua sendo erro `KeyError`. Não converte datas, valores monetários ou status; não inventa ID zero; e não interpreta “maior ID” como “rodada ativa”. Isso é uma projeção de dados, não a política do consumidor `Proc_15_19_4BA3C0`.

Testes sintéticos cobrem Recordset vazio, campos NULL, preservação de tipos/valores e coluna ausente. O comportamento do VB6 para EOF, erros ADO e a condição Variant imediatamente posterior à leitura de `ID_Rodada` continua sem fechamento. A implementação não deve ser promovida a integração funcional até que essa condição e o fluxo de erro sejam recuperados.


## 19. Rastreamento nativo de Proc_15_19_4BA3C0 — consulta e primeiro acesso ao Recordset

Foi recuperado o corpo nativo no `PE_MAP_B_3.txt` (VA `004BA3C0–004BC822`), em vez de depender apenas do inventário de procedimentos de `Sorteio.txt`.

Observações confirmadas no listing:

- `Proc_15_19_4BA3C0` começa em `004BA3C0`; o prólogo estabelece frame VB6 e handler local.
- Em `004BAC0E`, a instrução `E8 FD16FFFF` chama exatamente `004AC310` (`qryBINGO.bas Proc_11_15_4AC310`), wrapper identificado no mapa `PE_MAP_B_2.txt` e associado à consulta `rsInfoRodadaAtual`.
- Imediatamente depois, `004BAC13–004BAC21` transfere o resultado para temporário local e avança o estado do frame.
- A sequência `004BAC28–004BAC58` consulta o segundo argumento por seu descritor Variant e prepara temporários Variant adicionais. Os bytes mostram leitura do campo `vt`, inversão bit a bit do word e inicializações locais com descritores `0x000B` e `0x8003`; sem a resolução dos destinos IAT/helpers correspondentes, isso não basta para atribuir uma expressão VB6 de alto nível.
- Em `004BAC58–004BAC9A`, o código inicia chamadas COM tardias sobre o objeto retornado/temporário e ramifica conforme HRESULT. Não há, nesse trecho anterior ao primeiro acesso aos campos, uma verificação explícita de `EOF`.
- O bloco continua com obtenção de valores de campos e operações Variant; o fluxo de controle inclui ramos de comparação/combinação tri-state, mas a correspondência completa entre os temporários e a expressão VB6 ainda não está demonstrada apenas pelo listing linear.

**Conclusão limitada:** a consulta é chamada antes do primeiro acesso aos campos; o recorte não comprova guarda `EOF` antes desse acesso. Não concluir que Recordset vazio é tratado como linha válida, nem que gera necessariamente erro específico. A condição Variant não deve ser traduzida para `if` Python nem receber default até resolver os helpers/runtime calls e confirmar os valores/ByRef envolvidos.

**Correção da pendência de acesso ao artefato:** o executável está, sim, versionado no repositório. O inventário Git da branch `decompiler` confirma `sorteio/Sorteio.exe` (909.312 bytes; Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`) e uma cópia em `decompiler/sorteio_original/Sorteio.exe` com o mesmo blob. A pasta `decompiler/sorteio_original/` também contém DLLs, OCXs e TLBs legados; há typelibs adicionais em `decompiler/15_SORTEIO_EXE/04_TYPELIBS/`. A falha anterior foi de resolução do caminho/capitalização e limitação do conector GitHub para baixar bytes binários, não ausência do arquivo no repositório. Não é necessária reanexação do usuário. **Resultado da etapa de acesso ao artefato:** os bytes de sorteio/Sorteio.exe foram obtidos diretamente do blob GitHub (909.312 bytes; blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49) e analisados estaticamente em memória. Não foi necessário reanexar arquivo. A import table foi extraída; detalhes e limitações estão na seção 20. Nenhum binário foi executado ou alterado.


## 20. Resolução da IAT e helpers VB6 de Proc_15_19_4BA3C0

A transferência binária foi concluída sem executar o programa. O PE foi lido diretamente do blob versionado sorteio/Sorteio.exe (909.312 bytes; Git blob SHA-1 5019e05de395fb5f3878bb2cc6ec959b7fc03f49). A DLL runtime decompiler/sorteio_original/MSVBVM60.DLL também foi lida estaticamente (1.386.496 bytes; blob 794c35890febf980e4d86402a72bb58d83139110). A análise decodificou a tabela de imports do PE e a tabela de exports da DLL, sem carregar ou executar código.

### Imports resolvidos usados no corpo da procedure

As chamadas indiretas CALL DWORD PTR [IAT] do intervalo 004BA3C0–004BC822 foram cruzadas com a IAT do executável. Entre as chamadas relevantes ao consumidor estão:

| VA da chamada | Slot IAT | Símbolo resolvido |
|---|---:|---|
| 004BAC1B | 004010FC | MSVBVM60.DLL!__vbaObjSet |
| 004BAC94 | 004010A8 | MSVBVM60.DLL!__vbaHresultCheckObj |
| 004BADBF | 004012F0 | MSVBVM60.DLL!__vbaVarCmpEq |
| 004BADCD | 00401204 | MSVBVM60.DLL!__vbaVarAnd |
| 004BADD4 | 0040113C | MSVBVM60.DLL!__vbaBoolVarNull |
| 004BADEB | 00401058 | MSVBVM60.DLL!__vbaFreeObjList |
| 004BAE01 | 0040104C | MSVBVM60.DLL!__vbaFreeVarList |

A tabela de exports da DLL permitiu ainda resolver imports originalmente apresentados por ordinal no PE map:

| Slot IAT | Import ordinal | Export da MSVBVM60.DLL |
|---|---:|---|
| 00401110 | 598 | rtcDoEvents |
| 00401270 | 534 | rtcBeep |
| 00401094 | 660 | rtcVarFromFormatVar |
| 004012DC | 685 | rtcErrObj |
| 004010F4 | 595 | rtcMsgBox |

Essas resoluções são nomes de imports/exports, não prova isolada da semântica de alto nível de cada bloco. Os helpers de comparação e combinação tri-state estão agora identificados nominalmente; ainda é necessário acompanhar os operandos Variant, o resultado Boolean/Null e os destinos de cada ramo para reconstruir a expressão original sem equivalência presumida.

### Releitura do primeiro acesso ao Recordset

O trecho de chamada e preparação permanece:

- 004BAC0E: chamada interna para 004AC310, wrapper de rsInfoRodadaAtual.
- 004BAC13–004BAC21: guarda o objeto retornado com __vbaObjSet.
- 004BAC28–004BAC58: inspeciona o descritor Variant do segundo argumento e inicializa temporários com os descritores observados 0x000B e 0x8003.
- 004BAC5B–004BAC9A: chamada COM pelo ponteiro de interface e verificação de HRESULT via __vbaHresultCheckObj.
- 004BADBF–004BADD4: executa __vbaVarCmpEq, __vbaVarAnd e __vbaBoolVarNull; a sequência confirma que o resultado pode exigir tratamento tri-state (Boolean/Null), mas não revela, sem rastrear os dois operandos e o valor de retorno, qual predicado VB6 foi escrito.

Não aparece uma chamada identificável a EOF antes desse caminho de comparação/acesso. Portanto, a evidência continua insuficiente para afirmar que Recordset vazio é aceito, que é tratado como uma linha, ou que gera uma exceção específica. Também não é seguro converter a sequência diretamente em if, and ou valor padrão Python.

### Limite técnico remanescente

A IAT resolveu as chamadas do runtime, mas os acessos COM por offsets de vtable (incluindo chamadas indiretas como FF 52 54, FF 52 28 e FF 52 34) ainda exigem identificação da interface/dispinterface e correlação com os metadados ADO/typelibs presentes no repositório. A reconstrução do predicado requer também seguir a origem exata do segundo argumento Variant e o destino de retorno/ByRef nos callsites. Não há impedimento de acesso aos binários; a pendência agora é semântica de interface e fluxo de dados, que pode ser resolvida por análise estática adicional. Até essa resolução, manter a projeção Python bruta e não inventar política para EOF/NULL.


## 21. Reconciliação COM/ADO e predicado de identidade da rodada

Esta seção complementa e prevalece sobre as ressalvas de interpretação das seções 19 e 20. A revisão preexistente decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/REVISAO_PREDICADOS_ADO_IIDS.md (base cee2ec09e09fe2e44af99effee9f04256bf8e820, mesmo blob do executável) já correlacionava o fluxo completo com a TypeLib ADO 2.5. A revisão foi conferida novamente contra PE_MAP_B_3.txt, ADO_25_CALLS_PE_V2.csv e ADO_25_VTABLE_INTEGRAL.csv.

### Interface e sequência de chamadas

Os três acessos COM no bloco são identificados sem ambiguidade pelos IIDs e slots da TypeLib ADO 2.5:

| Endereço da chamada | Bytes / slot | IID | Interface e membro |
|---|---|---|---|
| 004BAC6B | FF 51 54 / +54 | 0000050E-0000-0010-8000-00AA006D2EA4 | Recordset15.Fields (get) |
| 004BAD0B | FF 52 28 / +28 | 00000506-0000-0010-8000-00AA006D2EA4 | Fields15.Item (get) |
| 004BAD68 | FF 50 34 / +34 | 0000054C-0000-0010-8000-00AA006D2EA4 | Field20.Value (get) |

A cadeia recuperada é, portanto:

rsInfoRodadaAtual.Fields("ID_Rodada").Value

O argumento BSTR de Fields15.Item é preparado no bloco 004BACB5–004BACF9; a revisão de predicados correlaciona esse literal com ID_Rodada. Os endereços e interfaces são confirmados pelo CSV de chamadas PE, e os slots pelos metadados expandidos da TypeLib ADO 2.5.

### Predicado recuperado

O fluxo de dados de 004BAC28–004BADD4 (incluindo 004BADBF, 004BADCD e 004BADD4) foi correlacionado com as rotinas __vbaVarCmpEq, __vbaVarAnd e __vbaBoolVarNull. O resultado é armazenado em var_148.

A expressão VB6 reconstruída pela revisão nativa é:

(Not arg_C) And (rsInfoRodadaAtual.Fields("ID_Rodada").Value = Me.ID_Rodada)

O nome de negócio e a intenção de arg_C permanecem deliberadamente não atribuídos. O primeiro termo é calculado a partir do Word recebido no argumento; o segundo compara o ID da linha retornada com o ID do formulário. O operador é And de Variant, não uma avaliação Python de curto-circuito. A ordem de avaliação/cálculo de ambos os operandos deve ser preservada quando a implementação for fechada.

A decisão de fluxo está confirmada: var_148 diferente de zero segue para 004BAE5E; zero desvia para 004BB214. A revisão independente registra a conversão da condição Variant para Boolean como parte do caminho. O comportamento em casos excepcionais/Null deve continuar isolado como semântica VB6, não aproximado por truthiness Python.

### EOF: distinção entre ausência de guarda e resultado vazio

A TypeLib ADO confirma Recordset15.EOF no slot +50 (DISPID 000003EE) e Recordset15.Fields no slot +54. No trecho do consumidor, o acesso observado é FF 51 54 (Fields); não há chamada ao slot +50 (EOF) antes de obter Fields, Item("ID_Rodada") e Value.

Conclusão precisa: este consumidor não executa uma verificação explícita de EOF antes de ler o campo. Isso não prova, isoladamente, se um Recordset vazio lança erro em cada provider/cursor ou qual ramo do handler captura a falha. Também não converte ausência de linha em ID zero ou em igualdade falsa por política inventada.

### Call sites e argumento sem nome

O grafo DE_CALL_GRAPH.csv registra chamadas para 004BA3C0 nos blocos 004B2610, 004B8C80, 004B9E10 e 004D1D50, além de chamadas internas. Nos callsites, o método é invocado via slot do formulário +75C; os chamadores preparam dois argumentos ByRef/locais em layouts distintos. A evidência atual permite identificar o valor de arg_C como Word/Boolean usado no primeiro termo, mas não autoriza atribuir-lhe um nome de domínio comum aos diferentes chamadores. A identificação do valor concreto em cada caller requer rastrear o ciclo de vida dos temporários locais até suas definições, não apenas a instrução imediatamente anterior ao CALL.

### Decisão para o port Python

- Manter current_round_row_values como projeção bruta.
- Não introduzir ainda is_current_round nem assumir que arg_C significa “rodada já iniciada”, “retomada” ou “cancelamento”.
- Não substituir o operador VB6 And por and Python sem reproduzir a avaliação de ambos os operandos e a conversão Variant/Null.
- Não acrescentar guarda EOF inexistente no binário; representar separadamente a possibilidade de falha no acesso COM quando o Recordset não tem linha.
- A próxima subetapa é seguir as definições de arg_C nos quatro callsites e mapear os ramos 004BAE5E e 004BB214 até as saídas do consumidor. Isso fechará a semântica de negócio sem extrapolar o predicado técnico já recuperado.


## 22. Origem de arg_C nos quatro callsites de IniciaRodada

Foi seguido o valor efetivamente apontado pelo segundo argumento até suas definições nos chamadores, sem atribuir um nome de domínio global ao parâmetro.

| Callsite | Chamador | Local passado como arg_C | Definição observada |
|---|---|---|---|
| 004B35C3 | 004B2610 | [EBP-24] | WORD zero escrito em 004B358B |
| 004B959A | 004B8C80 (tmrIniSorteio_Timer) | [EBP-F4] | valor produzido em 004B9540 e mantido após a chamada de atualização de Programacao em 004B9558 |
| 004B9F7B | 004B9E10 | [EBP-C0] | WORD zero escrito em 004B9F64 |
| 004D348C | 004D1D50 | [EBP-C8] | WORD zero escrito em 004D346C |

### Caso especial do timer de início

No chamador tmrIniSorteio_Timer:

1. 004B953B carrega o literal 2 em ECX.
2. 004B9540 chama MSVBVM60!__vbaI2I4; o resultado é guardado em [EBP-F4] em 004B9546.
3. 004B9558 chama 004A3230, passando a data local e o valor de [EBP-F4].
4. 004A3230 é o procedimento de atualização da programação: seu corpo configura o texto UPDATE Programacao SET Situacao = ? WHERE Data = ?, atribui arg_C ao parâmetro Situacao e arg_8 ao parâmetro Data.
5. 004B959A passa o endereço de [EBP-F4] como arg_C para IniciaRodada.

Assim, nesse callsite específico, o valor de arg_C é 2, associado ao valor enviado ao parâmetro Situacao da programação. Isso é evidência de fluxo de dados, não autorização para renomear o argumento em todos os contextos.

Nos outros três callsites listados, o valor passado é zero. Logo, a origem de arg_C varia conforme o chamador: três chamadas passam zero; o timer passa o valor 2 que acabou de usar na atualização de Situacao. A expressão recuperada continua sendo (Not arg_C) And (ID_Rodada retornado = Me.ID_Rodada). Não converter ainda o primeiro termo em um Boolean Python: o argumento é um WORD ByRef e o runtime aplica a operação Variant/Not e a combinação VB6. Para os valores concretos 0 e 2, a operação bitwise Not em inteiro VB6 resulta em valores não zero, mas a coerção Variant e o tratamento de Null/erro continuam pertencendo ao contrato do runtime.

### Efeito para a reconstrução

O parâmetro não é um simples sinalizador Boolean uniforme em todos os callsites. A implementação não deve tipá-lo como bool nem atribuir-lhe nomes como retomada/cancelamento sem análise adicional. O contrato recuperado deve manter o valor integral original e o contexto do chamador. Nenhum arquivo .py foi alterado nesta subetapa porque converter esse WORD em bool perderia informação e poderia alterar o comportamento VB6.


## 23. Ramos de IniciaRodada após o predicado de identidade — 22/12/2026

A revisão do listing nativo PE_MAP_B_3.txt foi estendida desde o desvio em 004BAE5E e 004BB214 até o epílogo de Proc_15_19_4BA3C0 (004BC822). A análise é estática; não executa o binário nem instancia ADO.

### 23.1 Ramo var_148 != 0 — destino 004BAE5E

- O bloco inicia uma chamada COM FF 51 5C no endereço 004BAE5E.
- A TypeLib ADO identifica Recordset15.LockType como propriedade de escrita no slot +5C (DISPID 000003F0).
- O código prepara o valor inteiro zero antes da chamada; portanto, o efeito observável é atribuir LockType = 0 ao objeto Recordset recebido nesse bloco.
- O HRESULT é capturado e testado em 004BAE61–004BAE70; em falha, o fluxo chama o helper VB6 de verificação de HRESULT. Não se deve presumir que o setter tenha sucesso em todos os providers/cursors.
- O bloco continua com inicialização de temporários e configuração/consumo de objetos COM e controles. O fluxo salta de 004BB20F para 004BC561, sem entrar no bloco que começa em 004BB214.

### 23.2 Ramo var_148 == 0 — destino 004BB214

- O primeiro acesso COM é FF 52 54 em 004BB22E, correspondente a Recordset15.Fields (slot +54).
- O ramo prossegue por uma sequência extensa de obtenção de campos/valores, conversões VB6 e atribuições a objetos/controles; os HRESULTs das chamadas COM são verificados por blocos repetidos.
- Não há uma chamada explícita à propriedade Recordset15.EOF no início desse ramo. Isso é coerente com a constatação anterior de que o predicado var_148 não é uma guarda EOF.
- O ramo percorre blocos adicionais até 004BC558, então alcança o ponto comum 004BC561.

### 23.3 Convergência e limites

- Os dois ramos convergem em 004BC561; a rotina segue até 004BC822, com tratamento estruturado de erro/limpeza e epílogo.
- A condição que escolhe os ramos continua sendo o resultado Variant já documentado: (Not arg_C) And (ID_Rodada retornado = Me.ID_Rodada). Logo, ramo zero não significa automaticamente Recordset vazio, e ramo não zero não prova por si só que exista uma linha válida.
- A atribuição LockType = 0 é o único efeito de negócio/ADO do primeiro bloco que pode ser nomeado com segurança apenas com o slot e o argumento confirmados. Não foi atribuída semântica de rodada ativa, retomada ou nova rodada aos demais blocos de controles sem a reconciliação de cada objeto e campo.
- A auditoria ainda não fecha a política de erro/NULL do provider nem o mapeamento completo dos valores ByRef na interface de chamada. Por isso, nenhum ramo foi convertido em regra Python e nenhum default foi introduzido em ado_results.py.

**Decisão de implementação:** manter CurrentRoundRowValues como projeção bruta e adiar a máquina de decisão de IniciaRodada até que os campos lidos no ramo 004BB214 e os objetos/controles manipulados nos dois ramos sejam associados, um a um, aos seus contratos de formulário/ADO. A ausência de uma guarda EOF permanece uma observação nativa, não uma recomendação para reproduzir cegamente um possível crash.

## 24. Identificação nominal dos campos lidos no ramo 004BB214

A leitura do ramo foi cruzada com o listing nativo PE_MAP_B_3.txt, a tabela de strings sorteio/strings.txt, o catálogo ADO 2.5 e o pseudocódigo recuperado de sorteio/frmSorteioRandomico.frm. A evidência permanece estática; não houve execução do executável nem acesso ao banco.

### 24.1 Sequência de campos

O ramo inicia obtendo Recordset15.Fields no slot +54 e usa Fields15.Item no slot +28 e Field20.Value no slot +34. Os literais BSTR usados nos acessos Item foram reconciliados com as strings do executável:

| VA que prepara o BSTR | Endereço do literal | Campo identificado |
|---|---|---|
| 004BB278 | 0041D8B8 | ID_Rodada |
| 004BB3FC | 00420F18 | Dt_IniRodada |
| 004BB580 | 0041C678 | Cd_Rodada |
| 004BB705 | 00419DD8 | TipoRodada |
| 004BB889 | 00419DF4 | Vl_Linha |
| 004BB9B9 | 00419E0C | Vl_Bingo |

Os nomes foram confirmados diretamente em sorteio/strings.txt. As instruções FF 52 28 e FF 52 34 correspondem, respectivamente, a Fields15.Item e Field20.Value na TypeLib ADO 2.5. Os temporários e interfaces são reutilizados ao longo do bloco; a tabela associa os endereços de preparação de BSTR aos nomes, sem presumir que o mesmo temporário permaneça válido depois de cada chamada.

### 24.2 Limite de interpretação

- O conjunto nominal de seis campos lidos nesse trecho deixa de ser uma hipótese genérica: há seis nomes ancorados em BSTRs do próprio PE.
- Isso ainda não fecha os tipos efetivos devolvidos pelo provider, as coerções VB6 aplicadas a cada Variant, nem a associação de cada resultado a um membro específico do formulário.
- As leituras de TipoRodada, Vl_Linha e Vl_Bingo têm controles relacionados no formulário, mas o vínculo de cada temporário com a escrita final no controle exige seguir os copybacks e as chamadas de propriedade até o destino.
- Não foi identificada nesta subetapa uma justificativa para ler ou sintetizar StatusRodada, Tempo_Ini_Rodada ou Tempo_Fim_Venda no consumidor. Esses campos pertencem ao SELECT, mas não devem ser confundidos com campos comprovadamente consumidos por este bloco.
- A projeção CurrentRoundRowValues continua preservando os nove campos do SELECT. Não houve alteração de modelo Python: o consumidor ainda precisa da reconciliação de coerções, destinos, saídas ByRef e ramos de erro antes de uma política executável segura.

Próxima tarefa: concluir o def-use dos seis valores até seus destinos no formulário, enquanto outra trilha audita os contratos de ctrlCartela15.ocx e ctrlPainel.ocx para a reconstrução Qt, sem misturar evidência do consumidor ADO com regras visuais dos controles.

### 24.3 Copybacks e destinos parcialmente fechados

O pseudocódigo recuperado do mesmo consumidor confirma os seguintes usos após a leitura dos campos. Esta tabela separa a conversão explicitamente visível do tipo SQL/provider, que continua desconhecido:

| Campo | Operação VB6 observada | Destino/uso observado | Estado |
|---|---|---|---|
| ID_Rodada | CLng(var_68) | global_112 | copyback confirmado no pseudocódigo em 004BB379 |
| Dt_IniRodada | atribuição direta de var_68 | global_60 | atribuição confirmada em 004BB4FD; coerção de provider não inferida |
| Cd_Rodada | CInt(var_68) | global_116 | copyback confirmado em 004BB681 |
| TipoRodada | CLng(var_68) como argumento do helper Proc_5_2_4872C0, com argumento literal 3 | resultado auxiliar usado no caminho de lblTipoRodada e ajuste de sua geometria | chamada e controle confirmados; semântica interna do helper não rebatizada |
| Vl_Linha | leitura de campo observada | destino final ainda não fechado | pendente |
| Vl_Bingo | leitura de campo observada | destino final ainda não fechado | pendente |

Depois da obtenção de TipoRodada, o fluxo obtém a descrição auxiliar e ajusta lblTipoRodada conforme Len da descrição; quando maior que 20, altera Height, e no outro caminho altera Top e Height. Isso confirma o vínculo visual da descrição, mas não autoriza atribuir ao campo SQL o texto literal final sem recuperar o helper.

As atribuições de ID_Rodada, Dt_IniRodada e Cd_Rodada foram identificadas por nomes de variáveis globais do pseudocódigo, sem renomear esses globais como contratos públicos. CInt e CLng são conversões VB6 observadas; não devem ser substituídas por int() Python sem testes de arredondamento, overflow, Null e erro. Os campos Vl_Linha e Vl_Bingo permanecem sem destino confirmado.

**Decisão de implementação:** manter a projeção bruta em ado_results.py. A subetapa reduziu a incerteza dos três primeiros campos e do texto visual de TipoRodada, mas não fechou as seis leituras, o fluxo de erro, nem a inicialização dos controles. Não alterar a máquina de estados ou valores de prêmio com base em temporários ainda não resolvidos.

## 25. Acessos ADO de Vl_Linha e Vl_Bingo — identidade de temporários não resolvida

A primeira leitura do pseudocódigo associou as linhas `004BB96F` e `004BBA14` a `.Caption` de `var_138`. A revisão do listing nativo e do catálogo de chamadas ADO corrige essa interpretação: esses rótulos de pseudocódigo não devem ser tratados como setters de Label.

- Para `Vl_Linha`, o BSTR do nome é preparado em `004BB889`; o código chama `Recordset15.Fields` no slot `+54` em `004BB83F` e `Fields15.Item` no slot `+28` em `004BB8DF`.
- Para `Vl_Bingo`, o BSTR é preparado em `004BB9B9`; o código chama `Recordset15.Fields` no slot `+54` em `004BB96F` e `Fields15.Item` no slot `+28` em `004BBA0F`. O endereço `004BBA14` é a instrução que armazena o resultado da chamada anterior, não um setter Caption.
- A tabela de chamadas ADO classifica os slots e IIDs como `Recordset15.Fields` e `Fields15.Item`. Não foi localizado, no intervalo nativo desses dois campos, um callsite `Field20.Value` (+34) que permita fechar a extração do Variant.
- Os rótulos `.Caption` do pseudocódigo são incompatíveis com a classificação COM comprovada nos endereços correspondentes e não podem fundamentar ligação a `lblVl_Linha` ou `lblVl_Bingo`.

**Estado corrigido:** nomes de campos, obtenção da coleção Fields e chamadas Item estão confirmados; leitura final do Value, destino visual, coerção e formatação dos dois valores continuam pendentes. Manter ambos brutos em `ado_results.py`; não aplicar `CCur`, `CStr`, `Format` nem atribuir a labels homônimos.

## 26. Compatibilidade de data zero e DateDiff("s") na classificação

O código recuperado em `basProgramacaoEstadoRecuperado.bas` compara `Anterior` com `CDate("00:00:00")` antes de classificar o intervalo. Em VB6, essa expressão representa o valor Date/OLE zero (30/12/1899 00:00:00), e não qualquer data civil cujo componente de hora seja meia-noite. O port Python foi corrigido para usar o sentinela explícito `DATA_VB6_ZERO`; uma programação real iniciada à meia-noite não deve pular a classificação seguinte.

A expressão recuperada também usa `DateDiff("s", Anterior, Atual) < 420`. O cálculo deve contar fronteiras de segundo, não truncar a duração total em segundos. Por exemplo, de 10:00:00.900 para 10:07:00.100 decorrem 419,2 segundos, mas cruzam-se 420 fronteiras de segundo. O Python agora zera microssegundos de cada extremo antes de subtrair, preservando também a direção de intervalos negativos.

Foram adicionados testes para: sentinela OLE zero; meia-noite de uma data real; fronteira 420 com duração inferior a 420 segundos; e intervalo negativo. Essa correção refina o port de regra pura, não certifica todo o runtime Date/Variant do VB6.

## 27. Predicado de bifurcação do consumidor — origem e destino dos dois ramos

A leitura contínua do mapa de instruções `PE_MAP_B_3.txt` fecha a origem da bifurcação que separa os blocos em torno de `004BAE19` e `004BB214`:

1. Em `004BADBF`, o código chama `MSVBVM60!__vbaVarCmpEq` para comparar os Variants preparados nos temporários locais.
2. Em `004BADCD`, chama `__vbaVarAnd` para combinar o resultado com o outro operando lógico.
3. Em `004BADD4`, chama `__vbaBoolVarNull` e grava o Boolean convertido em `[EBP-0x148]` (`004BADDA`).
4. Em `004BAE0A–004BAE13`, o valor é lido como signed Integer e testado. O salto condicional `JZ 004BB214` leva ao ramo falso; o ramo não-zero começa em `004BAE19`.

Isso demonstra que `004BAE5E` é uma chamada COM interna ao ramo não-zero, e não o endereço inicial da bifurcação. O predicado corresponde à combinação de igualdade de `ID_Rodada` e condição lógica envolvendo `arg_C`, já documentada nos callsites; a representação Variant/Boolean pode propagar Null antes da conversão por `__vbaBoolVarNull`. Não se deve substituir essa sequência por um `if` Python simplificado sem preservar a semântica de Null e a ordem de avaliação.

O ramo falso em `004BB214` prossegue com acessos ADO por vtable e copybacks parciais. Os destinos comprovados continuam sendo: `ID_Rodada` em `004BB379`, `Dt_IniRodada` em `004BB4FD`, e `Cd_Rodada` em `004BB681`. Os valores `Vl_Linha` e `Vl_Bingo` seguem com destino temporário `var_138.Caption` (seção 25). O rastreamento de todos os outputs, handlers e epílogo ainda não está fechado.

**Limite:** o mapa comprova a sequência de chamadas, offsets e salto. A interpretação dos Variants e o efeito exato de Null continuam sujeitos à validação diferencial com runtime VB6; nenhum Recordset ou provider foi executado.

### 27.1 Resultado observável do ramo condicional

O pseudocódigo recuperado de `sorteio/frmSorteioRandomico.frm` nomeia a condição em `004BAE13` como:

`CBool(Not (arg_C) And (global_112 = var_68))`

- Se verdadeira, o fluxo de `004BAE19` desabilita `tmrSorteio`, limpa `global_58`, `Fl_RodadaEmAndamento`, `Fl_SorteioEmAndamento` e `global_108`, reabilita o comando Play, desabilita Pause e apresenta explicitamente `"Falha na inicialização."` / `"Falha na inicialização da rodada."` com Beep e MsgBox.
- Se falsa, o fluxo entra em `004BB214` e continua a leitura dos campos `ID_Rodada`, `Dt_IniRodada`, `Cd_Rodada`, `TipoRodada`, `Vl_Linha` e `Vl_Bingo`, seguido da configuração visual e do ciclo de início.

Isso fecha a finalidade visível do ramo verdadeiro: é o caminho de falha de inicialização, não um ramo genérico de sucesso. A condição depende do argumento `arg_C` e da igualdade entre o identificador global anterior e o valor `var_68` obtido no fluxo. Não generalizar `arg_C` como Boolean: os callsites recuperados incluem 0 e 2, e a avaliação VB6 usa `Not` sobre o Variant/valor real recebido.


## 28. Reutilização dos temporários do pseudocódigo — nota de cautela

O nome local `var_138` é reutilizado pelo decompilador ao longo da rotina e não representa uma referência COM estável. O pseudocódigo o associa em pontos distintos a `lblRodada`, `lblAviso`, `tmrSorteio` e temporários do ramo ADO. Isso impede inferir a identidade de um controle apenas pelo nome local.

A cautela desta seção permanece válida, mas a explicação dos acessos `Vl_Linha` e `Vl_Bingo` foi corrigida na seção 25: a desmontagem e o catálogo ADO identificam `Recordset15.Fields` (+54) e `Fields15.Item` (+28), não um setter Caption nesses endereços. A leitura final de `Field20.Value` e o destino visual ainda não foram fechados.



## 29. Inventário de getters Field20.Value no consumidor — 22/12/2026

A filtragem integral de `ADO_25_CALLS_PE_V2.csv` pelo procedimento `Proc_15_19_4BA3C0` encontrou oito chamadas classificadas como `Field20.Value` (slot `+34`), correspondentes às primeiras quatro leituras do ramo:

| Campo | Endereço do getter Value |
|---|---:|
| ID_Rodada | `004BB32B` |
| Dt_IniRodada | `004BB4AF` |
| Cd_Rodada | `004BB633` |
| TipoRodada | `004BB7B8` |
| Vl_Linha | não localizado no catálogo de chamadas deste procedimento |
| Vl_Bingo | não localizado no catálogo de chamadas deste procedimento |

Para os dois últimos campos, o catálogo registra apenas os acessos `Recordset15.Fields` (+54) e `Fields15.Item` (+28): `Vl_Linha` em `004BB83F`/`004BB8DF`; `Vl_Bingo` em `004BB96F`/`004BBA0F`. Não há, no intervalo mapeado, chamada classificada como `Field20.Value` (+34) para nenhum deles.

Este resultado reforça a correção da seção 25: a atribuição de texto `.Caption` no pseudocódigo não basta para afirmar que os valores foram lidos e escritos em Labels. A divergência entre pseudocódigo e callsites nativos exige rastrear a proveniência dos temporários e os helpers que sucedem cada Item. Não completar a leitura com suposição, nem converter os campos em dinheiro/texto. A projeção Python permanece bruta.

**Limite:** a ausência no catálogo de chamadas mapeadas não prova que o valor nunca seja obtido por outro caminho/helper; prova apenas que não há callsite direto `Field20.Value` identificado para os dois campos no procedimento e mapa atualmente analisados.


## 30. Handler de erro e epílogo de IniciaRodada — mapa nativo

A rotina `Proc_15_19_4BA3C0` instala `On Error GoTo loc_004BC566` em `004BA40E`. A revisão do trecho nativo `004BC566–004BC822`, cruzada com o pseudocódigo, fecha a estrutura do handler sem atribuir significado não documentado aos códigos internos do VBGuard:

1. O handler grava o nome `IniciaRodada` em `var_4C` (`004BC575`) e chama `Proc_16_0_4D89D0("frmSorteioRandomico")` (`004BC591`).
2. Se o resultado for diferente de 3, compara o valor retornado com 4 e 5: igualdade com 4 segue para `004BC758`; igualdade com 5 segue para `004BC769`; os demais valores vão para `004BC778`.
3. Se o resultado for 3, o caminho lê o objeto `Err` e `Err.Number`, prepara a informação de erro e executa chamadas auxiliares/COM com verificação de HRESULT. O pseudocódigo não permite concluir aqui uma política uniforme de captura, supressão ou propagação.
4. Os caminhos específicos de 4 e 5 executam, respectivamente, `Resume(-2)` em `004BC761` e `Resume(-1)` em `004BC772`; depois convergem em `004BC778`.
5. O caminho normal também chega a `004BC561` e salta para `004BC778`. A rotina então executa `Exit Sub`; o bloco de limpeza em `004BC7E7–004BC805` libera temporários Variant/objetos antes do epílogo em `004BC806–004BC822`.

### O que ficou comprovado

- Existe um handler VB6 explícito e um ponto comum de saída.
- O helper VBGuard participa do despacho de erro e seu retorno é comparado com 3, 4 e 5.
- Os dois ramos 4/5 usam instruções Resume distintas, não um simples retorno booleano.
- Há liberação final de temporários antes do retorno.

### O que continua em aberto

- Semântica de cada retorno 3/4/5 do VBGuard, incluindo o significado de `var_228` em todos os contextos.
- Se a informação de `Err.Number` é propagada, transformada ou consumida por outro helper em cada ramo.
- Efeitos de Resume sobre o ponto exato de continuação quando os erros vêm de chamadas COM/ADO específicas.
- Estados parciais do formulário e do Recordset quando o erro ocorre em cada uma das seis leituras.

**Decisão de implementação:** não converter esse handler em `try/except` genérico nem atribuir semântica a códigos 3/4/5 no Python até a função VBGuard e os destinos Resume serem validados diferencialmente. Nenhum provider foi executado.


## 31. Rotina separada de apresentação dos valores de venda — Proc_15_23_4BF5E0

O grafo de chamadas confirma que `Proc_15_19_4BA3C0` chama `Proc_15_23_4BF5E0` em `004BC3FA`. A rotina `Proc_15_23_4BF5E0` (`VerValoresVenda`, conforme o handler em `004C0FA6`) contém a associação nominal dos campos financeiros aos Labels — evidência separada do consumidor de inicialização analisado nas seções 24–30:

| Campo solicitado | Preparação do nome | Objeto Label explícito | Inicialização Caption | Caption posterior |
|---|---:|---|---:|---:|
| Vl_Cartela | `004BF94D` | `lblVl_Cartela` em `004BF9F2` | `004BFA95` | `004BFB27` |
| Vl_Linha | `004BFB71` | `lblVl_Linha` em `004BFC16` | `004BFCB9` | `004BFD4B` |
| Vl_Bingo | `004BFD95` | `lblVl_Bingo` em `004BFE3A` | `004BFEDD` | `004BFF6F` |
| Vl_Acumulado | `004BFFB9` | `lblVl_Acumulado` em `004C005E` | `004C0101` | `004C0193` |
| Vl_SuperBingo | `004C01DD` | `lblVl_SuperBingo` em `004C0282` | `004C02B9` prepara `#0.00` | `004C0325` |

Para os quatro primeiros Labels, o pseudocódigo inicializa explicitamente Caption com `CStr("R$ " & Format(0, "#0.00"))` e depois atribui `var_2C`; o campo SuperBingo também usa prefixo `R$ ` e formato `#0.00`. Assim, há prova nominal de quais Labels a rotina de apresentação atualiza e de seu formato inicial, sem depender do temporário reutilizado em `IniciaRodada`.

A rotina também testa BOF/EOF do Recordset antes de percorrer os campos, fecha o Recordset no fluxo em que a propriedade State indica que está aberto e possui handler VBGuard próprio (`004C0F97–004C1194`). O catálogo ADO identifica os acessos `Recordset.Fields` e `Fields15.Item` para os cinco campos financeiros; a conversão final do valor em `var_2C`, a identidade exata do objeto COM em cada slot compartilhado e a política de NULL ainda exigem dataflow completo.

**Decisão:** a ligação de `Vl_Linha`/`Vl_Bingo` a `lblVl_Linha`/`lblVl_Bingo` está confirmada somente nesta rotina de apresentação. Não retroagir essa identidade para as linhas `004BB96F`/`004BBA14` de `IniciaRodada`. A UI Qt poderá reproduzir o prefixo e a máscara de apresentação depois que o tipo/valor e a coerção de `var_2C` forem fechados; por ora, os resultados ADO permanecem brutos.
