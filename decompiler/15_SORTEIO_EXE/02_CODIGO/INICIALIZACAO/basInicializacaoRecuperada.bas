Attribute VB_Name = "basInicializacaoRecuperada"
Option Explicit

' Recorte de Main, VA 004ACC40, para dados sinteticos.
' RS deve ser mock de recordset ja populado com franquias ativas,
' em ordem Cd_Franquia. Nao abre conexao e nao inicia formulario.
' Estado e mensagens adaptados; nao reproduz End nem o handler de erro.
Public Function CarregarEstadoInicial(ByVal DataServidor As Date, ByVal RS As Object, _
    ByRef DataGlobal As Date, ByRef CodigoFranquia As Long, _
    ByRef Diagnostico As String) As Boolean
    DataGlobal = DataServidor ' 004ACF65 / 004ACF6A
    Diagnostico = vbNullString
    If RS.EOF Then ' 004AD2DD / 004AD324
        Diagnostico = "Parametros da Franquia nao encontrados."
        Exit Function
    End If
    If RS.RecordCount > 1 Then ' 004AD3F1 / 004AD42F
        RS.Find "Fl_Matriz = -1", 0, 1 ' 004AD47A..004AD47E
        If RS.EOF Then ' 004AD52E
            Diagnostico = "Parametros da Franqueadora nao encontrados."
            Exit Function
        End If
    End If
    CodigoFranquia = CLng(RS.Fields("Cd_Franquia").Value) ' 004AD726 / 004AD72C
    CarregarEstadoInicial = True
End Function
