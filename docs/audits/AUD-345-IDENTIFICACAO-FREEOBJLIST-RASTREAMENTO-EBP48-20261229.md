# AUD-345 — Identificação da rotina de limpeza e rastreamento do local EBP-48 — 2026-12-29

## Escopo e método

Análise estática do binário `main:Sorteio/Sorteio.exe`, sem executar o programa, registrar componentes, acessar banco de dados ou alterar o binário.

- Repositório: `alexoaraujo/sorteio`
- SHA/blob do executável: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`
- Tamanho: 909.312 bytes
- ImageBase: `0x00400000`
- PE32, import directory RVA `0xDABD4`, tamanho 40 bytes.
- Seções e mapeamento PE conferem com o inventário documentado em AUD-336.

## 1. Resolução nominal da IAT 00401058

A tabela de importação PE identifica inequivocamente:

- IAT VA: `00401058`
- DLL: `MSVBVM60.DLL`
- Símbolo: `__vbaFreeObjList`

Logo, a chamada indireta que referencia `[00401058]` é uma chamada ao helper de runtime Visual Basic para liberação de uma lista de referências de objeto. Não é uma função de inicialização nem uma chamada de negócio.

## 2. Correção de precisão do ponto de chamada

A instrução em `004D126E` é `LEA EAX,[EBP-0x48]`; ela não é a chamada ao helper. A sequência de preparação dos argumentos prossegue e a chamada efetiva ocorre em `004D1280`.

Bytes observados em `004D1260–004D1290`:

```
004D126E  8D 45 B8             LEA EAX,[EBP-0x48]
004D1271  50                   PUSH EAX
004D1272  8D 4D BC             LEA ECX,[EBP-0x44]
004D1275  51                   PUSH ECX
004D1276  8D 55 C0             LEA EDX,[EBP-0x40]
004D1279  52                   PUSH EDX
004D127A  8D 45 C4             LEA EAX,[EBP-0x3C]
004D127D  50                   PUSH EAX
004D127E  6A 04                PUSH 4
004D1280  FF 15 58 10 40 00    CALL DWORD PTR [00401058]
004D1286  83 C4 14             ADD ESP,0x14
```

A rotina recebe uma lista de quatro endereços de locais da pilha: `[EBP-0x48]`, `[EBP-0x44]`, `[EBP-0x40]` e `[EBP-0x3C]`, além do contador 4. A chamada é, portanto, parte da limpeza de quatro locais de objeto. O endereço de `[EBP-0x48]` é um dos elementos da lista.

Esta evidência não demonstra, por si só, que o conteúdo de `[EBP-0x48]` seja não nulo no instante da limpeza, nem identifica a interface ou o objeto concreto anteriormente armazenado.

## 3. Relação com o despacho COM slot +0x40

Em `004D10DF`, a instrução `LEA EAX,[EBP-0x48]` prepara o endereço do local para a chamada indireta através de vtable slot `+0x40`. A chamada permanece compatível com passagem de argumento por referência, possivelmente saída ou entrada/saída, mas o contrato do método não está disponível nesta evidência.

A presença posterior do mesmo endereço na lista de `__vbaFreeObjList` sustenta que o local participa do ciclo de vida de uma referência de objeto gerenciada pelo runtime VB. Não prova que o método COM seja o produtor do objeto, nem que a chamada em `004D10DF` seja a primeira definição do local.

## 4. Definição inicial e leituras anteriores

No intervalo do procedimento `004D0750–004D1A90`, não foram encontrados padrões diretos de gravação nos formatos comuns `MOV [EBP-0x48],reg` ou `MOV [EBP-0x48],imm32`. Foram encontradas referências por endereço em:

- `004D09DB`: `LEA EDX,[EBP-0x48]`
- `004D0B14`: `LEA ECX,[EBP-0x48]`
- `004D0D3D`: `LEA EDX,[EBP-0x48]`
- `004D0DF?`: nenhuma inferência adicional nesta auditoria.
- `004D0F0E`: `LEA ECX,[EBP-0x48]`
- `004D109D`: `LEA ECX,[EBP-0x48]`
- `004D10DF`: `LEA EAX,[EBP-0x48]`
- `004D126E`: `LEA EAX,[EBP-0x48]`
- `004D1A16`: `LEA EDX,[EBP-0x48]`

As cópias do valor para `[EBP-0x110]` em `004D0D93`, `004D0F64` e `004D1135` continuam válidas como observações de fluxo. A primeira dessas cópias antecede a chamada COM em `004D10DF`; assim, não se pode afirmar que essa chamada seja a primeira inicialização.

A ausência de gravações diretas com os padrões pesquisados não exclui escrita indireta por helper, runtime VB ou método COM. A primeira definição válida permanece não resolvida.

## 5. BSTR separado

O local `[EBP-0x34]` continua tratado separadamente como BSTR/string com base nos helpers de string já documentados em AUD-342/AUD-343. AUD-345 não fornece evidência para fundi-lo com a referência de objeto `[EBP-0x48]) ou com a lista de quatro locais liberada em `004D1280`.

## Conclusões

1. `00401058` é `MSVBVM60.__vbaFreeObjList`.
2. A chamada efetiva é `004D1280`, não `004D126E`; `004D126E` é apenas a primeira preparação de argumento.
3. A lista contém os endereços de quatro locais, incluindo `[EBP-0x48]), e contador 4.
4. O local participa de gerenciamento/liberação de referências de objeto do runtime VB. Isso não determina sua origem nem o contrato do método COM slot `+0x40`.
5. A primeira definição válida de `[EBP-0x48]` ainda não está provada.
6. O BSTR `[EBP-0x34]` permanece uma trilha independente.

## Próxima sequência

AUD-346: reconstruir instrução a instrução os blocos que usam os endereços dos quatro locais da lista, correlacionar cada chamada de helper de objeto/string e localizar eventuais inicializações indiretas, sem extrapolar a semântica de métodos COM sem typelib/IID/contrato confirmado.

