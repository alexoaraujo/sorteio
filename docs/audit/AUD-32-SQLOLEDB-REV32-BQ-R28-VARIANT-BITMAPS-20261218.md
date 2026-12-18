# AUD-32 — SQLOLEDB / REV32-BQ-R28: VARIANT nos registros 0x34 e separação dos layouts de bitmap

**Data:** 2026-12-18  
**Escopo:** engenharia reversa estática de `SQLOLEDB.DLL`; análise do artefato e do pseudocódigo Ghidra.  
**Artefato:** SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Método:** leitura de pseudocódigo e diretórios PE; nenhum binário executado, nenhuma ativação COM, alteração do Registro ou conexão com banco de dados.

## 1. Resultado principal: os campos record+0x24 são VARIANT

A inspeção do diretório de importações PE confirma que `SQLOLEDB.DLL` importa funções de `OLEAUT32.dll` por ordinal. A tabela de ordinais de OLEAUT32 identifica:

| Import ordinal | Função | Evidência no pseudocódigo |
|---:|---|---|
| 8 | `VariantInit` | Inicialização de `record+0x24` |
| 9 | `VariantClear` | Liberação/limpeza de `record+0x24` |
| 10 | `VariantCopy` | Cópia de `record+0x24` |

A atribuição é consistente em múltiplos fluxos independentes:

- `FUN_753ccc86`: aloca registros de stride `0x34`, zera o bloco e chama `Ordinal_8(piVar7 + 7)`. Como `piVar7 = record + 0x08`, o destino é exatamente `record+0x24`.
- Em caminhos de falha de `FUN_753ccc86`, chama `Ordinal_9(record+0x24)` antes de liberar o bloco.
- `FUN_7537dbcf`: sincroniza estado com `FUN_753c27c4` e limpa o valor Variant de cada registro de origem com `Ordinal_9(record+0x24)`.
- `FUN_753cddc6`: copia de `param_1+0x24` para `puVar1+8` usando `Ordinal_10`.
- `FUN_753cdd7e`: também copia o valor em `base+0x20` para o destino via `Ordinal_10`.
- `FUN_753cca99`: usa `Ordinal_10` para copiar valor selecionado de registro auxiliar stride `0x28`.

Conclusão: o campo `record+0x24` é um `VARIANT` de 16 bytes, dentro de registro total de `0x34` bytes. A semântica de inicialização, cópia e limpeza agora está resolvida por import ordinal e uso. Isso não identifica, por si só, os nomes das propriedades nem o tipo efetivo armazenado em cada instância.

## 2. Contrato do produtor/consumidor de registros 0x34

O fluxo entre `FUN_753ccc86`, `FUN_7537dbcf` e `FUN_753c27c4` fica mais preciso:

- `FUN_753ccc86` cria registros 0x34 e inicializa o Variant em +0x24.
- `FUN_7537dbcf` percorre cabeçalhos de grupo 0x18 e seus registros 0x34.
- `FUN_753c27c4` sincroniza `record+0x08` condicionalmente, usando GUID de grupo e ID de propriedade; só preenche destino cujo estado esteja zerado.
- `Ordinal_9` limpa o Variant de origem depois da sincronização.
- `Ordinal_10` é usado nos wrappers de cópia de propriedade para duplicar o conteúdo Variant, e não apenas o ponteiro.

O stride 0x34 contém 13 DWORDs; o Variant ocupa os bytes +0x24..+0x33. O campo de estado em +0x08 permanece separado do valor Variant.

## 3. Bitmap alternativo: layout separado e contrato local

O caminho de `FUN_753cd5cc` foi rastreado até seu chamador `FUN_753ae567`. O chamador passa como objeto-base `*(param_1+4)+0xa4`. Nesse objeto alternativo:

- `this+0x18`: ponteiro do bitmap;
- `this+0x14`: largura em DWORDs por linha;
- `this+0x08`: tabela de grupos;
- `this+0x0c`: lista/índices selecionados.

`FUN_753cd3ab` procura um ID na lista do grupo, obtém o registro correspondente e testa o bit com:
`bitmap[group * width_dwords + (index >> 5)] & (1 << (index & 31))`.

`FUN_753cd416` seleciona índices a partir de GUIDs e flags de grupos; `FUN_753cd5cc` usa essa seleção para compor registros de saída e retorna os estados HRESULT usuais do fluxo.

**Limite importante:** este bitmap pertence a outro layout e outro objeto-base. Não foi encontrada evidência de cópia/conversão direta entre esse `this+0x18` e o bitmap principal `this+0x28`. Portanto, `FUN_753cd5cc` não deve ser rotulada como leitor final de `+0x28`.

## 4. Método virtual chamado na inicialização do bitmap +0x24

`FUN_7537178d` aloca os buffers `+0x24` e `+0x28`, zera `+0x28` via `FUN_75371a97` e então chama o slot virtual `vtable+0x20`, passando o buffer `+0x24`.

O construtor `FUN_7537331d` instala `PTR_FUN_753d6160` como vtable da subestrutura. A leitura dos DWORDs little-endian no endereço `0x753d6160` do segmento `.rdata` indica que a entrada de slot `+0x20` aponta para `0x753734e2`.

A função-alvo `0x753734e2` não possui pseudocódigo disponível no conjunto de 1.501 funções exportadas pelo artefato. O alvo está localizado, mas seu contrato ainda não está resolvido. Não atribuir semântica ao método até obter corpo/análise de instruções.

Separadamente, `FUN_753b6baa` inicializa o bitmap `+0x24` da subestrutura `this+0x43`: limpa toda a matriz e liga bits nas posições linha 0: `0,1,9,4,14,2,28`; linha 1: `1,2,3`. Isso é uma inicialização explícita de dez bits, não uma identificação dos leitores finais.

## 5. Estado da investigação

| Questão | Estado R28 |
|---|---|
| Ordinal_8/9/10 | Resolvido: VariantInit / VariantClear / VariantCopy |
| Campo record+0x24 | Resolvido: VARIANT de 16 bytes |
| Produtor e sincronizador dos registros 0x34 | Confirmado em conjunto com AUD-30/31 |
| Bitmap alternativo +0x18 | Layout e leitor local identificados |
| Conversão entre bitmap alternativo +0x18 e bitmap principal +0x28 | Não demonstrada |
| Leitor final semântico do bitmap principal +0x28 | Continua pendente |
| Método virtual slot +0x20 da subestrutura principal | Alvo localizado em 0x753734e2; corpo pendente |
| Nomes dos 12 tokens e nomes das propriedades | Pendentes; nenhuma inferência nominal adicionada |

## 6. Próximas trilhas paralelas

1. Obter corpo/instruções de `0x753734e2` e fechar o contrato de inicialização de +0x24.
2. Rastrear os leitores e escritores do bitmap principal +0x28 por fluxo de dados, mantendo a identidade do objeto-base.
3. Continuar a associação dos 12 tokens a nomes de propriedade por GUID, metadados de tipo e chamadas de provedor.
4. Investigar os callbacks/GUIDs ainda pendentes sem transformar GUIDs de controle em nomes de propriedade por aproximação.
5. Preservar os binários, os checkpoints e os artefatos originais; alterações limitadas à documentação de auditoria.

## 7. Reprodutibilidade e limitações

A análise foi feita sobre pseudocódigo Ghidra 12.2 e import table do PE32 x86. O pseudocódigo é uma representação do decompilador, não código-fonte original. A associação dos ordinais 8, 9 e 10 foi cruzada com a tabela pública de ordinais OLEAUT32 e com o padrão de chamadas observado. A import table descreve dependências estáticas; não prova que toda função seja alcançável em execução.

Este relatório não altera nem substitui o binário original.
