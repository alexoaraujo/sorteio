# REV32-AX — alocação/publicação do HANDLE e resolução do contexto alternativo

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50225303857](https://github.com/alexoaraujo/sorteio/actions/runs/50225303857)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17195057751`
- SHA-256 do ZIP: `e1319b335b4c7cb55092c48fc5e713daad4e55268bcdd5eb928bcfe9bb557dda`
- Projeto Ghidra histórico: restaurado e verificado; análise em cópia de trabalho.
- Cobertura dirigida: **34/34 pseudocódigos exportados**, 295 referências cruzadas.

## 2. Alocação de slots — `0x660F194C`

A rotina é o alocador da tabela global de handles. Ela entra no lock global identificado pelo literal `0x12`, percorre os blocos apontados por `DAT_6610C200` e procura um slot cujo bit ativo esteja zerado.

Quando não há bloco disponível, aloca `0x480` bytes (32 × `0x24`), aumenta `DAT_6610C300` em `0x20` e inicializa cada slot:
- HANDLE = `0xFFFFFFFF`;
- flag inicial = `0x0A` (bit ativo 0);
- estado de inicialização da critical section = 0.

Para slot livre existente, inicializa a critical section se necessário, entra nela, revalida o bit ativo e reserva o índice. A rotina retorna o índice global do slot, não um HANDLE Win32.

## 3. Publicação — `0x660F1AAF`

A rotina recebe índice e HANDLE Win32. Exige índice abaixo de `DAT_6610C300` e campo HANDLE ainda igual a `0xFFFFFFFF`. Se o modo stdio estiver habilitado, os índices 0, 1 e 2 também chamam `SetStdHandle` para stdin/stdout/stderr. Em seguida grava o HANDLE no DWORD `slot+0x00`.

O bit ativo do byte `slot+0x04` é marcado pelo caller de abertura após a publicação. Isso separa reserva, publicação do HANDLE e ativação do slot em etapas distintas.

## 4. `0x660F1CB3` — ajuste de comprimento/EOF

O helper:
1. salva a posição corrente via `SetFilePointer`;
2. consulta o fim atual do arquivo;
3. compara o comprimento desejado com o comprimento atual;
4. se o comprimento desejado for menor, posiciona o cursor e chama `SetEndOfFile`;
5. se for maior, escreve blocos de bytes zero em ciclos de até `0x1000` bytes até alcançar o comprimento solicitado;
6. restaura a posição original.

O caminho de extensão utiliza `0x660F3CF2` para ajustar flags temporárias e `0x660ECB97` para gravar os blocos. Falhas são traduzidas para o estado de erro VB6. Isso confirma um helper de ajuste de tamanho, não um wrapper COM.

## 5. Contexto alternativo e frames de exceção

`0x6600B161` obtém o valor TLS por `TlsGetValue(DAT_6610EE7C)` e encaminha `TLS+0x18` para `0x6600B17C`.

`0x6600A156` percorre a cadeia `ExceptionList` (SEH), procurando frames reconhecidos. Para frames com handler `FUN_660E3B6B`, chama `FUN_660CE6D1`; para outros, consulta `FUN_6600A962`. Quando encontra o frame/contexto adequado, devolve o objeto associado. `0x6600A11F` usa esse resultado para obter o contexto corrente e `0x660D6433` resolve o contexto alternativo a partir de um objeto aninhado.

A cadeia é de contexto TLS/SEH do runtime. Não há evidência de que o objeto retornado seja um objeto COM de connection point.

## 6. Ciclo de vida consolidado

A tabela global agora tem uma sequência observável:
1. `0x660F194C` reserva índice;
2. `0x660EC4D8` chama `CreateFileA`;
3. `0x660F1AAF` publica o HANDLE Win32 no slot reservado;
4. o caller marca o bit ativo;
5. wrappers sincronizados executam leitura/escrita/seek/lock/unlock;
6. `0x660ECEFA` fecha o HANDLE, com exceções para handles padrão compartilhados;
7. `0x660F1B50` invalida o HANDLE no slot;
8. o cleanup remove a associação do array TLS.

O alocador e o publicador separados provam que o índice usado por `FUN_660F1BE3` é um identificador interno de slot, e não o próprio HANDLE do Windows.

## 7. Evidências, testes e limitações

**PASS**
- 34/34 endereços dirigidos descompilados;
- 295 referências cruzadas exportadas;
- alocação de blocos e slots de 32 entradas confirmada;
- publicação do HANDLE e integração com SetStdHandle confirmadas;
- ajuste de comprimento com SetEndOfFile e zero-fill confirmado;
- contexto alternativo vinculado à cadeia TLS/SEH.

**PENDENTE**
- análise de `0x6600B17C`, `0x6600A962`, `0x660CE6D1`, `0x660E3B6B`, `0x660F3CF2` e callers;
- confirmar todos os estados e ownership de critical sections durante falhas;
- completar análise de teardown de thread e cleanup global.

**NÃO EXECUTADO:** runtime DLL original, operações reais de arquivo, COM, SQL Server ou compilação VB6.

**Estado REV32-AX: PARCIAL; alocação/publicação de HANDLE e ajuste de tamanho recuperados.** 34/34 é a cobertura do conjunto dirigido deste marco, não percentual de recuperação integral da DLL.

## 8. Próximo marco — REV32-AY

1. `0x6600B17C`: resolução do objeto/contexto TLS;
2. `0x6600A962`, `0x660CE6D1`, `0x660E3B6B`: contratos de frames SEH;
3. `0x660F3CF2`: flags temporárias no ajuste de comprimento;
4. `0x660D6415`, `0x660D6442`, `0x660D645B`, `0x660097DB`, `0x6600B0FC`: callers adicionais do helper TLS;
5. consolidar matriz de criação/uso/close/liberação por thread.
