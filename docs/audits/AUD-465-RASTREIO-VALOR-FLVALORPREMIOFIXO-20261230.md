# AUD-465 — Rastreio estático do valor concatenado em Fl_ValorPremioFixo

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da auditoria:** `2139eadea9c9fd095b9ef302dcaca561b42180b6`

## 1. Objetivo

Dar continuidade à AUD-464, concentrando a investigação no fragmento nativo associado ao literal UTF-16LE `Fl_ValorPremioFixo =`, em VA `00419524`, e à referência `0047C64D`, seguida pelo CALL em `0047C651` identificado na AUD-464/AUD-299 como `__vbaStrCat`.

O objetivo é determinar a origem do valor dinâmico concatenado, identificar o produtor VARIANT/BSTR e o objeto receptor, sem atribuir semântica a slots COM por suposição.

## 2. Estado do repositório e fontes consultadas

A branch de auditoria foi consultada diretamente antes da escrita. O HEAD observado foi `2139eadea9c9fd095b9ef302dcaca561b42180b6`, igual ao HEAD informado no encerramento da AUD-464.

Fontes lidas:
- `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`.
- `Sorteio/Sorteio.exe`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49` (PE versionado; a leitura binária e os endereços já estão documentados na AUD-464).
- `docs/audits/AUD-464-CORRECAO-LITERAIS-SQL-METADATA-FRMCONFIGGERALRODADA-20261230.md`, blob `cae98369bdce47712ddaff6cc811991adafe964f`.

O arquivo decompilado tem 976.972 caracteres e contém a seção `Object: frmConfigGeralRodada`, que inicia com `Form_Activate) em `0047D770`. A seção consultada não apresenta uma rotina nomeada ou listagem de instruções que cubra o intervalo `0047C632–0047C651`.

## 3. Resultados verificáveis

1. A AUD-464 documenta que o literal `Fl_ValorPremioFixo =` inicia em `00419524`, que a referência em `0047C64D` aponta para esse literal e que o CALL em `0047C651` corresponde a `__vbaStrCat`. Isso confirma a concatenação do fragmento, mas não identifica o operando dinâmico.
2. A busca no conteúdo integral de `Sorteio/decompile/Sorteio.bas` não encontrou ocorrência textual de `Fl_ValorPremioFixo` nem do rótulo `47C64D`. A ausência no texto decompilado não prova ausência no executável: o decompilador pode não ter emitido o literal ou a instrução como código-fonte legível.
3. A seção de `frmConfigGeralRodada` confirma que o arquivo contém procedimentos do form, incluindo `Form_Activate`, mas não permite ligar o valor dinâmico a um controle, propriedade ou evento específico.
4. O bloco de metadata examinado na AUD-464 contém referências compartilhadas e nomes de runtime. Não foi demonstrado que ele identifique o produtor do valor ou que o membro `Fl_Cancelar` pertença a `frmConfigGeralRodada`; essa associação permanece vedada.
5. Não foi obtida nesta etapa uma desmontagem independente do intervalo nativo, nem rastreamento de registradores/stack, VARIANT/BSTR, referência de objeto ou destino do helper. Assim, não é possível declarar qual variável ou controle alimenta a concatenação.

## 4. Limitações e segurança operacional

- Não foi executado `Sorteio.exe`.
- Não foi carregada `MSVBVM60.DLL`, OCX ou ActiveX.
- Não houve alteração do Registry, conexão a banco/Neon ou execução de SQL/DML.
- Não foi realizada análise headless no Ghidra nesta etapa. A tentativa anterior de consultar `analyzeHeadless.bat -help` não produziu uma execução concluída e não constitui evidência de análise.
- O conteúdo binário foi consultado como artefato versionado; esta auditoria não afirma que tenha produzido uma nova desmontagem do PE.

## 5. Decisão sobre os projetos de reconstrução

Nenhuma alteração funcional foi feita em VB6, C# ou Python. Sem prova independente da origem e do tipo do valor, qualquer controle, propriedade, default, conversão ou regra de negócio seria especulativo.

Permanecem válidas as conclusões conservadoras da AUD-463/AUD-464: o fragmento SQL-like é concatenado, mas a proveniência do valor dinâmico não foi identificada. Não inferir schema, contrato de dados, regra de prêmio ou semântica COM.

## 6. Próximos passos técnicos

1. Obter uma desmontagem estática independente do intervalo `0047C632–0047C651` a partir do PE, preservando VA, bytes, mnemônicos e referências.
2. Seguir o fluxo de dados para trás a partir do operando entregue à concatenação, registrando cada definição/uso e distinguindo VARIANT, BSTR e ponteiros sem presumir tipos.
3. Identificar o objeto receptor e os parâmetros do helper somente quando sustentados por instruções e metadados correlacionados.
4. Cruzar a evidência com inventário de controles e eventual designer original; ausência de arquivo em uma busca limitada não deve ser tratada como prova global.
5. Atualizar VB6/C#/Python somente após a proveniência e a semântica serem comprovadas por evidência independente.

## 7. Alterações, validação e escopo

- Arquivos de código VB6/C#/Python alterados: nenhum.
- Arquivos de documentação alterados: este relatório.
- Build/testes: não executados nesta auditoria.
- Executável legado: não executado.
- Branch de trabalho: somente `docs/aud-242-form-descriptor-20261228`.
- `main`: fora do escopo; nenhum merge, promoção, reset ou force-push realizado.

## 8. Readback

Readback concluído após a criação do arquivo. O conteúdo retornado coincide com o relatório enviado. Blob SHA: `3fadf20a722146e04bc20eb2b30570a091bb62ed`. Commit SHA: `aa23b6f8c8b08275298fe418cbc885a3a887cfd2`. Contagem observada no readback inicial: 67 linhas.
