Attribute VB_Name = "basDsxDefUseP0"
Option Explicit
' Projeção estática, sem execução SQL/COM.
Public Const DsXCommandCount As Long = 34
Public Const DsXPendingDesignerCount As Long = 23
Public Const DsXIndependentExactSqlCount As Long = 2
Public Const DsXStreamVariantProducer As Long = &H572052DD
Public Function HasExactIndependentSql(ByVal DispId As Long) As Boolean
    Select Case DispId
        Case &H509, &H513: HasExactIndependentSql = True
    End Select
End Function
Public Function IndependentSqlSite(ByVal DispId As Long) As Long
    Select Case DispId
        Case &H509: IndependentSqlSite = &H4BED17
        Case &H513: IndependentSqlSite = &H4BF26A
    End Select
End Function
' Não constitui chamada ao designer.
