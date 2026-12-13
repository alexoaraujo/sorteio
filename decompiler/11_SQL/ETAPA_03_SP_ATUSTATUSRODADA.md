> **Correção de 13/12/2026:** o binder VA 0x004A9530 executa SQL cliente parametrizado (adCmdText=1), não RPC. StatusRodada vem de arg_8, não é constante 2. O tipo ADO é adTinyInt (16), VT_I2; Fl_Interrompida é adInteger (3), VT_BOOL. A análise anterior abaixo é histórica e fica superada nestes pontos. Ver [consolidação](CONSOLIDACAO_BRANCHES_20261213.md).

# Etapa 3 — recuperação de `sp_AtuStatusRodada`

**Data da revisão:** 2026-12-13  
**Branch:** `decompiler`  
**Status:** contrato ADO e valores enviados pelo cliente confirmados; semântica do estado no servidor ainda não recuperada.

## 1. Evidência primária

Arquivo: `Sorteio/decompile/Sorteio.bas`  
Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`

Rotina: `Proc_14_8_4A9530`, endereço nativo `0x004A9530`.

O trecho do binder mostra três parâmetros configurados para o comando `sp_AtuStatusRodada`:

| Ordem | Nome | Origem no VB6 | Tipo ADO | Direção | Valor/semântica observável |
|---|---|---|---|---|---|
| 1 | `StatusRodada` | constante no binder | `adSmallInt` (2) | Input | literal numérico 2 |
| 2 | `Fl_Interrompida` | `arg_C` | `adBoolean` (11) | Input | argumento booleano recebido |
| 3 | `ID_Rodada` | `arg_10` | `adInteger` (3) | Input | identificador da rodada |

O inventário `docs/audit/SQL-PARAMETERS.csv` da branch `audit/sorteio-readonly-20261212` corrobora nomes, tipos, direções e associação à rotina `Proc_14_8_4A9530`.

## 2. Conclusões demonstráveis

1. O cliente envia sempre o valor numérico `2` para o parâmetro `StatusRodada` nessa rotina.
2. O cliente encaminha um Boolean recebido em `arg_C` para `Fl_Interrompida`; o binder não fixa esse valor.
3. O ID da rodada é enviado como terceiro parâmetro Input.
4. A execução é feita como stored procedure ADO; não há corpo T-SQL embutido nesse trecho.

Isso define o contrato do cliente, mas não define o significado de negócio do status 2 nem as regras de transição aceitas no servidor.

## 3. Semântica ainda não comprovada

Não é possível afirmar, sem T-SQL e sem catálogo da versão correspondente:

- se `StatusRodada = 2` significa interrompida, pausada, em andamento ou outro estado;
- se `Fl_Interrompida = 1` sempre acompanha o status 2;
- se o servidor valida combinações de status/flag;
- se a procedure também altera timestamps, venda, histórico de pausas ou outras tabelas;
- se existe trigger ou lógica adicional que altera esses campos;
- se o tipo físico de `Rodadas.Fl_Interrompida` é convertido/normalizado pelo provider e como valores NULL são tratados.

O nome dos parâmetros não substitui a definição da regra de negócio.

## 4. Transições e chamadores

O export decompilado contém uma única definição textual para `Proc_14_8_4A9530`; não há call site nominal adicional recuperado pelo texto do export. O binder prova a montagem e execução do comando, mas não fornece por si só a sequência de estados anterior/posterior. Os chamadores podem usar dispatch VB6/COM indireto e exigem análise adicional de xrefs nativas.

## 5. Evidência necessária

- corpo T-SQL de `sp_AtuStatusRodada`;
- DDL completo de `Rodadas` e triggers;
- catálogo/constraints da mesma versão;
- se o corpo estiver indisponível, captura de efeitos em cópia isolada com diferentes valores de `arg_C`, sempre usando dados sintéticos.

## 6. Conclusão da etapa 3

**Resultado: PARCIAL / SEMÂNTICA SERVER-SIDE PENDENTE.**

Contrato recuperado: `(StatusRodada=2, Fl_Interrompida=arg_C Boolean, ID_Rodada=arg_10)`. O significado funcional de 2 e a relação entre status e flag não foram demonstrados. A etapa 4 investigará as leituras e possíveis escritas em `Rodadas_Pausadas`.

## 7. Evidência complementar — atualização inline da flag

A revisão da rotina `Private Sub tmrIniSorteio_Timer() '4B8C80` encontrou, em torno de `0x004B949B`, SQL dinâmico equivalente a:

```sql
UPDATE Rodadas
SET Fl_Interrompida = -1
WHERE ID_Rodada = <ID_Rodada>
```

A atualização é executada em um ramo do timer e, mais adiante, o fluxo chama `Proc_15_36_4CDC20`. Isso demonstra um caminho adicional no cliente que grava diretamente `Fl_Interrompida=-1`, sem passar pelo binder `sp_AtuStatusRodada` nesse ponto específico.

A condição temporal completa e o significado operacional do ramo ainda precisam de análise. Não se deve concluir que esse caminho seja idêntico a `sp_InterrompeRodada` ou que seja a única forma de interrupção.

**Efeito na conclusão:** o parâmetro Boolean `Fl_Interrompida` de `sp_AtuStatusRodada` é um contrato separado; há também evidência explícita de valor `-1` gravado diretamente na coluna por SQL inline. A conversão/normalização do valor e a relação com o estado `StatusRodada=2` permanecem semânticas não comprovadas.
