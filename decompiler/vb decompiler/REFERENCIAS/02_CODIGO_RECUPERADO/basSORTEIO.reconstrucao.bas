Attribute VB_Name = "basSORTEIOReconstrucao"
Option Explicit

' RECONSTRUCAO FUNCIONAL DE REFERENCIA — NAO E O FONTE VB6 ORIGINAL.
'
' Base estatica:
'   Sorteio.exe / Proc_15_20_4BC830 / VA 0x004BC830.
'   O corpo nativo inicializa um array BSTR com 1..90 e aplica
'   Fisher-Yates descendente: j = Fix(i * Rnd()) + 1, i = 90..1.
'
' Importante:
'   - O array original e um estado do formulario (Me+0x90), nao um
'     parametro cuja assinatura VB6 original tenha sido recuperada.
'   - Randomize e Rnd sao chamados sem argumento explicito.
'   - O "10" mostrado em Randomize(10)/Rnd(10) no export do decompilador
'     e o VARTYPE VT_ERROR do argumento opcional omitido; nao e seed 10.
'   - Esta funcao e um helper isolado para estudo; nao foi integrada ao
'     Project.vbp e nao foi compilada nem comparada em runtime.

Private Const BOLA_MIN As Integer = 1
Private Const BOLA_MAX As Integer = 90

Public Function ReconstruirPermutacaoBolas() As Variant
    Dim bolas() As String
    Dim i As Integer
    Dim j As Integer
    Dim temp As Integer

    ReDim bolas(BOLA_MIN To BOLA_MAX)

    ' Inicializacao BSTR observada no binario: "1" ate "90".
    For i = BOLA_MIN To BOLA_MAX
        bolas(i) = CStr(i)
    Next i

    ' O binario chama rtcRandomize com argumento opcional omitido.
    Randomize

    ' Fisher-Yates descendente observado em x86.
    For i = BOLA_MAX To BOLA_MIN Step -1
        j = Fix(i * Rnd()) + BOLA_MIN

        ' O binario converte o valor temporario entre BSTR e I2.
        temp = CInt(bolas(i))
        bolas(i) = bolas(j)
        bolas(j) = CStr(temp)
    Next i

    ReconstruirPermutacaoBolas = bolas
End Function

' REVISAO DE AUDITORIA 2026-12-13 — LIMITES DO HELPER.
' O helper reproduz somente a permutacao em memoria; nao implementa o
' consumidor, ADO, persistencia, cancelamento ou finalizacao.
' O fluxo consumidor observado e Proc_15_38_4D0750: incrementa
' QtBolaSorteada, le A[QtBolaSorteada], atualiza NBolaAtual e chama
' qryBINGO/sp_SORTEIO com ID_Rodada, BolaSorteada e Fl_Cancelar.
' O DDL conhecido de BolasRodada tem Chave, ID_Rodada, BolaNum,
' BolaSorteada e Fl_Cancelada; o corpo T-SQL/writer continua ausente.
' Nao usar este helper como implementacao equivalente ou para sorteios reais.

' REVISAO COMPLEMENTAR DBBINGO-SNAPSHOT-20261213 — CONTRATO FISICO.
' BolasRodada: Chave int NOT NULL; ID_Rodada int NOT NULL;
' BolaNum tinyint NOT NULL; BolaSorteada tinyint NOT NULL;
' Fl_Cancelada int NOT NULL. O snapshot nao lista IDENTITY/DEFAULT,
' PK/FK/indice, trigger ou dados de negocio.
' Leituras conhecidas: SELECT TOP 1 por ID_Rodada, Fl_Cancelada=0 e
' BolaNum>cursor, ORDER BY BolaNum DESC; consulta por BolaSorteada e
' Fl_Cancelada=0; acompanhamento ORDER BY BolaNum.
' Essas consultas nao sao writer. O helper continua limitado ao shuffle.
' Fl_Cancelar (ADO adInteger, valor inicial Variant Boolean) nao prova
' conversao/atualizacao de Fl_Cancelada. Chave/BolaNum sem origem conhecida.
