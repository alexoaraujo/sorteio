# Recovery R58 — fechamento da proveniência e do padding de arg_8

Data: 2026-12-21  
Alvo: Sorteio.exe PE32 x86, chamador em 004AD5DF–004AD7B5  
Fontes primárias:
- `decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas`, `Proc_11_16_4ACC40` e `Proc_11_17_4ADD10`;
- `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_B_2.txt`, VAs 004AD631–004AD7B5;
- revisões R45–R57, usadas como contexto e não como substitutas do assembly.

## 1. Campo ADO que origina o primeiro segmento

No trecho 004AD631–004AD6E1:
1. O código obtém a coleção Fields do Recordset em `var_24`.
2. Prepara o nome literal `Cd_Franquia` como Variant BSTR.
3. Chama o membro Item da coleção Fields no slot de vtable +0x28, obtendo o objeto Field.
4. Chama o getter Value do Field no slot +0x34, escrevendo o resultado Variant em `var_44`.

O tipo numérico concreto inicialmente entregue pelo provider não é codificado como literal no PE; ele é um resultado ADO. O passo seguinte, contudo, normaliza esse Variant explicitamente.

## 2. Conversão numérica e formatação de largura quatro

A sequência 004AD722–004AD780 é decisiva:
- 004AD722–004AD726 passa `var_44` a `__vbaI4Var`.
- 004AD72C grava o Long resultante em `004DC280`.
- 004AD754 define a largura `4` em `var_B8`.
- 004AD75D aponta o Variant de entrada para `004DC280`.
- 004AD764 define o tipo `VT_I4 | VT_BYREF` (0x4003).
- 004AD76E–004AD780 chama `Proc_11_17_4ADD10`, com o Variant numérico ByRef e a largura 4.

O corpo de `Proc_11_17_4ADD10` confirma a semântica:
- duplica o BSTR literal `0000` para um Variant;
- chama `rtcStringVar` com a largura recebida, construindo a máscara de quatro zeros;
- passa o Variant numérico e a máscara a `rtcVarFromFormatVar`;
- move o resultado Variant formatado para a saída `var_44`.

Depois, 004AD793–004AD7A2 converte o Variant formatado em BSTR com `__vbaStrVarMove` e move a BSTR para `var_28`. Finalmente, 004AD7A8–004AD7B5 passa essa BSTR como `arg_8` a `Proc_11_16_4ACC40`.

## 3. Conclusão

A dúvida de R56/R57 sobre o padding está resolvida: o valor de `Cd_Franquia` não é simplesmente convertido em texto sem máscara. Ele é convertido para Long e formatado explicitamente com largura quatro antes de ser passado como `arg_8`.

Para `Cd_Franquia = 1`, a representação textual passada como `arg_8` é `0001`. A conclusão decorre do formato `0000` e da largura 4 no chamador, não de uma suposição sobre o tipo textual retornado pelo provider.

A cadeia de identificação `arg_8 + arg_C` fica, portanto, documentada como prefixo de oito caracteres `0001 + 0107` para o caso de franquia 1 e constante `0107` observado neste call-site.

## 4. Limites que permanecem

- O sufixo mês/ano de `004DC188` continua sendo obtido de `arg_10` (data SQL corrente), conforme R54.
- A data SQL histórica de cada execução precisa ser a mesma data usada para reproduzir aquela execução; uma data informada em outro momento não autentica uma tentativa antiga.
- O cálculo aritmético reconstruído permanece evidência estática. Não há observação dinâmica do BSTR de entrada/saída nem aceitação registrada pela tela original.
- Esta revisão não publica nem certifica uma senha de acesso. Não altera o binário, a regra de autorização ou o estado do banco.

## 5. Próxima prova técnica

A próxima etapa segura é fechar a equivalência dos helpers numéricos e de formatação com testes sintéticos isolados e documentar a matriz de entradas/saídas sem acionar a tela de autorização nem alterar registros. A validação do runtime original permanece bloqueada pela ausência de ambiente VB6 licenciado/isolado e de uma execução autorizada com observação de memória.

## 6. Classificação

- [CONFIRMADO ESTATICAMENTE] Campo ADO `Cd_Franquia` → Variant Value → `__vbaI4Var` → Long global.
- [CONFIRMADO ESTATICAMENTE] Largura 4 e máscara `0000` em `Proc_11_17_4ADD10`.
- [CONFIRMADO ESTATICAMENTE] Conversão do resultado formatado para BSTR antes da chamada de `Proc_11_16_4ACC40`.
- [CONFIRMADO PARA O VALOR 1] `arg_8 = "0001"`.
- [NÃO VALIDADO DINAMICAMENTE] Igualdade byte a byte com o BSTR observado em runtime.
- [NÃO CERTIFICADO] Qualquer senha final ou aceitação pelo aplicativo.
