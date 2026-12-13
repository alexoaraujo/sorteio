# INICIALIZACAO — reconstrução incremental por VA

Export de referência: [qryBINGO.bas](https://github.com/alexoaraujo/sorteio/blob/decompiler/decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas) (blob 9611d8c76bc6657c6c6f2aab93a6e7615ff6b147). 1 entradas. O bloco abaixo é um índice analítico de chamadas e efeitos, não a tradução integral, não uma sequência executável e não prova de CFG. Chamadas em ramos distintos aparecem na ordem do endereço. Slots COM sem receptor resolvido são candidatos apenas. Os endereços estão nos mapas PE verificados da etapa anterior. Nenhum código de produção executado.

## 004ACC40 — Main

Export: `Proc_11_16_4ACC40`, linha 18270; próxima entrada conhecida 4ADD10; 1028 labels no intervalo.

Main: 004ACCF7 chama inicialização 00485DD0; configura provider SQLOLEDB; falha de conexão notifica e encerra; 004ACF65 lê data do servidor -> global 004DC284; consulta CadFranquia ativos; condição de matriz; guarda Cd_Franquia em 004DC280; chama versão 00483880 em 004AD874. Fluxos posteriores e objetos globais pendentes. Nenhum dado de conexão reproduzido.

Contexto de erro: 004ADA8C / 004ADA9A. Identificação pelo contexto, não pelo nome do export.

```text
004ACCF7  call 00485DD0h
004ACF65  call 004A1DE0h
004AD780  call 004ADD10h
004AD7B5  call 00489B40h
004AD874  call 00483880h
004ADAB0  call 004D89D0h
; runtime sem operações de limpeza (amostras até 36)
004ACC8E  call [004010F8h] ; __vbaOnError
004ACE9C  call [00401270h] ; rtcBeep
004ACF1A  call [004010F4h] ; rtcMsgBox
004ACF42  call [00401048h] ; __vbaEnd
004ACF7C  call [004011ECh] ; __vbaNew
004AD331  call [00401270h] ; rtcBeep
004AD3AF  call [004010F4h] ; rtcMsgBox
004AD53B  call [00401270h] ; rtcBeep
004AD5B9  call [004010F4h] ; rtcMsgBox
004AD726  call [004012E8h] ; __vbaI4Var
004AD838  call [0040135Ch] ; __vbaCastObj
004ADB0E  call [004012DCh] ; rtcErrObj
004ADB5D  call [004012DCh] ; rtcErrObj
004ADC6B  call [0040107Ch] ; __vbaResume
004ADC7C  call [0040107Ch] ; __vbaResume
004ADC82  call [004010E0h] ; __vbaExitProc
; slots observados, primeira VA e contagem (não resolve receptor)
+00000084  004ACD17  n=1
+00000024  004ACD7B  n=1
+00000050  004ACDE3  n=3
+00000088  004ACE41  n=1
+0000002C  004AD025  n=1
+000000F0  004AD07E  n=1
+0000004C  004AD0DD  n=1
+0000005C  004AD136  n=1
+00000070  004AD192  n=1
+000000A0  004AD269  n=1
+00000068  004AD3F1  n=1
+0000010C  004AD48C  n=1
+00000054  004AD5F3  n=1
+00000028  004AD684  n=1
+00000034  004AD6E1  n=1
+00000080  004AD7E6  n=1
+0000000C  004AD922  n=1
+000002B0  004ADA39  n=1
+0000001C  004ADB8A  n=1
+00000044  004ADBF1  n=1
; referências a strings (endereços apenas; sem valores de configuração)
004ACD03  push 0041DEB0h
004ACEC5  mov var_8C, 0041F3D0h
004ACEE8  mov var_7C, 0041F388h
004AD17E  push 0041F3F8h
004AD35A  mov var_8C, 0041F4D4h
004AD37D  mov var_7C, 0041F480h
004AD47E  push 0041F4ECh
004AD564  mov var_8C, 0041F4D4h
004AD587  mov var_7C, 0041F510h
004AD63A  mov var_7C, 0041C224h
004AD785  mov edx, 0041EFC0h
004AD850  mov edx, 0041EA0Ch
004AD85E  mov edx, 0041D390h
004ADA8C  mov edx, 0041F378h
004ADA9A  mov edx, 0041854Ch
```


## Recorte de seleção da franquia

004AD2DD: Recordset +50 com retorno Word (EOF); se verdadeiro, notificação de ausência de franquia. 004AD3F1: +68 com retorno Long (RecordCount); 004AD42F/004AD436 só procuram matriz se contagem >1. 004AD47A–004AD47E: parâmetros SearchDirection=1, SkipRecords=0, Criteria="Fl_Matriz = -1", Start Missing, interpretados como Find. 004AD52E testa EOF novamente. 004AD726 converte Cd_Franquia a Long e 004AD72C grava global. [basInicializacaoRecuperada.bas](basInicializacaoRecuperada.bas) isola este recorte, com RS de teste e data fornecida. Erros e encerramento do Main não foram traduzidos. Não executa login, controle de versão nem conexão.


## VBGlobal e versão do aplicativo

O método de Main em 004AD922 chama `VBGlobal.Load` (IID FCFB3D22-A0FA-1068-A738-08002B3371B5, slot +0C). Em Form_Load, três chamadas `VBGlobal.get_App` (+14) são seguidas por `App.Major` (+B8), `App.Minor` (+C0) e `App.Revision` (+C8), nos endereços 004B5090/50F0, 004B5187/51E7 e 004B527E/52DE. Isto comprova a leitura da versão do projeto pelo objeto App. Os dois calls com IID 0104BAD2… em Form_Load (+50 e +54) ainda pertencem a uma interface sem identificação; não os atribuir ao DataEnvironment sem TypeLib.
