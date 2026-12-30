# AUD-439 — Revisão estática da CLI e testes dos adapters Python

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
Método: leitura GitHub somente leitura dos arquivos CLI, adapters e testes.

## Arquivos examinados

- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/__main__.py`
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py`
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/lifecycle_repository.py`
- `reconstruction/sorteio_python/tests/test_repository_contract.py`
- `reconstruction/sorteio_python/tests/test_lifecycle_repository.py`
- `reconstruction/sorteio_python/README.md`

## Achados

### 1. A CLI possui um caminho explícito de escrita

O subcomando `register-ball` chama `SorteioRepository.register_ball`, que executa `dbo.sp_SORTEIO`. A CLI exige `--confirm-write` e a variável `SORTEIO_SQLSERVER_CONNECTION_STRING`. Essa confirmação é uma barreira de intenção, não uma garantia de ambiente seguro: a variável pode apontar para qualquer servidor configurado pelo operador.

**Recomendação:** separar comandos de leitura/teste e escrita; em staging, usar identidade e connection string exclusivas, sem permissão de produção. Não adicionar execução automática nem fallback para credenciais locais.

### 2. Saída de dados no terminal

A CLI imprime `Cartela` junto dos outros outputs. O valor pode conter dados operacionais; evitar captura em logs compartilhados/CI e aplicar redaction ou omitir esse campo da saída padrão. Não há evidência de que contenha segredo de autenticação.

### 3. Testes existentes são unitários/mocados, não testes de integração

- `test_repository_contract.py` verifica a string SQL e validações; os casos inválidos são rejeitados antes do import de `pyodbc`. Não há teste mostrado que simule a chamada bem-sucedida de `register_ball`.
- `test_lifecycle_repository.py` injeta módulo `pyodbc` falso e `MagicMock` para connection/cursor, conferindo allowlist, parâmetros e `autocommit=True`. Não abre conexão real.
- A leitura desses arquivos não executa os testes e não confirma os resultados publicados no README.

### 4. Risco operacional do autocommit

Os dois repositories usam `autocommit=True`. Isso evita uma transação externa inventada pelo adapter, mas faz cada execução depender diretamente das transações/atomicidade implementadas no servidor. Não alterar esse comportamento sem evidência da semântica legada e aprovação de desenho.

### 5. Exceções, timeout e retry

Os adapters não definem timeout explícito nem política de retry; erros do driver tendem a propagar. Não adicionar retry cego a operações que podem gravar ou repetir efeitos. A política de timeout deve ser definida em configuração de conexão e validada em staging isolado.

## Conclusão

O código tem algumas barreiras úteis (parâmetros, allowlist, confirmação explícita, connection string por ambiente e testes mockados), mas a CLI continua sendo um caminho capaz de gravar no banco quando configurada. O estado atual não deve ser descrito como “somente leitura” em sentido operacional; a auditoria foi somente leitura, mas o adapter implementa escrita real.

## Integridade

Nenhuma CLI foi executada, nenhum teste foi executado nesta etapa, nenhum driver foi carregado, nenhuma conexão foi aberta e nenhum SQL foi enviado. Nenhuma credencial foi lida. Nenhum arquivo de produção ou `main` foi alterado.
