# REV31-A — recuperação estática da rotina CRIPTO

Data: 2026-12-17  
Branch: `decompiler`  
Fonte primária: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`  
Rotina: `CRIPTO(s, xave)` — VA `0040A5B0`, linhas 2372–2732 da listagem recuperada.

## 1. Conclusão confirmada

O corpo da função demonstra uma transformação por XOR entre valores ANSI de caracteres:

1. Inicializa a saída com a string literal em `004046B8` (valor padrão `CCLSW`).
2. Verifica se o segundo argumento `xave` está ausente por meio de `rtcIsMissing`.
3. Se ausente, copia o valor padrão `CCLSW` para o argumento Variant.
4. Obtém o comprimento de `s` com `__vbaLenBstr` e percorre o texto com índice de 16 bits iniciado em 1.
5. Obtém um caractere do texto usando `rtcMidCharBstr`, converte-o para ANSI com `rtcAnsiValueBstr`.
6. Obtém o caractere correspondente da chave, converte-o para ANSI e executa `xor si, ax`.
7. Converte o resultado com `rtcVarBstrFromAnsi` e concatena-o à string de saída com `__vbaVarAdd` / `__vbaStrVarMove`.
8. Retorna a string resultante pelo ponteiro de retorno.

A operação XOR está diretamente demonstrada pela instrução `xor si, ax` em `0040A772`. As conversões ANSI estão demonstradas pelas chamadas a `rtcAnsiValueBstr` em `0040A72D` e `0040A76C`; a conversão do resultado está em `0040A77D`.

## 2. Valores padrão e tratamento de erro

- Chave padrão: `CCLSW` (literal em `004046D4`, copiado para o argumento opcional quando ausente).
- A rotina ativa tratamento de erro VB6 via `__vbaOnError`.
- O caminho de erro constrói contexto com nome de rotina `CRIPTO` e formulário `frmConfigura`, chama o handler comum em `0040B5D0` e executa o caminho de retomada/saída.
- O retorno normal é copiado para o ponteiro de retorno em `0040AAFE–0040AB04`.

## 3. O que ainda não está fechado

O mecanismo de seleção/avanço do caractere da chave requer uma leitura adicional da sequência Variant em `0040A73A–0040A826). O índice da chave é iniciado em 1 e incrementado, mas a condição exata de reinício/ciclo deve ser validada antes de afirmar o comportamento para textos maiores que a chave.

Também permanecem pendentes:
- comportamento de string vazia;
- conversão de caracteres fora da página ANSI ativa;
- bytes acima de `0x7F` e sinalização de 16 bits;
- caracteres nulos embutidos;
- overflow/erros de conversão;
- vetores de entrada/saída obtidos de execução controlada do binário.

## 4. Implicação para a reconstrução

Não publicar ainda uma implementação como byte-a-byte equivalente. A implementação de trabalho deve ser isolada e marcada como provisória até que o índice da chave esteja fechado e existam vetores de referência.

A transformação não deve ser chamada de criptografia forte. O corpo recuperado mostra XOR com chave repetida/selecionada e conversão ANSI; não demonstra autenticação, salt, derivação de chave ou proteção criptográfica moderna.

## 5. Estado

| Item | Estado |
|---|---|
| VA e corpo da função | **CONFIRMADO** |
| Chave padrão `CCLSW` | **CONFIRMADO** |
| Conversão ANSI | **CONFIRMADO** |
| Operação XOR | **CONFIRMADO** |
| Ordem do processamento por caractere | **CONFIRMADO** |
| Ciclagem/seleção exata da chave | **PENDENTE** |
| Vetores reais de teste | **PENDENTE** |
| Equivalência runtime | **NÃO TESTADA** |

Próximo passo: fechar a semântica da chave em `0040A73A–0040A826`, depois reconstruir `RecuperaRegistro` e os parâmetros completos de cada chamada `rtcGetSetting`/ `rtcSaveSetting`.
