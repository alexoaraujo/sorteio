# Implantação isolada do novo mecanismo de sorteio — 2026-12-25

## Resultado
Implementado e validado um backend de referência para o mecanismo de sorteio, isolado em SQL Server na base descartável `Sorteio_Validation_20261224`.

**Validação automatizada: 12/12 testes aprovados.** `py_compile` e execução de `unittest` concluíram com código de saída 0.

## Arquitetura implantada
- Sequência aleatória criptograficamente segura: Fisher–Yates descendente, com `secrets.randbelow`, sobre os inteiros 1..90.
- Persistência prévia da sequência completa e do digest SHA-256.
- Cursor `NextIndex` persistido para consumir exatamente uma posição por evento.
- Chave UUID de idempotência única por evento.
- Serialização de draws por rodada usando `UPDLOCK,HOLDLOCK`.
- Evento, projeção e avanço do cursor confirmados na mesma transação SQL.
- Cancelamento como transição de estado ACTIVE → CANCELLED, com segunda chamada sem efeito e sem retroceder o cursor.
- Constraints para faixa 1..90, posição e bola únicas, integridade referencial com o slot da sequência.
- Verificação de integridade do digest da sequência.

## Testes executados
1. 100 permutações geradas contêm exatamente 1..90.
2. Sequência persistida possui 90 linhas e 90 bolas distintas.
3. Digest SHA-256 confere com a sequência persistida.
4. Draw avança exatamente um índice.
5. Repetição da mesma chave devolve o evento original e não avança o cursor.
6. Dois draws sucessivos não reutilizam índice ou bola.
7. Cancelamento repetido é idempotente e não retrocede o cursor.
8. Falha injetada depois do INSERT de evento faz rollback integral; a mesma chave continua disponível.
9. Inserção da bola 255 é rejeitada pela constraint do banco.
10. 90 draws consomem a sequência inteira; a rodada termina e bloqueia novos draws.
11. Oito chamadas concorrentes com a mesma chave resultam em um único evento.
12. Reutilizar a chave de idempotência em outra rodada é rejeitado.

Resultado do log: `Ran 12 tests`, `OK`, processo com exit code 0.

## Integridade e isolamento após os testes
Consulta de auditoria depois da execução:
- `Sorteio_Validation_20261224`: 0 rodadas, 0 linhas de sequência, 0 eventos e 0 projeções remanescentes (fixtures removidas).
- `dbBingo`: 0 tabelas `RebuildDraw*`.
- `dbBingo_Origem_2004`: 0 tabelas `RebuildDraw*`.
- O schema novo está presente somente em `Sorteio_Validation_20261224`.
- Nenhuma gravação foi feita nas bases originais. `C:\loto\Sorteio.exe` permaneceu intocado.

## Arquivos sincronizados no workspace
Diretório:
`src/draw_engine/`

- `001_schema.sql` — esquema SQL isolado e constraints.
- `draw_engine.py` — implementação Python/pyodbc.
- `test_draw_engine.py` — 12 testes de integração.
- `README.md` — contrato, segurança e instruções de execução.
- `schema_install.log` — log de implantação do schema.
- `test-results-final.log` — resultado final dos testes.

## SHA-256 dos artefatos
- `001_schema.sql`: `ACE5B2DE73F3D93B614906D712FDBB2163573C013C5F66EB7F1A71A1FF9D8F50`
- `draw_engine.py`: `8D4A7447DE6DB0AE882A2EED604506242B8BF41F9F49A6CD4BAC1C25F4A4E2D9`
- `test_draw_engine.py`: `3AA6D768047B26C2720DF2F541B72D57DC8D3B93E02E1816880227274BE8D9FE`
- `README.md`: `10666B4C841AFF177A29D024BA2FED6DAE5C2FF204A6649EE3A18E50957F4901`
- `test-results-final.log`: `3A43004E19BA25BC65DDB550022BBB990D1137357588371A7E2AB6DBDC9F014D`

## Pendências antes de produção
Esta etapa é uma implantação isolada e validada do backend, não uma implantação operacional do sistema completo:
- Integrar o serviço ao host/aplicação nova e ao timer sem acoplar o novo engine ao executável legado.
- Definir autenticação/autorização de início, pausa, cancelamento e encerramento de rodada.
- Integrar Cartelas, BolasRodada e processamento de ganhadores no mesmo contrato transacional, após reconciliação de schema/versionamento.
- Testar falhas reais de conexão, deadlocks, recuperação após reinício, carga concorrente entre chaves diferentes e restauração.
- Revisar logging, trilha de auditoria, gestão de segredos e política de backup.
- Executar testes de aceitação e equivalência funcional em ambiente controlado; ainda não foi feita comparação runtime com o binário legado.
- Não mesclar PR nem promover para produção até esses gates serem aprovados.

PIX permanece reservado para a fase final do projeto. Nenhuma integração PIX foi iniciada.


## Sequência seguinte — adaptador HTTP local autenticado

- Criado `src/draw_engine/draw_service.py`: camada HTTP JSON para criar rodada, consumir uma bola, cancelar evento e consultar estado.
- Segurança de desenvolvimento: loopback obrigatório (127.0.0.1 por padrão), token Bearer de pelo menos 32 caracteres configurado por variável de ambiente, comparação constante, corpo limitado a 4 KiB, sem log de headers/corpos e sem exposição de detalhes SQL.
- Criados `src/draw_engine/test_draw_service.py` (9 testes de autenticação/roteamento) e `src/draw_engine/test_draw_http.py` (2 testes HTTP reais em loopback, sem executar sorteios).
- Suíte combinada: 23 testes aprovados (12 SQL integrados + 9 de serviço + 2 HTTP), `py_compile` concluído, processo com exit code 0. Log em `src/draw_engine/test-results-service.log`.
- O serviço não foi iniciado como daemon nem ligado ao formulário VB6. É uma interface local de desenvolvimento; não possui TLS, gestor de segredos, rate limiting ou identidade corporativa e não deve ser exposta à rede.
- Próximos gates: integrar cliente no host novo e só depois especificar transação unificada com Cartelas/ganhadores. Bases originais e executável legado permanecem fora do fluxo.

### SHA-256 adicionais (workspace local)
- `draw_service.py`: `C9748AA15AB4C2B4D02E94CC54AAFDEBA329B719D7D2CC0A0C15634F21FCEEB4`
- `test_draw_service.py`: `4D00B1462659461002414E7BB1BAD58118FF8052C4DDA2DA6B2AD338D172E2B4`
- `test_draw_http.py`: `04C1A5062D51E602DA5331036A0881CBD68978D756ED91C40FB4BEC8921486A3`
- `README.md`: `87281B6D200B3B553E14F7504D856478A077E6D0CE71A8311335CCD0AF421C3F`
- `test-results-service.log`: `DD282EEFE72773680B292F57141E89C95A80426ED5EEE0D3CE14359F6C0A7282`


## Sequência seguinte — adaptador HTTP local autenticado

- Criado `src/draw_engine/draw_service.py`: camada HTTP JSON para criar rodada, consumir uma bola, cancelar evento e consultar estado.
- Segurança de desenvolvimento: loopback obrigatório (127.0.0.1 por padrão), token Bearer de pelo menos 32 caracteres configurado por variável de ambiente, comparação constante, corpo limitado a 4 KiB, sem log de headers/corpos e sem exposição de detalhes SQL.
- Criados `src/draw_engine/test_draw_service.py` (9 testes de autenticação/roteamento) e `src/draw_engine/test_draw_http.py` (2 testes HTTP reais em loopback, sem executar sorteios).
- Suíte combinada: 23 testes aprovados (12 SQL integrados + 9 de serviço + 2 HTTP), `py_compile` concluído, processo com exit code 0. Log local em `src/draw_engine/test-results-service.log`.
- O serviço não foi iniciado como daemon nem ligado ao formulário VB6. É uma interface local de desenvolvimento; não possui TLS, gestor de segredos, rate limiting ou identidade corporativa e não deve ser exposta à rede.
- Criado protótipo local `modDrawServiceClient.bas` para WinHTTP. A compilação VB6 não foi confirmada (exit code 1, sem diagnóstico útil, com várias instâncias do IDE abertas); não promover nem integrar até compilar e testar em sessão limpa.
- Próximos gates: integrar cliente no host novo e só depois especificar transação unificada com Cartelas/ganhadores. Bases originais e executável legado permanecem fora do fluxo.

### SHA-256 adicionais (workspace local)
- `draw_service.py`: `C9748AA15AB4C2B4D02E94CC54AAFDEBA329B719D7D2CC0A0C15634F21FCEEB4`
- `test_draw_service.py`: `4D00B1462659461002414E7BB1BAD58118FF8052C4DDA2DA6B2AD338D172E2B4`
- `test_draw_http.py`: `04C1A5062D51E602DA5331036A0881CBD68978D756ED91C40FB4BEC8921486A3`
- `README.md`: atualizado no workspace após os testes.
- `test-results-service.log`: `DD282EEFE72773680B292F57141E89C95A80426ED5EEE0D3CE14359F6C0A7282`


## Atualização posterior — E2E HTTP/SQL e concorrência global (2026-12-25)

Esta seção substitui os números de teste anteriores quando houver divergência.

- A suíte expandida passou de 23 para 24 testes aprovados: 13 testes SQL do motor, 9 testes de contrato HTTP/API e 2 testes HTTP wire. py_compile também passou; exit code 0.
- Novo caso: test_concurrent_same_key_across_different_rounds_is_conflict_not_sql_error. Duas rodadas tentam usar a mesma UUID simultaneamente; somente uma avança, a outra recebe IdempotencyConflict.
- Correção: o lookup de IdempotencyKey em RebuildDrawEvent agora usa WITH (UPDLOCK,HOLDLOCK), além do lock do cursor da rodada. Isso mantém o lock de faixa no índice único durante a transação e fecha a corrida entre rodadas distintas.
- Teste E2E real após a correção: serviço HTTP temporário em 127.0.0.1:18765, token Bearer efêmero, create → draw → replay → snapshot → cancel → cancel repetido. Resultado PASS; a repetição devolveu o mesmo evento; cancelamentos retornaram changed=true e depois false; NextIndex permaneceu 1 e ActiveEvents terminou em 0.
- Verificação independente no SQL descartável confirmou 0 linhas remanescentes em RebuildDrawRound, RebuildDrawSequence, RebuildDrawEvent e RebuildDrawProjection para a rodada de teste. Porta 18765 sem listener após o teste.
- Padrões VBScript.RegExp para campos JSON string, numérico e booleano passaram teste isolado pelo componente COM do Windows. Isso não valida compilação VB6 nem substitui parser JSON completo.
- A compilação VB6 permanece pendente. Foram encontrados 21 processos VB6.EXE com argumentos /make de diferentes projetos; nenhum foi encerrado. Não houve tentativa concorrente de compilação do cliente de sorteio.
- Sincronização GitHub na branch docs/relatorio-mestre-reconstrucao-20261224: draw_engine.py, test_draw_engine.py, README e logs de validação atualizados. PR #27 permanece sem promoção/merge; gates funcionais continuam abertos.
- Não houve writes nas bases legadas nem alteração em C:\loto\Sorteio.exe. PIX continua reservado para a fase final.
