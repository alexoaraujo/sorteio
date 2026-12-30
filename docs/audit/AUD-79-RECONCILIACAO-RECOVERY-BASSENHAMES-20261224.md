# AUD-79 — RECONCILIAÇÃO DAS RECUPERAÇÕES AVANÇADAS DE BAS SENHA MÊS — 2026-12-24

## Escopo
Readback dos artefatos locais R33, R45–R47, R58–R59 e R63–R67. Esta revisão consolida proveniência, fronteiras e estado de validação. Não implementa, calcula, expõe ou testa valores de autorização; não aciona a tela de senha e não altera banco, executável, DLL ou Registro.

## 1. Estado corrigido da reconstrução
A afirmação de que a rotina principal estaria apenas parcialmente mapeada precisa ser qualificada:
- R46 e R47 já descrevem a trilha estrutural interna de `GeraSenhaMetaNEW`, inclusive vetores, indexação, multiplicação posicional e redução em pares.
- R58 fecha a proveniência e a normalização textual do argumento de franquia no call site analisado.
- Isso melhora a compreensão estática, mas não equivale a implementação VB6 validada nem autoriza declarar equivalência funcional.
- Continuam pendentes a normalização inequívoca de alguns braços de `rtcImmediateIf`, coerções/overflow do runtime, vetores independentes de referência e comparação dinâmica em ambiente isolado.

## 2. Reconciliação do padding
R33/R45 e R58 tratam call sites distintos do mesmo helper de formatação:
- R45 identifica chamadas de largura dois nos componentes temporais.
- R58 identifica uma chamada de largura quatro para o campo de franquia.
- Portanto, a largura não deve ser fixada globalmente no helper: ela é parâmetro do chamador.
- O conteúdo do literal BSTR usado como caractere de preenchimento é zero; o comprimento final depende do argumento de largura recebido.
- A reconstrução deve manter a máscara como parâmetro explícito e cobrir larguras diferentes em testes unitários não operacionais.

## 3. Proveniência do estado persistido
A trilha de R45/R58 mantém separadas as responsabilidades:
- o coordenador consulta o registro ADO e o campo persistido;
- o call site normaliza o valor de franquia antes de encaminhá-lo;
- os componentes temporais são obtidos da data usada pelo chamador;
- os segmentos são armazenados no campo persistido por operações de Recordset e atualização.
A evidência é estática. Não há captura de uma execução original que demonstre o subtipo Variant, os valores efetivos de todos os campos ou a aceitação da interface.

## 4. Inventário e fronteiras
R63 cataloga sete procedimentos do módulo e R64/R65/R67 reconciliam o grafo e as chamadas:
- 30 chamadas diretas internas entre as entradas catalogadas;
- 606 chamadas diretas externas;
- 79 chamadas indiretas por operando de memória;
- 715 instruções CALL no escopo inventariado.
A classificação não identifica automaticamente todos os destinos indiretos como COM e não estabelece assinaturas VB6 de alto nível. As janelas de PUSH são pistas, não contratos de parâmetros.

## 5. Ponto ainda não resolvido
O global referenciado pelo retorno especial do helper numérico permanece sem identificação documental conclusiva nesta revisão. A busca textual encontrou apenas referências ao endereço, sem uma definição independente do conteúdo. Não atribuir caractere, significado ou comportamento por inferência.

## 6. Gates de validação
Antes de promover qualquer reconstrução a componente equivalente:
1. fixar a ABI e a ordem dos argumentos dos helpers de runtime com evidência de call frame completa;
2. caracterizar coerções VB6, overflow, valores Null/Empty e tratamento de erro em harness isolado;
3. construir testes sintéticos para o helper de formatação com diferentes larguras e valores de entrada não sensíveis;
4. validar a camada ADO com fixtures descartáveis e sem consultar/alterar os bancos originais;
5. obter revisão independente de segurança e de proveniência;
6. manter o módulo de autorização não operacional até aprovação explícita do escopo e de testes de equivalência.

## 7. Resultado
A recuperação estrutural de `basSenhaMes` é mais avançada do que o resumo anterior indicava, sobretudo quanto à proveniência dos argumentos e ao grafo de chamadas. Entretanto, **não existe validação dinâmica, equivalência VB6 certificada ou build funcional do módulo**. O estado correto é: estrutura estática amplamente mapeada; semântica de runtime e validação independente ainda pendentes.

Nenhum artefato original foi modificado.
