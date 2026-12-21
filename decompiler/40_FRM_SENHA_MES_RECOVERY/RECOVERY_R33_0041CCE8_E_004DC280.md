# Recovery R33 — constante 0041CCE8 e origem do valor de franquia

Data da análise: 2026-12-21  
Executável: `Sorteio/Sorteio.exe`  
Git blob SHA do executável: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
Branch dos artefatos: `decompiler`

## 1. Identificação PE e mapeamento do endereço

O executável é PE32 x86, ImageBase `0x00400000`. O endereço VA `0x0041CCE8` corresponde ao RVA `0x1CCE8`, localizado na seção `.text`. Para esta seção, o RVA e o deslocamento bruto coincidem em `0x1CCE8`.

Bytes recuperados a partir do executável original:

```
0041CCE0  6F 00 00 00 02 00 00 00 30 00 00 00 10 00 00 00
0041CCF0  4D 00 6F 00 64 00 75 00 6C 00 6F 00 31 00 31 00
```

Interpretação:
- DWORD em `0041CCE4` = 2: comprimento BSTR em bytes.
- Dados BSTR em `0041CCE8` = `30 00`, caractere UTF-16 `"0"`.
- O BSTR seguinte começa em `0041CCF0`, com prefixo de comprimento 16 e texto `"Modulo11"`.

**Conclusão:** o literal apontado por `0041CCE8` é exatamente `"0"`, não uma máscara de oito zeros nem um identificador de módulo.

## 2. Construção da máscara em Proc_11_17_4ADD10

Trecho nativo em `PE_MAP_B_2.txt`:

```asm
004ADD6B  mov dword ptr [ebp-88h],0041CCE8
004ADD75  mov dword ptr [ebp-90h],8
004ADD7F  lea edx,[ebp-90h]
004ADD85  lea ecx,[ebp-50h]
004ADD88  call dword ptr [0040130Ch]
004ADD92  mov ecx,[ebp+10h]
004ADD95  movsx edx,word ptr [ecx]
004ADD98  push edx
004ADD99  lea eax,[ebp-60h]
004ADD9C  push eax
004ADD9D  call dword ptr [00401248h]
```

O terceiro argumento do chamador é um ponteiro para WORD; seu conteúdo é lido e passado como comprimento à rotina de runtime. O segundo argumento da rotina chamada é encaminhado à chamada de formatação subsequente. A sequência é compatível com a construção de uma cadeia de caracteres repetindo o literal `"0"`; o valor de comprimento recebido do chamador é 4.

Trecho do chamador em `004AD754–004AD780`:

```asm
004AD754  mov word ptr [ebp-0B8h],4
004AD75D  mov dword ptr [ebp-07Ch],004DC280
004AD764  mov dword ptr [ebp-084h],00004003
004AD76E  lea edx,[ebp-0B8h]
004AD774  push edx
004AD775  lea eax,[ebp-07Ch]
004AD77B  push eax
004AD77C  lea ecx,[ebp-0BCh]
004AD77F  push ecx
004AD780  call 004ADD10
```

Pela ordem de empilhamento x86, a rotina chamada recebe:
- `[ebp+08h]` = endereço da variável local `[caller ebp-0BCh]`;
- `[ebp+0Ch]` = endereço da variável local `[caller ebp-07Ch]`;
- `[ebp+10h]` = endereço da WORD `[caller ebp-0B8h]`, cujo conteúdo é 4.

A sequência de runtime observada:
- `004ADD88` chama IAT `0040130C` (`__vbaVarDup`);
- `004ADD9D` chama IAT `00401248`, export ordinal 607 de MSVBVM60.DLL;
- `004ADDB3` chama IAT `00401094`, export ordinal 660 de MSVBVM60.DLL;
- `004ADDBF` chama IAT `00401028` (`__vbaVarMove`).

A identificação nominal dos ordinais 607 e 660 ainda precisa ser confrontada com a tabela de exports da DLL MSVBVM60.DLL correspondente ao executável. Portanto, este relatório não atribui nomes de API a esses dois ordinais sem prova adicional.

**Conclusão parcial:** a máscara é construída a partir do literal `"0"` com comprimento 4, resultando em `"0000"`. A semântica exata da chamada de formatação e a conversão do Variant de entrada ainda devem ser verificadas contra os exports de runtime.

## 3. Origem do valor em 004DC280

O chamador `Proc_11_16_4ACC40` faz:

```asm
004AD722  lea edx,[ebp-44h]
004AD725  push edx
004AD726  call dword ptr [004012E8h]
004AD72C  mov dword ptr [004DC280],eax
```

A rotina converte o conteúdo do Variant local em inteiro e grava o resultado em `004DC280`. O mesmo procedimento constrói o Variant local `[ebp-07Ch]` com ponteiro para esse global, e passa esse Variant por referência a `004ADD10`.

O contexto anterior em `004AD634–004AD710` prepara e consulta o campo `Cd_Franquia` de um objeto de dados, por meio de chamadas indiretas COM. O endereço de texto usado para esse campo é carregado em `004AD63A`. A associação do Variant `var_44` ao resultado dessa consulta é sustentada pela sequência de chamadas e pelo fluxo de valores, mas a interface COM concreta ainda não está identificada.

**Conclusão:** `004DC280` é preenchido com o resultado inteiro de `var_44`; o contexto aponta para o valor de `Cd_Franquia`. Não é um literal constante `1`, nem se deve fixar `"0001"` sem ler o valor efetivo em execução.

## 4. Relação com Proc_8_0 / GeraSenhaMetaNEW

O chamador também prepara `"0107"` e chama `Proc_8_0` em `004AD7B5`. O valor de franquia em `004DC280` é uma entrada separada da preparação de parâmetros anterior. Ainda é necessário fechar a correspondência posicional entre os argumentos de `Proc_8_0` e os segmentos consumidos pelo gerador, sem confundir:
- código/identificador da franquia;
- parâmetro literal `"0107"`;
- mês e ano derivados da data;
- segmentos criptografados de `_TabCod.ULTIMO`.

## 5. Próximas verificações

1. Obter a versão exata de `MSVBVM60.DLL` com SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e` e resolver os exports ordinais 607 e 660.
2. Resolver os offsets de vtable usados entre `004AD634` e `004AD710`, identificando o objeto/interface e confirmando o campo consultado.
3. Exportar referências de leitura/escrita de `004DC280` para distinguir o valor de franquia de quaisquer cópias/consumidores posteriores.
4. Confirmar a assinatura e a ordem dos argumentos de `Proc_8_0` e a associação ao argumento `arg_8` de `GeraSenhaMetaNEW`.
5. Só então executar a reprodução numérica integral do gerador.

## 6. Limites desta atualização

- Nenhuma execução dinâmica do Sorteio.exe foi realizada.
- Nenhum acesso ao banco de dados foi executado nesta etapa.
- Nenhum workflow Ghidra/REA foi disparado.
- Nenhum valor de franquia foi inventado ou presumido.

## 7. Confirmação adicional da leitura ADO de Cd_Franquia

O arquivo `decompiler/15_SORTEIO_EXE/03_CONTRATOS/COM_VTABLE_SLOT_MAP.csv` fornece correspondência de interface/slot para as duas chamadas do chamador:

- `004AD684: call [eax+28h]` corresponde a `ADODB.Fields15.get_Item` (IID `00000506-0000-0010-8000-00AA006D2EA4`, slot `0x28`).
- `004AD6E1: call [ecx+34h]` corresponde a `ADODB.Field20.get_Value` (IID `0000054C-0000-0010-8000-00AA006D2EA4`, slot `0x34`).

O nome de campo é preparado em `004AD63A` por meio do ponteiro `0041C224`, identificado no fluxo como `Cd_Franquia`. A sequência é, portanto:
1. obter `Fields("Cd_Franquia")`;
2. obter `Field.Value`;
3. converter o Variant retornado para inteiro em `004AD722–004AD726`;
4. gravar o inteiro em `004DC280`.

**Conclusão fortalecida:** `004DC280` é o identificador numérico de franquia lido do campo ADO `Cd_Franquia` do registro consultado pelo chamador. A interface/slots ADO estão identificados; o valor numérico efetivo depende dos dados retornados pelo banco em execução.

