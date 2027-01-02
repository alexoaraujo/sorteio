# AUD-962 - Proc_15_37: construcao do objeto e limite do rastreamento de VerRodadaJogoValido

Data: 2027-01-02  
Branch: reconstruction/vb6-source-parser-20261230  
Base analisada: Sorteio/decompile/Sorteio.bas (listing decompilado versionado)  
Status: evidencia estatica adicional; identidade da classe COM e fluxo de validacao ainda nao confirmados.

## 1. Escopo e metodo

Auditoria complementar a AUD-960 e AUD-961. Foram pesquisadas as ocorrencias de `0041A6ECh`, `VerRodadaJogoValido`, `Proc_15_37_4CFD50` e `Proc_15_36_4CDC20` no listing completo versionado. As conclusoes abaixo sao limitadas ao texto do listing e nao equivalem a disassembly independente, execucao ou fonte VB6 original.

## 2. Construcao via __vbaNew

Em `Proc_15_37_4CFD50`:
- `004CFDC6`: chamada a `__vbaNew(0041A6ECh, ...)`;
- `004CFDE9`: o resultado e atribuido a `var_E4`.

O mesmo endereço `0041A6ECh` aparece em 45 ocorrencias no listing global, distribuido por rotinas de diferentes objetos e modulos. Entre os exemplos estao `Proc_6_3_488BC0`, `Proc_10_16_49BB10`, `Proc_13_0_4A1DE0` e diversas rotinas `Proc_15_*`.

Isso confirma que o endereço e um alvo de construcao recorrente no listing, mas nao identifica sozinho a classe/interface COM instanciada. Nao foi encontrada neste listing uma declaracao simbólica que permita converter `0041A6EC` em ProgID, CLSID, IID ou nome de classe. Portanto, nao rotular `var_E4` como ADODB.Command, Recordset ou outro tipo especifico sem correlacao externa (dados PE/TypeLib/imports/metadata).

## 3. Sequencia de operacoes em Proc_15_37

O listing mostra a seguinte sequencia estrutural:
- prepara referencia `&H4DC0A8` e argumento de tamanho 9;
- chamadas vtable em `004CFE7B` (+0x2C), `004CFED4` (+0xF0), `004CFF33` (+0x4C) e `004CFF8C` (+0x5C);
- construcao de texto em `004CFFDF/004CFFEA`: `SELECT StatusRodada FROM Rodadas WHERE ID_Rodada = ...`, concatenando `arg_C`;
- chamadas adicionais em `004D0012` (+0x70), `004D0108` (+0xA0), `004D0196` (+0x2C), `004D01FA` (+0x54), `004D029A` (+0x28) e `004D02F7` (+0x34);
- prepara o nome de campo `StatusRodada` em `004D0244`;
- o pseudocodigo mostra `Var_Ret_1 = CLng(9)` em `004D033C`.

Os offsets sao mantidos como offsets. Sem IID do receptor por callsite, nao e seguro atribuir nomes ADO aos membros. A presenca de `CLng(9)` no pseudocodigo nao prova que 9 seja um estado aceito, constante de negocio ou valor efetivamente retornado em todas as execucoes; e necessario reconstruir os ramos e os dados de entrada.

## 4. VerRodadaJogoValido: o que foi e nao foi localizado

A string `VerRodadaJogoValido` ocorre uma vez no listing, em `004D04A2`, seguida por `frmSorteioRandomico` e por chamadas a `Proc_004D89D0` em `004D04BE`, `004D04C3`, `004D04E2` e `004D04EF`.

No material pesquisado, nao ha uma declaracao/procedure cujo cabecalho seja `VerRodadaJogoValido`, nem uma chamada direta com esse nome. O padrao local e compativel com preparacao de contexto/nome de rotina no caminho de tratamento de erro; nao prova invocacao de um helper de validacao. Assim, a hipotese de que `VerRodadaJogoValido` seja uma funcao executada neste ponto permanece NAO CONFIRMADA.

A mesma regiao prepara a mensagem `Rodada não Iniciada ou Terminada !!!` em `004D03E4` e uma chamada MsgBox em `004D041C`. O texto e a mensagem estao comprovados lexicalmente; a condicao de negocio que leva ao ramo nao pode ser reconstruida a partir dos campos vazios `If Then` do pseudocodigo.

## 5. Relacao com AUD-960

AUD-960 localizou a chamada a `Proc_15_37_4CFD50` em `004CDF31`, no ramo de `Proc_15_36_4CDC20` precedido pelo teste `var_2C = 0`. A funcao `AchaJogoRodadaAtual` e chamada em `004CDE96`, e seu resultado e envolvido por `Not` em `004CDEE0` e `CBool` em `004CDEED`. O listing nao demonstra que esse Boolean seja o valor testado em `004CDF06`: o teste textual e de `var_2C`. Nao estabelecer causalidade direta entre o retorno de AchaJogoRodadaAtual e a chamada de Proc_15_37 sem recuperar o def-use nativo de registradores/temporarios.

## 6. Proximos passos verificaveis

1. Inspecionar no PE original o endereço `0041A6EC`: bytes, xrefs, rotina de construcao, referencias a TypeInfo/CLSID e chamadas de inicializacao.
2. Reconciliar os callsites de `__vbaNew(0041A6EC)` com os receptores dos vtable calls e IIDs capturados no AUD-958.
3. Recuperar o assembly de `004CFD50` e o frame de `004CDC20`, principalmente a origem e o tipo do argumento `eax+70h`.
4. Verificar se `VerRodadaJogoValido` existe em outros artefatos (FRX/FRM/VBP, exports, resources ou outros listings), sem assumir que a string de contexto seja uma chamada.
5. Resolver os ramos em `004D0364`–`004D044D` e o significado de `CLng(9)` com instrucoes nativas e referencias de dados.

## 7. Resultado

AUD-962 adiciona um limite importante: `0041A6EC` e um alvo de construcao recorrente, mas a classe permanece desconhecida; `VerRodadaJogoValido` aparece como string de contexto, nao como chamada comprovada; e os valores/condicoes de `StatusRodada` continuam sem decodificacao suficiente. Nenhuma aplicacao ou base de dados foi executada ou modificada.
