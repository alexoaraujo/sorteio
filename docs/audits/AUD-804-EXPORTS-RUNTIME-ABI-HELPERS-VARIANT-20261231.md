# AUD-804 — Recuperação dos exports runtime e contratos estruturais dos helpers VARIANT — 2026-12-31

## Objetivo

Avançar AUD-803 identificando os pontos de entrada reais na MSVBVM60.DLL para os quatro imports IAT agora resolvidos. Registrar apenas ABI e efeitos estruturais diretamente observáveis na desmontagem estática, sem extrapolar coerções, regras de comparação ou semântica de negócio.

## Proveniência e integridade

- DLL: `decompiler/sorteio_original/MSVBVM60.DLL`.
- Branch de evidência: `audit/dbbingo-origem-2004-20261215`.
- Git blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`.
- Tamanho: 1.386.496 bytes.
- PE ImageBase: `0x66000000`.
- Export Directory RVA: `0x23000`.
- Export directory: 1.911 funções, 635 nomes.
- Disassembly textual: artifact run `49289183316`, artifact `16752856066`, ZIP SHA-256 `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- O artifact foi baixado e lido como ZIP/texto; nenhum binário foi executado ou carregado.

## 1. Resolução PE IAT → export runtime

A export directory da DLL foi analisada diretamente a partir dos bytes do PE, usando ImageBase e os arrays de export names/ordinals/function RVAs. Os quatro nomes importados em AUD-803 foram encontrados na export directory:

| IAT VA | Import | Ordinal | Export RVA | Runtime VA |
|---|---|---:|---:|---:|
| 00401080 | `__vbaVarCmpNe` | 458 | 0x0D9997 | 0x660D9997 |
| 004012F0 | `__vbaVarCmpEq` | 453 | 0x0D9962 | 0x660D9962 |
| 00401204 | `__vbaVarAnd` | 451 | 0x1095C9 | 0x661095C9 |
| 004012D4 | `__vbaR8Var` | 378 | 0x0E431E | 0x660E431E |

A coluna runtime VA foi calculada como ImageBase + Export RVA. Os registros foram adicionados ao CSV contratual `DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv`. Esta resolução liga cada nome importado ao seu ponto de entrada; a semântica de cada rotina continua limitada ao que o corpo estático demonstra.

## 2. __vbaVarCmpEq — wrapper 0x660D9962

Trecho observado:

```asm
66109962  push dword ptr [esp+0x0c]
66109966  push dword ptr [esp+0x0c]
6610996A  push 0
6610996C  call 66109696
66109971  mov ecx,eax
66109973  mov eax,[esp+4]
66109977  cmp ecx,2
6610997A  jne 66109984
6610997C  mov word ptr [eax],1
66109981  ret 0x0c
66109984  mov cx,[ecx*4+0x6602E954]
6610998C  mov word ptr [eax],0x0b
66109991  mov word ptr [eax+8],cx
66109995  jmp 66109981
```

Observações sustentadas:

- O wrapper encaminha dois valores da pilha original e o literal zero para a rotina comum `66109696`.
- O ponteiro original que permanece no topo após a chamada é usado como destino em EAX.
- A rotina grava palavras no destino: no caminho `ECX == 2`, escreve `1` no primeiro WORD; no outro caminho, escreve `0x0B` no primeiro WORD e uma palavra selecionada por índice em `[destino+8]`.
- `ret 0x0c` confirma limpeza de três DWORDs de argumentos pelo wrapper.
- A sequência é compatível com escrita de uma estrutura VARIANT de saída, mas esta auditoria registra os offsets/valores sem atribuir significado lógico aos códigos gravados.

## 3. __vbaVarCmpNe — wrapper 0x660D9997

A estrutura é paralela ao wrapper Eq:

```asm
66109997  push dword ptr [esp+0x0c]
6610999B  push dword ptr [esp+0x0c]
6610999F  push 0
661099A1  call 66109696
661099A6  mov ecx,eax
661099A8  mov eax,[esp+4]
661099AC  cmp ecx,2
661099AF  jne 661099B9
661099B1  mov word ptr [eax],1
661099B6  ret 0x0c
661099B9  mov cx,[ecx*4+0x6602E968]
661099C1  mov word ptr [eax],0x0b
661099C6  mov word ptr [eax+8],cx
661099CA  jmp 661099B6
```

A diferença comprovada em relação a Eq é a tabela de WORD consultada: `0x6602E968` em Ne contra `0x6602E954` em Eq. Ambos encaminham dois ponteiros/valores e flag zero para `66109696), escrevem no destino e retornam com `ret 0x0c`. Não concluir a regra de comparação, coerções ou resultado para Null/Empty somente a partir dessa diferença de tabela.

## 4. Rotina comum 0x66109696

O prólogo mostra:

- frame EBP e reserva de `0x38` bytes locais;
- leitura de dois WORDs de tipo a partir dos dois ponteiros recebidos;
- máscara `0x7FFF` aplicada aos dois WORDs;
- comparação dos tipos com o valor `9`;
- no caminho geral, chamada indireta por `[0x6610EE0C]), com os dois ponteiros, um valor derivado do terceiro argumento e o literal `0x30001`;
- no caminho de tipos 9, tratamento separado que usa contexto global e chamadas auxiliares adicionais;
- retorno final com `ret 0x0c`.

Isto confirma que os wrappers Eq/Ne partilham um núcleo que inspeciona tipos e encaminha a operação para um helper indireto. Não foram recuperados nesta etapa o contrato completo do helper indireto, todas as variantes de fluxo, nem a tabela completa de códigos; portanto não se implementa coerção em C#/Python.

## 5. __vbaVarAnd — wrapper 0x661095C9

Trecho observado:

```asm
661095C9  push dword ptr [esp+4]
661095CD  push dword ptr [esp+0x0c]
661095D1  push dword ptr [esp+0x14]
661095D5  call dword ptr [0x6610EDC4]
661095DB  test eax,eax
661095DD  jge 661095EB
661095DF  push eax
661095E0  call 660CBDB9
661095E5  push eax
661095E6  call 660CDDB3
661095EB  mov eax,[esp+4]
661095EF  ret 0x0c
```

Observações:

- Três DWORDs de argumentos são encaminhados à função apontada pelo global `0x6610EDC4).
- O EAX retornado é testado como código assinado; valores negativos passam por conversores/rotinas de erro `660CBDB9` e `660CDDB3`.
- O wrapper retorna o valor original localizado em `[esp+4]` e limpa 12 bytes de argumentos.
- O destino, a forma dos operandos e a operação interna do ponteiro global ainda exigem resolução estática. Não declarar que o retorno é um Boolean ou que a rotina implementa short-circuit.

## 6. __vbaR8Var — dispatcher 0x660E431E

O ponto de entrada exportado executa:

```asm
660E431E  mov ecx,0x660E4338
660E4323  jmp 0x660E42C7
```

A rotina comum `660E42C7`:

- cria frame EBP;
- lê o argumento em `[ebp+8]) como ponteiro;
- lê o WORD em `[ponteiro]`;
- compara o valor com `0x11`;
- para valores dentro do limite, despacha indiretamente por `[ecx + tipo*4]`;
- para valores fora do limite, salta para o caminho de erro associado ao ponteiro de tabela em ECX.

O endereço `0x660E4338` é usado como base de uma tabela de destinos para tipos. O corpo dos destinos individuais e o contrato completo de saída ainda não foram correlacionados. Portanto, esta etapa confirma a forma de dispatcher orientado pelo WORD de tipo, mas não afirma que todos os tipos são aceitos nem que todas as rotas convertem de forma idêntica para Double.

## 7. Atualização contratual

O CSV `DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv` recebeu ordinal e runtime VA para os quatro símbolos. Os campos runtime DLL path/blob já estavam registrados. Os demais campos de evidência permanecem apontando para o PE import directory e AUD-803.

## 8. Impacto em C# e Python

Nenhuma regra de comparação, operação lógica, coerção numérica, tratamento de Null/Empty ou conversão de data/horário foi adicionada. As descobertas desta etapa são contratos estruturais e ABI parciais. A implementação deve aguardar:
1. resolução do helper indireto `6610EDC4` e das tabelas auxiliares;
2. análise dos destinos da tabela de `__vbaR8Var`;
3. rastreamento de todos os operandos e consumidores em `cmdProcessar`;
4. testes com fixtures sintéticas que representem somente comportamentos já comprovados.

## Salvaguardas

- Nenhum EXE/DLL/OCX/TypeLib foi executado ou carregado.
- Nenhuma ativação COM foi realizada.
- Nenhum banco foi acessado ou alterado.
- Nenhuma credencial foi reconstruída.
- Nenhum arquivo VB6 original foi alterado.
- Nenhum merge foi realizado.

## Conclusão

AUD-804 resolve os quatro pares IAT → export runtime e recupera os contratos estruturais iniciais de Eq/Ne, VarAnd e do dispatcher R8Var. Os wrappers Eq/Ne têm três argumentos físicos e gravam dados no destino; VarAnd encaminha três argumentos a um helper indireto e aplica tratamento de erro; R8Var despacha conforme o WORD de tipo. Permanecem pendentes os contratos semânticos completos e a implementação equivalente nos projetos C#/Python.
