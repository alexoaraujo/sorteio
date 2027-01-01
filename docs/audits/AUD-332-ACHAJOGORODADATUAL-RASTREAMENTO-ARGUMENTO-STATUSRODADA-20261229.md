# AUD-332 — Refinamento do argumento StatusRodada em AchaJogoRodadaAtual

**Data:** 2026-12-29
**Repositório:** `alexoaraujo/sorteio`
**Branch:** `docs/aud-242-form-descriptor-20261228`
**Binário:** `Sorteio/Sorteio.exe`, ref `main`
**Procedimento:** `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, início `004CE2B0`.

## 1. Argumento passado ao UPDATE

O CALL `004CE92D` alcança `Rotinas.Proc_14_8_4A9530`. A sequência de preparação imediatamente anterior é:

```asm
004CE8FD  66 C7 85 30 FF FF FF 00 00   mov word ptr [ebp-0xD0], 0
004CE904  8D 55 98                     lea edx, [ebp-0x68]
004CE907  52                           push edx
004CE908  FF 15 7C 12 40 00            call dword ptr [0040127C]
004CE90E  66 89 85 34 FF FF FF         mov word ptr [ebp-0xCC], ax
004CE915  8B 45 0C                     mov eax, [ebp+0x0C] ; pID_Rodada
004CE918  50                           push eax
004CE919  8D 8D 30 FF FF FF            lea ecx, [ebp-0xD0]
004CE91F  51                           push ecx
004CE920  8D 95 34 FF FF FF            lea edx, [ebp-0xCC]
004CE926  52                           push edx
004CE927  E8 FE AB FD FF               call 004A9530
```

A ordem dos argumentos do wrapper confirma:
- `[ebp-0xCC]`: primeiro argumento, `StatusRodada` (adTinyInt);
- `[ebp-0xD0]`: segundo argumento, `Fl_Interrompida` (adInteger), inicializado com zero;
- `[ebp+0x0C]`: terceiro argumento, `ID_Rodada`.

O valor de `StatusRodada` é copiado de `AX` após a chamada indireta em `0040127C`, recebendo como entrada o endereço da Variant local `[ebp-0x68]`. Isso estreita a origem imediata do argumento, mas não identifica ainda a semântica do valor retornado por essa rotina auxiliar nem a origem/atribuição anterior da Variant.



## 1.1. Resolução da chamada auxiliar e origem imediata de AX

A tabela de imports PE resolve o slot `0040127C` como `MSVBVM60.DLL!__vbaI2Var`. Portanto, não é uma função de negócio nem uma leitura de banco: é o helper VB6 de conversão de inteiro de 16 bits para Variant.

Imediatamente antes do helper, a rotina chama um método virtual no objeto/interface guardado em `[ebp-0xE8]`, usando o slot de vtable `+0x34`. O retorno EAX é preservado em local temporário e o valor de 16 bits é então convertido em Variant por `__vbaI2Var`. O valor AX é copiado para `[ebp-0xCC]), que é o argumento `StatusRodada` do UPDATE.

Assim, a cadeia demonstrada é:

`método COM virtual [interface+0x34] → retorno inteiro 16-bit → __vbaI2Var → [ebp-0xCC] → parâmetro StatusRodada`.

O objeto/interface e a semântica do método virtual ainda não foram identificados. Não é correto rotular seu retorno como um estado específico sem resolver essa interface e o método.

## 2. Consulta posterior de StatusRodada

A mesma função contém uma referência independente ao SQL textual:

`Select StatusRodada From Rodadas Where ID_Rodada = `

A referência está em `004CFFD5`; o nome de campo `StatusRodada` também é referenciado em `004D024A`. Essa consulta posterior pertence ao fluxo de verificação da rodada. Não foi usada como prova de que seu resultado alimenta retroativamente o argumento do UPDATE em `004CE92D`, pois ocorre depois do CALL de atualização.

## 3. Conclusão refinada

- Confirmado: `StatusRodada` do UPDATE vem de uma palavra local em `[ebp-0xCC]`.
- Confirmado: essa palavra recebe `AX) da chamada indireta `[0040127C]`, cujo argumento é a Variant local `[ebp-0x68]`.
- Confirmado: `Fl_Interrompida` é passado a partir de `[ebp-0xD0]`, inicializado explicitamente com zero.
- Não confirmado: qual valor numérico de estado é produzido, qual é o nome/contrato da função auxiliar e como a Variant é preenchida antes da chamada.

Portanto, não se atribui ainda um rótulo de negócio ou valor enum a esse argumento. A consulta posterior a `StatusRodada` é mantida como evidência separada.

## 4. Próxima investigação

1. Resolver o endereço IAT `0040127C` e a assinatura da função auxiliar.
2. Rastrear todas as escritas na Variant local `[ebp-0x68]` dentro de `AchaJogoRodadaAtual`.
3. Determinar se a Variant recebe um literal, resultado de função VB6 ou valor derivado de estado anterior.
4. Só então correlacionar o resultado com a enumeração parcial de `Programacao.Situacao` e com os outros estados de `Rodadas.StatusRodada`; são colunas distintas e não devem ser confundidas.

## 5. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhum UPDATE foi executado, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


### Resolution addendum ? input Variant provenance (AUD-924)

The formerly unresolved Variant `[EBP-0x68]` is populated at `004CE8C0` by `Field20.get_Value` on the Field returned by `Fields15.get_Item("Cd_Jogada")`. `__vbaI2Var` then converts that value for the `StatusRodada` parameter. The specific call at `004CE8C0` is resolved; other `+0x34` calls in the procedure are not automatically assigned this identity. See AUD-924.
