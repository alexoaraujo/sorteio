# AUD-02 — Relatório de exposição do meta.ini (sem segredos)

Data: 2026-12-18
Arquivo: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/meta.ini`
Blob SHA observado: `dd300053626fd2281cff3b78ef2963f7396226c4`

## Resultado
Foi identificado conteúdo sensível de configuração em arquivo versionado publicamente. O arquivo contém as chaves `Nm_Server`, `Nm_Database`, `User`, `Password` e `StrConexao`. A string `StrConexao` também inclui atribuição de senha.

**Nenhum valor, host, nome de banco, usuário ou senha é reproduzido neste relatório.**

## Histórico consultado
A consulta por commits do caminho atual retornou `0ea876d26b04bd82319a01d91287ef493f6aa4a7` (Move Projeto_AlteraConfig to REFERENCIAS root, 2026-12-17). Essa consulta não reconstrói todo o histórico anterior nem cópias sob caminhos diferentes.

## Avaliação
- Classificação: potencial exposição de credencial e parâmetros internos.
- Alcance: repositório público; tratar como comprometido até validação pelo responsável pelo ambiente.
- XOR reversível não constitui proteção adequada para segredo armazenado em arquivo público.
- Não foi testada validade das credenciais nem realizada tentativa de autenticação.

## Recomendações (não executadas)
1. Preservar cópia probatória restrita e metadados/hash.
2. Verificar histórico completo e caminhos anteriores sem republicar valores.
3. Se reais ou reutilizadas, revogar/rotacionar credenciais e revisar logs.
4. Substituir o arquivo versionado por configuração de exemplo com placeholders, em mudança separada e revisada.
5. Considerar saneamento do histórico após preservar evidências; isso não substitui rotação.
6. Não incluir segredos em issues, logs, documentação ou commits.

## Limites e status
A presença de campos sensíveis foi confirmada, mas validade, atividade e uso em produção não foram determinados. Nenhuma credencial foi alterada; o original permaneceu intocado.