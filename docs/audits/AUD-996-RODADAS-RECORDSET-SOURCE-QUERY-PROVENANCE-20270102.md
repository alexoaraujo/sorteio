# AUD-996 - origem das consultas Recordset e dos operandos dos oito builders Rodadas

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Sorteio.exe SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
ADO TypeLib SHA-256: 057843d205760d3cb4d2fce367647c3a850ccbf882cb33ecdcbcee5db9e95b62
Schema snapshot: 2026-12-24, source hash f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50.

## 1. Resultado

AUD-996 recupera os BSTRs SQL usados para inicializar e montar o Source dos Recordsets em todos os oito builders. Foram confirmados seis literais BSTR, 20 Source PROPERTYPUT, 12 Source PROPERTYGET e oito Open. Os quatro builders padrao compartilham uma consulta; os quatro builders garantidos compartilham outra.

A origem dos operandos fica fechada:
- B/G (base arrecadada) = Qt_Cartelas * Vl_Cartela em dbo.Rodadas, exposto como alias Vl_ArrecRodada. Nao e coluna fisica.
- A/AL = dbo.Rodada_Config.Vl_Acumulado.
- LI = dbo.Rodada_Config.Vl_Linha.
- BI = dbo.Rodada_Config.Vl_Bingo.

Isso corrige a descricao anterior que atribu?a B a uma coluna Rodadas.Vl_ArrecRodada e A a Rodadas.Vl_Acumulado. A coluna fisica Rodadas.Vl_Acumulado existe, mas nao e a origem de A/AL nestes builders.

## 2. BSTRs nativos

| VA BSTR | Texto |
|---|---|
| 004213A0 | Select Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada, (Select Vl_Acumulado From Rodada_Config) as Vl_Acumulado |
| 00421480 | From Rodadas Where ID_Rodada = |
| 004216AC | Select Vl_Linha, Vl_Bingo, Vl_Acumulado, |
| 00421708 | (Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada = |
| 00421790 | ) as Vl_ArrecRodada |
| 004217C0 | From Rodada_Config |

Todos os seis literais foram lidos como BSTR a partir do prefixo de comprimento no PE32 e cada builder contem exatamente as referencias esperadas para sua familia.

## 3. Consulta padrao - quatro builders

BSTR prefixo 004213A0 + BSTR sufixo 00421480 + ID dinamico:

~~~sql
Select Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada, (Select Vl_Acumulado From Rodada_Config) as Vl_Acumulado From Rodadas Where ID_Rodada = __vbaStrI4(Me+0x70)
~~~

Origem:
- Vl_ArrecRodada: expressao Qt_Cartelas * Vl_Cartela sobre a linha Rodadas filtrada por ID_Rodada.
- Vl_Acumulado: subconsulta escalar a Rodada_Config.
- A formula chama o primeiro alias de B e o segundo de A.

Por builder, o codigo chama Source PROPERTYPUT duas vezes, Source PROPERTYGET uma vez e Recordset.Open uma vez. Os quatro metodos contem uma referencia ao prefixo e uma ao sufixo BSTR.

## 4. Consulta de premio garantido - quatro builders

BSTRs 004216AC + 00421708 + ID dinamico + 00421790 + 004217C0:

~~~sql
Select Vl_Linha, Vl_Bingo, Vl_Acumulado, (Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada = __vbaStrI4(Me+0x70)) as Vl_ArrecRodada From Rodada_Config
~~~

Origem:
- Vl_Linha, Vl_Bingo e Vl_Acumulado: colunas da linha externa de Rodada_Config.
- Vl_ArrecRodada: subconsulta escalar a Rodadas, calculada por Qt_Cartelas * Vl_Cartela e filtrada por ID_Rodada.
- LI/BI/AL usados nos pisos e no acumulado correspondem a Vl_Linha/Vl_Bingo/Vl_Acumulado da configuracao.

Por builder, o codigo chama Source PROPERTYPUT tres vezes, Source PROPERTYGET duas vezes e Recordset.Open uma vez. Cada metodo contem uma referencia a cada um dos quatro BSTRs da familia.

## 5. Reconciliacao TypeLib ADO

O inventario estatico msado15.dll (SHA-256 acima) mostra em Recordset15 e Recordset15_Deprecated os mesmos offsets:
- Source PROPERTYPUT: 0x70, argumento BSTR.
- Source PROPERTYGET: 0x74, retorno ByRef VARIANT.
- Open: 0xA0.

Os callsites nativos dos oito builders coincidem com essas operacoes. O descritor de classe em AUD-943 aponta para a IID _Recordset (00000556); os mapas de membros aqui usados sao os TypeInfo Recordset15/Recordset15_Deprecated. Os offsets sao concordantes, mas esta auditoria nao declara resolvido todo o caminho de QueryInterface/heranca entre essas interfaces.

## 6. Reconciliacao DDL

dbo.Rodadas:
- ID_Rodada int IDENTITY, chave primaria clustered.
- Qt_Cartelas int NOT NULL.
- Vl_Cartela money NOT NULL.
- Vl_Acumulado money NOT NULL com default 0; campo fisico nao utilizado como A/AL.

dbo.Rodada_Config:
- Vl_Acumulado money NULL, sem default.
- Vl_Linha money NULL, sem default.
- Vl_Bingo money NULL, sem default.
- O CREATE TABLE nao declara PK nem UNIQUE.

## 7. Riscos de cardinalidade e NULL

1. A consulta padrao usa SELECT Vl_Acumulado FROM Rodada_Config como subconsulta escalar, sem WHERE, TOP ou agregacao. Zero linhas resulta em NULL; mais de uma linha causa erro de cardinalidade de subconsulta no SQL Server.
2. A consulta garantida usa FROM Rodada_Config sem filtro. A DDL nao declara chave unica nem linha unica; a invariante de uma unica configuracao nao esta comprovada.
3. Os campos Vl_Acumulado, Vl_Linha e Vl_Bingo em Rodada_Config sao nullable e nao possuem DEFAULT. O tratamento de NULL nas conversoes Currency do runtime VB6 nao foi demonstrado.
4. Os campos Qt_Cartelas e Vl_Cartela usados para B/G sao NOT NULL no DDL.
5. A auditoria do schema e de snapshot; nao confirma os dados atualmente em producao.

## 8. Escritor de sincronizacao do acumulado

AUD-997 localiza em Proc_15_35_4CD2C0 (contexto FinalizarVenda) um UPDATE que copia Rodadas.Vl_Acumulado para Rodada_Config.Vl_Acumulado, filtrado por ID_Rodada. O ramo nativo so executa para TipoRodada 2 ou 3; TipoRodada 4 desvia. A ordem temporal desse escritor em relacao aos builders nao foi provada, portanto ele nao elimina os riscos de NULL/stale value da secao anterior. O comando tambem nao inicializa Vl_Linha nem Vl_Bingo; AUD-998 identifica caminhos separados de configuracao manual e sincronizacao por Programacao para esses pisos.

## 9. Artefatos

- Script: tools/vb6_rodadas_source_query_provenance_audit.py.
- Testes: tools/tests/test_vb6_rodadas_source_query_provenance_audit.py.
- Fixtures: AUD-996-RODADA-CONFIG-DDL-REFERENCE-20270102.sql e AUD-996-ADO-RECORDSET-SOURCE-OPEN-TYPELIB-REFERENCE-20270102.json.
- Saidas: AUD-996-RODADAS-RECORDSET-SOURCE-QUERY-PROVENANCE-20270102.json/.csv.
- Nenhum SQL foi executado e nenhum banco foi conectado.
