# AUD-42 — SQLOLEDB / REV32-BQ-R35: triagem de aliases e consumidores indiretos do bitmap +0x28

**Data:** 2026-12-18  
**Marco:** REV32-BQ-R35  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Artefato REA:** `rea-sqloledb-rev32-bq-50333321646-1` (artifact ID `17243537458`)  
**Método:** revisão dos 1.501 pseudocódigos Ghidra 12.2, busca por acessos ao deslocamento +0x28, xrefs dos helpers de cópia e inspeção das referências às tabelas de GUID. Análise estática; nenhum binário foi executado.

## 1. Objetivo e critério

A rodada R35 retomou a pendência do consumidor final do bitmap armazenado em `this+0x28`. O critério de identificação exige demonstrar que o ponteiro pertence à mesma estrutura-base de bitmap descrita em AUD-27/AUD-41: largura em DWORDs em +0x20, número de grupos/linhas e cabeçalhos em +0x0C, buffer +0x28 dimensionado por `widthDwords * groupCount * 4`. Uma ocorrência textual isolada de +0x28, uma cópia de buffer ou uma chamada virtual em slot +0x28 não satisfaz esse critério.

## 2. Resultado principal — consumidor final ainda não localizado

A revisão não encontrou novo leitor semântico conclusivo do bitmap principal +0x28. O estado sustentado permanece:

- `FUN_7537178d`: aloca o buffer +0x28 no layout de bitmap;
- `FUN_75371a97`: zera o buffer pelo tamanho `this+0x20 * this+0x04 * 4`;
- `FUN_753b6fd9`: liga um bit no buffer +0x28;
- `FUN_75376bef`: seleciona registros e invoca o escritor;
- `FUN_753a7031`: copia o buffer +0x28 de um objeto para outro e sincroniza estados de registros; não testa bits nem produz uma decisão baseada no conteúdo do bitmap.

A conclusão é negativa e delimitada ao conjunto exportado de 1.501 pseudocódigos e aos caminhos revistos nesta rodada. Não prova inexistência de consumidor em código não exportado, em alias não recuperado ou em componente externo.

## 3. Xrefs de FUN_753a7031 e identidade do objeto

Foram encontrados três corpos chamadores no conjunto:

| Chamador | Argumentos observados | Leitura |
|---|---|---|
| `FUN_75373db1` | chamadas com objeto temporário e subobjeto `param_1 + 0x43` | sincronização de um objeto de resultado com o subobjeto de estado |
| `FUN_753c10ac` | destino `piVar1 + 0x43` | cópia para o mesmo tipo de subobjeto embutido |
| `FUN_753c14f0` | destino `param_1 + 0x43` | cópia após a construção/validação do objeto de resultado |

O corpo de `FUN_753a7031` confirma duas operações: primeiro copia `this+0x28` para `param_1+0x28`, com comprimento calculado a partir de `this+0x20` e `this+0x04`; em seguida percorre cabeçalhos de grupo stride 0x0C e propaga valores de estado não nulos entre registros stride 0x28. Isso comprova transporte e sincronização, não leitura final de bits.

## 4. Falso positivo separado — FUN_75377ff3

`FUN_75377ff3` também lê e copia um ponteiro em +0x28, mas o layout é incompatível com o bitmap principal:

- o objeto mantém a quantidade de elementos em +0x2C;
- cada elemento tem stride 0x34;
- a cópia auxiliar usa comprimento `count * 4` para o array apontado por +0x28;
- a rotina também duplica subobjetos apontados em +0x44, cada um com 0x14 bytes;
- não usa a largura em DWORDs de +0x20 nem os cabeçalhos de grupo stride 0x0C do bitmap principal.

Portanto, `FUN_75377ff3` é uma cópia profunda de uma estrutura de registros/arrays distinta. Não pode ser classificada como leitor do bitmap +0x28 apenas pela coincidência do deslocamento.

## 5. Falsos positivos de chamadas virtuais no slot +0x28

Foram revistos os acessos indiretos `(**(code **)(*object + 0x28))` em `FUN_753786d3` e `FUN_75378a77`. Eles invocam um método de uma interface cujo ponteiro é criado/armazenado em campos próprios do objeto chamador. Os contextos não demonstram que o receptor seja a estrutura de bitmap de AUD-27. A semelhança numérica do slot não estabelece identidade de classe ou vtable.

A vtable `PTR_FUN_753d9f10` continua a fornecer evidência específica do leitor final de +0x24 em seu slot +0x0C, conforme AUD-40. Nenhuma evidência nova nesta rodada liga o slot +0x28 dessa ou de outra vtable ao consumo do bitmap principal +0x28.

## 6. GUIDs e callbacks — estado da correlação

A busca global de referências nos pseudocódigos confirma que:

- `DAT_753d8408` é comparado em `FUN_75371ab0` e `FUN_7537f92e`;
- `DAT_753d7ff8`, `DAT_753d8028` e `DAT_753d8428` aparecem como comparadores adicionais em `FUN_7537f92e`;
- `DAT_753d7660` é consumida por `FUN_75371ab0`, que percorre 12 registros de 16 bytes e usa o DWORD inicial como chave de seleção, o byte +0x0D como máscara de ativação e o índice do registro para limpar bits no buffer recebido;
- `FUN_7537f92e` trata registros stride 0x34 e atualiza o estado em +0x08 para 6 em um ramo que reconhece três dos GUIDs comparados.

Esses xrefs delimitam os papéis operacionais, mas não fecham, por si, o nome simbólico de todos os GUIDs nem identificam todos os callbacks/interfaces que produzem os argumentos. Não se deve confundir GUID de property set, GUID de interface e identificador de evento. A associação nominal completa permanece pendente de bytes de dados/relocações e de construtores/registradores correlacionados.

## 7. Matriz de evidência atualizada

| Item | Resultado R35 |
|---|---|
| Escritor positivo de +0x28 | confirmado: `FUN_753b6fd9` |
| Preparação dos registros | confirmada: `FUN_75376ae9` / AUD-41 |
| Copiador +0x28 | confirmado: `FUN_753a7031` |
| Chamadores do copiador identificados | `FUN_75373db1`, `FUN_753c10ac`, `FUN_753c14f0` |
| Consumidor final de +0x28 | **pendente** |
| `FUN_75377ff3` | falso positivo: array auxiliar de estrutura stride 0x34 |
| Chamadas virtuais no slot +0x28 | não atribuídas ao bitmap principal |
| Xrefs dos GUIDs principais | ampliados; identidade nominal integral pendente |
| Callbacks/interfaces | ainda não fechados |

## 8. Próxima passagem

1. Inspecionar os bytes e relocations dos objetos globais `DAT_753d8408`, `DAT_753d7ff8`, `DAT_753d8028` e `DAT_753d8428`, recuperando os GUIDs completos sem inferência por contexto isolado.
2. Seguir os construtores e pontos de registro que passam esses GUIDs a `FUN_7537f92e` e `FUN_75371ab0`, distinguindo callback, property set e interface.
3. Seguir a identidade do objeto de bitmap através dos chamadores de `FUN_753a7031` e de seus consumidores posteriores, inclusive aliases e dispatch virtual, sem reclassificar os falsos positivos de +0x28.
4. Continuar a nomeação dos sete perfis e dos campos de modo em `param_1+0x99..+0x9C`, mantendo os rótulos provisórios separados de nomes originais.

## 9. Integridade e limites

O binário foi lido do artefato de workflow e seu SHA-256 coincide com o valor registrado acima. Pseudocódigo Ghidra é uma representação de análise, não código-fonte original. Nenhum binário, checkpoint ou configuração original foi alterado; não houve execução, ativação COM, alteração do Registro ou conexão a banco.
