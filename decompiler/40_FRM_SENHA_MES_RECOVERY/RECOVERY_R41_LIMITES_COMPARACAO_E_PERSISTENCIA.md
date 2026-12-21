# Recovery R41 — fechamento de comparação temporal e persistência ADO: limite documental

## Escopo

Continuação da análise de `basSenhaMes.Proc_8_0` (VA `00489B40`), após R40. Foram relidos o mapa de chamadas COM versionado em `decompiler/15_SORTEIO_EXE/03_CONTRATOS/COM_VTABLE_SLOT_MAP.csv`, o mapa PE B2 e os relatórios R39/R40.

## Resultado confirmado nesta etapa

1. O mapa COM atual documenta explicitamente:
   - `ADODB.Recordset15`: `get_BOF` slot `0x34`, `get_EOF` `0x50`, `get_Fields` `0x54`, `MoveFirst` `0x98`, `Open` `0xA0`, `Requery` `0xA4`.
   - `ADODB.Fields15.get_Item`: slot `0x28`.
   - `ADODB.Field20.get_Value`: slot `0x34`.
2. O mapa não contém entradas de `ADODB.Recordset15` para os métodos de escrita invocados nos endereços `0048B406` e `0048CE64`; também não associa esses VAs a um IID/slot.
3. Portanto, o mapa existente comprova o caminho de leitura de `ULTIMO`/campos, mas **não autoriza** nomear as chamadas finais como `AddNew`, `Update`, `put_Value` ou qualquer outro método.
4. R40 já estabelece que `var_2C` é a DATE construída a partir de `01/MM/AA` persistido e que `arg_10` é a DATE retornada por `SELECT getDate() AS Dt_Atual`. O controle usa mês/ano, mas os relatórios atualmente disponíveis não preservam os pushes completos e a sequência de instruções das chamadas `__vbaVarCmpGt`/`__vbaVarCmpGe` em `0048C386–0048C3E1`.
5. O arquivo `PE_MAP_B_2.txt` existente é um mapa parcial de regiões selecionadas; a busca por VAs `0048C2xx/0048C3xx`, `0048B406` e `0048CE64` não retornou linhas de instrução correspondentes. A listagem de nomes de procedimentos em `Sorteio.txt` não substitui o disassembly dessas regiões.

## Conclusão técnica

Não é possível fechar, com a evidência versionada consultada nesta etapa, (a) a orientação exata das desigualdades de mês/ano e (b) o nome/efeito das chamadas COM finais de persistência. Qualquer conclusão como “expira quando a data atual é maior/menor” ou “a chamada executa Recordset.Update” seria uma hipótese, não um resultado demonstrado.

## Próximo artefato necessário

Extrair do PE original `decompiler/sorteio_original/Sorteio.exe` uma listagem de instruções com bytes e endereços para:

- `0048C280–0048C470` (comparação temporal);
- `0048B3C0–0048B450` (primeiro caminho COM final);
- `0048CE00–0048CEB0` (segundo caminho COM final).

Para nomear os métodos COM, a listagem deve incluir a origem do ponteiro de interface (objeto/QueryInterface ou IID) e o offset exato de vtable em cada chamada. Para fechar a expressão temporal, deve incluir a ordem de pushes e os destinos dos helpers runtime.

## Estado

- Segmentos XOR de `ULTIMO`: demonstrados em R35.
- Comparação dos dois primeiros segmentos com `arg_8`/`arg_C`: demonstrada em R38.
- Componentes de data dos segmentos 3 e 4: demonstrados em R40.
- Fonte de `arg_10` (`getDate()` do SQL Server): demonstrada em R36.
- Sentido final da comparação temporal: pendente por falta do disassembly completo da região.
- Métodos COM finais e semântica da gravação: pendentes por falta do mapeamento IID/slot dessas chamadas.
- Senha efetiva: não calculada nem inferida por força bruta; ainda depende da reconstrução integral de `GeraSenhaMetaNEW` e dos valores de execução pertinentes.
