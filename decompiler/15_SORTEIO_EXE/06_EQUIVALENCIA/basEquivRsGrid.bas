Attribute VB_Name = "basEquivRsGrid"
Option Explicit

Private Function ErroContagemRsGrid(ByVal N As Long) As Long
    Dim F As Variant, C As String, T As String
    On Error GoTo Falhou
    ProjetarAbreRsGrid Empty, N, True, True, F, C, T
    Exit Function
Falhou:
    ErroContagemRsGrid = Err.Number
End Function

Public Sub TestarAbreRsGrid()
    Dim F As Variant, C As String, T As String, D As Date, O As Variant
    Verificar Not RsGridDeveMoveFirst(True, True), "RG01"
    Verificar RsGridDeveMoveFirst(True, False), "RG02"
    Verificar RsGridDeveMoveFirst(False, True), "RG03"
    Verificar RsGridDeveMoveFirst(False, False), "RG04"
    Verificar TextoQuantidadeRsGrid(0) = "", "RG05"
    Verificar TextoQuantidadeRsGrid(1) = " 1 Rodada", "RG06"
    Verificar TextoQuantidadeRsGrid(2) = " 2 Rodadas", "RG07"
    Verificar TextoQuantidadeRsGrid(-1) = "-1 Rodada", "RG08"
    Verificar TextoQuantidadeRsGrid(32767) = " 32767 Rodadas", "RG09"
    Verificar TextoQuantidadeRsGrid(-32768) = "-32768 Rodada", "RG10"
    Verificar ErroContagemRsGrid(32768) = 6, "RG11"
    Verificar ErroContagemRsGrid(-32769) = 6, "RG12"
    D = DateSerial(2026, 12, 13) + TimeSerial(23, 55, 0)
    ProjetarAbreRsGrid Array(D, DateAdd("s", 419, D), DateAdd("s", 839, D), D), 4, False, False, F, C, T
    Verificar F(0) = 0, "RG13"
    Verificar F(1) = -1, "RG14"
    Verificar F(2) = 0, "RG15"
    Verificar F(3) = -1, "RG16"
    Verificar C = " 4 Rodadas", "RG17"
    Verificar InStr(T, "AddNew|CopiarCampos|Flag|Update|DataAnterior|DoEvents|MoveNext|") > 0, "RG18"
    Verificar InStr(T, "BOF|EOF|MoveFirst|RecordCount|Qt_Rodada|Caption|LimparAlias|CloseOrigem|NothingOrigem|DataSource|") > 0, "RG19"
    ProjetarAbreRsGrid Empty, 0, True, True, F, C, T
    Verificar IsEmpty(F) And C = "" And InStr(T, "MoveFirst") = 0, "RG20"
    Verificar AcaoGuardRsGrid(3) = "Raise", "RG21"
    Verificar AcaoGuardRsGrid(4) = "Resume", "RG22"
    Verificar AcaoGuardRsGrid(5) = "ResumeNext", "RG23"
    Verificar AcaoGuardRsGrid(0) = "ExitProc", "RG24"
    O = OpcoesOpenDestinoRsGrid()
    Verificar O(0) = -1 And O(1) = 4 And O(2) = -1, "RG25"
End Sub
