# REV29-I — estrutura iterada pelo reset do projeto e trilha de classificação de recursos

Data: 2026-12-17  
Branch-base: `decompiler`  
HEAD-base: `d944e50f6c05468bc71ecbea6c02a9fa874febfb`  
Runtime: `decompiler/sorteio_original/MSVBVM60.DLL`  
SHA-256 PE: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`  
Artefato: `recovery-MSVBVM60.DLL-disassembly`, artifact ID `17092240276`, checkpoint ligado ao runtime acima.

## 1. Resultado principal

A análise mais detalhada de `FUN_6600AB41` e `FUN_6600AC67` confirma que o caminho de reset percorre uma coleção de registros associados ao contexto do projeto. A coleção tem contador, ponteiro-base e registros de stride fixo, e os flags de cada registro selecionam rotinas de processamento.

Isso é compatível com uma tabela de recursos/variáveis pertencentes ao projeto VB, mas ainda não é suficiente para afirmar que todos os registros são variáveis module-level/static ou que cada um contém um objeto COM.

## 2. Estrutura percorrida por FUN_6600AB41

Entrada: VA `0x6600AB41`.

Evidência direta no disassembly:
- Obtém uma estrutura de contexto via `FUN_6600986F` e `FUN_6600ABF1`.
- Usa o campo `[estrutura+0x2A]` como quantidade (lido como word).
- Usa `[estrutura+0x30]` como base de uma coleção.
- Calcula endereço de registro como `base + índice * 0x30`, ou seja, stride de 48 bytes.
- Em cada registro consulta o campo `[registro+0x28]` para testar flags.
- Em um ramo chama `FUN_6600948B(contexto, índice, 0)`.
- Depois chama `FUN_6600AC67(estrutura, modo=1)` e `FUN_6600AC67(estrutura, modo=0)`.
- Ajusta flags do contexto em `[contexto+0xA0]` e `[contexto+0x76]` e finaliza via `FUN_66009581`.

Trecho de endereçamento da coleção observado em `FUN_6600AC67`:
```asm
movzx ebx, word ptr [esi+0x2a]
...
lea eax, [edi+edi*2]
shl eax, 4
add eax, [esi+0x30]
mov eax, [eax+0x28]
```
A fórmula `(índice * 3) << 4` corresponde ao stride `0x30`.

## 3. Classificação por flags — FUN_6600AC67

A rotina `0x6600AC67`:
- recebe a estrutura e um argumento de modo;
- obtém o número de registros em `[estrutura+0x2A]`;
- percorre a coleção em `[estrutura+0x30]`;
- lê o campo `+0x28` de cada registro;
- testa o bit 1 (máscara `0x02`);
- para registros sem esse bit, extrai `(flags >> 15) & 3`;
- quando o valor extraído é pelo menos 2, chama `FUN_6600948B(0, índice, estrutura)`;
- depois, conforme o contexto global `[0x6610EE80]` e flags da estrutura, chama `FUN_6600B27F` e/ou `FUN_6600AE08`.

O fato de a mesma coleção ser percorrida em modos 1 e 0 indica fases ou políticas diferentes de processamento. A semântica exata dos dois modos depende de `FUN_6600ACE9`, `FUN_6600AD61` e dos helpers chamados por eles.

## 4. Processamento de um registro — FUN_6600948B

A rotina `0x6600948B`:
- calcula o endereço do registro usando `[contexto+0x30] + índice*0x30`;
- lê os campos `+0x08`, `+0x0C` e `+0x10` do registro;
- quando o ponteiro de dados `+0x08` não é nulo e o modo é zero, zera uma região de memória cujo tamanho vem de `[ponteiro+2]`;
- chama `FUN_6600950D` com o descritor, buffer e modo;
- trata códigos de retorno/erro e continua a execução.

Isso demonstra tratamento de buffers/descritores associados aos registros, não a liberação inequívoca de um objeto COM. A função `FUN_6600950D` precisa ser tipada antes de atribuir semântica aos campos.

## 5. Rotinas auxiliares do caminho de dispatch SEH

A revisão dos helpers do ramo contextual de REV29-H trouxe os seguintes pontos:

### FUN_660CDE2E
Obtém o contexto TLS por `[0x6610EE7C]` e accessor `[0x660010B8]`; zera `[contexto+0x10]` e limpa o bit 0 de `[contexto+0x76]`. É uma alteração explícita de estado do contexto de execução.

### FUN_660CC5D6
Opera sobre uma estrutura recebida, chama `FUN_660CC5AB`, `FUN_660CC61C` e `FUN_660CC297`; em ramo de erro chama a IAT `[0x660019E8]`. Ainda não se identificou esse objeto como tabela de globals nem como conexão ADO.

### FUN_6600AE08
Obtém/valida contexto por `FUN_66005887`, `FUN_66007907` e `FUN_6600AEC6`, com operações em campos de estruturas e flags. Não há uma chamada direta identificada a `IUnknown::Release` nesse trecho inicial.

### FUN_66103DBF
Compara o registro recebido com o topo de `FS:[0]`; quando não é o topo, chama `FUN_660F50FD` com parâmetros de unwind. É um helper de unwind/ajuste da cadeia SEH, não uma rotina identificada de liberação de objeto de aplicação.

### FUN_660CE3F5
Percorre uma lista ligada em torno de `[0x6610F15C]`, comparando um campo `+4` com um identificador/ponteiro extraído do argumento. É uma busca em uma lista de estruturas de runtime; não há prova de que seja a lista de variáveis estáticas do projeto.

### FUN_6600A11F
Consulta a cadeia `FS:[0]` via `FUN_6600A156` e percorre registros de exceção, reconhecendo especialmente o handler `0x660E3B6B`. É infraestrutura para localizar/classificar registros SEH.

## 6. O que ainda não se pode concluir

| Hipótese | Evidência atual |
|---|---|
| O reset percorre uma coleção ligada ao contexto do projeto | comprovado |
| A coleção possui registros de 0x30 bytes | comprovado |
| O campo +0x28 contém flags usados para selecionar processamento | comprovado |
| Todos os registros são variáveis module-level/static VB6 | não comprovado |
| A coleção contém objetos COM | não comprovado |
| FUN_6600948B executa Release em cada entrada | não comprovado |
| O ramo de exceção __vbaEnd alcança diretamente EbResetProject | não demonstrado |
| O slot ADO Main 0x004DC0A8 está dentro dessa coleção | não demonstrado |

## 7. Relação com o ADO global do Sorteio.exe

O objeto ADO Main do PE Sorteio.exe continua identificado em:
- slot global: `0x004DC0A8`;
- descriptor: `0x00419654`;
- CLSID associado no descriptor: `0x00419644`.

O caminho de criação e uso do slot foi rastreado em REV29-B/C. Para conectá-lo à coleção do runtime, será necessário:
1. identificar o layout completo do descriptor global do PE;
2. recuperar o formato dos registros de 0x30 bytes no runtime;
3. localizar a tabela/ponteiro de coleção correspondente no contexto do projeto carregado;
4. demonstrar que o descriptor `0x00419654` ou o slot `0x004DC0A8` é referenciado por uma dessas entradas;
5. confirmar qual ramo do reset/unwind aplica o método de liberação ao registro.

Até isso ocorrer, a conclusão sobre a liberação global permanece aberta.

## 8. Próximo marco — REV29-J

1. Desassemblar `FUN_6600950D` e seus helpers, identificando os tipos de descritores e callbacks.
2. Completar `FUN_6600ACE9`, `FUN_6600AD61`, `FUN_6600AF13` e `FUN_6600AE08`; localizar o ramo que efetivamente libera interfaces/objetos.
3. Mapear a estrutura de projeto em `FUN_6600ABF1`, `FUN_6600986F` e `FUN_6600AC67`.
4. Cruzar o layout com os metadados de projeto e descriptor do Sorteio.exe, sem inferir correspondência por semelhança de nome.
5. Atualizar a conclusão sobre o ADO global somente se houver uma referência estrutural direta.

## 9. Limites

Análise estática de disassembly linear gerada contra o runtime exato, com limitações de fronteiras/CFG já registradas. Nenhum executável foi iniciado, DLL carregada, COM ativado, Registro alterado ou banco acessado. As identificações semânticas permanecem condicionadas à validação de CFG e ao reconhecimento dos layouts.
