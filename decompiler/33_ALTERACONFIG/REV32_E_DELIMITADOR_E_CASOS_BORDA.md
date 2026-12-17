# REV32-E — delimitação do parser e evidência cruzada do terminador

Data: 2026-12-17  
Branch: `decompiler`

## Nova evidência cruzada para 004041C0

O literal `004041C0` aparece em dois contextos distintos no listing de `frmConfigura.frm`:

1. Em `0040791C`, o runtime chama `rtcRightCharVar` sobre `StrConexao`, com comprimento 1. O caractere final é comparado com o valor em `004041C0`. Se for diferente, o código concatena `004041C0` ao final da string e grava o resultado em `arg_8+0x44`.
2. Em `00409615` e `004099A7`, o caractere corrente obtido por `rtcMidCharVar` é comparado com o mesmo valor durante o parser de UID e PWD.

O template literal em `004045E0` é:
`driver={SQL SERVER};server=[Nm_Server];UID=[User];PWD=[Password];database=[Nm_Database];`

Como o código garante que o último caractere da cadeia seja o mesmo separador utilizado nos segmentos do template, e o template separa propriedades por ponto e vírgula, o conteúdo de `004041C0` é **fortemente inferido como `;`**. Ainda não é confirmação direta do byte da tabela de strings: o listing não anota esse endereço como string literal.

## Estrutura do parser UID

- `rtcUpperCaseVar` normaliza uma cópia da string para busca.
- `__vbaInStrVar` procura `UID=` a partir da posição 1.
- Se encontrado, o código calcula o início do prefixo até o marcador e o guarda em `var_24`.
- O laço usa índice I2 (`var_28`) e percorre a string original do ponto calculado até o comprimento original.
- A cada iteração, `rtcMidCharVar` extrai um caractere e compara-o com `004041C0`.
- Quando o caractere comparado corresponde ao separador, concatena `[User]` ao prefixo e continua a construção da string. O caractere seguinte é obtido em operação separada; o laço avança o índice e continua até o limite calculado.
- O resultado é copiado de volta a `arg_8+0x44` em `00409724`.

## Estrutura do parser PWD

A segunda fase repete o padrão sobre a string já atualizada:

- Normaliza uma cópia em maiúsculas.
- Procura `PWD=` por `__vbaInStrVar`.
- Calcula o prefixo e percorre com índice I2.
- Compara cada caractere com o mesmo literal `004041C0`.
- Insere `[Password]` no ramo de separador.
- Copia o resultado de volta a `arg_8+0x44` em `00409AB7`.

## Semântica demonstrada vs. pendente

| Afirmação | Estado |
|---|---|
| Busca case-insensitive por UID/PWD | Confirmada |
| Apenas a primeira ocorrência localizada por InStr inicia cada fase | Confirmada |
| Percurso caractere a caractere | Confirmado |
| Mesmo literal usado como terminador final e separador de propriedade | Confirmado |
| Literal é ponto e vírgula | Inferência forte pelo template e contexto |
| Comportamento de múltiplos UID/PWD | Pendente de vetores/runtime |
| Comportamento se o separador não existir | Pendente |
| Comportamento de valor vazio | Pendente |
| Tratamento de espaços e aspas | Pendente |
| Equivalência da aproximação Replace | Não demonstrada |

## Correção de precisão

O relatório REV32-D descreveu corretamente o uso do mesmo literal como delimitador, mas a identificação como ponto e vírgula deve ser lida como inferência forte, não como prova direta. A evidência nova de `rtcRightCharVar` fortalece a inferência: o programa garante que a cadeia termine no mesmo caractere separador empregado no template.

## Decisão de implementação

Não substituir ainda o parser de `modPersistencia.bas` por uma implementação nova. O listing mostra laços e operações de concatenação específicas, além de conversões de índice para I2. É necessário fechar os limites exatos do índice, especialmente o tratamento do caractere delimitador e o caractere seguinte, antes de alegar equivalência.

## Próximos testes de referência (valores fictícios)

1. `server=x;UID=alice;PWD=secret;database=db;`
2. `SERVER=x;uid=alice;pwd=secret;DATABASE=db;`
3. `UID=;PWD=;database=db;`
4. `UID=alice;UID=bob;PWD=secret;`
5. `UID=alice;PWD=secret` (sem separador final)
6. `UID=alice;PWD=secret;database=db;` com espaços e propriedades adicionais.

O resultado esperado de cada caso deve ser obtido primeiro no executável original ou numa execução instrumentada compatível, e só depois codificado como teste de regressão.

## Classificação final

- **Confirmado por instrução:** fluxo de busca, laços, comparação com o endereço compartilhado, concatenação dos marcadores e gravação do resultado.
- **Inferido fortemente:** o conteúdo do endereço `004041C0` é `;`.
- **Pendente:** bytes da string em tabela de dados, limites exatos para todos os casos de borda e equivalência dinâmica.
