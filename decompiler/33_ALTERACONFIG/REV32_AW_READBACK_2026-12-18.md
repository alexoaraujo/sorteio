# REV32-AW — abertura Win32, contexto TLS e estado de erro

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50225078317](https://github.com/alexoaraujo/sorteio/actions/runs/50225078317)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17193779492`
- SHA-256 do ZIP: `acad8e9be88a1ecdfee2afaa82049370fbb7ea59d57d5dfddd8de7e506e98d95`
- Projeto Ghidra histórico: restaurado e verificado; análise somente em cópia de trabalho.
- Cobertura dirigida: **29/29 pseudocódigos exportados**, 282 referências cruzadas.

## 2. Abertura de arquivo — `0x660EC4D8`

O wrapper `0x660D61F5` encaminha a `0x660EC4D8`. O corpo de `0x660EC4D8` chama diretamente `CreateFileA`, portanto o contrato de abertura Win32 está confirmado.

O procedimento traduz os flags VB6 em parâmetros Win32:
- bits baixos de `param_2` escolhem `GENERIC_READ`, `GENERIC_WRITE` ou ambos;
- bits `0x700` escolhem a disposição de abertura equivalente a `OPEN_EXISTING`, `OPEN_ALWAYS`, `TRUNCATE_EXISTING`, `CREATE_ALWAYS` ou `CREATE_NEW`;
- `param_3` é convertido em um dos quatro valores de compartilhamento;
- os atributos são normalizados e enviados em `CreateFileA(path, access, share, security, disposition, attributes, 0)`.

Após abrir, a função chama `GetFileType`. Handles inválidos são fechados e o erro Win32 é transferido ao estado de erro do runtime. Handles válidos são publicados na tabela global via `0x660F1AAF`; a entrada recebe flags de tipo/estado e o índice é retornado. O procedimento também tem ramos para arquivos de texto, incluindo tratamento de EOF Ctrl-Z e reposicionamento via `SetFilePointer`.

## 3. Chave de contexto e associação TLS

A sequência dos três marcos fica agora fechada:

- `0x660DD2EB`: lê o contexto TLS e seleciona a chave de contexto em `context+0x14` ou no caminho alternativo `0x660D6433`;
- `0x6600A11F`: obtém o contexto associado ao estado TLS, usando `0x6600A156`;
- `0x660D6433`: resolve o contexto alternativo por `0x6600B161` e lê seu campo `+0x0C`;
- `0x6600B240`: procura a tupla `(context_key, file_number)` no array TLS de stride `0x0C`; com terceiro argumento zero retorna o ponteiro sem remover, e com terceiro argumento diferente de zero zera o número de arquivo e libera o slot;
- `0x660D3F63`: publica a tupla `(file_number WORD, context_key DWORD, record_pointer DWORD)`.

A capability para números de arquivo acima de `0xFF` é consultada por `0x6600A0F3`. A rotina verifica um bit no contexto TLS; se a capability não permite a faixa estendida, o runtime dispara erro 5. Não há evidência de IID, interface COM ou cookie nesse contrato.

## 4. Tabela global de handles — alocação, publicação e liberação

O caminho de abertura chama `0x660F194C` para obter um slot e `0x660F1AAF` para publicar o HANDLE Win32 no slot. A resolução do slot ocorre em `0x660F1BE3`; a liberação em `0x660F1B50`.

O layout global permanece:
- blocos indexados por `DAT_6610C200[index >> 5]`;
- 32 slots por bloco;
- stride `0x24`;
- HANDLE no DWORD `slot+0x00`;
- flag ativa no byte `slot+0x04`;
- estado de inicialização da seção crítica em `slot+0x08`;
- seção crítica em `slot+0x0C`;
- limite global `DAT_6610C300`.

A liberação grava `0xFFFFFFFF` no campo do HANDLE. Quando o modo global de stdio está ativo, índices 0, 1 e 2 também atualizam o handle padrão correspondente com `SetStdHandle`.

## 5. Estado de erro do runtime

`0x6600BF70` retorna o endereço do campo de erro primário (`base+8`); `0x6600BF3B` retorna o campo secundário (`base+0x0C`). `0x6600BF04` grava o erro Win32 no campo secundário e consulta a tabela `DAT_6610F178` para mapear alguns erros a códigos do runtime. Códigos 0x1C, 0x18 e 0x16 têm caminhos específicos em `0x660D400B`. Erros sem correspondência seguem para `0x66021D11`.

Esse caminho demonstra que o retorno dos wrappers de arquivo é acompanhado por estado de erro VB6, e não por HRESULT/contrato de interface COM.

## 6. Modelo consolidado de abertura e uso

1. Recuperar chave de contexto TLS.
2. Verificar se o número de arquivo já está associado.
3. Traduzir modo/acesso/compartilhamento/atributos VB6.
4. Chamar `CreateFileA`.
5. Verificar tipo do HANDLE com `GetFileType`.
6. Alocar slot na tabela global e publicar o HANDLE.
7. Criar o registro variável com modo, índice, posição/estado e caminho.
8. Registrar `(file_number, context_key, record_pointer)` no array TLS.
9. Operações subsequentes resolvem o índice para HANDLE e executam `WriteFile`, `SetFilePointer`, `LockFile`, `UnlockFile` ou `CloseHandle` sob seção crítica por slot.
10. Fechar invalida o slot global e o cleanup remove a associação TLS.

## 7. Testes, limites e conclusão

**PASS**
- restauração e verificação do projeto Ghidra histórico;
- hash da DLL preservada;
- 29/29 endereços do conjunto dirigido descompilados;
- 282 referências cruzadas exportadas;
- `CreateFileA`, `GetFileType`, `WriteFile`, `SetFilePointer`, `LockFile`, `UnlockFile`, `CloseHandle` e `SetStdHandle` identificados nos corpos nativos;
- cadeia contexto TLS → número de arquivo → registro → índice global → HANDLE Win32 reconstruída estaticamente.

**PENDENTE**
- corpos completos de `0x660F194C`, `0x660F1AAF`, `0x660F1CB3`, `0x6600B161` e `0x6600A156` para fechar a alocação/publicação e os caminhos alternativos;
- todos os ramos de cleanup e erros;
- teste de execução/equivalência com runtime VB6 original.

**NÃO EXECUTADO:** DLL original, CreateFile real, alteração de arquivo, COM, SQL Server ou compilação VB6.

**Estado REV32-AW: PARCIAL; contrato de abertura Win32 e associação TLS recuperados.** A cobertura 29/29 é restrita ao conjunto dirigido do marco, não à DLL inteira.

## 8. Próximo marco — REV32-AX

1. `0x660F194C`: alocação de slot e inicialização da tabela;
2. `0x660F1AAF`: publicação do HANDLE e flags;
3. `0x660F1CB3`: caminho de reposicionamento/EOF;
4. `0x6600B161` e `0x6600A156`: lookup do contexto alternativo;
5. callers de abertura/close para verificar simetria de ownership e liberação.
