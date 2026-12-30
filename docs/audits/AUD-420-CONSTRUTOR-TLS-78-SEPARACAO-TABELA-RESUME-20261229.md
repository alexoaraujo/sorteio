# AUD-420 — Construtor e identidade do subbloco TLS+0x78; separação da tabela Resume

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Runtime:** MSVBVM60.DLL 6.00.9782, ImageBase 0x66000000

## 1. Achado principal: construção de TLS+0x78

A desmontagem de `0x660CDCE2`, `0x660CDE13`, `0x660CDE2E` e `0x660CDEEB` esclarece a identidade do subbloco.

### 1.1 Preparação/instalação

No fluxo de `0x660CDCE2`:
- recebe um ponteiro de estrutura;
- chama `0x6600E194` para limpar/inicializar o objeto recebido;
- grava `0x660CDEEB` no campo `+0x18) do objeto;
- grava o argumento de dados no campo `+0x1C) do objeto;
- em um caminho de inicialização, consulta o contexto TLS e pode registrar/publicar o objeto por `0x660DA08A`.

O chamador `0x660CDDEB` prepara o endereço `TLS_context+0x78` e solicita tamanho `0x9C68) ao helper de alocação `0x660CDDB3`; em seguida chama `0x660CDCE2` com o objeto em `TLS_context+0x78`. O helper de aquisição `0x660CDE13` retorna exatamente esse endereço: `TlsGetValue(0x6610EE7C)+0x78`.

Portanto, o subbloco em `TLS+0x78` é uma estrutura gerenciada pelo runtime e inicializada com callback `0x660CDEEB); não é apenas um endereço temporário criado pelo wrapper ErrorInfo.

### 1.2 Callback/validação de identidade

Em `0x660CDEEB):
- obtém o contexto TLS usando o índice `0x6610EE7C);
- compara o ponteiro recebido com `TLS_context+0x78`;
- valida o campo `+0x1C) da estrutura e o conteúdo de campos internos;
- em caminhos específicos consulta um objeto COM por interface/slot;
- retorna códigos HRESULT/status por diferentes ramos.

A comparação explícita do ponteiro com `TLS_context+0x78` confirma que o callback foi projetado para reconhecer essa instância específica do subbloco TLS. Não atribuímos nome de negócio à estrutura nem significado definitivo aos seus campos.

### 1.3 Wrapper ErrorInfo

`0x660D8F25` executa:
1. obtém `TLS_context+0x78) via `0x660CDE13);
2. lê o DWORD em `[TLS_context+0x78+0x1C]);
3. passa a estrutura para `0x660D8351), que cria/preenche `ICreateErrorInfo` e tenta publicar `IErrorInfo`;
4. chama `0x660CDE2E), que zera `[TLS_context+0x10]) e limpa o bit 0 de `WORD [TLS_context+0x76]);
5. retorna o DWORD previamente lido de `[TLS_context+0x78+0x1C]).

Assim, o DWORD preservado é conteúdo do subbloco gerenciado em TLS, passado como argumento para o helper ErrorInfo. Seu significado semântico permanece desconhecido.

## 2. A tabela usada por Resume(-1/-2) é outra estrutura observável

Os helpers `0x660E4038` e `0x660E4063` recebem:
- um ponteiro para o registro/contexto de exceção obtido de `FS:[0]);
- um segundo argumento proveniente do campo `+0x18) desse registro.

Ambos:
- leem `[registro+0x0C]);
- obtêm o ponteiro da tabela em `[estrutura_aninhada+0x14]);
- usam o índice/valor passado para selecionar um DWORD da tabela;
- chamam `0x66103DAC` com o destino selecionado e o callback `0x660E3FD3`.

Diferença observada:
- `0x660E4038) seleciona `[tabela + índice*4 + 4]`;
- `0x660E4063) seleciona `[tabela + índice*4]`.

No dispatcher `0x660E408D), outro caminho percorre registros de 8 bytes na tabela associada a `[estrutura_aninhada+0x10]`, comparando a chave e selecionando o segundo DWORD do registro.

Nenhuma dessas leituras usa o endereço `TLS_context+0x78) como base de tabela. A evidência atual aponta para domínios de estrutura distintos:
- TLS runtime context: base retornada por `TlsGetValue(0x6610EE7C)), subbloco em `+0x78);
- exception/resume context: registro `FS:[0]), com ponteiro aninhado em `+0x0C) e tabela em `[nested+0x14]).

Não foi provado que os valores possam nunca se referir a dados relacionados, mas não há identidade de ponteiro/layout que permita fundi-los.

## 3. Conclusões permitidas

1. `TLS+0x78) é alocado/inicializado pelo runtime como estrutura própria e recebe callback `0x660CDEEB).
2. `0x660D8F25) lê um campo dessa estrutura, chama o helper ErrorInfo e limpa estado TLS.
3. `__vbaResume(-1/-2)) resolve destinos usando estruturas ancoradas no registro de exceção `FS:[0]), com tabela aninhada, não diretamente o subbloco TLS+0x78.
4. O DWORD em `TLS+0x78+0x1C) continua sem semântica identificada.
5. O campo `+0x18) e a tabela `nested+0x14) do contexto Resume também permanecem sem nomes de negócio.

## 4. Próxima prioridade

Rastrear os escritores de `TLS+0x78+0x1C), a origem do argumento passado a `0x660CDCE2` e a construção/vida do registro aninhado acessado por `FS:[0]`. Confirmar também os offsets e a ordem dos argumentos dos helpers Resume com análise de stack precisa. Não inferir que o DWORD do TLS seja destino de retomada.

## 5. Limites e segurança

- Desmontagem estática da DLL 6.00.9782; sem execução/carregamento.
- Nenhum acesso ao banco, SQL, procedure ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
