# Reconstrução documental — frmProgramacao

**Estado:** 19/19 entradas inventariadas; corpos traduzidos parcialmente para pseudocódigo rastreável.  
**Natureza:** reconstrução inferida a partir do export VB Decompiler e das instruções x86. Não é o fonte VB6 original e não deve ser compilada como substituta do formulário.

## Proveniência

- Export: 02_CODIGO_RECUPERADO/frmProgramacao.frm
- Blob SHA do export examinado: 42e535ab11414f132102f91edf6b1a81dade9f61
- Executável: PE32/x86, VB6 Native Code.
- Referências: endereços VA apresentados em cada procedimento.
- Controles visíveis no designer: TDBDate, TDBTime, TDBNumber, SSOleDBCombo, TrueOleDBGrid60.TDBGrid e Threed.SSCommand.
- O recurso frmProgramacao.frx contém strings de binding como qryCadConfigGeralRodada e envTesteBingo. Não se deve presumir que esse ambiente seja o mesmo objeto que envJogoBingo.

## Inventário dos 19 procedimentos

| # | Procedimento recuperado | VA | Resultado |
|---:|---|---:|---|
| 1 | txtVl_Serie_KeyPress | 0x49B7D0 | Wrapper de evento e VBGuard; filtro de tecla não demonstrado. |
| 2 | txtVl_Linha_KeyPress | 0x49B490 | Wrapper de evento e VBGuard; filtro de tecla não demonstrado. |
| 3 | cmdApagar_Click | 0x490F00 | Confirmação e chamada COM de exclusão no objeto ligado à grade; membro exato pendente. |
| 4 | cmdProcessar_Click | 0x494DD0 | Geração de programação por data/horário/intervalo; campos de rodada recuperados. |
| 5 | cmdChecaInconsistencia_Click | 0x493D60 | Compara diferença temporal em segundos com intervalo em minutos e grava Fl_Inconsistente. |
| 6 | txtQt_BolaMaxima_LostFocus | 0x49A830 | Validação de limite inferior 15 e superior 90. |
| 7 | Form_Load | 0x4975C0 | Inicialização de configuração, horários padrão, parâmetros e comando de inserção. |
| 8 | Form_Unload | 0x499870 | Persistência das configurações de programação. |
| 9 | txtVl_Bingo_KeyPress | 0x49AE30 | Wrapper de evento e VBGuard; filtro de tecla não demonstrado. |
| 10 | grd_AfterDelete | 0x499ED0 | Decrementa contador e atualiza texto singular/plural de rodadas. |
| 11 | grd_HeadClick | 0x49A3F0 | Manipula objeto/coluna da grade; direção e regra de ordenação ainda não determinadas. |
| 12 | txtVl_Cartela_KeyPress | 0x49B170 | Wrapper de evento e VBGuard; filtro de tecla não demonstrado. |
| 13 | cmdVisualizar_Click | 0x496850 | Alterna modo de seleção/definição e formatos de data/hora. |
| 14 | cboTipoRodada_KeyPress | 0x490BB0 | Wrapper de evento e VBGuard; filtro de tecla não demonstrado. |
| 15 | cmdAtualizar_Click | 0x4913F0 | Confirma atualização, apaga registros do período e repõe a programação. |
| 16 | cmdFechar_Click | 0x494A40 | Solicita encerramento do formulário por chamada COM; membro exato pendente. |
| 17 | Proc_10_16_49BB10 | 0x49BB10 | Abre/carrega a grade com consulta por período e ordenação por Data. |
| 18 | Proc_10_17_49E0A0 | 0x49E0A0 | Habilita/desabilita o conjunto de controles do formulário. |
| 19 | Proc_10_18_49EC60 | 0x49EC60 | Monta array Variant de contexto com referências/nomes de estado; consumidor global pendente. |

## Pseudocódigo reconstruído

### 1–2, 9, 12 e 14 — eventos KeyPress

Os cinco handlers fazem dispatch do evento do controle e encaminham o contexto para modVBGuard.Proc_16_0_4D89D0, passando o nome do formulário e o nome do evento (por exemplo, txtVl_Serie_KeyPress). O export não demonstra uma regra de aceitação/rejeição de caracteres nem alteração comprovada do KeyAscii.

~~~vb
' Pseudocódigo documental; VA de cada evento no inventário.
Private Sub Controle_KeyPress()
    ' Recebe o evento do ActiveX.
    ' Encaminha ("frmProgramacao", "<nome>_KeyPress") ao VBGuard.
    ' Não atribuir máscara numérica sem evidência adicional.
End Sub
~~~

### 3 — cmdApagar_Click

1. Exibe MsgBox com título "Programação Diária" e texto "Confirma exclusão da programação ?".
2. Prossegue apenas no ramo afirmativo.
3. Obtém objeto ligado à grade/recordset e executa uma chamada COM de exclusão.
4. O call site usa vtable offset +0x54 e um argumento VARIANT especial; o nome do membro e o escopo exato (registro atual versus seleção) ainda precisam ser confirmados pela TypeLib da interface concreta.
5. O fluxo passa pelo tratamento de erro VBGuard.

Não substituir a chamada COM por SQL DELETE até que o objeto e o DISPID sejam resolvidos.

### 4 — cmdProcessar_Click

Fluxo observado:

1. Lê os valores de data inicial/final, horários, intervalo e os campos de configuração.
2. Se Vl_Cartela = 0, solicita confirmação com "Gerar programação com o Valor da Cartela ZERADO ?".
3. Percorre a janela de programação, usando data e hora e o intervalo configurado.
4. Monta/insere registros com os campos:
   - Data
   - Vl_Cartela
   - Vl_Serie
   - Vl_Linha
   - Vl_Bingo
   - Qt_BolaMaxima
   - TipoSerie
   - Qt_CartJogador
   - TipoRodada
   - Fl_HabilitarPreVenda
   - Situacao
5. Atualiza a contagem textual de rodadas.
6. Ao concluir, exibe "Processo Concluído !!!".

O corpo nativo contém conversões de data/hora e chamadas a Rotinas.Proc_14_16_4AE990. A sequência exata de incremento e o tratamento de limites inclusivos devem ser validados por tradução integral do bloco de laços; não se fixa aqui uma implementação DateAdd equivalente sem essa validação.

### 5 — cmdChecaInconsistencia_Click

O algoritmo temporal é recuperável:

~~~text
para cada registro da programação:
    obter Data/Hora do registro e do próximo registro
    deltaSegundos = DateDiff("s", instanteAtual, instanteSeguinte)
    intervaloSegundos = txtIntervalo * 60

    se deltaSegundos < intervaloSegundos:
        Fl_Inconsistente = -1
    senão:
        Fl_Inconsistente = 0

    avançar para o próximo registro

atualizar lblQtInconsistencias com "Há " + quantidade + " Inconsistências
~~~

O código também trata o valor de horário 00:00:00 e usa operações de data/hora do runtime VB6. A comparação deltaSegundos < intervalo * 60 está sustentada pelo bloco 0x004940C0–0x004941DB; os writes em Fl_Inconsistente ocorrem nos blocos 0x004940F5 e 0x004941F6.

### 6 — txtQt_BolaMaxima_LostFocus

- Lê txtQt_BolaMaxima.
- Se menor que 15, apresenta "A Qt. de Bola Máxima não pode ser inferior a 15.".
- Se maior que 90, apresenta "A Qt. de Bola Máxima não pode ser superior a 90.".
- A rotina volta a acessar o controle após as mensagens; o valor de correção/foco final deve ser confirmado antes de implementar um clamp automático.

### 7 — Form_Load

- Chama RotinasSQL.Proc_3_0_481A90.
- Lê configurações sob a hierarquia BINGO / ProgDiaria, incluindo Dt_Inicio, Hr_Inicio, Dt_Fim, Hr_Fim, Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo, BolaMaxima, TipoRodada, TipoSerie e Qt_CartJogador.
- Os defaults textuais recuperados são 15:00:00 para hora inicial e 01:00:00 para hora final.
- Prepara comando de inserção com a lista de 11 campos descrita em cmdProcessar_Click.
- Configura objetos de dados/grade e passa pelo VBGuard.

### 8 — Form_Unload

Grava os valores atuais dos controles de configuração de volta sob BINGO / ProgDiaria. Os campos recuperados incluem os valores financeiros, bola máxima, tipos de rodada/série e quantidade de cartelas por jogador. Não foi inferido um formato de armazenamento além dos nomes de seção/chaves observados.

### 10 — grd_AfterDelete

- Decrementa o contador de rodadas.
- Atualiza o rótulo de quantidade.
- Escolhe o sufixo singular/plural Rodada / Rodadas conforme a contagem.
- O código usa o estado do formulário em offsets +0x38 e +0x3A; a associação exata de todos os campos locais requer o mapa completo de layout do objeto.

### 11 — grd_HeadClick

O handler recebe o evento de cabeçalho e consulta o objeto/coluna da grade por chamadas COM. A intenção provável é alterar a ordenação da grade, mas a direção ascendente/descendente e a propriedade efetivamente usada ainda não foram confirmadas. Manter como pendência de mapeamento de interface, sem inventar SortAscending.

### 13 — cmdVisualizar_Click

- Aplica máscaras DD/MM/YYYY e HH:MM:SS aos controles de data/hora.
- Alterna os captions "&Nova Seleção" e "Definir &Programação".
- Lê e redefine os controles de início/fim de data/hora.
- Interage com a grade e com os objetos de dados.
- A ligação exata entre cada ramo do botão e o estado Fl_Definir é parcialmente recuperada, não completamente traduzida.

### 15 — cmdAtualizar_Click

1. Solicita confirmação "Confirma Atualização da Programação ?".
2. Obtém as datas inicial e final.
3. Monta SQL dinâmico:
   DELETE FROM Programacao Where Data >= '<início>' and Data <= '<fim>'.
4. Executa o comando via caminho de acesso SQL que inclui RotinasSQL.Proc_3_1_4833F0.
5. Recria os registros para o período com os mesmos campos de programação de cmdProcessar_Click.
6. Exibe "Atualizado com sucesso !!!".

O trecho cliente recuperado não demonstra uma transação explícita envolvendo DELETE e reinserções. Atomicidade e rollback permanecem não comprovados.

### 16 — cmdFechar_Click

A rotina obtém uma referência de formulário mantida em estado global e chama um membro COM por vtable offset +0x10. O encerramento é confirmado pelo fluxo, mas o nome do membro não é atribuído sem a interface concreta.

### 17 — Proc_10_16_49BB10

- Prepara a origem da grade.
- Quando não há seleção de período, usa Select Top 0 * From Programacao.
- Com período, monta:
  Select * From Programacao Where Data >= <início> and Data <= <fim> Order By Data.
- Abre/carrega o recordset e associa o resultado à grade.
- Processa o campo Fl_Inconsistente em laços posteriores.
- Chama Rotinas.Proc_14_16_4AE990 em dois pontos do fluxo.

### 18 — Proc_10_17_49E0A0

Percorre os controles de data, hora, valores, combos, grade e comandos, alterando a propriedade de habilitação. O nome Habilitar aparece no caminho de tratamento de erro. A rotina é compatível com um helper Habilitar(estado); a lista de controles está refletida nos 21 acessos COM do corpo nativo.

### 19 — Proc_10_18_49EC60

Constrói um SAFEARRAY/Variant de sete posições e registra referências/valores associados ao contexto do formulário. Os nomes de campo recuperados no array incluem rsGrid, Fl_Definir, Qt_Rodada e qryInsereProgramacao; há referências aos offsets do objeto formulário +0x34, +0x38, +0x3A e +0x3C. O array é movido para o global 0x004DC038. A semântica do consumidor global ainda não foi provada.

## Lacunas remanescentes

1. Resolver os DISPIDs/vtable dos objetos da grade e do recordset em cmdApagar, grd_HeadClick e cmdFechar.
2. Traduzir integralmente os laços de cmdProcessar e cmdAtualizar, incluindo limites de data/hora e tratamento de meia-noite.
3. Mapear os argumentos e tipos dos comandos ADO associados a qryInsereProgramacao.
4. Determinar o consumidor do array global 0x004DC038.
5. Executar testes de equivalência em VM Windows com dados sintéticos; nenhum comportamento de runtime foi validado nesta etapa.

## Regra de proveniência

O export .frm preserva instruções x86 e designer. Os blocos acima são pseudocódigo reconstruído e devem continuar separados do fonte original. Não substituir UnknownEvent no export original; os nomes KeyPress/LostFocus foram inferidos de strings de auditoria presentes no corpo.

## Revisão nativa — geração, persistência e grade

A geração usa Filter por Data (00495356), EOF (004953CC), AddNew condicional (004954B8), atribuições dos campos, Update (00496286), DoEvents (004962D4) e DateAdd("n", intervalo, atual) (00496340). O teste x87 em 00495276–00495281 inclui o limite final; 0049636F retorna ao teste. Fl_HabilitarPreVenda=True e Situacao=0 em 0049602B e 0049610E. O encerramento limpa Filter e ordena por Data (0049642F).

A atualização não repete o DateAdd: formata limites em 0049162C/004916DB, executa DELETE inclusivo via Connection.Execute (004917FB), clona rsGrid (004918E8), percorre EOF e copia onze campos ao Command, Execute (00493892), DoEvents (004938F6), MoveNext (00493912). Transação não comprovada. O helper 004833F0 formata data; não é o próprio executor do DELETE.

Form_Load cria onze parâmetros Input; ver ../15_SORTEIO_EXE/03_CONTRATOS/PROGRAMACAO_PARAMETROS.csv. HeadClick usa Columns(ColIndex).DataField e Sort (0049A53A); ver ../15_SORTEIO_EXE/03_CONTRATOS/GRID_DISPIDS.csv. Os offsets de métodos dispinterface não são slots de interfaces duais. Delete disponível na TypeLib não resolve automaticamente cmdApagar.

O módulo ../15_SORTEIO_EXE/02_CODIGO/PROGRAMACAO/basFluxoProgramacaoRecuperado.bas contém helpers isolados, não substituição integral do formulário. Tipos de argumentos dos helpers, inicialização do objeto, guardas de teste e passagem de controles são adaptações; não há teste VB6/ADO. Validações, VBGuard, consumidor global 004DC038 e metadados DSX permanecem pendentes.
