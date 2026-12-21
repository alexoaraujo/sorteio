# Recovery R42 — readback do disassembly A2: comparadores temporais e chamadas vtable AC

## Fonte examinada

`decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_2.txt`, mapa de instruções do PE original. Diferentemente do mapa B2, o mapa A2 contém os endereços exatos da rotina `Proc_8_0` nos intervalos relevantes.

## 1. Comparação temporal: sequência real recuperada

A região `0048C28C–0048C426` contém esta sequência:

- `0048C2B1`: chamada a `rtcGetMonthOfYear` usando Variant derivado de `arg_10`.
- `0048C2D5`: chamada a `rtcGetMonthOfYear` usando Variant derivado de `var_2C`.
- `0048C2FC` e `0048C34A`: chamadas a `rtcGetYear` usando os dois valores temporais em temporários distintos.
- `0048C323` e `0048C371`: chamadas adicionais a `rtcGetYear` para formar os operandos Variant paralelos.
- `0048C386`: chamada indireta pela IAT em `00401158`, após empilhar três endereços de Variants.
- `0048C3A2`: chamada indireta pela IAT em `004010C0`, após empilhar quatro endereços/ponteiros de Variants.
- `0048C3B0`: chamada indireta pela IAT em `00401204`.
- `0048C3CC`: nova chamada pela IAT em `00401158`.
- `0048C3DA`: chamada pela IAT em `004011B4`.
- `0048C3E1`: chamada pela IAT em `0040113C`; o resultado é armazenado em `[ebp-7Ch]`.
- `0048C40A–0048C41A`: chamada ao helper de runtime de seis argumentos, seguida do teste de `[ebp-7Ch]`.
- `0048C426`: se o teste resulta zero, salta para `0048CEB9`; caso contrário, cai em `0048C42C`, onde prepara a chamada a `Proc_8_2` em `0048C437`.

A ordem de extração de mês/ano e a polaridade do desvio final estão demonstradas. Entretanto, o mapa A2 não fornece a tabela de importação/IAT simbólica dos endereços `00401158`, `004010C0`, `00401204`, `004011B4` e `0040113C`. Assim, não atribuo nomes de operadores VB6 a esses cinco endereços apenas por suposição.

**Conclusão limitada:** a condição composta calculada com mês/ano determina se o fluxo chama `Proc_8_2` (ramo não zero) ou segue pelo ramo alternativo em `0048CEB9` (zero). Ainda não é possível expressar com rigor a condição como “data atual maior/menor que data armazenada” sem resolver os símbolos IAT e a semântica/ordem dos operadores.

## 2. Chamadas vtable em 0048B406 e 0048CE64

O disassembly mostra o mesmo padrão nos dois locais:

```asm
; caminho A
0048B3F7  mov edx,[ebp-64h]
0048B3FD  mov eax,[edx]
0048B3FF  mov ecx,[ebp-64h]
0048B405  push ecx
0048B406  call [eax+0ACh]

; caminho B
0048CE55  mov edx,[ebp-64h]
0048CE5B  mov eax,[edx]
0048CE5D  mov ecx,[ebp-64h]
0048CE63  push ecx
0048CE64  call [eax+0ACh]
```

Os dois caminhos invocam o mesmo offset de vtable, `0xAC`, sobre o objeto armazenado em `[ebp-64h]`. O mapa `COM_VTABLE_SLOT_MAP.csv` confirma outros métodos do IID `ADODB.Recordset15` (`0000050E-0000-0010-8000-00AA006D2EA4`) nos offsets `0x34`, `0x50`, `0x54`, `0x98`, `0xA0` e `0xA4`.

No contrato ADO clássico de `ADODB.Recordset15`, o offset `0xAC` corresponde a `Update`. A identificação é coerente com o objeto de Recordset usado no fluxo de leitura/escrita dos campos. Porém, o mapa local ainda não contém uma linha de evidência que associe diretamente o ponteiro em `[ebp-64h]` ao IID por QueryInterface/producer; por isso, classifico a chamada como **compatível com Recordset15.Update**, não como identificação final independente de IID.

## 3. Consequência para a persistência

A hipótese de que os dois blocos sejam pontos de atualização do Recordset ganhou suporte estrutural: os dois fazem dispatch pelo mesmo offset `0xAC` no mesmo local de variável. Isso não demonstra, isoladamente, qual campo recebe o valor, nem permite afirmar que a chamada grave especificamente `ULTIMO` sem rastrear a preparação dos Variants/Fields imediatamente antes de cada bloco.

## 4. Estado atualizado

- Disassembly de comparação temporal: recuperado de A2.
- Ordem de extração Month/Year: confirmada.
- Ramo de decisão: zero segue para `0048CEB9`; não zero chama `Proc_8_2`.
- Símbolos IAT dos comparadores: pendentes.
- Chamadas `0048B406` e `0048CE64`: offset `0xAC` confirmado em ambas; compatível com `ADODB.Recordset15.Update`, mas IID do receptor ainda não ligado diretamente.
- Campo/valor efetivamente atualizado em cada caminho: pendente.
- Senha efetiva: não calculada; não inferida por brute force.

## Próximo passo técnico

Resolver a IAT do PE para os cinco endereços acima e seguir a origem do objeto `[ebp-64h]` desde sua atribuição/QueryInterface. Em seguida, mapear os Variants preparados antes de cada chamada `+0xAC` para determinar qual coluna e valor são atualizados.
