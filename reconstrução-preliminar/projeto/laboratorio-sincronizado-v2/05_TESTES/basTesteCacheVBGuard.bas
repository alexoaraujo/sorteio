Attribute VB_Name = "basTesteCacheVBGuard"
Option Explicit

' Testes offline nao executados em VB6 nesta revisao.
Public Sub TestarCacheVBGuardEventos()
    Dim C As CacheADORecuperado
    Dim Acao As Long, B As Integer, M As String, T As String, S As Long
    Debug.Assert ContratoCacheADO("004A11E0", C)
    Debug.Assert C.CommandOffset = 8 And C.RecordsetOffset = -1
    Debug.Assert C.PrimeiroVA = C.SegundoVA
    Debug.Assert ContratoCacheADO("004A7BA0", C)
    Debug.Assert C.CommandOffset = &H58 And C.RecordsetOffset = &H5C
    Debug.Assert C.CursorLocation = 3 And C.CursorType = 1 And C.LockType = 1
    Debug.Assert C.PreparedObservado
    Debug.Assert ContratoCacheADO("004A1DE0", C)
    Debug.Assert C.RecordsetOffset = &H24 And C.CommandOffset = -1
    Debug.Assert Not C.PreparedObservado
    RegistrarAcaoVBGuard 0, Acao
    Debug.Assert RetornoVBGuard(Acao) = 3
    RegistrarAcaoVBGuard 2, Acao
    Debug.Assert RetornoVBGuard(Acao) = 4
    RegistrarAcaoVBGuard 1, Acao
    Debug.Assert RetornoVBGuard(Acao) = 5
    RegistrarAcaoVBGuard 9, Acao
    Debug.Assert Acao = 5
    Debug.Assert Not DeveSincronizarBookmark(True, True)
    Debug.Assert DeveSincronizarBookmark(True, False)
    Debug.Assert DeveSincronizarBookmark(False, True)
    Debug.Assert DeveSincronizarBookmark(False, False)
    Debug.Assert Not DecisaoVerVenda(-1, B, M, T, S)
    Debug.Assert B = 2 And S = 0
    Debug.Assert Not DecisaoVerVenda(10, B, M, T, S)
    Debug.Assert B = 2
    Debug.Assert DecisaoVerVenda(9, B, M, T, S)
    Debug.Assert S = &H76C And B = 0
End Sub
