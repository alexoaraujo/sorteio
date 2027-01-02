# AUD-960 - Cadeia chamadora de AchaJogoRodadaAtual e consumo do Boolean

Data: 2027-01-02  
Status: confirmado estaticamente no listing versionado `Sorteio/decompile/Sorteio.bas`; a semantica de alguns ramos/slots permanece aberta.

## 1. Objetivo

Determinar quem chama `AchaJogoRodadaAtual`, em qual contexto do fluxo e como o valor retornado e consumido. A analise nao executa o binario, COM ou SQL.

## 2. Cadeia direta de chamadas

A busca no arquivo `Sorteio/decompile/Sorteio.bas` encontrou uma unica ocorrencia de chamada direta, alem da declaracao da funcao:

| Ordem | Procedimento | VA | Evidencia |
|---:|---|---:|---|
| 1 | `Private Sub tmrIniSorteio_Timer()` | `004B97B2` | chama `Proc_15_36_4CDC20(Me, ...)` |
| 2 | `Proc_15_36_4CDC20` | `004CDE96` | chama `AchaJogoRodadaAtual(Me)` |
| 3 | `AchaJogoRodadaAtual` | `004CE2B0` | declaracao da funcao analisada em AUD-959 |

A unica chamada direta de `Proc_15_36_4CDC20` no listing versionado ocorre em `tmrIniSorteio_Timer`. A unica chamada direta de `AchaJogoRodadaAtual` ocorre em `Proc_15_36_4CDC20`. Estas contagens sao limitadas ao arquivo pesquisado e a referencias lexicais explicitas.

## 3. Contexto do chamador superior

Em `tmrIniSorteio_Timer`, a chamada a `Proc_15_36_4CDC20` ocorre depois de:

- desabilitar `tmrIniSorteio` (`004B95FE`);
- executar `Proc_004A3230` (`004B9771`);
- chamar `Proc_15_35_4CD2C0` (`004B9786`);
- chamar `Proc_15_45_4D64C0` (`004B979C`).

O argumento textual construido para `Proc_15_36_4CDC20` contem:

```sql
UPDATE Rodadas
SET Fl_Interrompida = -1
WHERE ID_Rodada = ...
```

O valor do identificador e concatenado a partir de `ecx+70h`/valor associado a `var_48` no pseudocodigo decompilado. A instrucao e evidencia do texto SQL construido e passado, nao prova de que o comando tenha sido executado com sucesso nem de que a semantica do campo tenha sido interpretada corretamente.

Depois da chamada a `Proc_15_36_4CDC20`, o chamador habilita `tmrSorteio` em `004B97F0`. A sequencia e registrada sem inferir o significado de negocio do campo `Fl_Interrompida` ou do timer.

## 4. Consumo do retorno de AchaJogoRodadaAtual

Em `Proc_15_36_4CDC20`:

- `004CDE96`: `var_40 = AchaJogoRodadaAtual(Me)`.
- `004CDEE0`: ocorre uma chamada `Not` cujos argumentos incluem `var_40`.
- `004CDEED`: o resultado da expressao e normalizado por `CBool` e atribuido a `var_BC`.
- `004CDF06`: o fluxo testa `var_2C = 0`.
- `004CDF31`: em um ramo desse teste, chama `Proc_15_37_4CFD50(Me, eax+70h)`.

A funcao AUD-959 retorna um Boolean Variant. O chamador inverte o valor e converte a expressao para Boolean. Entretanto, o teste explicito imediatamente seguinte e sobre `var_2C`, nao sobre `var_BC`. Com a evidencia atual, nao e correto afirmar que o Boolean retornado por `AchaJogoRodadaAtual` seja, sozinho, a condicao que seleciona a chamada a `Proc_15_37_4CFD50`. A relacao entre os valores precisa de def-use nativo e confirmacao do frame/registradores.

## 5. Implicacoes para AUD-959

1. `AchaJogoRodadaAtual` e chamado no contexto do timer `tmrIniSorteio_Timer`, por meio de `Proc_15_36_4CDC20`.
2. O argumento passado e `Me`, consistente com a utilizacao do objeto do formulario como `arg_8` na funcao.
3. O fluxo que chega ao chamador superior inclui construcao de SQL para `Fl_Interrompida`; nao confundir esse SQL com os tres comandos DSX documentados em AUD-959.
4. O consumo do Boolean e parcialmente observado, mas a condicao de ramo permanece nao provada.
5. Os offsets `arg_8+0x310` e `arg_8+0x334` seguem sem membro COM identificado. A evidencia de que `arg_8=Me` ajuda a delimitar o receptor, mas nao nomeia os slots.

## 6. Proximas etapas

- Fazer def-use nativo do retorno em `004CDE96`, incluindo a chamada `Not`, o destino `var_BC` e o teste `var_2C`.
- Examinar os callsites `+0x310/+0x334` com os registradores e o objeto-receptor imediatamente antes/depois, buscando outros usos do mesmo campo de objeto.
- Seguir `Proc_15_37_4CFD50` e identificar se a rotina consulta `StatusRodada` e como o resultado afeta a apresentacao/estado.
- Manter separados o SQL textual passado ao procedimento e os comandos DSX ADO de AUD-959.

## 7. Limites

A fonte utilizada e pseudocodigo/listing decompilado, nao o codigo-fonte VB6 original. Nao houve execucao do aplicativo, ActiveX/COM, SQL ou banco de dados. Os nomes `Proc_15_*` sao identificadores do listing, nao nomes de origem VB6 recuperados.

## Correction by AUD-963 (2027-01-02)

Instruction-level def-use shows that the branch before form method slot `+0x7A4` is driven by `var_BC`, not `var_2C`. `var_BC` is the Boolean result of `__vbaBoolVarNull(__vbaVarNot(var_40))`, with `var_40` holding the Variant returned by the form method at `+0x710` (AchaJogoRodadaAtual). `var_BC==0` enters the branch that calls `+0x7A4`; nonzero skips it. `var_2C` is a separate object local used later as receiver for a `+0x7C` call. See AUD-963 for the full def-use and caller argument provenance.
