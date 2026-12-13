Attribute VB_Name = "basEquivRotinasBingo"
Option Explicit

Public Sub TestarRotinasBingo()
    Dim I As Integer, L As Long, V As Variant, U As String, D As Date
    Dim R As clsAdoRecordsetMock, F As clsAdoFieldsMock
    Dim B As Boolean, N As Long, K As String
    V = BingoPlanoConexao(" ", "", "", "", "")
    Verificar V(0) And V(1) And V(2) And V(3) And V(4), "00485DD0_EMPTY"
    V = BingoPlanoConexao("APP", "u", "s", "d", "fixture")
    Verificar Not V(0) And Not V(1) And Not V(2) And Not V(3) And Not V(4), "00485DD0_SET"
    V = BingoPlanoConexao(" ", " ", " ", " ", " ")
    Verificar V(0) And Not V(1) And Not V(2) And Not V(3) And Not V(4), "00485DD0_TRIM"
    I = 0
    Verificar DescJogadaRecuperada(I) = "Proces. Pr" & ChrW(&HE9) & "-Venda", "00486EA0_0"
    I = 1
    Verificar DescJogadaRecuperada(I) = "Em Venda", "00486EA0_1"
    I = 10
    Verificar DescJogadaRecuperada(I) = "Quina" And I = 10, "00486EA0_10"
    I = 11
    Verificar DescJogadaRecuperada(I) = "Loto", "00486EA0_11"
    I = 254
    Verificar DescJogadaRecuperada(I) = "Cancel.", "00486EA0_254"
    I = 255
    Verificar DescJogadaRecuperada(I) = "Encerrada", "00486EA0_255"
    I = -1
    Verificar Len(DescJogadaRecuperada(I)) = 0, "00486EA0_UNKNOWN"
    L = 0
    Verificar DescTipoRodadaRecuperada(L) = "Teste", "004872C0_0"
    L = 1
    Verificar DescTipoRodadaRecuperada(L) = "Especial", "004872C0_1"
    L = 2
    Verificar DescTipoRodadaRecuperada(L) = "Padr" & ChrW(&HE3) & "o", "004872C0_2"
    L = 3
    Verificar DescTipoRodadaRecuperada(L) = "Pr" & ChrW(&HEA) & "mio Garantido", "004872C0_3"
    L = 4
    Verificar DescTipoRodadaRecuperada(L) = "Especial (Pr" & ChrW(&HEA) & "mio Garantido)" And L = 4, "004872C0_4"
    L = -1
    Verificar Len(DescTipoRodadaRecuperada(L)) = 0, "004872C0_NEG"
    L = 5
    Verificar Len(DescTipoRodadaRecuperada(L)) = 0, "004872C0_HIGH"
    Set R = New clsAdoRecordsetMock
    R.Open "fixture"
    U = "sentinel": D = DateSerial(2020, 1, 1)
    B = RodadaEmPausaRecorte(R, U, D)
    Verificar Not B And U = "sentinel" And D = DateSerial(2020, 1, 1), "00487650_EOF"
    Set R = New clsAdoRecordsetMock
    Set F = New clsAdoFieldsMock
    F.Adicionar "UsuPausa", "fixture-user"
    F.Adicionar "Dt_Pausa", DateSerial(2026, 1, 2)
    R.AdicionarLinha F
    R.Open "fixture"
    B = RodadaEmPausaRecorte(R, U, D)
    Verificar B And U = "fixture-user", "00487650_USER"
    Verificar D = DateSerial(2026, 1, 2), "00487650_DATE"
    Set R = New clsAdoRecordsetMock
    Set F = New clsAdoFieldsMock
    F.Adicionar "UsuPausa", "partial"
    F.Adicionar "Dt_Pausa", Null
    R.AdicionarLinha F
    R.Open "fixture"
    On Error Resume Next
    Err.Clear
    B = RodadaEmPausaRecorte(R, U, D)
    N = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar N = 94 And U = "partial" And D = DateSerial(2026, 1, 2), "00487650_PARTIAL"
    K = "a"
    Verificar VBGuardConsultaNativaRecorte("A=1;a=2", K) = "2", "004D96F0_NATIVE"
    Verificar Len(VBGuardConsultaNativaRecorte("", K)) = 0, "004D96F0_EMPTY"
End Sub
