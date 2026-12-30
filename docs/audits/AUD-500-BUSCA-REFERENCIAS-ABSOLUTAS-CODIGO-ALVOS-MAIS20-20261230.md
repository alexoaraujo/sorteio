# AUD-500 — BUSCA DE REFERENCIAS ABSOLUTAS EM CODIGO PARA ALVOS +0x20

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 532995a011291544c19298d0a31ecbda54744e68

## 1. Objetivo

Testar se os alvos identificados no censo AUD-499 aparecem como operandos DWORD absolutos em outras regioes do executavel, em particular no codigo nativo, o que poderia fornecer pistas de consumidores estaticos dos blocos referenciados pelo campo +0x20.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.

Foi feita busca byte a byte no arquivo completo para cada endereco-alvo, usando a representacao little-endian de 32 bits. As ocorrencias foram convertidas em VAs de arquivo e comparadas com os campos +0x20 dos registros previamente catalogados. Para esta imagem PE32, a secao `.text` cobre offsets de arquivo `0x1000..0xDBFFF`, com VA inicial `0x00401000`.

A busca e literal. Nao detecta referencias relativas, codificadas, indiretas, relocadas, construidas em runtime ou operandos de tamanho diferente. Tambem nao equivale a um disassembly com xrefs de dados.

## 3. Resultados por alvo

| Alvo | Ocorrencias DWORD no arquivo | Localizacao das ocorrencias | Resultado |
|---|---:|---|---|
| `0041891C` | 3 | `00417E0C`, `00417FBC`, `0041801C` | Todas correspondem a campos +0x20 de registros |
| `004188C0` | 1 | `0041807C` | Campo +0x20 do registro complementar associado a `frmSorteioRandomico` |
| `0041811C` | 1 | `00417E54` | Campo +0x20 de `frmFundo` |
| `00418134` | 1 | `00417EE4` | Campo +0x20 de `frmImgBola` |
| `0041813C` | 1 | `00417F44` | Campo +0x20 de `frmSenhaMes` |
| `00418148` | 1 | `00417F74` | Campo +0x20 de `frmProgramacao` |
| `00418194` | 1 | `00418064` | Campo +0x20 do registro associado a `frmSorteioRandomico` |

Nenhuma ocorrencia DWORD literal adicional desses alvos foi encontrada fora dos campos de metadata listados. Em particular, a varredura nao encontrou ocorrencias desses valores na secao `.text`.

## 4. Leitura dos resultados

1. Para os alvos examinados, as referencias absolutas literais identificadas sao as proprias referencias de metadata descritas em AUD-496/AUD-499.
2. A busca nao revelou operandos DWORD absolutos diretos em codigo que apontem para `0041891C`, `004188C0` ou para as cinco regioes zeradas.
3. O resultado nao demonstra ausencia de consumidor em runtime. O VB6 pode chegar a metadata por um ponteiro-base, descriptor, indice, tabela intermediaria ou referencia relativa.
4. A ausencia de um DWORD absoluto do alvo em `.text` nao permite concluir que o bloco nunca seja lido pelo codigo.
5. A ausencia de xref direto nao autoriza inferir que o campo +0x20 seja ignorado.

## 5. Limite da ferramenta e da evidencia

Os CSVs Ghidra previamente versionados incluem inventario de funcoes, strings definidas e referencias de chamadas, mas o exportador documentado em AUD-488 nao inclui referencias de dados. AUD-443 tambem registra que o workflow de recuperacao Ghidra nao foi executado nesta auditoria e que nao constitui CI para os adapters.

A tentativa anterior de executar Ghidra headless ficou bloqueada pela indisponibilidade de Java/JAVA_HOME no ambiente local de auditoria (AUD-489). Esta etapa nao tentou contornar o bloqueio carregando o executavel ou qualquer runtime. Assim, nao ha data-xref Ghidra nova para apresentar.

## 6. Conclusao

A busca literal foi negativa para referencias DWORD adicionais em codigo. Os alvos +0x20 permanecem referencias de metadata sem consumidor de codigo identificado. A hipotese de metadata compartilhada/variavel continua compativel com os bytes observados, mas o contrato do campo e o mecanismo de leitura continuam desconhecidos.

## 7. Impacto na reconstrucao

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. Nao implementar leitura do campo +0x20, enumeracao de eventos ou dispatch de callbacks sem identificar o consumidor e o formato. Preservar o campo como referencia opaca opcional.

## 8. Proxima etapa

1. Retomar a capacidade de exportar referencias de dados a partir de um projeto Ghidra ja existente, sem executar o alvo e sem carregar OCX/ActiveX.
2. Se a limitacao de Java persistir, documentar o bloqueio e nao substituir xrefs de dados por busca de strings ou DWORDs.
3. Priorizar referencias ao descriptor-base de cada modulo e identificar se o codigo percorre registros por offsets/indices.
4. Comparar o fluxo de metadata compartilhado `0041891C` com outros blocos do runtime somente quando houver uma referencia de leitura verificavel.

## 9. Integridade e seguranca

- Somente leitura estatica do PE versionado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma modificacao do binario.
- `main` permanece intocada.
