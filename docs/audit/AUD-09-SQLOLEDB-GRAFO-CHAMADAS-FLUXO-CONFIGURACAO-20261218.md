# AUD-09 — SQLOLEDB: GRAFO DE CHAMADAS DO FLUXO DE CONFIGURAÇÃO

Data: 18/12/2026  
Branch: `decompiler`  
Base técnica: artefato REV32-BQ, run `50333321646`  
DLL: SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
HEAD de referência: `64f53161a539252d1b80df84ee4dac02fedac525`

## 1. Escopo

Esta etapa rastreia os chamadores diretos presentes no conjunto de pseudocódigos Ghidra recuperado para:
- `FUN_753b0106`;
- `FUN_753b04d7`;
- `FUN_753b6698`;
- `FUN_753b670a`.

A conclusão é limitada ao inventário de pseudocódigos produzido no workflow REV32-BQ. Não substitui uma consulta de xrefs/vtables no projeto Ghidra ativo e não prova ausência de referências indiretas.

## 2. Chamador direto de FUN_753b0106

A busca integral no diretório `decompiled-all/functions` localizou uma chamada direta a `FUN_753b0106`, dentro de `FUN_7537fa55`, no endereço `0x7537fa55`.

O trecho relevante mostra:

1. `FUN_7537fa55` obtém o objeto interno por `*(param_1 + 4)` e usa o objeto de conexão em torno de `this + 0x74`.
2. Executa `FUN_7537fc14(this + 0x74, local_2b28)` para inicializar/preparar o bloco de propriedades.
3. Executa etapas de preparação e chama `FUN_753cfc68`, passando o identificador de recurso `0x7918`, um HWND e o procedimento `LAB_753ae660`. O pseudocódigo é compatível com um diálogo de configuração, mas o tipo exato da API não foi atribuído nesta etapa.
4. Quando `FUN_753cfc68` retorna valor positivo, chama `FUN_753b0106(this + 0x74, local_2b28)`.
5. O resultado segue para o caminho comum que chama `FUN_75381f5f`; se a sequência posterior tem sucesso, prossegue para `FUN_753820c7`, `FUN_7538211b` e atualizações de flags/estado do objeto.

Se o diálogo retorna zero, o fluxo produz `0x80040e4e`. Se retorna valor negativo, registra erro `0x9ccd` e retorna `0x80004005`. Se a aplicação das propriedades falha, o HRESULT negativo segue para a limpeza e o tratamento de erro do chamador.

**Conclusão:** `FUN_753b0106` não é apenas um conversor isolado: no caminho recuperado, é executado após a interação de configuração e antes da continuação da inicialização/conexão. Isso liga os dez registros e o caso especial `SSPI` ao fluxo de configuração do objeto OLE DB.

## 3. Chamadores e contratos observáveis dos wrappers

### 3.1 FUN_753b6698

O wrapper:
- obtém um objeto interno por `*(this + 4)`;
- incrementa/libera a referência de um objeto em `*(internal + 8)` usando `FUN_753716a2` e `FUN_753716bc`;
- verifica o inteiro em `internal + 4`;
- se o estado for exatamente `1`, chama `FUN_753b01a4(param_1)`;
- caso contrário, retorna `0x80004005`.

Assim, o contrato interno comprovado é um wrapper de leitura/importação de propriedades do arquivo INI, condicionado ao estado interno igual a 1.

### 3.2 FUN_753b670a

Tem a mesma estrutura de guarda e gerenciamento de referência, mas, quando o estado é exatamente `1`, chama `FUN_753b033f(param_1)`.

Assim, o contrato interno comprovado é um wrapper de gravação/exportação de propriedades no arquivo INI, também condicionado ao estado interno igual a 1.

### 3.3 Limite de identificação

A análise estática recuperada não contém evidência suficiente para nomear a interface COM, o IID, a classe coclass ou a posição dos wrappers em uma vtable. Os wrappers são funções nativas identificadas por endereço; não devem ser apresentados como métodos públicos com nomes presumidos.

A pesquisa textual por referências diretas no conjunto de 1.501 pseudocódigos escritos não localizou chamadores nomeados para `FUN_753b6698` ou `FUN_753b670a`. Uma varredura independente das instruções `CALL rel32` na seção `.text` encontrou referências diretas em `0x753b6423` para `FUN_753b6698` e em `0x753b64f8` para `FUN_753b670a`. Esses dois endereços não pertencem a nenhum intervalo de função presente no manifesto de pseudocódigos recuperado; portanto, a função chamadora e o papel desses call sites permanecem não identificados. Chamadas indiretas por vtable, ponteiros de função ou referências não representadas como `CALL rel32` também permanecem fora dessa conclusão.

## 4. Relação com os resultados anteriores

- AUD-06 documenta o parser da connection string e os 19 nomes/aliases.
- AUD-07 documenta leitura e gravação da seção `SQLOLEDB` em arquivo INI, incluindo arquivo temporário e substituição.
- AUD-08 documenta as tabelas de 19 descritores e os dez pares grupo/posição.
- AUD-09 acrescenta o caminho de chamada que liga o bloco de propriedades ao fluxo de configuração e distingue os wrappers internos de leitura e gravação.

## 5. Pendências técnicas

1. Consultar xrefs completos no Ghidra para as funções-alvo, inclusive referências de dados e chamadas indiretas.
2. Identificar a origem e o layout do objeto interno acessado por `this + 4`, em especial os campos `+4` e `+8`.
3. Recuperar a vtable/IID/coclass somente a partir de dados estruturais e metadados demonstráveis.
4. Resolver os ordinais 2, 9 e 12 por assinatura, contexto de chamada e interfaces; não inferir nomes por número.
5. Verificar se há chamadores do caminho de configuração nos binários Sorteio.exe ou Gerencial.exe, em análise separada e com hashes próprios.

## 6. Estado e preservação

| Item | Estado |
|---|---|
| Chamador direto de `FUN_753b0106` no inventário | `FUN_7537fa55` localizado |
| Aplicação das propriedades após diálogo | Confirmada no pseudocódigo |
| Continuação para inicialização/conexão | Confirmada no fluxo do chamador |
| Wrapper `FUN_753b6698` | Guarda de estado e chamada de leitura confirmadas |
| Wrapper `FUN_753b670a` | Guarda de estado e chamada de gravação confirmadas |
| Chamadores diretos dos dois wrappers | Não localizados no conjunto textual |
| Vtable/IID/coclass | Não resolvidos |
| Uso direto por Sorteio/Gerencial | Não demonstrado |

Análise estática. O pseudocódigo é saída reconstruída do Ghidra, não código-fonte original. A DLL não foi carregada, nenhum objeto COM foi ativado e nenhum arquivo de configuração, Registro ou banco de dados foi alterado. Binários originais e checkpoints permanecem intocados.
