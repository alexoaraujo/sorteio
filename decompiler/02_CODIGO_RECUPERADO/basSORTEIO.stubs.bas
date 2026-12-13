' Nomes recuperados de strings/contextos do Sorteio.exe.
' Stubs documentais: NAO sao o fonte VB6 original nem reconstituem
' assinaturas completas. Este arquivo nao esta listado no Project.vbp.
Option Explicit

Public Sub SortearTodasBolas()
    ' "SortearTodasBolas" e recuperado como contexto de erro no VDD;
    ' o corpo nativo associado e Proc_15_20_4BC830 (VA 0x004BC830).
    '
    ' Evidencia x86 (alta confianca):
    '   1. Inicializa o array BSTR em Me+0x90 com os textos "1".."90".
    '   2. Chama rtcRandomize sem argumento explicito.
    '   3. Para i=90 ate 1, calcula j=Fix(i*Rnd())+1.
    '   4. Troca A[i] com A[j] (Fisher-Yates descendente).
    '
    ' O export que mostra Randomize(10)/Rnd(10) exibe VT_ERROR (10) e
    ' DISP_E_PARAMNOTFOUND: nao existe seed literal 10 demonstrada.
    ' A implementacao funcional de referencia esta em
    ' basSORTEIO.reconstrucao.bas; nao e o corpo original.
End Sub

Public Sub SortearBola()
    ' Contexto de erro associado a Proc_15_38_4D0750 (VA 0x004D0750).
    ' Evidencia x86:
    '   - incrementa QtBolaSorteada em Me+0x9C;
    '   - le A[QtBolaSorteada] do array em Me+0x90;
    '   - grava o BSTR em NBolaAtual em Me+0xA0;
    '   - converte NBolaAtual para UI1 e chama o binder em 0x004D13CF.
    '
    ' O destino do call e Proc_11_0_49EF10 / qryBINGO, cujo CommandText
    ' e "sp_SORTEIO". Fl_Cancelar recebe zero no caminho normal observado.
    ' O corpo completo de SortearBola em VB6 e sua assinatura original
    ' continuam nao recuperados.
End Sub

Public Sub SortearBolaOLD()
    ' Apenas contexto de erro/string observado; nao prova um corpo ativo.
    ' sp_BolaSorteada e rsqryVerBolaSorteada continuam referencias binarias
    ' sem call site confirmado neste fluxo.
End Sub

Public Sub IniciaRodada()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub ProcessaPreReserva()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub CalcValores()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub FinalizarVenda()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub IniciarJogo()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub AchaJogoRodadaAtual()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub FinalizarRodada()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub AtuInfoRodada()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub
