# AUD-27 — SQLOLEDB: REV32-BQ-R23, campos intermediários, leitores e matriz de bitmaps

**Data:** 2026-12-18  
**Marco:** REV32-BQ-R23  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Artefato REA:** `rea-sqloledb-rev32-bq-50333321646-1` (artifact ID `17243537458`)  
**Método:** inspeção dos 1.501 arquivos de pseudocódigo Ghidra 12.2 e correlação com os dados PE já inventariados.  
**Escopo:** engenharia reversa e auditoria estática de software legado. Nenhuma execução do binário, ativação COM, alteração do Registro ou conexão a banco.

## 1. Resultado desta rodada

A rodada R23 confirmou a estrutura de campos dos 151 descritores (o subtotal histórico de 107 cobre apenas os cinco primeiros perfis) e ampliou a separação entre referências reais aos bitmaps e referências incidentais ao mesmo deslocamento em outras classes.

O formato estrutural sustentado para cada descritor DWORD é:

| Bits | Extração | Uso comprovado |
|---|---|---|
| 31..20 | `descriptor >> 20` | índice do registro, multiplicado por stride `0x28` |
| 19..8 | `(descriptor >> 8) & 0xFFF` | campo intermediário encaminhado/armazenado no descritor; ID de propriedade OLE DB; os 22 valores são nomeados em AUD-34 como DBPROP_* de DBPROPSET_ROWSET |
| 7..0 | `descriptor & 0xFF` | opções/flags; bits `0x01`, `0x02`, `0x04`, `0x08` dirigem ramos e `0x30` é encaminhado como parâmetro de opções a `FUN_75387424` |

Os valores intermediários distintos observados nas listas já recuperadas incluem:

`0x06c, 0x02a, 0x07f, 0x082, 0x085, 0x086, 0x00e, 0x012, 0x015, 0x013, 0x043, 0x057, 0x058, 0x059, 0x05a, 0x063, 0x066, 0x084, 0x0bc, 0x0ef, 0x0ee, 0x02f`.

A extração separa inequivocamente os três campos numéricos. **O campo intermediário é o dwPropertyID OLE DB**, com os 22 nomes rowset documentados em AUD-34.

## 2. Contrato de processamento dos descritores

Em `FUN_75376ae9(this, group)`:

1. `group * 0x0c` seleciona um dos sete registros de grupo.
2. O ponteiro e a quantidade são lidos separadamente; a quantidade é o DWORD em +4, não o DWORD de flags em +8.
3. A rotina reinicializa flags e estado dos 36 registros de stride `0x28`.
4. O índice do registro vem dos 12 bits superiores.
5. O byte baixo controla os ramos de processamento.
6. O campo intermediário não recebe interpretação semântica definitiva nesta rodada.
7. A rotina atualiza flags em `record+0x04`, estado em `record+0x0c` e quatro contadores de 16 bits por grupo em `this + group*0x0c + 0x38..0x3e`.

Os sete perfis totalizam 151 posições: 21, 21, 21, 22, 22, 22 e 22. Os cinco primeiros perfis formam o subtotal de 107 documentado anteriormente.

## 3. Os 12 tokens e os nomes das propriedades

A inspeção do conjunto de pseudocódigo confirmou o contrato de `FUN_75371ab0`: compara 16 bytes de GUID com `DAT_753d8408`; em caso de igualdade, percorre 12 entradas de 16 bytes em `DAT_753d7660`. O DWORD 1 de cada entrada contém os tokens:

`0x75cd, 0x75cf, 0x75d1, 0x75d2, 0x7617, 0x75d4, 0x75d5, 0x75dc, 0x75d9, 0x75dd, 0x75db, 0x75d3`.

O DWORD 0 é usado como chave/ID pela lógica de filtro; o DWORD 2 varia; o DWORD 3 é `0x610`. A rotina usa ainda o byte em +0x0d para testar o bit `0x04`.

**Resultado atualizado em AUD-33:** os 12 tokens foram associados nominalmente aos IDs de propriedade do conjunto DBPROPSET_DBINIT. O GUID DAT_753d8408 é DBPROPSET_DBINIT. Os tokens internos correspondem a DBPROP_AUTH_INTEGRATED, DBPROP_AUTH_PASSWORD, DBPROP_AUTH_PERSIST_SENSITIVE_AUTHINFO, DBPROP_AUTH_USERID, DBPROP_INIT_CATALOG, DBPROP_INIT_DATASOURCE, DBPROP_INIT_HWND, DBPROP_INIT_LCID, DBPROP_INIT_PROMPT, DBPROP_INIT_PROVIDERSTRING, DBPROP_INIT_TIMEOUT e DBPROP_INIT_GENERALTIMEOUT. A associação detalhada token↔Property ID está em AUD-33.

## 4. Leitores finais de +0x28: separação por objeto-base

A busca por referências de `+0x28` em todos os pseudocódigos retornou ocorrências em várias classes. Uma delas, `FUN_753b0972`, lê o campo +0x28 de um objeto que também possui +0x20 e +0x24, alternando entre dois modos de indexação. Não há evidência de que esse objeto seja a estrutura de bitmap analisada; portanto, essa função foi excluída da matriz do bitmap.

Para o objeto de bitmap/reconciliação, a evidência direta permanece:

- `FUN_7537178d`: aloca os blocos em +0x24 e +0x28, com tamanho calculado a partir de linhas e largura em DWORDs.
- `FUN_75371a97`: zera integralmente o bloco +0x28 usando o tamanho calculado.
- `FUN_753b6fd9`: escritor positivo de bits em +0x28 por OR.
- `FUN_75376bef`: consumidor dos 36 registros; quando `record+0x04 & 0x04`, chama o escritor para o índice correspondente em `DAT_753d9108`.
- `FUN_753a7031`: copia o bloco +0x28 do objeto de origem para o destino com `memcpy`; também sincroniza estados não nulos dos registros.
- `FUN_75376ae9`: não escreve diretamente no bloco +0x28; prepara os registros que posteriormente determinam os bits.

**Leitores finais após a cópia:** ainda não há leitor semântico conclusivamente identificado no conjunto exportado. A cópia em `FUN_753a7031` comprova transferência, não consumo final. O mapeamento de todos os caminhos de escape do ponteiro +0x28 para subobjetos/wrappers continua pendente.

## 5. Matriz de escritores e operações dos dois bitmaps

| Bloco | Função | Operação | Evidência / limite |
|---|---|---|---|
| +0x24 | `0x753734e2` | inicialização observada com 16 bytes `0xFF` | não prova inicialização integral do tamanho alocado |
| +0x24 | `FUN_753cbde5` | limpa bit individual | escritor negativo identificado |
| +0x24 | `0x75371f2e` (slot +0x0C de `PTR_FUN_753d9f10`) | leitor final confirmado por desassemblagem: resolve ID da propriedade no grupo e testa o bit; 0=ligado, 1=ausente/desligado |
| +0x28 | `FUN_7537178d` | alocação | tamanho calculado por linhas × DWORDs |
| +0x28 | `FUN_75371a97` | zera bloco inteiro | reset identificado |
| +0x28 | `FUN_753b6fd9` | liga bit por OR | escritor positivo direto |
| +0x28 | `FUN_753a7031` | copia bloco origem→destino | sincronizador, não escritor de bits individuais |
| +0x28 | `FUN_75376bef` | chama escritor para índices selecionados | escritor indireto; seleção via flag do registro |
| ambos | caminhos de criação/sincronização | alocação e cópia | ainda requer correlação por identidade de objeto em cada chamador |

A matriz é de operações identificadas, não uma afirmação de exaustividade absoluta para todos os aliases e caminhos indiretos. A inicialização de +0x24 além dos primeiros 16 bytes permanece não demonstrada.

## 6. Callbacks e GUIDs pendentes

Nesta rodada não foi possível fechar a identidade nominal dos callbacks nem o GUID de 16 bytes comparado por `FUN_75371ab0`. O que está provado:

- a comparação é de 16 bytes contra `DAT_753d8408`;
- o filtro das 12 entradas só ocorre após igualdade;
- o DWORD 0 da entrada dirige a decisão de preservar ou limpar o bit correspondente no bitmap recebido;
- o DWORD 1 contém o token numérico associado à entrada.

O que ainda não está provado: nome do GUID, interface proprietária, nome de cada propriedade, vínculo entre cada token e callback, nem a identidade de todos os wrappers que chegam à função.

A próxima passagem deve rastrear xrefs de `DAT_753d8408`, construtores/registradores de callbacks e argumentos de wrappers, mantendo separados GUIDs de interface, GUIDs de property set e GUIDs de eventos.

## 7. Estado consolidado e próximos passos

| Frente | Estado R23 |
|---|---|
| Contagem e divisão dos sete perfis / 151 posições | confirmada; subtotal 107 nos perfis 0..4 |
| Partição dos campos de 32 bits | confirmada estruturalmente |
| Semântica do campo intermediário | resolvida: 22 IDs DBPROP_ROWSET em AUD-34 |
| Nomes dos 12 tokens | resolvidos: IDs DBPROPSET_DBINIT em AUD-33 |
| Leitores finais do +0x28 | transferência confirmada; consumidor final pendente |
| Escritores/operações +0x24 | parciais; extensão da inicialização pendente |
| Escritores/operações +0x28 | matriz direta consolidada |
| GUID/callbacks | contrato parcial; identidade nominal pendente |
| Reconstrução consolidada | ainda não pronta para declarar fechamento |

**Próxima etapa técnica (atualizada em R33):** rastrear leitores indiretos do buffer +0x28 após `FUN_753a7031`; resolver os GUIDs/callbacks ainda sem nome; mapear os bits inferiores dos sete perfis e suas consequências sobre os estados dos registros 0x28. O campo intermediário e os 12 tokens já foram resolvidos em AUD-34 e AUD-33, respectivamente.

## 8. Integridade e limites

O SHA-256 do binário analisado permanece `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. O artefato foi lido como evidência estática; o pseudocódigo é saída do Ghidra 12.2, não código-fonte original. Nenhum binário, checkpoint ou configuração original foi modificado.


## 9. Errata de cobertura e nomes REV32-BQ-R30

A tabela de cabeçalhos possui sete perfis estáticos. Os perfis 5 e 6 apontam para 0x753d93a8 e 0x753d9350, ambos com 22 descritores; portanto, a cobertura completa é 151, e 107 é apenas o subtotal dos cinco primeiros. Os campos intermediários foram nomeados como 22 IDs DBPROP_ROWSET em AUD-34; os 12 tokens foram associados a DBPROPSET_DBINIT em AUD-33. A referência a 0x75371f2e como leitor final de +0x24 foi confirmada em AUD-40 por slot de vtable e desassemblagem x86. Isso não fecha o leitor de +0x28.


## 10. Errata REV32-BQ-R33 — leitor de +0x24 confirmado

A vtable em 0x753d9f10 aponta para 0x75371f2e no slot +0x0C. O corpo em bytes percorre a lista de propriedades do grupo, resolve o índice, calcula `groupIndex * widthDwords + (propertyIndex >> 5)`, lê o buffer em `this+0x24` e testa `1 << (propertyIndex & 31)`. Retorna 0 quando o bit está ligado e 1 quando não está presente/desligado. Ver AUD-40. A pendência do leitor semântico permanece apenas para o buffer +0x28.
