# REV25 — descritor ADO e dispatcher de __vbaNew2

Data: 2026-12-17  
Branch: `decompiler`  
Escopo: bytes PE de `Sorteio.exe` e entrada ordinal 340 de `MSVBVM60.DLL`.  
Método: leitura estática dos blobs Git originais; nenhum executável ou objeto COM iniciado.

## 1. Identidade e proveniência dos binários

- `Sorteio.exe`: Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, 909.312 bytes.
- `MSVBVM60.DLL`: Git blob `794c35890febf980e4d86402a72bb58d83139110`, 1.386.496 bytes.
- PE de `Sorteio.exe`: PE32/i386, ImageBase `0x00400000`; seção `.text` com RVA e raw offset iniciais `0x1000`.
- VA `0x00419654` mapeia para raw offset `0x19654` (decimal 104020).

## 2. Bytes e campos observados no descritor 0x00419654

Dump bruto, 0x70 bytes a partir de `0x00419654`:

```
00 00 00 00 44 96 41 00 b4 8e 41 00 94 8e 41 00
6c 62 6c 41 76 69 73 6f 00 00 00 00 32 00 00 00
43 00 6f 00 6e 00 66 00 69 00 67 00 75 00 72 00
61 00 e7 00 e3 00 6f 00 20 00 61 00 74 00 75 00
61 00 6c 00 69 00 7a 00 61 00 64 00 61 00 20 00
21 00 00 00 2c 00 00 00 43 00 4f 00 4e 00 46 00
49 00 47 00 55 00 52 00 41 00 c7 00 c3 00 4f 00
```

| Offset | Valor bruto | Leitura |
|---|---|---|
| +0x00 | `00000000` | DWORD inicial zero; o dispatcher testa bits deste primeiro byte |
| +0x04 | `00419644` | ponteiro para CLSID |
| +0x08 | `00418EB4` | ponteiro para IID |
| +0x0C | `00418E94` | ponteiro para bloco de metadados |
| +0x10 | bytes ASCII `lblAviso` | sequência textual adjacente |
| +0x18 | `00000000` | DWORD zero |
| +0x1C | `00000032` | DWORD 50; sem semântica formal atribuída |

Os ponteiros +4 e +8 continuam coerentes com os GUIDs já validados:
- CLSID `00000514-0000-0010-8000-00AA006D2EA4`, coclasse ADO Connection.
- IID `00000550-0000-0010-8000-00AA006D2EA4`, interface ADO `_Connection`.

O bloco em `0x00418E94`, apontado por +0x0C, começa por DWORD zero, DWORD `0x16` e texto UTF-16LE `Data Source`; na sequência há GUIDs de interfaces ADO, incluindo `_Connection`, `_ADO`, `Properties` e `Property`. A relação estrutural é confirmada pelo ponteiro; a semântica completa do bloco continua pendente.

Os bytes posteriores a +0x20 incluem texto UTF-16LE compatível com `Configuração atualizada !` e outro texto de configuração. Eles foram registrados como dados adjacentes, não como campos formais já decodificados do descriptor.

## 3. Entrada real de __vbaNew2 — ordinal 340

No blob original `MSVBVM60.DLL`:
- ImageBase: `0x66000000`.
- Ordinal 340: VA `0x660D9CAF`, RVA `0xD9CAF`.
- Bytes iniciais decodificados:

```
55 8b ec 83 ec 20 57 6a 08 59 33 c0 8d 7d e0
f3 ab 8d 45 e0 50 ff 75 0c ff 75 08 e8 94 9a
00 00 8d 4d e0 51 50 e8 70 f2 ff ff 5f c9 c2 08 00
```

Desmontagem direta das instruções:
- cria frame local de 0x20 bytes;
- inicializa oito DWORDs locais com zero;
- passa endereço do bloco local e os dois argumentos originais ao dispatcher;
- a chamada relativa em `0x660D9CCB` resolve para `0x660E3763`;
- depois passa o bloco local e o retorno ao helper em `0x660D8F9A`;
- termina com `ret 8`, coerente com dois argumentos de pilha.

Conclusão: ordinal 340 é um wrapper/dispatcher de criação, não uma chamada direta e simples a `CoCreateInstance` visível na própria entrada.

## 4. Dispatcher 0x660E3763 e flags

Início do dispatcher:
- recebe descriptor, destino global e bloco local;
- zera o destino apontado pelo segundo argumento antes do processamento;
- carrega o descriptor e testa o bit 0 do primeiro byte;
- se bit 0 estiver definido, entra no ramo que consulta campos adicionais do descriptor, inclusive offset +0x1C;
- se bit 0 estiver zero, desvia desse ramo.

No descriptor ADO de `0x00419654`, o primeiro byte é zero. Portanto, a execução correspondente ao call-site conhecido do Main seleciona o ramo alternativo ao ramo bit-0-set. O dispatcher também testa outros bits em caminhos subsequentes.

**Limite:** a leitura estática deste trecho não basta para atribuir com segurança o ramo a uma API COM específica, provar que o resultado é sempre uma instância `ADODB.Connection`, ou resolver todos os caminhos de HRESULT/erro. As referências indiretas observadas não foram promovidas a nomes de API sem resolver a tabela correspondente.

## 5. Não equivalência com o descriptor do DataEnvironment

O descriptor `0x0040EDDC`, associado ao global `0x004DC064`, começa por `01 00 01 00` e possui estrutura ObjectInfo distinta. Não se deve importar para `0x00419654` a interpretação de campos, flags, factory ou ownership derivada desse outro descriptor.

O descriptor ADO aqui examinado começa por DWORD zero e contém ponteiros para CLSID, IID e bloco de metadados ADO, além de dados textuais adjacentes. Isso é suficiente para separar os dois casos, não para concluir o layout completo de uma estrutura C/VB6.

## 6. Ciclo de vida e global

Mantêm-se as conclusões REV24:
- `0x004DC0A8` é o destino global fornecido ao helper.
- Os call-sites observados fazem inicialização lazy e reutilização.
- Os frees locais não provam Release do global.
- Ainda não foi localizado cleanup explícito do global no encerramento.
- A chamada ao dispatcher zera o destino antes do processamento; isso descreve o início da operação, não o cleanup de encerramento.

## 7. Estado de evidência

| Questão | Estado |
|---|---|
| Bytes originais do descriptor | Confirmados |
| CLSID no +4 | Confirmado |
| IID `_Connection` no +8 | Confirmado |
| Ponteiro +0x0C e conteúdo inicial do bloco | Confirmados |
| Texto adjacente `lblAviso` | Confirmado |
| Significado semântico de +0x1C = 0x32 | Pendente |
| Wrapper ordinal 340 e chamada ao dispatcher | Confirmados |
| Ramo selecionado pelo bit 0 para este descriptor | Confirmado: bit 0 zero |
| API COM exata do ramo | Pendente |
| HRESULTs e todos os caminhos de falha | Pendente |
| Ownership/Release do global no encerramento | Pendente |
| Identidade entre global e `conBingo` do DataEnvironment | Não demonstrada |
| Conexão SQL efetiva | Não testada |

## 8. Próximos passos

1. Desmontar o ramo bit-0-zero do dispatcher `0x660E3763` até as chamadas indiretas e resolver a tabela de ponteiros/imports que elas usam.
2. Mapear o helper `0x660D8F9A` e seus efeitos sobre o bloco local/retorno, sem extrapolar para ownership do global.
3. Correlacionar a estrutura apontada por `0x00418E94` com TypeLib ADO 2.5 e outros blocos homólogos do PE.
4. Procurar rotina de encerramento do projeto e caminhos de Release global, separando-os dos frees temporários.
5. Só então consolidar o contrato completo de criação e ciclo de vida.

## 9. Segurança e limites

Nenhum executável foi executado; nenhum objeto COM foi ativado; nenhuma conexão SQL foi tentada; nenhum Registro do Windows foi alterado. Nenhuma credencial foi exibida ou extraída.


## 10. Complemento — chamada CoGetClassObject no ramo efetivo (readback adicional)

O ramo selecionado para o descriptor (`+0x00 = 0`, `+0x0C != 0)) alcança `0x660E3A5F`. A sequência de argumentos antes da chamada indireta em `0x660E3A6F` é:

- `push [descriptor+4]`: ponteiro para o CLSID ADO Connection;
- `push 5`: `dwClsContext = 5`;
- `push NULL`: `pServerInfo = NULL`;
- `push 0x660307D0`: GUID em memória `00000001-0000-0000-C000-000000000046` (`IID_IClassFactory`);
- `push &local_out`: endereço para receber a interface.

A entrada de resolução de API em `0x6600195C` aponta para o nome `CoGetClassObject` no conjunto de nomes dinâmicos do runtime. Portanto, a chamada indireta é identificada como `CoGetClassObject`, e a assinatura/ordem dos argumentos corresponde à solicitação de `IClassFactory` para o CLSID do descriptor, com contexto 5 e servidor local nulo.

Após a chamada, o código testa o HRESULT antes de continuar. Isso confirma a tentativa de obter a class factory; não prova sucesso em runtime nem que a instância final tenha sido criada. Os passos subsequentes e o helper de retorno ainda precisam de análise para fechar CreateInstance/QI/Release e ownership.

Essa evidência refina a conclusão da seção 4: para o descriptor ADO efetivo, o ramo bit-0-zero chega a `CoGetClassObject`; não é apenas um ramo alternativo ainda sem API identificada.


## 11. Achado REV26 — QI para IClassFactory2 e método de ativação licenciado

A continuação após `CoGetClassObject` em `0x660E3A6F` foi desmontada estaticamente.

1. O código recebe o ponteiro de saída da class factory e chama o primeiro slot da vtable com:
   - IID em `0x660307C0`;
   - endereço local de saída.
   A chamada usa a forma COM de `IUnknown::QueryInterface` (slot 0).
2. O GUID em `0x660307C0` foi decodificado como:
   `B196B28F-BAB4-101A-B69C-00AA00341D07`, IID `IClassFactory2`.
3. O GUID em `0x660307D0`, usado em `CoGetClassObject`, é:
   `00000001-0000-0000-C000-000000000046`, IID `IClassFactory`.
4. Após o QueryInterface, o código chama o slot `+0x1C` da interface retornada. Na vtable de `IClassFactory2`, esse offset é o método `CreateInstanceLic` (após IUnknown, IClassFactory e os métodos GetLicInfo/RequestLicKey).
5. O código fornece argumentos nulos em dois dos parâmetros de contexto/outer e passa outros argumentos locais/derivados da estrutura; o objeto final é recebido em um endereço de saída local. A correspondência de slot e IID estabelece o uso de `IClassFactory2::CreateInstanceLic`.

### Consequência técnica

O runtime VB6 não está apenas solicitando `IClassFactory` e chamando o `CreateInstance` convencional. Para este caminho de descriptor, consulta `IClassFactory2` e utiliza `CreateInstanceLic`. Portanto, a ativação é pelo caminho de factory licenciada de COM.

Ainda é necessário fechar a origem e a natureza exata do argumento `bstrKey`, o IID do objeto final e o caminho de liberação da factory/interface. Não inferir que o valor passado como chave é um segredo recuperável, nem expor conteúdo potencialmente sensível. A análise registra apenas a estrutura da chamada.

### Sequência de chamadas comprovada até aqui

```
CoGetClassObject(CLSID, CLSCTX=5, NULL, IID_IClassFactory, &factory)
factory->QueryInterface(IID_IClassFactory2, &factory2)
factory2->CreateInstanceLic(..., &createdObject)
```

O HRESULT é verificado antes de avançar em pontos relevantes. A criação bem-sucedida em runtime não foi testada e não deve ser presumida.
