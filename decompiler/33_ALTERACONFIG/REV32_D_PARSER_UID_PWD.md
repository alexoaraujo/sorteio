# REV32-D — reconstrução do parser UID/PWD de StrConexao

Data: 2026-12-17  
Branch auditada: `decompiler`  
HEAD de referência antes deste relatório: `74adb51197d3b2889ab2c58f0ae4e6f7eda1e7de`

## Escopo

Análise estática de `frmConfigura.frm`, rotina `Proc_0_5_408BA0` (VA inicial `00408BA0`, identificada no projeto como `RecuperaRegistro`). O objetivo é recuperar o tratamento dos marcadores de credenciais em `StrConexao`, sem reproduzir valores sensíveis presentes em defaults ou artefatos.

## Evidências confirmadas

### 1. Normalização e busca

- Em `004093BF`, o programa chama `rtcUpperCaseVar` sobre uma cópia de `StrConexao`.
- Em `004093EC`, chama `__vbaInStrVar` para procurar o literal `UID=` (literal em `00404698`).
- Em `00409752`, repete a normalização para procurar `PWD=` (literal em `004046A8`).
- A busca é feita sobre uma cópia em maiúsculas, mas a reconstrução percorre e concatena caracteres da cadeia original. Assim, a detecção do marcador não depende da capitalização original.

### 2. Localização do valor e varredura

- Para cada marcador encontrado, o código calcula uma posição derivada da posição retornada por `InStr` e do comprimento do marcador.
- A rotina percorre a cadeia original com chamadas repetidas a `rtcMidCharVar`, usando índice de 16 bits.
- O caractere corrente é comparado com o literal no endereço `004041C0`.
- Quando a comparação é verdadeira, concatena o marcador textual correspondente (`[User]` ou `[Password]`) e o caractere delimitador corrente; a cadeia parcial é então atualizada.
- Ao fim de cada varredura, copia a cadeia parcial para o campo `StrConexao` da instância (`arg_8+0x44`).

### 3. Identificação do delimitador

O conteúdo textual associado diretamente ao endereço `004041C0` não está anotado como comentário de string no listing. Entretanto, a rotina de carga constrói o valor de conexão com um template cujo formato contém `UID=[User];PWD=[Password];database=[Nm_Database];` (literal em `004045E0`, carregado em `00409052`). O código de varredura compara o caractere corrente com `004041C0` e, no ramo positivo, preserva esse caractere depois de inserir o marcador.

**Conclusão:** o delimitador é **fortemente inferido como ponto e vírgula (`;`)**, coerente com o formato do template e com a preservação do caractere separador. A associação ainda não é prova direta do conteúdo do literal em `004041C0`; requer validação pelo dump da tabela de strings ou execução controlada.

### 4. Ordem do processamento

1. Procura e trata `UID=`.
2. Copia a cadeia reconstruída para `StrConexao`.
3. Procura e trata `PWD=` sobre a cadeia já atualizada.
4. Copia a segunda cadeia reconstruída para `StrConexao`.

A busca por cada marcador ocorre no máximo uma vez por etapa, pois há uma única chamada de `InStr` para localizar a ocorrência inicial.

## Modelo semântico reconstruído

Em condições normais, para um segmento de conexão com delimitador presente:

- `UID=valor;` torna-se `UID=[User];`
- `PWD=valor;` torna-se `PWD=[Password];`

O prefixo, o separador e o restante da cadeia são preservados pela reconstrução caractere a caractere. A busca é case-insensitive por usar uma cópia em maiúsculas; o conteúdo remanescente preserva a capitalização original.

## Limites e casos ainda não comprovados

- Conteúdo exato do literal em `004041C0`: inferido como `;`, ainda sem prova direta do byte/string.
- Marcadores repetidos: o código observado localiza a primeira ocorrência de cada marcador; comportamento de ocorrências subsequentes não foi testado.
- Ausência de delimitador depois do valor: a varredura alcança o fim da cadeia; o efeito final deve ser validado em execução, especialmente se o marcador substituto não for inserido.
- Valor vazio (`UID=;` ou `PWD=;`), marcador no fim da cadeia e espaços adjacentes: pendentes.
- Índice de varredura é convertido para `I2`; cadeias acima do limite de inteiro de 16 bits podem ter comportamento distinto e não devem ser consideradas suportadas sem teste.
- A lógica da rotina de gravação (`cmdOk_Click`) que substitui `[Nm_Server]` e `[Nm_Database]` foi observada separadamente; a equivalência completa entre gravação e recuperação ainda requer testes de ida e volta.

## Impacto na reconstrução

A implementação anterior em `reconstruido/modPersistencia.bas` usa `Replace` para os quatro marcadores. Essa implementação permanece **aproximação não equivalente certificada**. Não foi alterada neste marco: implementar um parser com semântica presumida antes de resolver os casos de borda poderia introduzir divergências silenciosas.

## Próximas provas prioritárias — REV32-E

1. Recuperar o conteúdo do literal em `004041C0` por tabela de strings/bytes ou execução instrumentada.
2. Confirmar os cálculos exatos dos índices e o comportamento quando não existe `;` após o valor.
3. Criar vetores de teste com dados fictícios: marcador em minúsculas/misto, valor vazio, delimitador ausente, marcadores duplicados, ordem UID/PWD invertida e separadores finais.
4. Comparar o resultado da rotina original com uma implementação VB6 isolada.
5. Só então substituir a aproximação `Replace` em `modPersistencia.bas`.

## Classificação da evidência

| Item | Estado | Base |
|---|---|---|
| Busca de UID/PWD em cópia maiúscula | Confirmado | Chamadas a `rtcUpperCaseVar` e `__vbaInStrVar` |
| Varredura caractere a caractere | Confirmado | Laços com `rtcMidCharVar` |
| Inserção de `[User]` e `[Password]` | Confirmado | Literais e concatenação nos ramos positivos |
| Preservação do caractere delimitador | Confirmado | Concatenação do caractere corrente após o marcador |
| Delimitador `;` | Inferido fortemente | Comparação com `004041C0` e template `004045E0` |
| Semântica para delimitador ausente | Pendente | Sem teste dinâmico |
| Equivalência da implementação `Replace` | Não demonstrada | Diferença estrutural do algoritmo |

