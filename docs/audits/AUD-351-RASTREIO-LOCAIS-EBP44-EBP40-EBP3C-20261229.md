# AUD-351 — Rastreio individual dos locais EBP-44, EBP-40 e EBP-3C — 2026-12-29

## 1. Escopo e integridade

Auditoria estática de `main:Sorteio/Sorteio.exe`, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, 909.312 bytes. O frame sob exame é `Proc_15_38_4D0750`, delimitado em AUD-341 entre `004D0750` e `004D1A90`.

O mapeamento usado para este trecho é VA = ImageBase + RVA; para a seção `.text`, RVA coincide com o offset bruto do arquivo neste intervalo. Nenhuma execução do EXE, acesso ao banco, alteração de `main`, build ou deploy foi realizada.

## 2. Método e limite

Foram reexaminadas as instruções no intervalo do frame, distinguindo referências reais aos deslocamentos locais de ocorrências incidentais desses bytes dentro de deslocamentos disp32 maiores. Por exemplo, `89 85 BC FE FF FF` referencia `[EBP-0x144]`, não `[EBP-0x44]`; não foi contabilizada como acesso ao local de quatro bytes.

Uma instrução `LEA reg,[EBP-disp]` prova que o endereço do local foi formado. Sozinha, ela não prova leitura, escrita, inicialização ou identidade do objeto. As chamadas `__vbaObjSet`, `__vbaFreeObjList` e métodos indiretos são interpretadas apenas pelo papel já identificado, sem atribuir contrato aos slots COM.

## 3. Local [EBP-0x44]

Referências de endereço identificadas no frame:
- `004D0AB9`: `LEA ECX,[EBP-0x44]`, endereço passado à rotina `__vbaObjSet` em `004D0ABE`.
- `004D0B18`: endereço incluído na preparação da lista de limpeza em `004D0B26`.
- `004D0D2D`: `LEA ECX,[EBP-0x44]`, novamente seguido de chamada a `__vbaObjSet`.
- `004D0ED0`, `004D0EFE`, `004D10A1`, `004D10CF`, `004D1272` e `004D1A1A`: formação do endereço para rotinas de limpeza/lista, conforme o contexto local.

Resultado: o local é usado como destino por referência em pelo menos dois pontos de `__vbaObjSet` e participa das listas de liberação. A busca de referências não encontrou, no trecho examinado, uma leitura direta inequívoca do conteúdo `[EBP-0x44]` que identifique sua origem. Os call sites de `__vbaObjSet` indicam operações de atribuição de referência, mas a origem do valor empilhado e a identidade da interface ainda exigem análise de cada bloco e dos caminhos de erro.

## 4. Local [EBP-0x40]

Referências relevantes:
- `004D0A44`: `LEA ECX,[EBP-0x40]`; o endereço é passado a `__vbaObjSet` no bloco inicial.
- `004D0AAE`: `MOV EAX,[EBP-0x40]`, seguido de passagem do valor à rotina `__vbaFreeObj` em `004D0AB3`. Esta é uma leitura direta observável do conteúdo do local.
- `004D0B1C`, `004D0C3C`, `004D0DBC`, `004D0ED4`, `004D0F8D`, `004D10A5`, `004D115E`, `004D1276`, `004D12B0`, `004D1369`, `004D1880`, `004D19A3` e `004D1A1E`: formação do endereço para atribuição por referência, passagem a método ou limpeza, de acordo com o bloco.

Há também transferências explícitas entre este local e temporários do frame: `004D0C9B` copia o conteúdo de `[EBP-0x40]` para `[EBP-0x100]`; `004D0E12` copia um valor de volta de `[EBP-0x100]` para `[EBP-0x40]`; `004D0FE3` e `004D11B4` repetem operações de cópia para temporários distintos. Essas cópias demonstram fluxo de referência/valor entre posições da pilha, mas não identificam a coclass nem o significado funcional do objeto.

## 5. Local [EBP-0x3C]

Referências de endereço observadas:
- `004D07BB`, `004D0914`, `004D0A34`, `004D0BE0`, `004D0C2C`, `004D0DAC`, `004D0F7D`, `004D114E`, `004D12A0`, `004D1412`, `004D14B0`, `004D16CF`, `004D1768` e `004D18D2`: formação do endereço do local, passado a helpers ou métodos indiretos conforme a instrução seguinte.
- `004D081D`, `004D09BB`, `004D0BF4`, `004D1490`, `004D1516`, `004D167C`, `004D1735` e `004D17CA`: endereço passado ao helper de liberação de string/objeto identificado na IAT, dependendo do contexto; o uso de endereço não é prova de que o local contenha uma instância COM válida.

O padrão observado é majoritariamente de passagem do endereço do local. A varredura não estabelece, por si só, um produtor inicial inequívoco para `[EBP-0x3C]`. É necessário decodificar cada call site e seu caminho de retorno antes de classificar o local como receptor de uma atribuição específica.

## 6. Relação com os métodos COM +40 e +54

O frame contém chamadas indiretas através dos slots `+0x40` e `+0x54`, incluindo:
- `004D0A??` e blocos subsequentes com `CALL [reg+0x40]`;
- `004D0C??`, `004D0D??`, `004D0E??`, `004D0F??`, `004D10??`, `004D12??` e `004D13??` com chamadas `CALL [reg+0x54]`.

As referências dos locais são passadas como argumentos/endereço em vários desses blocos. Sem IID, definição da interface, typelib ou contrato independente, os slots permanecem identificados apenas por deslocamento de vtable. Não se atribuem nomes como propriedades, eventos ou métodos de negócio.

## 7. Conclusões

1. `[EBP-0x44]` é endereço-tomado em atribuições `__vbaObjSet` e em rotinas de limpeza; sua origem concreta não foi estabelecida nesta sequência.
2. `[EBP-0x40]` possui evidência adicional de leitura direta e cópias para/de temporários; isso permite rastrear um fluxo de referência, mas não nomear o objeto.
3. `[EBP-0x3C]` aparece principalmente como endereço passado a helpers e chamadas; o produtor inicial permanece indeterminado.
4. O fato de os quatro locais aparecerem juntos em `__vbaFreeObjList` demonstra apenas que são incluídos na mesma operação de limpeza em determinados pontos, não que compartilhem origem ou semântica.
5. Esta auditoria não é um CFG formal completo, não prova dominância nem cobre exceções/runtime VB6 em todos os caminhos.

## 8. Próxima sequência prioritária

AUD-352: reconstruir instrução a instrução os blocos em torno de `004D0A44–004D0B30`, `004D0C80–004D0D50` e `004D0E00–004D10E0`, explicitando pilha de argumentos, valor de retorno EAX, destino de cada `__vbaObjSet` e os saltos de erro. Depois, correlacionar os slots +40/+54 apenas com metadados de interface efetivamente encontrados no PE/recursos. Manter `main` como referência intocada.
