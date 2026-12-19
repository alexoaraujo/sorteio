# AC-R47 — verificação do projeto Ghidra pinado e limites do readback

Data: 2026-12-19  
Branch: `decompiler`  
Base: AC-R46

## 1. Integridade do projeto histórico

Foi recuperado o artefato GitHub Actions `msvbvm60-project` (ID `16754611361`) e extraído em ambiente de análise somente leitura.

| Verificação | Resultado |
|---|---|
| Tamanho ZIP | 6.577.190 bytes |
| SHA-256 ZIP | `6d72259e649b3ffd6aaa969d91fdbc7b9f2a8ba1e3265ee2edd55896d18b738c` |
| SHA-256 esperado no manifesto pinado | Mesmo valor |
| Commit de origem do projeto | `d23aaa6d54d61f6251a31ac4d05388aa43e60f63` |
| SHA-256 do runtime | `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e` |
| SHA-256 de `project.tar.gz` | `0cf6c8813d36765cbbdcabb0832686b2a5cedacea769bae3ec4df04a1a461eab` |
| Estado de autoanálise preservado | `timeout` |

O manifesto interno confere os tamanhos e SHA-256 de cada membro do ZIP. O hash externo coincide com `prior-artifacts.json`. A cópia contém `recovery.gpr`, diretório `.rep` e banco Ghidra versionado; não foi modificada.

## 2. Índice de funções

`functions.tsv` contém 4.793 registros de funções. Os quatro endereços-alvo aparecem no índice:

- `0x660C96B3` — `FUN_660c96b3`
- `0x660C96CB` — `FUN_660c96cb`
- `0x660C96D1` — `FUN_660c96d1`
- `0x660C9A43` — `FUN_660c9a43`

Isso prova que as entradas estão indexadas no projeto recuperado; não prova que os corpos tenham sido integralmente decompilados ou que suas referências cruzadas estejam completas.

## 3. Limite do projeto

O arquivo `analysis-status.txt` contém `timeout`. O log preservado informa que a análise Ghidra do MSVBVM60 terminou por timeout de 120 segundos durante a etapa de autoanálise, após 145 segundos de tempo total reportado; o script pós-análise `RuntimeIndex.java` foi executado e o projeto foi salvo.

O ambiente de análise desta etapa não possui `analyzeHeadless` instalado. Assim, embora o banco do projeto tenha sido extraído e a presença das funções no índice verificada, não foi possível executar uma nova consulta Ghidra nem extrair corpos/pseudocódigo/xrefs diretamente do banco nesta sessão.

## 4. Releitura de REV32-AD/AC

REV32-AD já documenta, a partir do artefato histórico de disassembly:
- `0x660C9A43` como lookup/fábrica do wrapper EVENT_SINK por identidade da interface original;
- `0x660C96CB`, `0x660C96D1` e `0x660C96B3` como helpers de recuperação de metadados/contexto/lista;
- wrapper de 0x18 bytes, com interface original em `+0x10` e contexto/descritor em `+0x14`;
- caminho genérico de QueryInterface em `0x660C9B55`, com duas tabelas de stride `0x28`;
- tabela de despacho Invoke com stride `0x08`.

Esses resultados históricos são preservados como evidência de REV32-AD, não como novos achados desta extração. A extração atual confirma que o projeto Ghidra pinado inclui as quatro funções no índice, mas não fornece readback novo de seus corpos.

O vínculo entre o wrapper criado por `0x660C9A43` e os seis callbacks do AlteraConfig continua não demonstrado. Também permanecem pendentes o IID de eventos de cada controle, a rotina que conecta o sink ao publisher, cookies individuais e a desconexão correspondente.

## 5. Estado

| Questão | Resultado |
|---|---|
| Artefato Ghidra pinado e hash | CONFIRMADO |
| Banco de projeto extraído | CONFIRMADO |
| Quatro funções-alvo no índice | CONFIRMADO |
| Corpos novos extraídos nesta etapa | NÃO |
| Novos xrefs validados nesta etapa | NÃO |
| Binder dos callbacks | PENDENTE |
| IID/cookies por controle | PENDENTE |
| Consumidor Variant `0x0040E038` | PENDENTE |
| Dispatcher `frmConfigura+0x710` | PENDENTE |

## 6. Próxima etapa

**AC-R48:** executar o readback em runner Ghidra compatível com o projeto pinado, com orçamento suficiente e script focado que não dependa de autoanálise global. Exportar bytes, instruções, pseudocódigo, chamadas e referências de entrada/saída para os quatro endereços. Em paralelo, procurar xrefs dos thunks `00401D50/56/5C` no espaço do MSVBVM60. Não promover binder/cookies sem cadeia explícita.

Estado: **PARTIAL**. Nenhum binário foi executado ou alterado; nenhuma COM, SQL ou Registro foi acessada.
