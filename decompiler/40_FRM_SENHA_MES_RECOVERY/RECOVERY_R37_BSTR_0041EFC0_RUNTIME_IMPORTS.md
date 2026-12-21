# Recovery R37 — constante BSTR 0041EFC0 e resolução dos helpers de runtime

## Resultado principal

A leitura do binário original `decompiler/sorteio_original/Sorteio.exe` (blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, 909.312 bytes) resolveu a constante usada para inicializar `arg_C` em `Proc_8_0`.

**O texto da constante em `0041EFC0` é exatamente `0107`.**

Não é uma inferência pelo conteúdo descriptografado de `_TabCod.ULTIMO`: os bytes do PE foram lidos diretamente, incluindo o prefixo BSTR e o terminador UTF-16LE.

## 1. Mapeamento VA → offset do arquivo

Cabeçalho PE32:

- ImageBase: `0x00400000`.
- Seção `.text`: VirtualAddress `0x1000`, PointerToRawData `0x1000`.
- VA `0x0041EFC0` → RVA `0x1EFC0` → offset bruto `0x1EFC0`.

Como RVA e offset bruto coincidem nesta seção, a leitura do endereço é direta para este binário específico.

## 2. Estrutura BSTR

Bytes em `0041EFBC–0041EFCD`:

```
08 00 00 00  30 00 31 00  30 00 37 00  00 00
^^^^^^^^^^^  ^^^^^^^^^^^^^^^^^^^^^^^^^  ^^^^^
len = 8      "0" "1" "0" "7" UTF-16LE   NUL
```

Interpretação:

- DWORD imediatamente anterior ao primeiro caractere: `8` bytes.
- Conteúdo UTF-16LE: `30 00 31 00 30 00 37 00` = `0107`.
- Terminador UTF-16: `00 00`.

Logo, `0041EFC0` aponta para os caracteres de um BSTR cujo valor é `0107`.

## 3. Resolução do helper de cópia

No caller `004ACC40`:

```asm
004AD785 mov edx,0041EFC0
004AD78A lea ecx,[ebp-2Ch]
004AD78D call [004012B8]
```

A tabela de importação PE resolve `004012B8` para:

`MSVBVM60.DLL!__vbaStrCopy`.

Portanto, o trecho copia o BSTR literal `0107` para a variável BSTR local `[ebp-2Ch]`, que é o endereço passado como `arg_C` para `Proc_8_0`.

Isso fecha o conteúdo concreto de `arg_C` antes de qualquer transformação feita dentro de `Proc_8_0`.

## 4. Resolução dos helpers usados para arg_8

O bloco do caller é:

```asm
004AD793 lea edx,[ebp-44h]
004AD796 push edx
004AD797 call [00401040]
004AD79D mov edx,eax
004AD79F lea ecx,[ebp-28h]
004AD7A2 call [00401358]
```

A tabela de importação resolve:

- `00401040` → `MSVBVM60.DLL!__vbaStrVarMove`.
- `00401358` → `MSVBVM60.DLL!__vbaStrMove`.

Assim, o Variant obtido do campo `Cd_Franquia` em `[ebp-44h]` é encaminhado pela rotina de runtime para a BSTR local `[ebp-28h]`. O endereço dessa variável é o `arg_8` de `Proc_8_0`.

O valor semântico da origem é o campo numérico `Cd_Franquia` do registro retornado por ADO. O texto BSTR exato depende do valor do campo no registro efetivamente lido. Para franquia 1, a conversão numérica→string pode resultar em `1`; não se deve afirmar que a BSTR já chega como `0001`, pois o padding é feito posteriormente no fluxo de `Proc_8_0`.

## 5. Entradas concretas antes da rotina de senha

Combinando o call-site e a leitura do PE:

| Entrada | Origem | Conteúdo |
|---|---|---|
| `arg_8` | `Fields("Cd_Franquia").Value` convertido para BSTR | texto decimal do valor do registro; para Cd_Franquia=1, `1` |
| `arg_C` | BSTR estático em `0041EFC0`, copiado por `__vbaStrCopy` | `0107` |
| `arg_10` | retorno de `004A1DE0` (`SELECT getDate() AS Dt_Atual`) armazenado em `004DC284` | DATE de servidor SQL, variável no tempo |

## 6. Efeito na reconstrução do fluxo ULTIMO

A constante `0107` coincide com a decifragem já demonstrada do segundo segmento de `_TabCod.ULTIMO`:

- `|p~c` com XOR `LANTAS` → `0107`.

Essa coincidência agora tem uma explicação de fluxo: `0107` é também a constante literal usada como segundo argumento de `Proc_8_0`. Isso reforça a correspondência entre o valor armazenado e o parâmetro estático, mas não determina sozinho a senha mensal final.

O primeiro segmento descriptografado `0001` corresponde ao código de franquia 1 depois da formatação/padding de `arg_8`; o caller fornece o valor de banco, não uma constante literal `0001`.

## 7. Limites remanescentes

1. Confirmar o comportamento de padding em `Proc_8_0` para todos os caminhos, especialmente valores de franquia com 1, 2, 3 ou mais dígitos.
2. Obter o valor DATE retornado por `getDate()` na execução histórica que produziu o registro `ULTIMO` analisado.
3. Completar o rastreamento das rotinas de atualização do registro e a comparação dos quatro segmentos.
4. Reproduzir `GeraSenhaMetaNEW` com os argumentos e a semântica VB6 exatos antes de declarar uma senha final.

Não foi executado o binário nem conectado o cliente ao SQL Server. A evidência desta etapa é a leitura direta dos bytes do PE e a resolução da IAT, além do fluxo estático de chamadas já documentado.


## 8. Precisão adicional: não atribuir o padding de 0001 ao campo Cd_Franquia

A revisão do trecho `0048A7A1–0048A83E` mostra que, no ramo em que `ULTIMO` é Null, as duas chamadas a `0048F4B0` recebem os componentes extraídos da DATE (mês e ano de dois dígitos). Esse trecho não demonstra que `arg_8` seja convertido de `1` para `0001`.

Consequentemente, a formulação da seção 6 deve ser lida com cautela: embora o segmento descriptografado `0001` coincida numericamente com `Cd_Franquia=1`, o PE ainda não prova que a BSTR original `arg_8` tenha quatro caracteres. O que está fechado é a origem (Variant de `Fields("Cd_Franquia").Value`) e a constante `arg_C="0107"`. A equivalência de comparação entre o primeiro segmento descriptografado e `arg_8` requer terminar a análise dos operadores Variant/igualdade no ramo `ULTIMO` não nulo.

A chamada `0048D1E0` transforma `arg_8` em string XOR e retorna BSTR; a sequência posterior consulta o campo `ULTIMO` e extrai segmentos. Não substituir esse fluxo por uma hipótese de padding que não aparece no trecho observado.
