# AUD-653 — Análise estática da atualização visual Proc_15_23_4BF5E0 (2026-12-30)

## Fonte e contexto

- Fonte: `Sorteio/decompile/Sorteio.bas`
- Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`
- Procedimento: linhas 18277–18729
- VA de entrada: `004BF609`
- Call site no fluxo de inicialização: linha 17460, em `Proc_15_19_4BA3C0`.
- Outros call sites observados: linhas 15382, 16722 e 21786.
- Análise estática somente.

## Operações e identificadores observados

O procedimento:
1. Configura `On Error Resume Next` e chama `Proc_15_24_4C1220` (linhas 18288–18290).
2. Consulta `envJogoBingo.Width`, usa `envJogoBingo.SaveProp` e manipula `Me.Caption` (linhas 18305–18334).
3. Acessa lexicalmente os valores `Vl_Cartela`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado` e `Vl_SuperBingo` (linhas 18341, 18371, 18403, 18436 e 18466).
4. Prepara formatação monetária com os literais `"R$"` e `"#0.00"` em cada bloco de valor (linhas 18351–18358, 18381–18388, 18414–18421, 18446–18453 e 18476–18484).
5. Faz referência a labels `lblVl_Cartela`, `lblVl_Linha`, `lblVl_Bingo` e `lblVl_Acumulado` em operações de fonte/estilo.
6. Consulta `Qt_BolaMaxima` e faz referência a `lblQt_BolaMaxima` (linhas 18501–18519).
7. Consulta `CartelaInicial`, `CartelaFinal`, `QtCartelas` e `QtJogadores`, com referências sucessivas a `lblCartelaIni`, `lblCartelaFim`, `lblQtCartelas` e `lblQtJogador` (linhas 18576–18674).
8. Usa `Proc_004ADD10` para conversões/formatos de apresentação e termina com tratamento de erro que referencia `lblQtJogador.Backdrop` (linhas 18590–18705).

## Interpretação com limites

- **Alta:** o bloco atualiza uma coleção de valores exibidos na interface de sorteio: valores monetários, bola máxima, intervalo de cartelas, quantidade de cartelas e quantidade de jogadores.
- **Alta:** os literais `R$` e `#0.00` indicam formatação monetária de apresentação.
- **Média:** a rotina aparenta refletir propriedades de um objeto/estado em labels do formulário. A direção exata de cada transferência e o objeto fonte são parcialmente obscurecidos pelo pseudocódigo e pelas chamadas COM.
- **Não demonstrado:** que os nomes lexicais sejam colunas físicas, que os valores sejam calculados neste procedimento, ou que o helper `Proc_004ADD10` aplique uma formatação específica além do que está visível.
- **Não demonstrado:** qualquer operação SQL ou persistência no corpo analisado. O fato de não haver string SQL explícita neste bloco não exclui efeitos encapsulados em helpers/COM.

## Dependências

- `Proc_15_24_4C1220`: chamada inicial; ainda não analisada.
- `Proc_004ADD10`: usado nos campos de cartela/contagem; contrato não resolvido.
- `envJogoBingo.SaveProp` e outros slots COM: não nomear métodos/propriedades sem IID/typelib ou evidência independente.

## Consequência para a reconstrução

Este bloco pode servir como mapa de apresentação e como lista de identificadores a conferir nos descritores do formulário. Não autoriza criar novos campos no DTO, assumir tipos/precisão monetária, mapear colunas de banco, ou implementar controles VB6. Manter o shell neutro e registrar estes identificadores na matriz de rastreabilidade.

## Segurança

Nenhum SQL/banco/conexão executado; nenhum binário/DLL/OCX/ActiveX/typelib carregado; nenhuma alteração de Registry; nenhum build ou teste dinâmico alegado.
