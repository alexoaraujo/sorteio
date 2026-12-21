# Recovery R36 — origem dos argumentos de Proc_8_0 e produtor da DATE

## Escopo e fonte

Leitura do mapa de desmontagem do PE em `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_B_2.txt`, bloco `004ACC40–004ADD0F`, confrontado com `PE_MAP_B_1.txt`, bloco `004A1DE0`.

A identificação de rotina no mapa atual é:

- `qryBINGO.bas Proc_11_16_4ACC40` em `004ACC40`.
- O chamador não deve ser rotulado como `Rotinas.Proc_14_13` ao documentar a versão do mapa PE atual. O nome/índice de `Sorteio/decompile/Sorteio.txt` é um inventário antigo e difere da identificação no mapa PE.

## 1. Valores dos argumentos no call-site

Em `004AD7A8–004AD7B5`:

```asm
004AD7A8 push 004DC284
004AD7AD lea eax,[ebp-2Ch]
004AD7B0 push eax
004AD7B1 lea ecx,[ebp-28h]
004AD7B4 push ecx
004AD7B5 call 00489B40
```

Assim, para `Proc_8_0`:

- `arg_8` recebe o endereço da BSTR local `[ebp-28h]`.
- `arg_C` recebe o endereço da BSTR local `[ebp-2Ch]`.
- `arg_10` recebe `004DC284`, endereço do armazenamento DATE.

## 2. Origem imediata da BSTR arg_C

Imediatamente antes da chamada:

```asm
004AD785 mov edx,0041EFC0
004AD78A lea ecx,[ebp-2Ch]
004AD78D call [004012B8]
```

A rotina de runtime chamada com o ponteiro para `0041EFC0` e destino `[ebp-2Ch]` inicializa a BSTR local. Portanto, o argumento `arg_C` deriva de uma constante/string estática em `0041EFC0`, e não de uma senha digitada nem do campo `Cd_Franquia`.

**Ainda não foi recuperado o texto da constante**: o mapa de instruções registra o endereço de origem, mas não contém a representação textual do objeto BSTR nesse endereço. Não atribuir a ela um texto presumido.

## 3. Origem imediata da BSTR arg_8

O bloco anterior faz a conversão/transferência de um Variant local:

```asm
004AD793 lea edx,[ebp-44h]
004AD796 push edx
004AD797 call [00401040]
004AD79D mov edx,eax
004AD79F lea ecx,[ebp-28h]
004AD7A2 call [00401358]
```

O Variant em `[ebp-44h]` é o mesmo local usado no bloco de leitura de `Fields("Cd_Franquia").Value` imediatamente antes:

- `004AD634` prepara a leitura do campo.
- `004AD63A` aponta para a string `Cd_Franquia` em `0041C224`.
- `004AD684` chama o acesso a `Fields.Item`.
- `004AD6E1` chama `Field.Value`.
- `004AD722` passa `[ebp-44h]` ao conversor inteiro.
- `004AD72C` grava o inteiro resultante em `004DC280`.

O par de chamadas em `004AD793–004AD7A2` extrai/converte o Variant local para BSTR e transfere o resultado para `[ebp-28h]`. Isso liga `arg_8` ao valor obtido de `Cd_Franquia`, representado como string. O inteiro numérico também é armazenado em `004DC280`.

Limite: a assinatura simbólica exata dos helpers de runtime em `00401040` e `00401358` ainda deve ser confirmada pelo mapa de imports/thunks antes de nomear essas operações com maior precisão. A proveniência pelo fluxo de dados local, contudo, está estabelecida.

## 4. Produtor do DATE em 004DC284

O mapa mostra, no caller `004ACC40`:

```asm
004ACF65 call 004A1DE0
004ACF6A fstp qword ptr [004DC284]
```

Portanto, `004DC284` recebe diretamente o valor floating-point/DATE retornado pela rotina `004A1DE0` (`basSORTEIO.Proc_13_0` no inventário de procedimentos). A data não é um valor literal empilhado no call-site, nem deve ser inferida a partir de `004DC280`.

A rotina `004A1DE0` é extensa e contém operações COM/ADO; sua semântica interna e a fonte final da data ainda precisam ser isoladas. O resultado aqui fechado é a relação de produtor: retorno numérico de `004A1DE0` → `FSTP` em `004DC284` → `arg_10` de `Proc_8_0`.

## 5. Estado consolidado dos três argumentos

| Argumento | Origem demonstrada | Conteúdo concreto |
|---|---|---|
| `arg_8` | Variant do campo `Cd_Franquia`, convertido/transferido para BSTR local `[ebp-28h]` | depende do valor do registro consultado |
| `arg_C` | constante BSTR em `0041EFC0`, copiada para `[ebp-2Ch]` | texto ainda não extraído |
| `arg_10` | retorno de `004A1DE0`, gravado por `FSTP` em `004DC284` | DATE efetivo ainda não avaliado |

## 6. Próxima pendência técnica

1. Resolver o objeto BSTR apontado por `0041EFC0` (descriptor/length/data e bytes).
2. Desmontar `004A1DE0` até localizar a origem da data retornada.
3. Confirmar os protótipos dos helpers de runtime `00401040`, `004012B8` e `00401358`.
4. Só então calcular os dois segmentos de entrada de `Proc_8_0` e reproduzir a geração mensal com data efetiva.

Nenhuma senha final foi inferida ou inventada nesta etapa.


## 7. Refinamento da origem de DATE por contrato da rotina 004A1DE0

A leitura do inventário técnico em `decompiler/15_SORTEIO_EXE/README.md` identifica `004A1DE0` como a rotina que executa:

```sql
SELECT getDate() as Dt_Atual
```

e abre o Recordset em `004A211A`. Isso fecha a origem lógica do valor que o caller captura em `004ACF6A`: a DATE passada a `Proc_8_0` vem da data/hora do servidor SQL, não necessariamente do relógio local da máquina cliente.

Fluxo confirmado em conjunto:

1. `004ACC40` chama `004A1DE0` em `004ACF65`.
2. `004A1DE0` consulta `getDate()` no SQL Server.
3. O valor DATE retornado é armazenado por `FSTP qword ptr [004DC284]` em `004ACF6A`.
4. `004DC284` é passado como `arg_10` para `Proc_8_0` em `004AD7A8`.
5. `Proc_8_0` extrai mês e ano dessa DATE com os helpers VB6 já mapeados em R34.

**Consequência:** para reproduzir o cálculo de uma instalação histórica, é necessário conhecer a data efetivamente retornada pelo SQL Server naquele acesso (ou o DATE preservado no estado da execução). A data do backup, a data do arquivo e a data atual do ChatGPT não substituem esse valor.

## 8. Próximo limite restante

A data agora tem origem lógica identificada (`getDate()` do SQL Server). Ainda faltam o texto da constante BSTR `0041EFC0`, a confirmação simbólica dos três helpers de runtime e a leitura do valor efetivo do servidor no instante relevante. Sem esses dados não há base para emitir senha final.
