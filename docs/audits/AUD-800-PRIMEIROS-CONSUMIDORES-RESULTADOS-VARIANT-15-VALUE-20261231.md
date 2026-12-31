# AUD-800 — Primeiros consumidores dos resultados VARIANT dos 15 acessos Value — 2026-12-31

## Objetivo

Seguir o ponteiro pVarResult devolvido por `__vbaLateIdCallLd` e identificar o primeiro consumidor estático de cada resultado Value, sem presumir conversões ou semântica de negócio não demonstradas.

## Fontes

- `PE_MAP_A_3.txt`, blob SHA `9ba3bf684baa6ad6703d36af49556887785a3179`.
- `Sorteio.exe`, Git blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- IAT import inventory: `DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv` e artifact `18329341297`.
- Runtime disassembly: artifact `16752856066`, ZIP SHA-256 `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- Resultado/ABI: AUD-798 e AUD-799.

## 1. Como o retorno chega ao caller

AUD-798/799 confirmam:
- IDispatch::Invoke escreve o VARIANT em pVarResult, endereço passado como primeiro argumento de `__vbaLateIdCallLd`.
- O wrapper `66108B65` retorna esse mesmo endereço em EAX.
- O caller faz `add esp, 0x10` e passa EAX a operações subsequentes.
- O resultado é, portanto, um ponteiro para VARIANT local, não um escalar já convertido.

## 2. Helpers de consumo identificados na IAT

| IAT | Helper | Comportamento observado |
|---|---|---|
| 0040126C | `__vbaVarCat` | concatenação de Variant |
| 00401080 | `__vbaVarCmpNe` | comparação Variant diferente |
| 004012F0 | `__vbaVarCmpEq` | comparação Variant igual |
| 004012D4 | `__vbaR8Var` | helper de conversão Variant/R8 |

As identidades vêm da Import Directory do próprio Sorteio.exe, não de nomes candidatos.

## 3. __vbaVarCat — caminho date/time

Export runtime `__vbaVarCat` em `660E5E41`. O corpo:
- recebe três ponteiros nos parâmetros de stack;
- examina VARTYPE dos dois operandos;
- trata VARTYPE 7 e 11 em caminhos específicos de conversão para BSTR;
- chama o helper global em `[6610EDC8]` para a operação de concatenação;
- trata HRESULT negativo por helper de erro;
- devolve o endereço do destino.

Exemplo no callsite `00494E79`:

```asm
00494E7F  add esp, 10h
00494E82  push eax              ; pVarResult
00494E83  lea ecx, [ebp-CC]     ; operando anterior
00494E89  push ecx
00494E8A  lea edx, [ebp-68]     ; destino
00494E8D  push edx
00494E8E  call [0040126C]       ; __vbaVarCat
```

Nos quatro callsites date/time, o pVarResult é incorporado a uma cadeia de concatenação de Variants. Nos blocos subsequentes, o retorno anterior é preservado na pilha como operando para a concatenação seguinte. Isso comprova uma cadeia de concatenação, mas não autoriza rotular o texto final como SQL ou afirmar o seu conteúdo sem rastrear todos os operandos.

## 4. Comparações Variant

- `004950B0` (cboTipoRodada, DISPID 0x2E): primeiro consumidor em `004950C5`, IAT `00401080`, `__vbaVarCmpNe`.
- `004950EF` (txtVl_Cartela, DISPID 0): primeiro consumidor em `00495107`, IAT `004012F0`, `__vbaVarCmpEq`.

A evidência demonstra comparação Variant (não igual / igual), mas os operandos comparados precisam ser rastreados antes de atribuir significado de validação ou regra de negócio.

## 5. Cópias de 16 bytes — __vbaChkstk e temporários VARIANT

Nos callsites `00495852`, `00495954`, `00495A56`, `00495B58`, `00495C5A`, `00495D5C`, `00495E5E` e `00495F60`, o padrão após LateId é:
- mover EAX (pVarResult) para ECX;
- carregar literal 16 em EAX;
- chamar `0040C690`;
- copiar quatro DWORDs da origem apontada por ECX para o endereço retornado em EAX;
- chamar novamente `0040C690` com tamanho 16.

A desmontagem direta do executável via GNU objdump mostrou que `0040C690` é um thunk de seis bytes `FF 25 6C 11 40 00`, que salta para a IAT `0040116C`; a Import Directory identifica `0040116C` como `MSVBVM60.DLL!__vbaChkstk`. Portanto, a rotina é uma sondagem/alocação de espaço de pilha, não uma função de cópia/Variant. O código subsequente copia 16 bytes de pVarResult para o espaço temporário recém-alocado. A classificação do primeiro consumidor passa a confirmada como stack probe + cópia de 16 bytes.

## 6. Conversão para R8 — txtIntervalo

No callsite `00496304`, imediatamente após o cleanup LateId:
- o local de pVarResult `[ebp-58]` é empilhado;
- um local de destino/temporário `[ebp-CC]` é preparado;
- chama-se IAT `004012D4`, identificada como `__vbaR8Var`.

Isto confirma que o valor VARIANT de `txtIntervalo` entra em um helper de conversão para R8. O valor numérico efetivo e a política de coerção/erro dependem do runtime e não são calculados nesta auditoria.

## 7. Matriz de primeiros consumidores

| Callsite | Controle | Primeiro consumidor | Estado |
|---|---|---|---|
| 00494E79 | txtDt_Inicio | __vbaVarCat | Confirmado |
| 00494EB8 | txtHr_Inicio | __vbaVarCat | Confirmado |
| 00494F48 | txtDt_Fim | __vbaVarCat | Confirmado |
| 00494F87 | txtHr_Fim | __vbaVarCat | Confirmado |
| 004950B0 | cboTipoRodada | __vbaVarCmpNe | Confirmado |
| 004950EF | txtVl_Cartela | __vbaVarCmpEq | Confirmado |
| 00495852 | txtVl_Cartela | __vbaChkstk + cópia 16 bytes | Confirmado |
| 00495954 | txtVl_Serie | __vbaChkstk + cópia 16 bytes | Confirmado |
| 00495A56 | txtVl_Linha | __vbaChkstk + cópia 16 bytes | Confirmado |
| 00495B58 | txtVl_Bingo | __vbaChkstk + cópia 16 bytes | Confirmado |
| 00495C5A | txtQt_BolaMaxima | __vbaChkstk + cópia 16 bytes | Confirmado |
| 00495D5C | cboTipoSerie | __vbaChkstk + cópia 16 bytes | Confirmado |
| 00495E5E | txtQt_CartJogador | __vbaChkstk + cópia 16 bytes | Confirmado |
| 00495F60 | cboTipoRodada | __vbaChkstk + cópia 16 bytes | Confirmado |
| 00496304 | txtIntervalo | __vbaR8Var | Confirmado |

A matriz CSV completa foi registrada em `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_CMDPROCESSAR_LATEID_RESULT_CONSUMERS.csv`.

## 8. Próxima etapa — AUD-801

- Recuperar o consumidor dos temporários VARIANT após a cópia e determinar as conversões/uso subsequentes.
- Seguir os operandos da cadeia VarCat e o resultado das comparações.
- Correlacionar a conversão R8 com os tipos e flags de Value do TypeLib.
- Não reconstruir regras de negócio com base apenas nos operadores comparativos.

## Salvaguardas

- Apenas bytes e desmontagem estática.
- Nenhum EXE/DLL/OCX executado ou carregado.
- Nenhuma conexão ou escrita em banco.
- Nenhuma credencial reconstruída.
- Nenhum merge realizado.

## Conclusão

AUD-800 identifica consumidores imediatos para os 15 VARIANTs: concatenação para os quatro campos data/hora, comparações Variant para um combo e um campo numérico, cópias de 16 bytes após __vbaChkstk para oito campos e conversão Variant/R8 para intervalo. A interpretação de regras de negócio e a interpretação dos temporários copiados permanecem pendentes.


## 9. Confirmação por disassembly integral do thunk e CI

O workflow foi ampliado para executar GNU objdump em bytes-only no intervalo `0040C690..0040C6B0`. O artifact do run verde `52964135522` contém:

```asm
0040c690: ff 25 6c 11 40 00  jmp DWORD PTR ds:0x40116c
0040c696: ff 25 1c 12 40 00  jmp DWORD PTR ds:0x40121c
```

A IAT `0040116C` é `MSVBVM60.DLL!__vbaChkstk`. ZIP do artifact `18328847591`, SHA-256 `c2322e77af7f8d5205352cf19f50f0cdd1c7a62d0db3cedd5bb812b4e80fb1e5`. O primeiro thunk confirma diretamente a identidade do alvo `0040C690`.

Run GitHub Actions `52964135522`: completed/success. Python control-value tests 4/4 PASS; C# .NET 8 Build succeeded; PE tests 2/2 PASS; TypeLib focused 10/10 PASS; suite `tools/tests` 27/27 PASS; 237 imports; 4 OCXs, 223 TypeInfos, 930 funções, 988 variáveis. O primeiro run com o objdump window amplo falhou apenas no filtro de texto do VA; o intervalo foi alinhado no entrypoint e o run seguinte confirmou o thunk e passou.


## 10. IAT __vbaChkstk e CI integrada final

A IAT `0040116C` foi adicionada ao contrato de imports como `MSVBVM60.DLL!__vbaChkstk`, usada pelo thunk `0040C690`. O workflow agora valida também esse quarto endereço.

Run GitHub Actions `52964262502`, commit `3e2fe4e7201a000db9249fae0549af763fc0134f`: completed/success, job `parser-tests` success.
- IATs validadas: `004010FC=__vbaObjSet`, `004011D4=__vbaLateIdCallLd`, `0040126C=__vbaVarCat`, `0040116C=__vbaChkstk`.
- Total imports: 237.
- Python control-value: 4/4 PASS; PE parser: 2/2 PASS; TypeLib parser: 10/10 PASS; suite `tools/tests`: 27/27 PASS.
- C# .NET 8: Build succeeded.
- OCXs: 4 binários, 223 TypeInfos, 930 funções, 988 variáveis.
- Artifact ID `18328034497`, 83.078 bytes.
