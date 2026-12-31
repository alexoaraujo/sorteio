# AUD-774 — Ramo EOF falso e atualização de programação existente — 2026-12-31

## Objetivo

Completar a leitura de controle de fluxo de `cmdProcessar_UnknownEvent_9` (`00494DD0`), distinguindo o ramo em que o filtro não encontra registro (`EOF=True`) do ramo em que já existe registro (`EOF=False`).

## Fonte primária

- `decompiler/02_CODIGO_RECUPERADO/frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- Procedimento: `cmdProcessar_UnknownEvent_9`, linhas 1219–2959 do export.
- Callsite de EOF: `004953CC), slot Recordset15 +50h.
- Callsite AddNew: `004954B8), slot +78h.
- Callsite Collect: `004957CD) e sequência de setters em +100h.
- Callsite Update: `00496286), slot +ACh.

## Fluxo de decisão

Depois de aplicar `Recordset.Filter` pela coluna `Data`, o código consulta `Recordset.EOF` e testa o resultado:

- `0049540D`: lê o valor Boolean retornado.
- `00495414`: testa o valor.
- `00495416`: `jz 00495729`.

Portanto:
- EOF diferente de zero (True): segue pelo bloco `0049541C–00495726`, chama AddNew e executa atualizações auxiliares da interface.
- EOF igual a zero (False): salta diretamente para `00495729`, não chama AddNew e não executa aquele bloco auxiliar da interface.

## O que o ramo EOF=True faz

O ramo sem registro:
1. prepara os argumentos opcionais Missing;
2. chama `Recordset15.AddNew` em `004954B8`;
3. incrementa o campo do formulário em `Me+3Ah`;
4. atualiza o texto de um controle de interface com o número seguido de `" Rodada"`;
5. escolhe uma das duas mensagens conforme o contador:
   - contador maior que 1: usa a mensagem/identificador de recurso associado ao plural;
   - contador igual a 1: usa a forma singular;
6. chama o setter do controle de interface em `0049568B`.

Essa parte atualiza a apresentação/contador quando um registro novo é criado. O nome lógico do controle ainda deve ser confirmado por descriptor; o offset do campo do formulário não é convertido em nome por inferência.

## O que acontece no ramo EOF=False

O ramo EOF=False salta o AddNew e a atualização auxiliar da interface, mas converge em `00495729`, imediatamente antes da atribuição de `Collect("data")`.

Assim, o código continua a:
1. atribuir `data` ao Recordset filtrado;
2. atribuir os demais dez campos;
3. chamar `Recordset15.Update` em `00496286);
4. prosseguir para a lógica posterior do procedimento.

Conclusão estática: quando o filtro encontra um registro, o procedimento atualiza esse registro existente, sem inserir outro via AddNew. Quando não encontra, cria um novo e depois preenche os mesmos campos.

## Pseudocódigo reconciliado

```text
recordset.Filter = "Data = " + fSQL(instante)

if recordset.EOF:
    recordset.AddNew()
    contador_formulario += 1
    atualizar_rotulo_de_rodada(contador_formulario)

recordset.Collect("data") = instante
recordset.Collect("Vl_Cartela") = valor(txtVl_Cartela)
recordset.Collect("Vl_Serie") = valor(txtVl_Serie)
recordset.Collect("Vl_Linha") = valor(txtVl_Linha)
recordset.Collect("Vl_Bingo") = valor(txtVl_Bingo)
recordset.Collect("Qt_BolaMaxima") = valor(txtQt_BolaMaxima)
recordset.Collect("TipoSerie") = valor(cboTipoSerie)
recordset.Collect("Qt_CartJogador") = valor(txtQt_CartJogador)
recordset.Collect("TipoRodada") = valor(cboTipoRodada)
recordset.Collect("Fl_HabilitarPreVenda") = True
recordset.Collect("Situacao") = 0
recordset.Update()
```

Este pseudocódigo é uma síntese estática. Não é código VB6 recuperado literalmente.

## Limites e pontos em aberto

- O filtro por igualdade em `Data` não prova unicidade; a análise não encontrou prova de índice único neste passo.
- O comportamento do Recordset quando o filtro retorna mais de uma linha depende do cursor/provedor e não foi testado.
- A atualização do registro existente é inferida pela sequência Filter → EOF=False → Collect → Update, não por observação de runtime.
- O contador em `Me+3Ah` só é incrementado no ramo EOF=True. Não foi estabelecido que represente o número total persistido de linhas.
- O controle de interface que recebe o rótulo `" Rodada"` permanece pendente de resolução nominal.
- Tratamento de erros, transação e confirmação de persistência continuam não verificados.

## Próximas ações

1. Resolver o controle associado ao getter/setter de interface do ramo AddNew usando descriptor/ControlInfo, não apenas offset.
2. Identificar o membro late-bound de cada controle que alimenta Collect.
3. Verificar se o schema possui índice/constraint sobre `Data` e registrar separadamente o que é DDL versus comportamento.
4. Continuar o rastreio dos efeitos posteriores a Update, Filter e Sort.

## Salvaguardas

Nenhum Recordset foi instanciado ou alterado. Nenhum banco foi acessado, nenhum SQL foi executado e nenhum binário/COM/typelib foi carregado.
