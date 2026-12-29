# AUD-396 — Predicado interno de IniciaRodada e relação com arg_C

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`

## Objetivo

Aprofundar o rastreamento iniciado em AUD-394/AUD-395: identificar como o primeiro argumento de `IniciaRodada` influencia a rotina e o que pode ser provado sobre o valor variável passado por `cmdPlay_Click`.

## Evidência estática recuperada

Fonte de análise: `decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/REVISAO_PREDICADOS_ADO_IIDS.md`, seção “var_148 de IniciaRodada”, confrontada com `REVISAO_CICLO_METADADOS.md` e `basEstadoFormularioRecuperado.bas`.

No corpo de `IniciaRodada`:

- `004BAC0E` chama o binder de consulta `004AC310`, identificado como `rsInfoRodadaAtual`.
- `004BAC28..004BAC38` aplica NOT ao WORD recebido por `arg_C` e guarda o resultado como Variant Boolean.
- `004BAC42..004BAC4E` lê o ID da rodada corrente a partir de `Me+0x70`.
- `004BAC6B`, `004BAD0B` e `004BAD68` percorrem Fields / Item("ID_Rodada") / Value do resultado da consulta.
- `004BADBF`, `004BADCD` e `004BADD4` executam a comparação, AND Variant e coerção booleana.
- O valor final é guardado em `var_148`.

A expressão lógica recuperada para o caminho normal é:

```text
var_148 = (Not arg_C) And
          (rsInfoRodadaAtual.Fields("ID_Rodada").Value = Me.ID_Rodada)
```

A expressão preserva o uso de Variant Boolean e a combinação por AND observados. Não deve ser substituída por avaliação de curto-circuito sem validar as coerções e os casos Null do VB6.

O fluxo documentado indica que `var_148 <> 0` segue para `004BAE5E`; `var_148 = 0` desvia para `004BB214`. O ramo de falha explícita zera a saída Word em `004BAE20`, conforme AUD-394.

## Cruzamento com os callsites

| Callsite | Valor passado em arg_C | Efeito direto da expressão |
|---|---|---|
| `004B35C3` em `cmdPlay_Click` | endereço de `var_24` | depende de `var_24` e da igualdade entre IDs |
| `004B959A` em `tmrIniSorteio_Timer` | zero | o operando `Not arg_C` é verdadeiro; resta a igualdade entre IDs |
| `004B9F7B` em `tmrSorteio_Timer` | zero | mesma expressão interna; o caller não testa localmente a saída |
| `004D348C` em `FinalizarRodada` | zero | mesma expressão interna; saída não-zero habilita a continuação local |

Assim, agora é possível afirmar que `arg_C` não é ignorado: ele participa de um predicado que também depende da igualdade entre o ID retornado por `rsInfoRodadaAtual` e o ID mantido em `Me+0x70`.

## Limite sobre var_24

A documentação de `cmdPlay_Click` estabelece que `var_24` distingue os caminhos de diálogo e é passado por referência em `004B35C3`. Contudo, os artefatos lidos nesta etapa não contêm a sequência completa e independente de atribuições a `var_24` nos dois ramos de diálogo. Portanto:

- não atribuir a `var_24` o nome “confirmado”, “autorizado”, “interrompido” ou equivalente;
- não afirmar qual resposta do diálogo produz zero ou não-zero em `var_24`;
- não equiparar `var_24` aos argumentos `arg_C` de outros procedimentos;
- a única conclusão segura é que seu WORD participa de `Not arg_C` no predicado acima.

## Impacto para C# e Python

A reconstrução de `IniciaRodada` deve modelar separadamente:
1. o WORD de entrada por referência;
2. o ID da rodada corrente no formulário;
3. o ID retornado pela consulta de rodada atual;
4. a comparação de igualdade;
5. o AND/Variant Boolean e sua coerção VB6;
6. a saída Word por referência e os caminhos de sucesso/falha/saída antecipada.

Não se deve reduzir a operação a “iniciar se confirmado”. A regra observada é um predicado composto, e a semântica de negócio do parâmetro ainda depende da proveniência do valor no caller.

## Próxima investigação

Recuperar o disassembly completo do bloco `004B3250..004B3598` de `cmdPlay_Click`, incluindo todas as gravações em `var_24`, e cruzar os destinos de cada ramo com as chamadas de diálogo. A finalidade é provar a relação entre as respostas e o WORD efetivamente transmitido, sem inferir nomes de negócio.

## Segurança e limites

Análise estática de artefatos existentes. Nenhum executável, DLL/OCX ou runtime foi iniciado. Nenhum banco foi conectado e nenhum SQL foi executado. Sem alterações em `main`, merge ou promoção.
