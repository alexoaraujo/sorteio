# REV32-F — reconstrução do parser UID/PWD por índices VB6

Data: 2026-12-17  
Branch: decompiler  
Fonte primária: frmConfigura.frm no projeto de referência AlteraConfig.

## Escopo

Esta revisão fecha a mecânica de índices do parser de UID= e PWD= com base nas instruções do listing. Não altera modPersistencia.bas: ainda não há execução de referência do executável original para validar casos-limite.

## Fluxo confirmado — UID

1. A string em arg_8+0x44 é copiada para uma variante e normalizada com rtcUpperCaseVar (0040939E–004093BF).
2. __vbaInStrVar procura UID= a partir da posição 1 (004093D9–004093EC). O retorno é convertido em condição booleana por __vbaBoolVarNull; se não encontrado, o fluxo salta para a etapa PWD (00409413–0040941C).
3. A rotina volta a normalizar a string e calcula novamente a posição do marcador. O comprimento de UID= é consultado por __vbaLenBstr (00409464–0040946F).
4. O índice inicial do caractere a examinar é calculado por operações Variant: posição retornada por InStr + comprimento do marcador − 2 (004094A6–004094D8). O resultado é usado por rtcMidCharVar com comprimento 1 (004094DE–00409523).
5. O índice de loop e o comprimento da string são convertidos de I4 para I2 por __vbaI2I4. O índice começa no comprimento do prefixo capturado; incremento é feito em registrador de 16 bits, com verificação de overflow (00409555–004095A7).
6. Para cada índice, rtcMidCharVar extrai um caractere. Ele é comparado com o literal no endereço 004041C0 (004095B8–00409645). Quando a comparação é verdadeira, concatena [User] ao prefixo e também concatena o caractere extraído; em seguida atualiza o comprimento da string e continua o loop (0040964B–0040970F).
7. Ao sair do loop, a string reconstruída é copiada para arg_8+0x44 (00409714–00409724).

## Fluxo confirmado — PWD

A segunda fase opera sobre a string já atualizada em arg_8+0x44:

1. Normaliza a string e procura PWD= (00409731–0040977F).
2. Se encontrado, calcula o índice inicial com a mesma estrutura aritmética: posição de InStr + comprimento do marcador − 2 (004097B5–00409871).
3. Inicializa o prefixo e percorre os caracteres com índice I2, começando pelo comprimento do prefixo; incremento e comparação com o comprimento da string também são I2 (004098E1–00409945).
4. Compara cada caractere com o mesmo literal 004041C0 (0040994B–004099D8). No ramo correspondente, concatena [Password] e o caractere extraído (004099DE em diante).
5. O resultado final é copiado para arg_8+0x44 em 00409AB7, conforme o rastreamento anterior; convém confirmar o bloco final na listagem integral ao implementar.

## Pseudocódigo estrutural (não substitui a semântica Variant do runtime)

```text
s := StrConexao
para cada marcador em ["UID=", "PWD="]:
    pos := InStr(1, UCase(s), marcador)
    se pos encontrado:
        pos2 := InStr(1, UCase(s), marcador)
        inicio := pos2 + Len(marcador) - 2
        prefixo := Mid(s, inicio, 1)
        i := I2(Len(prefixo))
        limite := I2(Len(s))
        enquanto i <= limite:
            ch := Mid(s, i, 1)
            se ch = caractere_em_004041C0:
                prefixo := prefixo & placeholder & ch
                limite := I2(Len(s))
            i := I2(i + 1)
        s := prefixo
```

O pseudocódigo é apenas um mapa do fluxo: a posição do prefixo e a concatenação de cada caractere precisam ser lidas junto às operações Variant e às variáveis temporárias no listing. Não deve ser usado como implementação de produção sem vetores de referência.

## Pontos que ficaram mais precisos

| Item | Estado |
|---|---|
| Busca inicial de UID/PWD em cópia maiúscula | Confirmado |
| Busca parte da posição 1 | Confirmado |
| Comprimento de cada marcador consultado em runtime | Confirmado |
| Cálculo de posição usa InStr + Len(marcador) − 2 | Confirmado pela sequência Variant |
| Índice do loop e limite são I2 | Confirmado |
| Índice é incrementado em 16 bits e há ramo de overflow | Confirmado |
| Extração de um caractere por iteração | Confirmado |
| Inserção do placeholder no ramo de igualdade com 004041C0 | Confirmado |
| Conteúdo textual de 004041C0 = ponto e vírgula | Inferência forte, ainda sem prova direta da tabela de strings |
| Resultado de entradas com delimitador ausente, duplicados, vazio, espaços/aspas e strings longas | Pendente de execução de referência |

## Observações importantes

- O loop reavalia o comprimento da string depois de concatenar placeholder + caractere; portanto, o limite não é um limite fixo capturado antes do loop.
- A conversão repetida para I2 implica comportamento de overflow/limite próprio de VB6 que uma implementação Python/linguagem moderna não reproduz automaticamente.
- A condição de busca é aplicada à cópia em maiúsculas, enquanto as extrações são feitas sobre a string original; isso preserva a caixa dos valores que não são os marcadores.
- A identificação de 004041C0 como ponto e vírgula continua inferida a partir do template e do uso compartilhado como terminador, conforme REV32-E.

## Decisão

Não modificar o parser aproximado em modPersistencia.bas nesta revisão. Próxima etapa: REV32-G, fechar a cadeia de inicialização de Form_Load, a leitura de preferências/Registro e o restante de cmdOk_Click, incluindo a relação com o slot +0x704. A rotina identificada como RecuperaRegistro deve ser tratada separadamente do parser de conexão: o listing mostra chamada a rotina interna e tratamento de retornos 3, 4 e 5, ainda sem semântica totalmente fechada.

## Limitação de validação

A revisão foi feita por análise estática do listing. Não houve execução do EXE original, instrumentação dinâmica nem compilação VB6. Os vetores de teste devem ser executados contra o original antes de serem considerados resultados esperados.
