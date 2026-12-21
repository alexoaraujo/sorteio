# Recovery R34 — assinatura real de Proc_8_0 e separação de argumentos

Data da análise: 2026-12-21  
Executável: `Sorteio/Sorteio.exe`  
Git blob SHA do executável: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
Branch: `decompiler`

## 1. Assinatura nativa confirmada

A função `Proc_8_0` começa em `00489B40`. O chamador em `004AD7A8–004AD7B5` empilha, nesta ordem:

```asm
004AD7A8  push 004DC284
004AD7AD  lea eax,[ebp-2Ch]
004AD7B0  push eax
004AD7B1  lea ecx,[ebp-28h]
004AD7B4  push ecx
004AD7B5  call 00489B40
```

Pela convenção x86, a função recebe:

- `arg_8` = endereço da variável local do chamador em `[ebp-28h]`;
- `arg_C` = endereço da variável local do chamador em `[ebp-2Ch]`;
- `arg_10` = endereço global `004DC284`.

## 2. Tipos efetivamente usados

A desmontagem recuperada de `basSenhaMes.bas` confirma:

### `arg_8` e `arg_C`: duas cadeias BSTR por referência

Em `0048A7A1–0048A7AD`, a função desreferencia cada argumento e concatena os ponteiros BSTR:

```asm
mov ecx, arg_8
mov edx, [ecx]
push edx
mov eax, arg_C
mov ecx, [eax]
push ecx
call [__vbaStrCat]
```

A cadeia resultante é concatenada com os componentes derivados do mês/ano e armazenada em `004DC188` no ramo de inicialização quando `ULTIMO` está vazio.

### `arg_10`: ponteiro para DATE (OLE Automation DATE)

Em `0048A209–0048A214`, a função copia os dois DWORDs de `[arg_10]` e `[arg_10+4]`, preservando os 8 bytes do valor de data. Em seguida, constrói Variants com tipo `00004007h` (Variant ByRef + Date) e passa o endereço a:

- `rtcGetMonthOfYear` em `0048A740–0048A75E`;
- `rtcGetYear` em `0048A764–0048A785`.

Isso caracteriza `arg_10` como referência a um valor DATE de 8 bytes, não como um identificador inteiro de franquia e não como uma Variant completa de 16 bytes.

## 3. Separação de `004DC280` e `004DC284`

A origem de `004DC280` foi fechada no relatório R33: é o inteiro obtido de `Fields("Cd_Franquia").Value`.

Já `004DC284` é passado como terceiro argumento de `Proc_8_0`, que o consome como data de 8 bytes. Portanto:

- `004DC280`: identificador numérico de franquia (4 bytes);
- `004DC284`: início do armazenamento de DATE (8 bytes) passado ao algoritmo.

Os dois endereços são adjacentes, mas têm semânticas diferentes. Não se deve usar `004DC280` como `arg_10`, nem inferir que `004DC284` contenha uma segunda metade do identificador de franquia. A interpretação DATE é sustentada pelo uso em runtime de `rtcGetMonthOfYear` e `rtcGetYear`.

## 4. Construção do valor de 12 caracteres

No ramo de inicialização, `Proc_8_0`:

1. obtém mês e ano de `arg_10`;
2. extrai os dois últimos caracteres do ano;
3. concatena `arg_8` e `arg_C`;
4. passa os componentes de mês e ano pelas rotinas auxiliares de padding;
5. concatena os quatro componentes e grava o BSTR final em `004DC188`.

O fluxo em `0048A7A1–0048A83E` prova a concatenação das duas cadeias recebidas e a escrita em `004DC188`. O relatório não fixa ainda qual das duas cadeias é o literal `"0107"`: isso depende da confirmação dos valores atribuídos às variáveis locais do chamador antes de `004AD7B5`.

## 5. Relação com GeraSenhaMetaNEW

A rotina em `0048DDD0` é a implementação nativa de `GeraSenhaMetaNEW`; ela lê mês e ano a partir das posições 9–12 da cadeia de entrada, e os quatro primeiros caracteres como parâmetro numérico N.

O fluxo já prova que `Proc_8_0` cria `004DC188` com duas cadeias e a data do terceiro argumento. Ainda falta confirmar os valores efetivos das duas cadeias locais no chamador e seguir as chamadas auxiliares entre a geração de `004DC188` e a invocação de `GeraSenhaMetaNEW` em todos os ramos.

## 6. Estado e pendências objetivas

Confirmado:
- assinatura posicional dos três argumentos;
- `arg_8` e `arg_C` são endereços de BSTR;
- `arg_10` é ponteiro para DATE de 8 bytes;
- `004DC280` é o código numérico de franquia;
- `004DC284` é o armazenamento de data usado para mês/ano;
- `004DC188` recebe a cadeia composta no ramo de inicialização.

Pendente:
1. ler o valor efetivo de DATE em `004DC284` no chamador e confirmar sua origem (data do servidor ou outro campo);
2. recuperar os conteúdos das duas BSTR locais `[caller ebp-28h]` e `[caller ebp-2Ch]` imediatamente antes da chamada;
3. seguir a chamada de `Proc_8_0` aos helpers `0048D1E0`, `0048D730` e ao gerador, identificando os argumentos efetivos;
4. resolver ordinais MSVBVM60 607 e 660, ainda sem nome atribuído;
5. executar a reprodução numérica somente depois de confirmar todos os valores de entrada.

## 7. Limites

Nenhuma execução dinâmica do executável, consulta ao banco ou workflow Ghidra/REA foi realizada nesta etapa. Nenhum valor de data, franquia ou senha foi presumido.
