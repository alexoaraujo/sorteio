# REV31-F — primeira implementação isolada de modCRIPTO.bas

Data: 2026-12-17  
Branch: `decompiler`  
Arquivo: `decompiler/33_ALTERACONFIG/reconstruido/modCRIPTO.bas`.

## 1. Implementação

Criado módulo VB6 independente `modCRIPTO.bas`, baseado na rotina `frmConfigura.CRIPTO` em VA `0040A5B0`.

A implementação reproduz:
- argumento de texto Variant;
- argumento opcional de chave Variant;
- default `CCLSW` somente quando `IsMissing(xave)`;
- iteração de 1 a Len(texto);
- conversão ANSI com `Asc`;
- XOR por caractere;
- conversão de volta com `Chr$`;
- repetição cíclica da chave.

## 2. Vetores de referência independentes (ASCII)

Para caracteres ASCII, os valores ANSI são invariantes entre code pages Windows comuns. Com chave padrão `CCLSW`:

| Entrada | Bytes de saída esperados (hex) |
|---|---|
| `""` | vazio |
| `"A"` | `02` |
| `"AB"` | `02 01` |
| `"ABC"` | `02 01 0F` |
| `"ABCD"` | `02 01 0F 17` |

A propriedade XOR simétrica exige que aplicar a mesma função duas vezes, com a mesma chave e a mesma página ANSI, recupere a entrada original para os vetores sem bytes nulos problemáticos.

## 3. Testes ainda não executados

Não foi possível declarar compilação ou execução VB6 nesta etapa. Permanecem necessários:
- compilar em VB6 32-bit;
- executar os vetores acima;
- comparar os bytes com o executável original;
- testar acentos na página ANSI da máquina de referência;
- testar chave explicitamente vazia;
- testar BSTR com NUL embutido e entradas Variant não-String.

## 4. Limites conhecidos

O módulo é uma reconstrução legível do algoritmo. A equivalência exata do runtime VB6 não está certificada. Em especial, conversões ANSI podem depender da localidade do Windows e do tratamento interno de BSTR do runtime.

O arquivo não contém credenciais, endereço de servidor ou valores privados extraídos de `meta.ini`.

## 5. Estado

| Item | Estado |
|---|---|
| Código VB6 criado | **SIM** |
| Algoritmo alinhado ao disassembly | **SIM, estruturalmente** |
| Vetores ASCII calculados | **SIM** |
| Compilado no VB6 | **NÃO** |
| Comparado ao executável | **NÃO** |
| ANSI estendido certificado | **NÃO** |
